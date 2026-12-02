# cran-comments

## Update

This is an update from 0.2.0 to 0.2.1. The changes are limited to the
documentation:

* The help pages, README, and DESCRIPTION have been rewritten. Following an
  earlier request from CRAN, function names in the Description field are no
  longer in single quotes.
* The help pages of `sage_load()` and `sage_polygons()` now describe the
  additional election types and the `polygon_id` column introduced in version
  2.0 of the SAGE archive.
* An example in the README requested an election type that does not exist for
  that country and now requests one that does.

The code is unchanged.

## Test environments

* Windows 11, R 4.3.1 (local), `R CMD check --as-cran`: 0 errors, 0 warnings,
  1 note.

The note is `unable to verify current time`, because the check machine could
not reach a time server.

## Internet resources

The package reads a public Google Cloud Storage bucket. In accordance with the
CRAN policy on internet resources:

* Each example that is run during checks uses a 26 KB excerpt of the archive
  included in `inst/extdata` and therefore does not require network access.
  Examples that would use the live archive are wrapped in `\dontrun{}`.
* Tests against the live archive call `skip_on_cran()`, `skip_if_offline()`,
  and an explicit check that the archive can be reached before doing anything
  else. The offline tests cover the same code paths using the included
  excerpt.
* A source that cannot be read fails with a message that names the source
  and, for a remote source, states that it may be temporarily unreachable.

The live-archive examples use `\dontrun{}` instead of `\donttest{}` because
each of them downloads a full election partition (tens to hundreds of MB).
Running them on the check machines would therefore require a large download
for each check. The same code paths are covered by the examples that do run
and by the offline tests. We are happy to switch to `\donttest{}` if CRAN
prefers.

## Reverse dependencies

None.
