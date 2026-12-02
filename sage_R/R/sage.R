#' Retrieve Election Results from the Small-Area Global Elections (SAGE) Archive
#'
#' The functions in this package retrieve election results from the
#' Small-Area Global Elections (SAGE) archive, which is published as a Parquet
#' dataset partitioned by country and year. By default, the package reads the
#' public release in a Google Cloud Storage bucket. A different source can be
#' set using \code{sage_set_source()} or the \code{SAGE_SOURCE} environment
#' variable. Because of the partitioning, a request for one country in a few
#' years requires reading only the corresponding files, instead of the full
#' country-level RDS files.
#'
#' Remote files are downloaded over HTTPS, one partition at a time, using the
#' \code{_index.csv} manifest to locate them. The package therefore works with
#' any build of \pkg{arrow} and does not require that the S3 or GCS filesystem
#' of Arrow be compiled in.
#'
#' When the source is the public bucket and the installed \pkg{arrow} includes
#' GCS support, \code{sage_columns()} reads only the schemas of the Parquet
#' files, using the random-access reader of Arrow, instead of downloading whole
#' partitions. If the GCS filesystem or an individual read is unavailable, the
#' function downloads the partitions over HTTPS instead.
#'
#' @section Source layout:
#' The release is a Parquet dataset partitioned by country and year:
#' \preformatted{
#' <source>/
#'   country=Afghanistan/year=2014/part-0.parquet
#'   country=Afghanistan/year=2019/part-0.parquet
#'   country=Albania/year=2009/part-0.parquet
#'   ...
#'   _index.csv
#' }
#' A request for a single country and year therefore requires reading a single
#' file.
#'
#' @section Offline excerpt:
#' The package includes a small excerpt of the archive (Iceland and Samoa) in
#' \code{extdata/mini_archive}. The examples in this documentation use this
#' excerpt, except those marked as requiring network access, and therefore run
#' offline:
#' \preformatted{
#' sage_set_source(system.file("extdata", "mini_archive", package = "sage"))
#' }
#' To use the full release, set the source to
#' \code{"gs://sage-archive/parquet"}.
#'
#' @name sage
#' @importFrom rlang .data
NULL

# Default source. Resolution order:
#   1. value set by sage_set_source()
#   2. SAGE_SOURCE environment variable
#   3. the public GCS bucket (read over HTTPS)
.sage_default_source <- function() {
  s <- Sys.getenv("SAGE_SOURCE", unset = NA_character_)
  if (!is.na(s) && nzchar(s)) return(s)
  "gs://sage-archive/parquet"  # also reachable as https://storage.googleapis.com/sage-archive/parquet
}

.sage_state <- new.env(parent = emptyenv())
.sage_state$source  <- NULL
.sage_state$columns <- NULL  # cached union column list (remote sources)

#' Set the location of the SAGE archive
#'
#' Sets the archive from which the other functions in the package read. The
#' setting applies to the current session and remains in place until it is
#' changed. If no source has been set, the package uses the
#' \code{SAGE_SOURCE} environment variable and, if that variable is also unset,
#' the public bucket.
#'
#' @param source A local directory or a remote URI, such as
#'   \code{"gs://bucket/path"} or \code{"https://example.com/sage_parquet"}. A
#'   trailing slash on a remote URI is ignored.
#' @return The source, invisibly.
#' @seealso [sage_load()], which reads from the source set here.
#' @examples
#' # Use the excerpt of the archive that is included in the package.
#' sage_set_source(system.file("extdata", "mini_archive", package = "sage"))
#' sage_countries()
#'
#' \dontrun{
#' # Use the full public release (requires network access).
#' sage_set_source("gs://sage-archive/parquet")
#' }
#' @export
sage_set_source <- function(source) {
  stopifnot(is.character(source), length(source) == 1, nzchar(source))
  .sage_state$source  <- source
  .sage_state$columns <- NULL
  invisible(source)
}

.sage_source <- function() {
  s <- if (!is.null(.sage_state$source)) .sage_state$source else .sage_default_source()
  # Drop any trailing slash on a remote source: it would otherwise produce keys
  # like '<prefix>//_index.csv', which object storage treats as a distinct (and
  # absent) object. Local paths are left alone and go through file.path().
  if (grepl("^gs://|^https?://", s)) sub("/+$", "", s) else s
}

.is_remote <- function(src = .sage_source()) grepl("^gs://|^https?://", src)

# HTTPS base for the parquet release, whatever scheme the source uses.
.https_base <- function() {
  src <- .sage_source()
  if (grepl("^gs://", src)) paste0("https://storage.googleapis.com/", sub("^gs://", "", src))
  else sub("/$", "", src)
}

# HTTPS root of the whole archive (one level up from the parquet/ tree), used by
# the polygon and preference-vote sidecars.
.archive_root_https <- function() {
  src <- .sage_source()
  if (grepl("^gs://", src))
    paste0("https://storage.googleapis.com/", sub("^gs://", "", sub("/parquet/?$", "", src)))
  else sub("/parquet/?$", "", sub("/$", "", src))
}

# _index.csv records the hive paths exactly as they appear in the object keys,
# where Arrow has already percent-encoded characters such as spaces
# (country=Bosnia%20and%20Herzegovina/...). To request that key over HTTP the
# literal '%' must itself be escaped to %25.
.path_to_url <- function(relpath, base = .https_base()) {
  paste0(base, "/", gsub("%", "%25", relpath))
}

# Read one parquet to a data.frame. Remote files are downloaded with base R and
# read locally, so no Arrow cloud filesystem is needed.
.read_parquet_any <- function(path_or_url) {
  if (.is_remote(path_or_url)) {
    tmp <- tempfile(fileext = ".parquet")
    on.exit(unlink(tmp), add = TRUE)
    utils::download.file(path_or_url, tmp, mode = "wb", quiet = TRUE)
    return(as.data.frame(arrow::read_parquet(tmp)))
  }
  as.data.frame(arrow::read_parquet(path_or_url))
}

# Read the lightweight `_index.csv` that ships alongside the parquet so we can
# answer sage_countries() / sage_years() and locate partitions without
# enumerating the bucket. Returns NULL on failure.
.read_index <- function() {
  src <- .sage_source()
  url <- if (grepl("^gs://", src)) {
    paste0("https://storage.googleapis.com/", sub("^gs://", "", src), "/_index.csv")
  } else if (grepl("^https?://", src)) {
    paste0(sub("/$", "", src), "/_index.csv")
  } else {
    file.path(src, "_index.csv")
  }
  tryCatch(suppressWarnings(utils::read.csv(url, stringsAsFactors = FALSE)),
           error = function(e) NULL)
}

# A remote source that cannot be reached is the common failure here, so say so
# rather than leaving the user with a bare parse error from read.csv() or a
# filesystem error from Arrow.
.stop_unreadable <- function() {
  src <- .sage_source()
  stop("could not read the SAGE archive at '", src, "'.",
       if (.is_remote(src))
         " The source may be temporarily unreachable; check your network connection."
       else
         " Check that the directory exists and contains _index.csv.",
       " Use sage_set_source() to read from somewhere else.",
       call. = FALSE)
}

# Local-only lazy dataset (used when the source is a local directory; needs no
# cloud filesystem).
#
# Only a fallback for a local copy with no _index.csv: Arrow takes the schema
# from the first fragment alone, and partitions here carry different column
# sets (Samoa has `candidate`, Iceland does not), so columns absent from the
# first fragment are lost. Arrow's unify_schemas = TRUE is not an option --
# geometry_level is int32 in some partitions and double in others, which fails
# to merge. Whenever the index is available, .partition_path() is used instead
# and each partition is read on its own terms.
.open_local <- function() {
  ds <- tryCatch(
    arrow::open_dataset(
      .sage_source(),
      partitioning = arrow::hive_partition(country = arrow::utf8(), year = arrow::int32()),
      format = "parquet"),
    error = function(e) NULL)
  if (is.null(ds)) .stop_unreadable()
  ds
}

# Where one path from _index.csv actually lives, for either kind of source.
# Only remote keys need the percent re-escaping; on disk the key is the
# literal directory name.
.partition_path <- function(relpath) {
  if (.is_remote()) .path_to_url(relpath) else file.path(.sage_source(), relpath)
}

# Column names of a single partition, without reading its data. Remote sources
# use Arrow's random-access reader when the build has GCS support (gcs is the
# filesystem, gcs_root the bucket prefix); otherwise the partition is
# downloaded whole, which is what every build could always do.
.partition_columns <- function(relpath, gcs = NULL, gcs_root = NULL) {
  if (!.is_remote()) {
    return(names(arrow::open_dataset(.partition_path(relpath), format = "parquet")))
  }
  if (!is.null(gcs)) {
    cols <- tryCatch(
      arrow::ParquetFileReader$create(
        gcs$OpenInputFile(paste0(gcs_root, "/", relpath)))$GetSchema()$names,
      error = function(e) NULL)
    if (!is.null(cols)) return(cols)
  }
  tmp <- tempfile(fileext = ".parquet")
  on.exit(unlink(tmp), add = TRUE)
  utils::download.file(.partition_path(relpath), tmp, mode = "wb", quiet = TRUE)
  names(arrow::open_dataset(tmp, format = "parquet"))
}

# The GCS filesystem, or NULL when the source is not the public bucket or the
# installed arrow has no GCS support compiled in.
.gcs_handle <- function() {
  src  <- .sage_source()
  root <- if (grepl("^gs://", src)) {
    sub("^gs://", "", src)
  } else if (grepl("^https?://storage\\.googleapis\\.com/", src)) {
    sub("^https?://storage\\.googleapis\\.com/", "", src)
  } else {
    return(NULL)
  }
  fs <- tryCatch(arrow::GcsFileSystem$create(anonymous = TRUE), error = function(e) NULL)
  if (is.null(fs)) NULL else list(fs = fs, root = root)
}

#' List the countries in the archive
#'
#' Reads the \code{_index.csv} manifest of the archive. The function therefore
#' requires a single small request instead of a listing of the whole bucket.
#'
#' @return A sorted character vector of country names.
#' @seealso [sage_years()], [sage_load()]
#' @examples
#' sage_set_source(system.file("extdata", "mini_archive", package = "sage"))
#' sage_countries()
#' @export
sage_countries <- function() {
  idx <- .read_index()
  if (!is.null(idx) && "country" %in% names(idx)) {
    return(sort(unique(as.character(idx$country))))
  }
  if (!.is_remote()) {
    ds <- .open_local()
    return(sort(unique(as.data.frame(dplyr::collect(dplyr::distinct(ds, .data$country)))$country)))
  }
  .stop_unreadable()
}

#' List the election years available for a country
#'
#' @param country Country name, as returned by [sage_countries()] (for
#'   instance, \code{"Germany"}).
#' @return A sorted integer vector of years. For a country that is not in the
#'   source, the vector has length zero.
#' @seealso [sage_countries()], [sage_load()]
#' @examples
#' sage_set_source(system.file("extdata", "mini_archive", package = "sage"))
#' sage_years("Iceland")
#' @export
sage_years <- function(country) {
  idx <- .read_index()
  if (!is.null(idx) && all(c("country", "year") %in% names(idx))) {
    return(sort(unique(as.integer(idx$year[idx$country == country]))))
  }
  if (!.is_remote()) {
    ds <- .open_local()
    out <- dplyr::collect(dplyr::distinct(dplyr::filter(ds, .data$country == !!country), .data$year))
    return(sort(out$year))
  }
  .stop_unreadable()
}

#' List the columns in the archive
#'
#' Not every column is populated for every country. The function returns the
#' union of the columns of the largest partitions of six countries, which
#' includes the optional columns of deeper administrative hierarchies
#' (\code{NAME4}, \code{NAME5}, and so on). The result is cached for the
#' session and discarded when a new source is set using [sage_set_source()].
#'
#' @return A character vector of column names, with \code{"country"} and
#'   \code{"year"} first.
#' @seealso [sage_load()], whose \code{columns} argument accepts these names.
#' @examples
#' sage_set_source(system.file("extdata", "mini_archive", package = "sage"))
#' sage_columns()
#' @export
sage_columns <- function() {
  if (!is.null(.sage_state$columns)) return(.sage_state$columns)
  idx <- .read_index()
  if (is.null(idx) || !"path" %in% names(idx)) {
    # A local copy with no manifest: Arrow's dataset schema is all there is.
    if (!.is_remote()) return(.open_local()$schema$names)
    .stop_unreadable()
  }
  # Union the schema over the largest partition of several distinct countries;
  # deep administrative hierarchies surface the optional NAME4/NAME5/... columns.
  o <- idx[order(-idx$bytes), , drop = FALSE]
  o <- o[!duplicated(o$country), , drop = FALSE]
  o <- utils::head(o, 6)
  gcs  <- .gcs_handle()
  cols <- character(0)
  for (i in seq_len(nrow(o))) {
    cols <- union(cols, .partition_columns(o$path[i], gcs$fs, gcs$root))
  }
  out <- union(c("country", "year"), cols)
  .sage_state$columns <- out
  out
}

#' Load the election results for one country
#'
#' Reads only the partitions required for the request, one file per country
#' and year, and returns them as a single tibble.
#'
#' Since SAGE v2.0, the archive includes regional, local, and upper-house
#' elections, referendums, and other elections, in addition to national
#' legislative and presidential elections. All of these elections are returned
#' by default. Use \code{election_type} to restrict the result to particular
#' types of election.
#'
#' @param country A single country name. Required.
#' @param years An optional integer vector of years. By default, all available
#'   years are returned.
#' @param columns An optional character vector of column names. By default,
#'   all columns are returned. The \code{country} and \code{year} columns are
#'   always included.
#' @param election_type An optional character vector of election types (for
#'   instance, \code{"Legislative (lower house)"}). Only the rows whose
#'   \code{election_type} is one of these values are returned.
#' @param min_match_confidence If not \code{NULL}, the minimum confidence of
#'   the match between a party and Party Facts that a row must have in order to
#'   be returned: \code{"high"} returns only high-confidence matches,
#'   \code{"medium"} returns high and medium, and \code{"low"} returns high,
#'   medium, and low. Rows with any other value of \code{match_confidence},
#'   including missing values, are dropped.
#' @param drop_all_na If \code{TRUE} (the default), drops the columns that are
#'   entirely missing in the returned rows. Because the schema of the archive
#'   contains every column of every partition, the result would otherwise
#'   include columns that do not apply to the country.
#' @return A tibble, with \code{country} and \code{year} as its first two
#'   columns.
#' @seealso [sage_columns()] for the available columns, and [sage_polygons()]
#'   for the boundaries.
#' @examples
#' sage_set_source(system.file("extdata", "mini_archive", package = "sage"))
#' is_2020 <- sage_load("Iceland", years = 2020)
#' dim(is_2020)
#' names(is_2020)
#'
#' # Restrict the result to two columns. The country and year columns are
#' # always included.
#' sage_load("Iceland", years = 2020, columns = c("party", "votes"))
#'
#' \dontrun{
#' # Using the full release (requires network access).
#' sage_set_source("gs://sage-archive/parquet")
#' de_2021 <- sage_load("Germany", years = 2021, columns = c("party", "votes", "NAME3"))
#' de_ep <- sage_load("Germany", election_type = "European Parliament")
#' de_high <- sage_load("Germany", min_match_confidence = "high")
#' }
#' @export
sage_load <- function(country,
                      years = NULL,
                      columns = NULL,
                      election_type = NULL,
                      min_match_confidence = NULL,
                      drop_all_na = TRUE) {
  stopifnot(is.character(country), length(country) == 1)

  conf_levels <- function(x) switch(
    x,
    high   = c("high"),
    medium = c("high", "medium"),
    low    = c("high", "medium", "low"),
    stop("min_match_confidence must be one of 'high','medium','low'."))

  # The manifest drives the read for both kinds of source. Reading partition
  # files one at a time is what lets a country keep the columns only it has:
  # Arrow's dataset schema comes from a single fragment, so the local branch
  # below (no manifest) can only see that fragment's columns.
  idx <- .read_index()
  if (!is.null(idx) && all(c("country", "year", "path") %in% names(idx))) {
    rows <- idx[idx$country == country, , drop = FALSE]
    if (!is.null(years))
      rows <- rows[as.integer(rows$year) %in% as.integer(years), , drop = FALSE]
    if (nrow(rows) == 0)
      stop("no data for country = '", country, "'",
           if (!is.null(years)) paste0(" in year(s) ", paste(years, collapse = ", ")) else "", ".")
    parts <- lapply(seq_len(nrow(rows)), function(i) {
      d <- .read_parquet_any(.partition_path(rows$path[i]))
      # Hive partition columns live in the path, not the file; restore them.
      d$country <- rows$country[i]
      d$year    <- as.integer(rows$year[i])
      d
    })
    out <- tibble::as_tibble(dplyr::bind_rows(parts))
    if (!is.null(election_type) && "election_type" %in% names(out))
      out <- out[out$election_type %in% election_type, , drop = FALSE]
    if (!is.null(min_match_confidence) && "match_confidence" %in% names(out))
      out <- out[out$match_confidence %in% conf_levels(min_match_confidence), , drop = FALSE]
    if (!is.null(columns)) {
      keep <- intersect(unique(c("country", "year", columns)), names(out))
      out  <- out[, keep, drop = FALSE]
    }
  } else if (.is_remote()) {
    .stop_unreadable()
  } else {
    ds <- .open_local()
    q  <- dplyr::filter(ds, .data$country == !!country)
    if (!is.null(years)) {
      years <- as.integer(years)
      q <- dplyr::filter(q, .data$year %in% !!years)
    }
    if (!is.null(election_type))
      q <- dplyr::filter(q, .data$election_type %in% !!election_type)
    if (!is.null(min_match_confidence))
      q <- dplyr::filter(q, .data$match_confidence %in% !!conf_levels(min_match_confidence))
    if (!is.null(columns)) {
      # any_of, not all_of: a name the source does not carry is dropped rather
      # than an error, matching what the remote path does with intersect().
      columns <- unique(c("country", "year", columns))
      q <- dplyr::select(q, dplyr::any_of(columns))
    }
    out <- tibble::as_tibble(dplyr::collect(q))
  }

  # Drop columns that are entirely NA for this country slice. Without this,
  # the union schema surfaces every column that any partition carries (e.g.,
  # NAME4 from Brazil on an Iceland slice). Set drop_all_na = FALSE to keep them.
  if (drop_all_na && nrow(out) > 0) {
    keep <- vapply(out, function(x) !all(is.na(x)), logical(1))
    out <- out[, keep, drop = FALSE]
  }

  # country and year up front, next to the rest of the row identifiers.
  front <- intersect(c("country", "year"), colnames(out))
  rest  <- setdiff(colnames(out), front)
  out[, c(front, rest), drop = FALSE]
}

#' Load the votes received by individual candidates
#'
#' For Germany and the Netherlands, the archive also contains the votes
#' received by individual candidates, in addition to the party totals in the
#' main release. For Germany, these are first votes (Erststimmen) by
#' constituency (Wahlkreis). For the Netherlands, they are preference votes by
#' polling station (stembureau). For any other country, the function returns
#' an error.
#'
#' @param country Country name: \code{"Germany"} or \code{"Netherlands"}.
#' @return A tibble of votes by candidate.
#' @seealso [sage_load()] for the results by party.
#' @examples
#' \dontrun{
#' # Requires network access. These files are not part of the excerpt included
#' # in the package.
#' sage_set_source("gs://sage-archive/parquet")
#' de_cand <- sage_preference_votes("Germany")
#' }
#' @export
sage_preference_votes <- function(country) {
  stopifnot(is.character(country), length(country) == 1)
  files <- list(
    Germany     = "germany_erststimme_candidates_by_wahlkreis.parquet",
    Netherlands = "netherlands_preference_votes_by_stembureau.parquet"
  )
  if (!country %in% names(files)) {
    stop("no preference-vote sidecar for ", country,
         "; available: ", paste(names(files), collapse = ", "))
  }
  base <- if (.is_remote()) paste0(.archive_root_https(), "/preference_votes")
          else file.path(sub("/parquet/?$", "", .sage_source()), "..", "Output_c", "preference_votes")
  tibble::as_tibble(.read_parquet_any(paste0(base, "/", files[[country]])))
}

#' Load the polygons for one country
#'
#' In addition to the main Parquet release, SAGE publishes a separate
#' \code{polygons/} directory with one GeoParquet file per country. Each
#' polygon file contains only the key columns, \code{year}, and
#' \code{geometry}, with one row per distinct polygon. The function is intended
#' for mapping. The rows returned by \code{sage_load()} contain the latitude
#' and longitude of each unit but no boundaries.
#'
#' In countries whose rows contain a \code{polygon_id} column (since SAGE
#' v2.0), join the polygons to the rows returned by \code{sage_load()} on
#' \code{country}, \code{year}, and \code{polygon_id}. The \code{NAME} columns
#' can match two different areas when two elections in the same year used the
#' same names. In the remaining countries, join on \code{year} and the
#' \code{NAME} columns that the polygon file contains.
#'
#' Requires the \pkg{sf} and \pkg{sfarrow} packages.
#' @param country Country name.
#' @param years An optional integer vector of years.
#' @return An \code{sf} data frame, or \code{NULL} (invisibly) if the source
#'   contains no polygons for the country.
#' @seealso [sage_load()] for the results to which these polygons are joined.
#' @examples
#' \dontrun{
#' # Requires network access, as well as the sf and sfarrow packages. Polygons
#' # are not part of the excerpt included in the package.
#' sage_set_source("gs://sage-archive/parquet")
#' is_poly <- sage_polygons("Iceland", years = 2021)
#' }
#' @export
sage_polygons <- function(country, years = NULL) {
  if (!requireNamespace("sf",      quietly = TRUE)) stop("sage_polygons() requires the 'sf' package")
  if (!requireNamespace("sfarrow", quietly = TRUE)) stop("sage_polygons() requires the 'sfarrow' package")
  poly_root <- if (.is_remote()) paste0(.archive_root_https(), "/polygons")
               else file.path(sub("/parquet/?$", "", .sage_source()), "..", "Output_c_polygons")

  # Read one geoparquet to an sf object, downloading first on remote sources so
  # no Arrow cloud filesystem is needed. Polygon object keys carry literal
  # spaces, so each path segment is percent-encoded once.
  enc <- function(p) paste(vapply(strsplit(p, "/", fixed = TRUE)[[1]],
                                  utils::URLencode, character(1), reserved = TRUE), collapse = "/")
  read_poly <- function(relpath) {
    if (.is_remote()) {
      tmp <- tempfile(fileext = ".parquet")
      on.exit(unlink(tmp), add = TRUE)
      utils::download.file(paste0(poly_root, "/", enc(relpath)), tmp, mode = "wb", quiet = TRUE)
      return(sfarrow::st_read_parquet(tmp))
    }
    sfarrow::st_read_parquet(file.path(poly_root, relpath))
  }

  # Two layouts: most countries are a single <Country>.parquet; the two that
  # blew through Arrow's 2 GB single-array limit (Japan, USA) are sharded into
  # <Country>/year=<Y>.parquet. The polygon _index.csv records which.
  idx_url  <- if (.is_remote()) paste0(poly_root, "/_index.csv") else file.path(poly_root, "_index.csv")
  poly_idx <- tryCatch(suppressWarnings(utils::read.csv(idx_url, stringsAsFactors = FALSE)),
                       error = function(e) NULL)
  if (!is.null(poly_idx)) {
    rows <- poly_idx[poly_idx$country == country, , drop = FALSE]
    if (nrow(rows) == 0) return(invisible(NULL))
    if (!is.null(years)) {
      yr_int <- as.integer(rows$year)
      rows <- rows[is.na(yr_int) | yr_int %in% as.integer(years), , drop = FALSE]
    }
    parts <- lapply(rows$path, read_poly)
    if (length(parts) == 1) return(parts[[1]])
    return(do.call(rbind, parts))
  }
  # Index unavailable: fall back to the single-file <Country>.parquet path.
  d <- read_poly(paste0(country, ".parquet"))
  if (!is.null(years) && "year" %in% names(d)) {
    d <- d[as.integer(d$year) %in% as.integer(years), , drop = FALSE]
  }
  d
}
