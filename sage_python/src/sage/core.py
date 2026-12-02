"""Functions that retrieve election results from the SAGE archive.

The SAGE release is a Parquet dataset partitioned by country and year:

    <source>/
      country=Afghanistan/year=2014/part-0.parquet
      country=Afghanistan/year=2019/part-0.parquet
      country=Albania/year=2009/part-0.parquet
      ...
      _index.csv

The source can be any of the following:

- a local directory, such as ``"path/to/parquet"``;
- a Google Cloud Storage URI, such as ``"gs://sage-archive/parquet"``;
- an S3 URI, such as ``"s3://bucket/path"``;
- an HTTPS URL of a GCS or S3 bucket that allows anonymous public access.

The package determines the source in the following order:

1. the value most recently passed to :func:`set_source`;
2. the ``SAGE_SOURCE`` environment variable;
3. the public release, ``"gs://sage-archive/parquet"``.
"""
from __future__ import annotations

import os
from typing import Iterable, Optional, Sequence

import pyarrow.dataset as ds
import pyarrow.parquet as pq
import pyarrow as pa
import pandas as pd

_SOURCE: Optional[str] = None
_DEFAULT_SOURCE = "gs://sage-archive/parquet"

_CONFIDENCE_LEVELS = {
    "high":   ("high",),
    "medium": ("high", "medium"),
    "low":    ("high", "medium", "low"),
}


def set_source(source: str) -> str:
    """Set the location of the SAGE archive.

    The setting applies to the current session and remains in place until it
    is changed. If no source has been set, the package uses the
    ``SAGE_SOURCE`` environment variable and, if that variable is also unset,
    the public release.

    Parameters
    ----------
    source : str
        A local directory or a remote URI, such as
        ``"gs://sage-archive/parquet"``.

    Returns
    -------
    str
        The source.
    """
    global _SOURCE
    _SOURCE = source
    return source


def get_source() -> str:
    """Return the location of the SAGE archive that is currently in use.

    Returns
    -------
    str
        The value passed to :func:`set_source`, the ``SAGE_SOURCE``
        environment variable, or the public release, in that order.
    """
    if _SOURCE is not None:
        return _SOURCE
    env = os.environ.get("SAGE_SOURCE")
    if env:
        return env
    return _DEFAULT_SOURCE


_PARTITION_SCHEMA = pa.schema([("country", pa.string()), ("year", pa.int32())])


def _partitioning():
    return ds.partitioning(_PARTITION_SCHEMA, flavor="hive")


def _resolve_source():
    """Return (filesystem or None, base path) for the current source."""
    src = get_source()
    # Anonymous gs:// reads need an explicit GcsFileSystem with anonymous=True;
    # passing a bare gs:// URI to ds.dataset() tries to authenticate and fails
    # on a public bucket if the user has no GCP creds.
    if src.startswith("gs://"):
        from pyarrow import fs
        rest = src[len("gs://"):].rstrip("/")
        return fs.GcsFileSystem(anonymous=True), rest
    return None, src


def _open_dataset() -> ds.Dataset:
    """Open the whole release as a single dataset.

    Because pyarrow infers the schema from a single file, the schema omits
    columns that only some countries contain. Use
    :func:`_open_country_dataset` to read data."""
    filesystem, base = _resolve_source()
    return ds.dataset(base, filesystem=filesystem,
                      format="parquet", partitioning=_partitioning())


def _open_country_dataset(country: str) -> "ds.Dataset | None":
    """Open the partitions of one country with the union of their schemas.

    ``ds.dataset()`` infers the schema from the first file that it finds
    (Afghanistan). The columns that Afghanistan lacks (``month``, ``reg``,
    ``special_type_b``, ``turnout_reg``, ``party_c``, and so on) were
    therefore dropped for every country without warning. This function
    instead unifies the schema across the files of the country, in the same
    way that the R package reads each partition separately.
    """
    filesystem, base = _resolve_source()
    root = f"{base.rstrip('/')}/country={country}"
    try:
        sub = ds.dataset(root, filesystem=filesystem, format="parquet")
        files = list(sub.files)
    except (FileNotFoundError, OSError):
        files = []
    if not files:
        return None
    schemas = [pq.read_schema(f, filesystem=filesystem) for f in files]
    # Partition columns come from the paths; drop any copy stored in a file.
    unified = pa.unify_schemas(
        [pa.schema([f for f in s if f.name not in _PARTITION_SCHEMA.names])
         for s in schemas],
        promote_options="permissive",
    )
    for f in _PARTITION_SCHEMA:
        unified = unified.append(f)
    return ds.dataset(files, schema=unified, filesystem=filesystem,
                      format="parquet", partitioning=_partitioning(),
                      partition_base_dir=base.rstrip("/"))


def _read_index() -> "pd.DataFrame | None":
    """Read the ``_index.csv`` list of partitions included in the release.

    Reading the index avoids listing every partition over the network in
    order to obtain the countries and years. Returns ``None`` if the index
    cannot be reached."""
    import time
    src = get_source()
    if src.startswith("gs://"):
        # ?ts=... busts the GCS edge cache so users always see the
        # current index even when it was just regenerated upstream.
        url = ("https://storage.googleapis.com/" + src[len("gs://"):]
               + "/_index.csv?ts=" + str(int(time.time())))
    elif src.startswith("https://") or src.startswith("http://"):
        url = src.rstrip("/") + "/_index.csv"
    else:
        local = src + "/_index.csv"
        try:
            return pd.read_csv(local)
        except Exception:
            return None
    try:
        return pd.read_csv(url)
    except Exception:
        return None


def sage_countries() -> list[str]:
    """List the countries in the archive.

    The function reads the ``_index.csv`` manifest of the archive and
    therefore requires a single small request instead of a listing of the
    whole bucket.

    Returns
    -------
    list of str
        The sorted country names.
    """
    idx = _read_index()
    if idx is not None and "country" in idx.columns:
        return sorted(set(idx["country"].astype(str)))
    # Fallback: walk the dataset (slow on remote storage).
    table = _open_dataset().to_table(columns=["country"])
    return sorted(set(table.column("country").to_pylist()))


def sage_years(country: str) -> list[int]:
    """List the election years available for a country.

    Parameters
    ----------
    country : str
        Country name, as returned by :func:`sage_countries` (for instance,
        ``"Germany"``).

    Returns
    -------
    list of int
        The sorted years. For a country that is not in the source, the list
        is empty.
    """
    idx = _read_index()
    if idx is not None and {"country", "year"}.issubset(idx.columns):
        sub = idx[idx["country"] == country]
        return sorted(set(int(y) for y in sub["year"]))
    flt = ds.field("country") == country
    table = _open_dataset().to_table(columns=["year"], filter=flt)
    return sorted(set(int(y) for y in table.column("year").to_pylist()))


def sage_columns(country: Optional[str] = None) -> list[str]:
    """List the columns in the archive.

    Parameters
    ----------
    country : str, optional
        If given, the function returns the union of the columns in the files
        of that country. Otherwise, it returns the columns of the schema of the
        whole release. Because pyarrow infers that schema from a single file,
        it can omit columns that only some countries contain.

    Returns
    -------
    list of str
        The column names, including ``country`` and ``year``.
    """
    if country is not None:
        d = _open_country_dataset(country)
        if d is None:
            raise KeyError(f"no SAGE data for country {country!r}")
        names = list(d.schema.names)
        front = [c for c in ("country", "year") if c in names]
        return front + [c for c in names if c not in front]
    return list(_open_dataset().schema.names)


def sage_load(
    country: str,
    years: Optional[Iterable[int]] = None,
    columns: Optional[Sequence[str]] = None,
    election_type: Optional[str | Iterable[str]] = None,
    min_match_confidence: Optional[str] = None,
    drop_all_na: bool = True,
) -> pd.DataFrame:
    """Load the election results for one country.

    The function reads only the partitions required for the request, one
    file per country and year. Since SAGE v2.0, the archive includes
    regional, local, and upper-house elections, referendums, and other
    elections, in addition to national legislative and presidential
    elections. All of these elections are returned by default. Use
    ``election_type`` to restrict the result to particular types of election.

    Parameters
    ----------
    country : str
        A single country name (for instance, ``"Germany"``).
    years : iterable of int, optional
        The election years to return. By default, all years are returned.
    columns : sequence of str, optional
        The columns to return. By default, all columns are returned. The
        ``country`` and ``year`` columns are always included, and a name that
        the country does not contain raises a ``KeyError``.
    election_type : str or iterable of str, optional
        One or more election types (for instance,
        ``"Legislative (lower house)"``). Only the rows whose
        ``election_type`` is one of these values are returned.
    min_match_confidence : {"high", "medium", "low"}, optional
        The minimum confidence of the match between a party and Party Facts
        that a row must have in order to be returned: ``"high"`` returns only
        high-confidence matches, ``"medium"`` returns high and medium, and
        ``"low"`` returns high, medium, and low. Rows with any other value of
        ``match_confidence``, including missing values, are dropped.
    drop_all_na : bool, default True
        If ``True``, drops the columns that are entirely missing in the
        returned rows (for instance, ``month`` when only years with a single
        election are selected). Because the schema is the union of the columns
        in the files of the country, set this argument to ``False`` in order
        to retain every column of the country.

    Returns
    -------
    pandas.DataFrame
        The results, with ``country`` and ``year`` as the first two columns.
    """
    if not isinstance(country, str):
        raise TypeError("country must be a single string")

    dataset = _open_country_dataset(country)
    if dataset is None:
        raise KeyError(f"no SAGE data for country {country!r}")

    flt = ds.field("country") == country
    if years is not None:
        years = list(years)
        flt = flt & ds.field("year").isin([int(y) for y in years])
    if election_type is not None:
        if isinstance(election_type, str):
            flt = flt & (ds.field("election_type") == election_type)
        else:
            flt = flt & ds.field("election_type").isin(list(election_type))
    if min_match_confidence is not None:
        if min_match_confidence not in _CONFIDENCE_LEVELS:
            raise ValueError(
                "min_match_confidence must be one of 'high', 'medium', 'low'"
            )
        flt = flt & ds.field("match_confidence").isin(
            list(_CONFIDENCE_LEVELS[min_match_confidence])
        )

    cols = None
    if columns is not None:
        unknown = [c for c in columns if c not in dataset.schema.names]
        if unknown:
            raise KeyError(f"columns not in SAGE {country}: {unknown}")
        cols = ["country", "year"] + [c for c in dict.fromkeys(columns)
                                      if c not in ("country", "year")]

    table = dataset.to_table(columns=cols, filter=flt)
    df = table.to_pandas()
    if drop_all_na and len(df):
        df = df.dropna(axis="columns", how="all")
    # Reorder so partition columns come first; arrow's hive layout puts
    # them at the end on read, but row-identifier columns belong up front.
    front = [c for c in ("country", "year") if c in df.columns]
    rest  = [c for c in df.columns if c not in front]
    return df[front + rest]


_PREFERENCE_VOTES = {
    "Germany": "germany_erststimme_candidates_by_wahlkreis.parquet",
    "Netherlands": "netherlands_preference_votes_by_stembureau.parquet",
}


def sage_preference_votes(country: str) -> pd.DataFrame:
    """Load the votes received by individual candidates.

    For Germany and the Netherlands, the archive also contains the votes
    received by individual candidates, in addition to the party totals in the
    main release. For Germany, these are first votes (Erststimmen) by
    constituency (Wahlkreis). For the Netherlands, they are preference votes
    in elections to the Tweede Kamer by polling station (stembureau).

    Parameters
    ----------
    country : str
        ``"Germany"`` or ``"Netherlands"``.

    Returns
    -------
    pandas.DataFrame
        The votes by candidate.

    Raises
    ------
    KeyError
        If the archive contains no candidate votes for ``country``.
    """
    if country not in _PREFERENCE_VOTES:
        raise KeyError(
            f"no candidate votes for {country!r}; "
            f"available: {sorted(_PREFERENCE_VOTES)}"
        )
    fname = _PREFERENCE_VOTES[country]
    src = get_source().rstrip("/")
    if src.endswith("/parquet"):
        src = src[: -len("/parquet")]
    if src.startswith("gs://"):
        from pyarrow import fs as pafs
        gcs = pafs.GcsFileSystem(anonymous=True)
        path = src[len("gs://"):] + "/preference_votes/" + fname
        return pq.read_table(path, filesystem=gcs).to_pandas()
    return pq.read_table(src + "/preference_votes/" + fname).to_pandas()


def sage_polygons(country: str, years: Optional[Iterable[int]] = None):
    """Load the polygons for one country as a GeoDataFrame.

    In addition to the main Parquet release, SAGE publishes a separate
    ``polygons/`` directory with one GeoParquet file per country. Each
    polygon file contains only the key columns, ``year``, and ``geometry``,
    with one row per distinct polygon. The function is intended for mapping.
    The rows returned by :func:`sage_load` contain the latitude and longitude
    of each unit but no boundaries.

    In countries whose rows contain a ``polygon_id`` column (since SAGE
    v2.0), join the polygons to the rows returned by :func:`sage_load` on
    ``country``, ``year``, and ``polygon_id``. The ``NAME`` columns can match
    two different areas when two elections in the same year used the same
    names. In the remaining countries, join on ``year`` and the ``NAME``
    columns that the polygon file contains.

    Requires :mod:`geopandas`, which is installed with
    ``pip install sage-elections[geo]``.

    Parameters
    ----------
    country : str
        Country name.
    years : iterable of int, optional
        The years to return. By default, all years are returned.

    Returns
    -------
    geopandas.GeoDataFrame or None
        The polygons, or ``None`` if the source contains no polygons for the
        country.
    """
    try:
        import geopandas as gpd
    except ImportError:
        raise ImportError(
            "sage_polygons() requires geopandas; install with "
            "'pip install sage-elections[geo]'"
        )
    src = get_source().rstrip("/")
    # strip a trailing /parquet if the user pointed us at the parquet root
    if src.endswith("/parquet"):
        src = src[: -len("/parquet")]

    # Build the filesystem + base path the parquet readers understand.
    if src.startswith("gs://"):
        from pyarrow import fs as pafs
        gcs = pafs.GcsFileSystem(anonymous=True)
        bucket_path = src[len("gs://"):] + "/polygons"  # e.g. "sage-archive/polygons"
        import time
        index_url   = f"https://storage.googleapis.com/{bucket_path}/_index.csv?ts={int(time.time())}"
        def _full(rel: str) -> tuple:
            return (gcs, f"{bucket_path}/{rel}")
    else:
        bucket_path = src + "/polygons"
        index_url   = f"{bucket_path}/_index.csv"
        def _full(rel: str) -> tuple:
            return (None, f"{bucket_path}/{rel}")

    try:
        idx = pd.read_csv(index_url)
    except Exception:
        idx = None

    def _read(rel):
        fs_obj, path = _full(rel)
        if fs_obj is None:
            return gpd.read_parquet(path)
        return gpd.read_parquet(path, filesystem=fs_obj)

    if idx is not None:
        rows = idx[idx["country"] == country]
        if rows.empty:
            return None
        if years is not None:
            target = {int(y) for y in years}
            # NA-year rows are single-file layouts that already cover all
            # years; year-sharded rows have an integer year. Keep NA rows
            # as-is (we'll filter on the geometry side after read), and
            # for non-NA rows keep only those whose year is in target.
            yr = rows["year"]
            mask_na = yr.isna()
            mask_match = yr.notna() & yr.fillna(0).astype(int).isin(target)
            rows = rows[mask_na | mask_match]
        parts = [_read(p) for p in rows["path"]]
        out = parts[0] if len(parts) == 1 else gpd.GeoDataFrame(
            pd.concat(parts, ignore_index=True),
            crs=parts[0].crs if parts else None,
        )
        # Single-file layouts keep all years inside one file; apply the
        # year filter on the geometry rows themselves here.
        if years is not None and "year" in out.columns:
            out = out[out["year"].astype(int).isin([int(y) for y in years])]
        return out

    # Index unavailable: fall back to single-file path
    gdf = _read(f"{country}.parquet")
    if years is not None and "year" in gdf.columns:
        gdf = gdf[gdf["year"].astype(int).isin([int(y) for y in years])]
    return gdf
