# sage (Python package)

The `sage` package retrieves election results from the Small-Area Global
Elections (SAGE) archive. The archive is published as a Parquet dataset
partitioned by country and year. Using Apache Arrow, the package therefore
reads only the files that a given request requires, instead of the full
country-level files.

## Installation

```bash
pip install sage-elections
# With support for polygons:
# pip install "sage-elections[geo]"
# Development version, from a clone of the repository:
# pip install -e .
```

## Usage

```python
import sage

# Use the public release (or any other location that Arrow can read).
sage.set_source("gs://sage-archive/parquet")
# Or use a local copy of the archive:
# sage.set_source("path/to/parquet")

sage.sage_countries()        # the 134 country names
sage.sage_years("Germany")   # the years with results for Germany
sage.sage_columns()          # the columns in the release

# Results for Germany in 2021, restricted to four columns.
de_2021 = sage.sage_load(
    "Germany",
    years=[2021],
    columns=["party", "votes", "NAME3", "NAME5"],
)

# Italian lower-house results for parties matched to Party Facts with high or
# medium confidence.
it_lower = sage.sage_load(
    "Italy",
    election_type="Legislative (lower house)",
    min_match_confidence="medium",
)
```

`sage_load()` returns a `pandas.DataFrame`. Because the archive is partitioned
by country and year, the most common request (one country in one or a few
years) requires reading only a few files and completes in seconds.

## Election types

Since SAGE v2.0, the archive includes regional, local, and upper-house
elections, referendums, and other elections, in addition to national
legislative and presidential elections. `sage_load()` returns all of these
elections by default. To restrict the result to particular types of election,
set the `election_type` argument, for instance
`election_type="Legislative (lower house)"`.

Code written for earlier versions that adds up votes by country and year
without filtering on `election_type` will now combine different elections. Contests
within an election type, such as the two ballots of a mixed system or the two
rounds of a presidential election, are distinguished by the `special_type` and
`round` columns.

## Polygons

`sage_polygons()` returns the polygons for one country as a
`geopandas.GeoDataFrame`. In countries whose rows contain a `polygon_id`
column (since SAGE v2.0), join the polygons to the results on `country`,
`year`, and `polygon_id`. A join on the `NAME` columns can match two different
areas when two elections in the same year used the same names.

## Querying the archive with SQL

The archive can also be queried using DuckDB, without this package:

```python
import duckdb
con = duckdb.connect()
con.sql("INSTALL httpfs; LOAD httpfs;")
con.sql("""
  SELECT party, sum(votes) AS total
  FROM read_parquet('gs://sage-archive/parquet/country=Germany/**.parquet',
                    hive_partitioning = TRUE)
  WHERE year = 2021
  GROUP BY party
  ORDER BY total DESC
""").df()
```
