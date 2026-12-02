<p align="center"><img src="https://github.com/noahdasanaike/sage/assets/23142832/7a7357f5-d14a-4808-abd8-eb3c866a5da9" width="200" height="200" /></p>

# Small-Area Global Elections (SAGE) Dataset

[![Version](https://img.shields.io/badge/version-2.0-blue.svg)](https://github.com/noahdasanaike/sage)
[![License](https://img.shields.io/badge/license-MIT-green.svg)](https://opensource.org/licenses/MIT)

Granular, geocoded, and standardized electoral returns for **134 countries**, covering more than 2,400 country-elections from 1948 to 2026. Each row is a (country, electoral unit, year, election type, party-or-candidate) tuple.

> **Note for users of earlier versions.** Version 2.0 added regional, local, upper-house, referendum and other elections to the main data. A country and year can therefore hold several contests, and `sage_load()` returns all of them unless you set `election_type`. Code that adds up votes by country and year without filtering on `election_type` will now combine different elections. To keep one kind of election, filter on it, for example `sage_load("Germany", years = 2021, election_type = "Legislative (lower house)")`. The `special_type` and `round` columns separate contests within an election type, such as the two ballots of a mixed system or the two rounds of a presidential election.

The [project website](https://sage-elections.com/) has per-country downloads and an interactive map; the complete release is hosted at <https://storage.googleapis.com/sage-archive/> with anonymous read access. The R and Python packages load any set of countries, years, and columns. The [build log](https://noahdasanaike.github.io/posts/building-sage.html) records, country by country, when I assembled each part of the dataset. 

---

## Citation

If you use SAGE, please cite:

> Dasanaike, Noah. “The Small-Area Global Elections (SAGE) Dataset.” Nature Scientific Data (2026).
> 
> Dasanaike, Noah. The Small-Area Global Elections (SAGE) Dataset. Harvard Dataverse, https://doi.org/10.7910/DVN/YGJR1L (2026).

---

## Please also cite

I scraped nearly every SAGE country from official government sources, then geocoded and harmonized the results. For several countries, though, I started from data that other researchers gathered and released first. If you use one of these countries, please cite the original source alongside SAGE.

**Brazil (polling-station coordinates).** Since release 1.2, the polling-station coordinates for 2014, 2018, and 2022 come from [F. Daniel Hidalgo's geocoded Brazilian polling stations](https://github.com/fdhidalgo/geocode_br_polling_stations) instead of the official TSE coordinates.

**Afghanistan.** Results compiled by Colin Cookman from the Independent Election Commission: [2018 parliamentary](https://github.com/colincookman/afghanistan_election_results_2018) and [2019 presidential](https://github.com/colincookman/afghanistan_presidential_election_2019).

**Pakistan.** Polling-station data for the 2018 general election, transcribed from Election Commission of Pakistan scans by Colin Cookman and team: [pakistan_polling_stations_2018](https://github.com/colincookman/pakistan_polling_stations_2018).

**Uganda.** 2006, 2011 and 2016 polling-station results from the [Uganda Elections Data Portal](https://github.com/bt-IRI/UEDP), a project of the International Republican Institute, which converted the Electoral Commission's PDFs into machine-readable form.

**United States.** The 2024 election comes from [The New York Times' 2024 presidential precinct map](https://github.com/nytimes/presidential-precinct-map-2024), for which the Times assembled precinct returns and boundaries from state and county sources nationwide. Earlier years use [VEST](https://dataverse.harvard.edu/dataverse/electionscience) (Voting and Election Science Team), Joshua Metcalf, and Jonathan Rodden, as well as my own collection; see also Baltz et al. under related projects below.

**Malaysia.** Since release 1.2, the polling-district results come from [ElectionData.MY](https://electiondata.my/) (Thevesh Thevananthan), which compiled them from Form 14 returns, and polling-district boundaries from Tindak Malaysia.

**Mexico.** For 1991 through 2021, I use Eric Magar's compiled returns (Magar 2019), [elecRetrns](https://github.com/emagar/elecRetrns), and added the coordinates myself. I collected the 2024 election directly from INE.

**Papua New Guinea and Solomon Islands.** Constituency results compiled by Terence Wood (2019).

**Russia.** Polling-station returns come from the compilations of Sergey Shpilkin and Ivan Shukshin, scraped from the Central Election Commission and distributed at [dkobak/elections](https://github.com/dkobak/elections). The Commission has never released station-level results in bulk and has closed many of its results pages over time. The collection therefore cannot be rebuilt from the official source. Station addresses used for geocoding come partly from the [GIS-Lab CIK commission directory](https://gis-lab.info/qa/cik-data.html) and the UIK GEO crowdsourcing project.

**South Africa.** Boundary files from [SA-Maps](https://github.com/j-norwood-young/SA-Maps).

**Ghana, Zambia and Botswana.** Parliamentary constituency boundaries from [Brian Engelsma's African parliamentary constituency shapefiles](https://www.brianengelsma.com/research/african-parliamentary-constituencies-shapefiles/).

**Belgium, DR Congo, Myanmar, Uruguay.** From openly released compilations by [José Parreiras](https://github.com/joseparreiras/resultatselection) (Belgium), [Bernard Ng'andu](https://github.com/bernard-ng/drc-election-2023) (DR Congo 2023), [Thomas Cunningham](https://github.com/thomasc6/myanmar-elections-results) (Myanmar 2015), and [ale-uy](https://github.com/ale-uy/EleccionesUy-2019) (Uruguay 2019).

---

## Related projects

SAGE is one of several projects that make election returns comparable across places. For some questions, one of these will suit better than SAGE:

**[Constituency-Level Elections Archive (CLEA)](https://electiondataarchive.org/).** Constituency-level results for lower and upper chambers in 183 countries, going much further back than SAGE. I use CLEA to check SAGE's country totals.

**[GERDA: The German Election Database](https://www.german-elections.com/).** Local, state, and federal German results by municipality and county over three decades, harmonized across boundary changes and mail-in districts. GERDA covers far more German elections than SAGE does and has an R package.

**[American election results at the precinct level](https://www.nature.com/articles/s41597-022-01745-0)** (Baltz et al. 2022). Nearly all available US precinct results for 2016, 2018, and 2020, for every office from president down to ballot initiatives. The collection covers many more offices than SAGE does.

**[Precinct-Level Election Data](https://dataverse.harvard.edu/dataset.xhtml?persistentId=doi:10.7910/DVN/YN4TLR)** (Ansolabehere, Palmer and Lee). US precinct returns by state for 2002 to 2012, before SAGE's US precinct data begin.

**[Adrian Frith](https://adrian.frith.dev/), South African election and census maps.** An interactive map of South African general election results, 2004 to 2019, down to the voting district, along with census and boundary maps.

**[elecRetrns](https://github.com/emagar/elecRetrns)** (Eric Magar). Mexican federal and state election returns, kept up to date for many years. The collection includes state races; SAGE has only federal ones.

**[Electoral precinct-level database for Mexican municipal elections](https://www.nature.com/articles/s41597-025-04918-9)** (Calderón-Hernández, Larreguy, Marshall and Pérez-Castellanos 2025). Precinct-level returns for Mexican *municipal* elections, 1994 to 2019, with identifiers for the incumbent coalition, registration, and turnout. SAGE has federal elections only; for local Mexican contests, use this database.

---

## Stay in the loop

Sign up for release notifications [here](https://docs.google.com/forms/d/e/1FAIpQLSdI-6RFTr5pq1o8HCEysohnG-58RbaP2jGUkmBFONZ-8zlkYg/viewform).

---

## Install

### R

```r
install.packages("sage")

# development version:
# remotes::install_github("noahdasanaike/sage", subdir = "sage_R")
```

The R package depends on `arrow`, `dplyr`, `tibble`, `rlang`, and (for `sage_polygons()`) `sf` + `sfarrow`.

### Python

```bash
pip install git+https://github.com/noahdasanaike/sage.git#subdirectory=sage_python
# or, when published to PyPI:
# pip install sage-elections
```

The Python package depends on `pyarrow`, `duckdb`, and `pandas`. Install the `[geo]` extra (`geopandas`, `shapely`) if you need `sage_polygons()`.

---

## Usage

```r
library(sage)

# What's available?
sage_countries()                     # 134 country names
sage_years("Germany")                # c(1998, 2002, 2005, 2009, 2013, 2017, 2021)
sage_columns()                       # the schema

# Load vote rows (no polygons; reads only the files it needs)
de_2021 <- sage_load("Germany", years = 2021,
                     columns = c("party", "votes", "NAME3"))

# Filter on Party Facts match confidence
spain_high <- sage_load("Spain",
                        min_match_confidence = "high",
                        columns = c("party", "partyfacts_id", "votes"))

# Polygons (only when you need boundaries; one geoparquet per country)
g <- sage_polygons("Germany")
g_2020 <- sage_polygons("United States of America", years = 2020)
```

```python
import sage

sage.sage_countries()
sage.sage_years("Germany")
de_2021 = sage.sage_load("Germany", years=[2021],
                          columns=["party", "votes", "NAME3"])

# Polygons (requires geopandas)
g = sage.sage_polygons("Germany")
us_2020 = sage.sage_polygons("United States of America", years=[2020])
```

For 13 countries whose sources publish candidate names by polling station, the `candidate` column holds the candidate's name. These include India, Pakistan, Afghanistan, Hungary, Italy, Germany's first vote (from 2005), and several smaller countries. In mixed systems the column is mostly empty (Germany about 5%, Italy about 11%, Hungary about 44%), because most rows are party-list votes with no constituency candidate. Two countries have candidate votes in separate files, so that the main parquet stays at one row per polling station and party: Germany (first-vote candidate name and vote share per constituency and party) and the Netherlands (2021 Tweede Kamer preference votes per polling station). I plan to add other open-list and preferential systems (the Australian House, Irish and Maltese STV, Brazil, Finland, Japan's single-member districts) in later releases.

```r
de_cands <- sage_preference_votes("Germany")      # 5,996 rows: (year, wahlkreis_nr, party, candidate, votes, share)
nl_pref  <- sage_preference_votes("Netherlands")  # 15M rows: per-stembureau preference votes, 2021 Tweede Kamer
```

```python
de_cands = sage.sage_preference_votes("Germany")
nl_pref  = sage.sage_preference_votes("Netherlands")
```

For SQL users, the parquet release can be queried directly via DuckDB without installing this package:

```python
import duckdb
con = duckdb.connect()
con.sql("INSTALL httpfs; LOAD httpfs;")
con.sql("""
  SELECT party, sum(votes) AS total
  FROM read_parquet(
    'https://storage.googleapis.com/sage-archive/parquet/country=Germany/**/*.parquet',
    hive_partitioning = TRUE)
  WHERE year = 2021
  GROUP BY party
  ORDER BY total DESC
""").df()
```

---

## What's in the dataset

The release is in the public bucket `gs://sage-archive/`, also at `https://storage.googleapis.com/sage-archive/...`:

| Subtree | Contents | Size | Use |
|---|---|---:|---|
| `parquet/` | hive-partitioned by `country` × `year`, with `_index.csv` | 7 GiB | most users; the R/Python `sage_load()` default |
| `zip/` | one bundle per country with its Parquet partitions and polygons | 28 GiB | per-country point-and-click download from the website |
| `polygons/` | one geoparquet per country (Japan and USA split by year because of Arrow's 2 GB single-array limit) | 21 GiB | choropleth users; the R/Python `sage_polygons()` default |
| `rds/` | full Output_c with inline `sf` polygon geometry | 166 GiB | R users who want native sf objects |

Each row has `country`, `iso3`, hierarchical admin names (`NAME1` … `NAME$k$`), `year`, `election_type`, `special_type` / `special_type_b`, `party`, `party_b`, `party_c`/`party_d`/`candidate` where applicable, `votes`, `total_votes`, `reg`/`turnout_reg`, `evp`/`turnout_evp`, `latitude`/`longitude`, `geometry_type`/`geometry_type_b`/`geometry_level`, and the cross-source identifiers `partyfacts_id` / `partyfacts_name` / `match_confidence` (Party Facts hub) plus `geocode_duplicates` (the number of distinct units that share the row's coordinate; 1 means the point is unique, more than 1 means several units share one point).

See the codebook at `gs://sage-archive/codebook.pdf` for the full per-column definitions and per-country notes.

---

## Change Log

#### v2.0 (December 1st, 2026)
- Added every other election held in SAGE's countries and years that could be placed at the polling station or a similar unit: 6,723 elections in 95 countries and about 251 million rows. These include regional, local and upper-house elections, referendums, by-elections and primaries. They are part of the main data, and `sage_load()` returns them by default.
- Added a `polygon_id` column, the key to each country's polygon file. Join polygons on `polygon_id` instead of the name columns, because two elections can share names that refer to different areas.
- Replaced every United States row with results collected from each state's own records and reconciled to the certified totals, for nine presidential elections from 1992 to 2024. The 1992, 1996, 2000 and 2004 elections are new, and 2008 and 2012, which had been withheld, are now public.
- Set to Missing the locations of 2,803 polling tables in Peru's 2026 elections that lay more than 50 km outside their district.
- Shortened the codebook's vote tables to the ten largest parties or candidates in each election, with the remainder in one row.
- Made corrections to many other countries.

The full list of changes in this and every earlier version, country by country, is in [CHANGELOG.md](CHANGELOG.md).

## Coverage map

![current_coverage](fig1_alt.jpg)

## SAGE Country Coverage

<details>
<summary>National elections: years, polygons, election types and units for each country</summary>

| Country      | Years |  Polygon Years | Election Types | Smallest Physical Unit (Data) | Units per Year (approximate average) | Progress | Additional Source | Geographic Coverage (non-missing years) |
| :---        |    :----:   |          :---: |  :---: |:---: | :---:| :---: | :---: | ---:|
| Afghanistan | 2018, 2019 | All | Legislative, Presidential | Polling Station | 20,000 |  ✅ | Colin Cookman | .999 |
| Albania | 2017, 2021, 2025 | >= 2021 | Legislative | Polling Station | 5,200 | ✅ |  | .983 |
| Argentina | 2011 to 2025 | >= 2023 | Legislative, Mercosur Parliament, Presidential, Primary | Polling Station | 100,000 | ✅ | | .98 |
| Armenia | 2012 to 2026 | All | Legislative, Presidential, Referendum | Polling Station | 2,000 | ✅ | | .999 |
| Australia   | 2004 to 2025 | All | Legislative, Referendum | Polling Station | 8,000 | ✅ | | 1 |
| Austria | 1999 to 2024 | >= 2002 | European Parliament, Legislative, Popular initiative, Presidential, Referendum | Municipality (gemeinde) |2,000 |  ✅ | | 1 |
| Bangladesh | 2018, 2024, 2026 | All | Legislative | Polling Station | 42,000 | ✅ |  | .921 |
| Barbados | 2022, 2026 | All | Legislative | Polling Division (2022), Constituency (2026) | 313 (2022), 30 (2026) | ✅ |  | 1 |
| Belgium | 2014, 2019, 2024 | All | European Parliament, Legislative | Municipality (gemeente) | 590 | ✅ | | 1 |
| Belize | 1984 to 2025 | All | Legislative, Referendum | Constituency | 30 | ✅ |  | 1 |
| Benin | 2023, 2026 | All | Legislative | Constituency | 24 | ✅ |  | 1 |
| Bhutan | 2018 | All | Legislative | Polling Station | 865| ✅ | | .999 |
| Bolivia | 2019, 2020, 2025 | All | Legislative, Presidential | Polling Station | 68,000 (geocode level: 6,600) | ✅ | | 1 |
| Bosnia and Herzegovina | 2018, 2022 | All | Legislative, Presidential | Polling Station | 5,500 | ✅ | | 0 |
| Botswana | 2014, 2019 | All | Legislative | Parliamentary Constituency | 57 | ✅ | | 1 |
| Brazil | 1998 to 2026 | All | Legislative, Presidential | Polling Station | 93,000 |✅ | | .989 |
| Bulgaria | 2013 to 2026 | All | European Parliament, Legislative, Presidential, Referendum | Polling Station | 12,000 | ✅ | | .999 |
| Cabo Verde | 2021 | All | Presidential | Polling Station | 1,000| ✅ | | .966 |
| Cambodia | 2013 | All | Legislative | Commune | 1,600 | ✅ | | 1 |
| Canada   | 1997 to 2025 | 2000 to 2015, 2019, 2021, 2025 | Legislative | Polling Station | 70,000 | ✅ | | .990 |
| Chile | 2013 to 2025 | 2013, 2017, 2020, 2021, 2025 | Constituent Assembly, Legislative, Presidential, Primary, Referendum | Polling Station | 43,000 | ✅ |  | .993 |
| Colombia | 2018, 2022, 2026 | All | Legislative, Presidential, Primary | Polling Station | 102,000 (ballot boxes; 11,000 unique places) | ✅ || .993 |
| Costa Rica | 2018, 2022 | All | Legislative, Presidential | Polling Station | 2,101 | ✅ | | .999 |
| Croatia | 2011 to 2025 | All | European Parliament, Legislative, Presidential, Referendum | Polling Station | 6,100 |  ✅ | | 1 |
| Cyprus | 2001 to 2026 | All | European Parliament, Legislative, Presidential | Polling Station | 1,000 (geocode leve: 400) | ✅ | | 1 |
| Czechia | 2002 to 2025 | All | European Parliament, Legislative, Presidential, Referendum | Election Precinct (okrsek) | 14,800 | ✅ | | .989 |
| Democratic Republic of the Congo | 2023 | All | Presidential | Polling Station | 20,000 | ✅ | | 1 |
| Denmark | 1979 to 2026 | 1979 to 1984, 1987, 1988, 1990, 1994, 1998, 2001, 2005, 2007, 2011, 2015 to 2022, 2026 | European Parliament, Legislative, Referendum | Polling Station | 1,300 |  ✅ || 1 |
| Dominica | 2014, 2016, 2019, 2021, 2022 | != 2016 | Legislative | Polling Station  |230 |  ✅ | | .986 |
| Dominican Republic | 2000 to 2024 | !(2000, 2010, 2016) | Legislative, Presidential | Polling Station |12,000 | ✅ | | .995 |
| Ecuador | 2002 to 2025 | !(2007, 2018, 2024) | Andean Parliament, Constituent Assembly, Council of Citizen Participation, Legislative, Presidential, Referendum | Parish |1,220 | ✅ | | 1 |
| Egypt | 2014, 2015, 2018 | All | Legislative, Presidential | Polling Station | 14,000 | ✅ |  | .952 |
| El Salvador | 2014, 2018, 2019, 2021 | All | Central American Parliament, Legislative, Presidential | Polling Station | 1,600 | ✅ |  | 1 |
| Estonia | 2011, 2014, 2015, 2019, 2023 | !(2011, 2015) | European Parliament, Legislative | Polling Station | 500 | ✅ |  | .896 |
| Fiji | 2022 | All | Legislative | Polling Station | 991 | ✅ | | 1 |
| Finland | 2003 to 2024 | All | European Parliament, Legislative, Presidential | Voting Districts (2019), Municipality | 1,900 (2019); 310 (>= 2015) | ✅ | | .996 |
| France | 2002 to 2024 | !(2018, 2020) | European Parliament, Legislative, Presidential, Referendum | Polling Station | 70,000 (> 2017); 35,000 (<=2017) | ✅ | | .95 (>= 2022); .988 (<= 2017) |
| Gambia | 2021 | All | Presidential | Constituency | 53 | ✅ | | 1 |
| Georgia | 2012 to 2024 | 2012, 2016, 2020, 2022, 2023, 2024 | Legislative, Presidential | Polling Station | 2,000 | ✅ | | .996 (2016, 2024), .962 (2020) |
| Germany | 1998 to 2025 | All | European Parliament, Legislative | Polling Station | 80,000 (geocode level: 11,000) | ✅ | | .989 |
| Ghana | 2012, 2016, 2020, 2024 | All | Legislative, Presidential | Parliamentary Constituency | 275 | ✅ |  | .999 |
| Greece | 2012, 2014, 2015, 2019, 2023 | All | European Parliament, Legislative, Referendum | Polling Station | 20,000 | ✅ | | .973 |
| Greenland | 2005 to 2026 | All | Danish Parliament, Legislative | Settlements | 72 | ✅ | | 1 |
| Grenada | 2022 | All | Legislative | Constituency | 15 | ✅ | | 1 |
| Guatemala | 2023 | All | Central American Parliament, Legislative, Presidential | Polling Station | 24,000 (geocode level: 3,500) |  ✅ | | .928 |
| Guyana | 2015, 2025 | All | Legislative | Polling Station | 2,000 |  ✅ | | .999 |
| Honduras | 2021 | All | Legislative, Presidential | Polling Station | 18,300 (geocode level: 5,700)| ✅ | | 1 |
| Hong Kong | 2016, 2018, 2021 | All | Legislative | Polling Station | (2021: 650, 2016: 100) | ✅ | | 1 |
| Hungary | 2002 to 2026 | >= 2003 | European Parliament, Legislative, Referendum | Polling Station | 10,000 | ✅ | | .999 |
| Iceland | 1952 to 2024 | 1959 to 1967, 1971 to 1979, 1983, 1987, 1991, 1995, 1999 to 2024 | Legislative, Presidential, Referendum | Parliamentary Constituency | (8 < 2003, 6  >= 2003) | ✅ | | 1 |
| India | 2019, 2024 | All | Legislative | Polling Station  | 1,020,000 | ✅ | | .944 |
| Indonesia | 2019 | All | Legislative, Presidential | Polling Station | 800,000 (geocode level: 80,000) | ✅ | | .997 |
| Iran | 2017 | All | Presidential | County | 430 | ✅ |  | 1 |
| Iraq | 2021 | All | Legislative | Constituency | 92 | ✅ | | .902 |
| Ireland | 2002 to 2025 | >= 2016 | Legislative, Presidential, Referendum | Parliamentary Constituency | 40 | ✅ | | 1 |
| Isle of Man | 2016, 2021, 2026 | All | Legislative | Constituency | 12 | ✅ |  | 1 |
| Israel | 2006 to 2022 | 2020, 2021 | Legislative | Polling Station | 11,000 | ✅ | | 1 |
| Italy | 1948 to 2022 | >= 1992 | European Parliament, Legislative, Referendum | Municipality (commune) | 8,000 | ✅ | | .96 |
| Ivory Coast | 2025 | All | Legislative, Presidential | Constituency | 200 | ✅ | | 1 |
| Jamaica | 2007 to 2025 | 2007, 2011, 2016, 2020, 2025 | Legislative | Polling Station | 6,800 | ✅ |  | .938 |
| Japan | 2009 to 2026 | All | Legislative | Municipality (市区町村) | 2,000 | ✅ | | 1 |
| Kenya | 2022 | All | Presidential | Polling Station | 46,000 |✅ | | .996 |
| Kosovo | 2017, 2019, 2021, 2025, 2026 | All | Legislative | Polling Station | 2,500 | ✅ | | 1 |
| Kyrgyzstan | 2015 to 2025 | All | Legislative, Presidential, Referendum | Polling Station | 2,500 | ✅ |  | .961 |
| Latvia | 2014 to 2026 | All | European Parliament, Legislative | Polling Station | 1,060 | ✅ |  | .998 |
| Lebanon | 2018, 2022 | All | Legislative | Polling Station | 6,800| ✅ | | .998|
| Lesotho | 2017, 2022 | All | Legislative | Parliamentary Constituency | 80 (geocode level: 10) | ✅ | | 1 |
| Liberia | 2011 to 2023 | All | Legislative, Presidential | Polling Station | 5,200 | ✅ | | 1 |
| Liechtenstein | 2001 to 2025 | All | Legislative, Referendum | Municipality | 11 | ✅ | | 1 |
| Lithuania | 2016 to 2024 | !(2017, 2018, 2023) | European Parliament, Legislative, Presidential, Referendum | Precinct (apylinkės) | 2,000 | ✅ | | 1 |
| Luxembourg | 2004 to 2023 | All | European Parliament, Legislative, Referendum | Municipality (commune) | 108 | ✅ |  | 1 |
| Madagascar | 2018, 2023, 2024 | All | Legislative, Presidential | Polling Station | 25,000 | ✅ | | .997 |
| Malawi | 2019, 2020, 2025 | All | Legislative, Presidential | Polling Station | 13,000 | ✅ |  | .980 |
| Malaysia | 2008, 2013, 2018, 2022 | All | Legislative | Polling District | 6,300 | ✅ | ElectionData.MY; Tindak Malaysia | .97 |
| Maldives | 2024 | All | Legislative | Ballot Box | 8,800 | ✅ | | .986 |
| Malta | 2003 to 2026 | None | Legislative | Electoral Division | 13 | ✅ |  | 0 |
| Mauritania | 2024 | All | Presidential | Polling Station | 4,500 (geocode level: 250) | ✅ | | 1 |
| Mexico   | 1991 to 2024 | 2006, 2009, 2015 to 2022, 2024 | Legislative, Presidential, Referendum | Polling Station | 150,000| ✅ |  | .999 |
| Moldova | 2014 to 2025 | != 2017 | Legislative, Presidential, Referendum | Polling Station | 2,150 | ✅ |  | .739 |
| Mongolia | 2020, 2021 | All | Legislative, Presidential | Polling Station | 2,100 | ✅ |  | .986 |
| Montenegro | 2020, 2023 | All | Legislative, Presidential | Polling Station | 824-1,000 | ✅ | | 1 |
| Morocco | 2016, 2021, 2026 | All | Legislative | Constituency | 92 | ✅ | Hespress | .957 |
| Mozambique | 1994, 1999, 2004, 2009 | All | Legislative, Presidential | Polling Station | 4,800 | ✅ | | .994 |
| Myanmar | 2010, 2012, 2015 | All | Legislative | Parliamentary Constituency | 320 | ✅ | | .980 |
| Namibia | 2014, 2019, 2024 | All | Legislative, Presidential | Parliamentary Constituency | 121 | ✅ |  | 1 |
| Nepal | 2017, 2022, 2026 | All | Legislative | Parliamentary Constituency | 165| ✅ | | 1 |
| Netherlands | 2010 to 2025 | All | European Parliament, Legislative, Referendum | Polling Station | 8,500 (2017), 10,000 (others) | ✅ | | .999 |
| New Zealand | 1996 to 2023 | All | Legislative, Referendum | Polling Station | 5,500 | ✅ |  | .834 |
| Nicaragua | 2001 | All | Presidential | Polling Station | 9,500 | ✅ | | 1 |
| Nigeria | 2019 | All | Legislative | Parliamentary Constituency | 350 | ✅ | | 1 |
| North Macedonia | 2016, 2018, 2020, 2024 | != 2018 | Legislative, Presidential, Referendum | Polling Station | 3,500 | ✅ | | .999 |
| Norway | 2001 to 2025 | All | Legislative, Sami Parliament | Municipality (<= 2013), Electoral District (>= 2017) | 650 (<= 2013), 1,250 (>= 2017) | ✅ | | .993 |
| Pakistan | 2018 | All | Legislative | Polling Station | 72,000 (geocode level: 250) | ✅ | Colin Cookman | .673 |
| Palestine | 2006 | All | Legislative | Polling Station | 1,000 | ✅ | | .956 |
| Panama | 2004 to 2024 | != 2006 | Legislative, Presidential, Referendum | Electoral Circuit | 40 | ✅ |  | .949 |
| Papua New Guinea | 1987 to 2017 | All | Legislative | Electorate | 100 |✅ | Wood (2019) | 1 |
| Paraguay | 2003, 2008, 2013, 2018 | All | Legislative, Mercosur Parliament, Presidential | Polling Station | 17,000 | ✅ | | .999 |
| Peru | 2006 to 2026 | 2021, 2026 | Andean Parliament, Legislative, Presidential, Referendum | Polling Station | 150,000 (<= 2016), 83,000 (2021) | ✅ | | 1 |
| Philippines | 2022, 2025 | All | Legislative, Presidential, Vice Presidential | Polling Station | 104,000 (geocode level: 50,000) | ✅ | | 1 |
| Poland | 1990 to 2025 | !(1996, 2003) | European Parliament, Legislative, Presidential, Referendum | Polling Station | 27,000 | ✅ | | .999 |
| Portugal | 1976 to 2026 | All | European Parliament, Legislative, Presidential, Referendum | Parish | 4,000 | ✅ | | .997 (>= 2009), .950 (< 2009) |
| Romania | 2014 to 2025 | != 2016 | European Parliament, Legislative, Presidential, Referendum | Polling Station | 18,500 | ✅ | | 1 |
| Russia | 2000 to 2024 | 2012, 2016, 2018, 2021, 2024 | Legislative, Presidential, Referendum | Polling Station | 95,000 |✅ |  | 1 (2012), .893 (2016, 2018) |
| Saint Lucia | 2021, 2025 | All | Legislative | Polling District | 110 | ✅ |  | 1 |
| Samoa | 2025 | All | Legislative | Constituency | 50 | ✅ | | 1 |
| Senegal | 2024 | All | Legislative | Polling Station | 10,000 (incomplete data) | ⚠️ |  | .996 |
| Serbia | 2000 to 2022 | 2017 | Legislative, Presidential, Referendum | Polling Station | 8,000 | ✅ | | .987 |
| Seychelles | 2020, 2025 | All | Legislative, Presidential | District | 26 | ✅ |  | .962 |
| Singapore | 2020, 2025 | All | Legislative | Constituency | 31 | ✅ | | 1 |
| Slovakia | 2002 to 2024 | All | European Parliament, Legislative, Presidential, Referendum | Polling Station | 6,000 (geocode level: 1,500) | ✅ | | 1 |
| Slovenia | 2012 to 2026 | All | European Parliament, Legislative, Presidential, Referendum | Polling Station | 3,700 | ✅ | | .995 |
| Solomon Islands | 2006 to 2019 | All | Legislative | Parliamentary Constituency | 50 |✅ | Wood (2019) | 1 |
| South Africa | 2004, 2009, 2014, 2019, 2024 | All | Legislative | Voting Districts | 20,000 | ✅ | | 1 |
| South Korea | 2002 to 2025 | 2007, 2008, 2012, 2013, 2016, 2017, 2020, 2022, 2024, 2025 | Legislative, Presidential | Polling Station | 13,000 to 34,000 | ✅ | | .99 |
| Spain | 1982 to 2023 | >= 2004 | European Parliament, Legislative, Referendum | Polling Station | 36,000 | ✅ | | .998 |
| Sri Lanka | 2020, 2024 | All | Legislative, Presidential | Polling Division | 160 | ✅ |  | .844 |
| Suriname | 2025 | All | Legislative | Polling Station | 430 | ✅ | | 1 |
| Sweden | 2002 to 2026 | 2006, 2010 to 2026 | European Parliament, Legislative, Referendum | Electoral District | 6,200 | ✅ |  | .998 |
| Switzerland | 1971 to 2023 | All | Legislative, Referendum | Municipality | 2,400 | ✅ | | 1 |
| Taiwan | 1995 to 2024 | >= 2020 | Legislative, National Assembly, Presidential, Referendum | Polling Station | 15,000 | ✅ | | .989 |
| Thailand | 2023, 2026 | All | Legislative | Parliamentary Constituency | 400 | ✅ | | 1 |
| Timor-Leste | 2018 | All | Legislative | Administrative Post | 67 | ✅ | | .97 |
| Trinidad and Tobago | 2015, 2020, 2025 | != 2025 | Legislative | Parliamentary Constituency | 40 | ✅ | | 1 |
| Tunisia | 2014 | All | Presidential | Polling Station | 19,000 | ✅ | | .999 |
| Turkey | 2011 to 2023 | All | Legislative, Presidential, Referendum | Polling Station | 190,000 (geocode level: 50,000) | ✅ | | 1 |
| Uganda | 2006 to 2021 | All | Presidential | Polling Station | 26,000 (geocode level: 7,200)  | ✅ | Uganda Elections Data Portal | 1 |
| Ukraine | 2019 | All | Legislative, Presidential | Polling Station | 30,000 |  ✅ | | .996 |
| United Kingdom | 2001 to 2024 | All | European Parliament, Legislative, Referendum | Parliamentary Constituency | 650 | ✅ | | 1 |
| United States of America  | 1992 to 2024 | All | Legislative, Presidential, Referendum | Precinct | 170,000 | ✅ | VEST, Joshua Metcalf, Jonathan Rodden | .999 |
| Uruguay | 2014, 2019, 2022, 2024 | != 2022 | Legislative, Presidential, Primary, Referendum | Polling Station | 7,200 | ✅ | | .991 |
| Vanuatu | 2002 to 2020, 2025 | All | Legislative | Parliamentary Constituency | 17 | ✅ |  | 1 |
| Venezuela | 2013 | All | Presidential | Polling Station | 40,000 | ✅ | | .991 |
| Zambia | 2021 | All | Legislative, Presidential | Parliamentary Constituency | 155 | ✅ |  | .910 |
| Zimbabwe | 2018 | All | Presidential | Ward | 1,900 | ✅ | | .999 |

</details>

## LSAGE Country Coverage

<details>
<summary>Regional and local elections: years, polygons, election types and units for each country</summary>

| Country      | Years |  Polygon Years | Election Types | Smallest Physical Unit (Data) | Units per Year (approximate average) | Projected to Formal Boundary | Progress | Additional Source | Geographic Coverage (non-missing years) |
| :---        |    :----:   |          :---: |  :---: |:---: | :---:| :---: | :---: | :---: | ---:|
| Albania | 2023, 2024, 2025 | None | Local (mayor, municipal council) | Polling Station | 1,900 |  | ✅ | |  |
| Argentina | 2011 to 2023 | >= 2023 | Local (commune board, mayor, municipal council), Regional (governor, parliament, parliament (upper house)) | Polling Station | 49,000 |  | ✅ | | .399 |
| Armenia | 2012 to 2026 | !(2012, 2020, 2024) | Local (mayor, municipal council) | Polling Station | 600 |  | ✅ | | .490 |
| Belgium | 2014, 2018, 2019, 2024 | All | Local (district council, municipal council, ocmw council), Regional (parliament) | Municipality (gemeente) | 590 |  | ✅ | | 1 |
| Belize | 2021, 2023, 2024, 2025 | !(2023, 2025) | Local (mayor, municipal council, village council) | Constituency | 44 |  | ✅ | | 1 |
| Bolivia | 2021 | All | Local (mayor, municipal council), Regional (corregidor, departmental assembly, governor, provincial development executive, regional assembly, regional executive, sub-governor) | Polling Station | 83,000 |  | ✅ | | .977 |
| Bosnia and Herzegovina | 2018, 2019, 2020, 2021, 2022 | 2021 | Local (mayor, municipal council), Regional (governor, parliament) | Polling Station | 6,600 |  | ✅ | | .644 |
| Botswana | 2014, 2019 | None | Local (municipal council) | Parliamentary Constituency | 490 |  | ✅ | |  |
| Brazil | 1998 to 2026 | !(2013, 2015) | Local (mayor, municipal council), Regional (governor, parliament) | Polling Station | 37,000 |  | ✅ | | .980 |
| Bulgaria | 2013 to 2026 | All | Local (district mayor, mayor, municipal council, village mayor) | Polling Station | 2,800 |  | ✅ | | .956 |
| Canada (Quebec) | 2017, 2021 | All | Local (mayoral) | Polling Station |4,000 | ✅ |  ✅ | | 1.0 |
| Chile | 2012 to 2024 | All | Local (mayoral, municipal council) | Polling Station | 42,600| ✅ |  ✅ | | .988 |
| Colombia | 2019, 2023 | All | Local (local administrative board, mayor, municipal council), Regional (departmental assembly, governor) | Polling Station | 12,000 |  | ✅ | | .986 |
| Costa Rica | 2020 | All | Local (district council, intendant, mayor, municipal council) | Polling Station | 2,100 |  | ✅ | | .895 |
| Croatia | 2013, 2017, 2021, 2025 | All | Local (county assembly, deputy mayor, governor, mayor, municipal council, vice governor) | Polling Station | 28,000| ✅ |  ✅ | | .999 |
| Cyprus | 2011, 2016, 2019, 2020, 2024 | !(2019, 2020) | Local (community council, community leader, deputy mayor, district self-government president, mayor, municipal council) | Polling Station | 520 |  | ✅ | | .656 |
| Czechia | 2002 to 2025 | All | Local (city district council, municipal council), Regional (regional council) | Election Precinct (okrsek) | 3,800 |  | ✅ | | 1 |
| Denmark | 1989 to 2025 | >= 2017 | Local (municipal council), Regional (county council, regional council) | Polling Station | 17,150| ✅ |  ✅ | | .987 |
| Dominica | 2014, 2015, 2016 | None | Local (village council) | Polling Station | 4 |  | ✅ | |  |
| Dominican Republic | 2016 | None | Local (municipal corporation) | Polling Station | 16,000 |  | ✅ | |  |
| Ecuador | 2002 to 2023 | All | Local (mayor, municipal council, parish council), Regional (governor, provincial council) | Parish | 1,200 |  | ✅ | | .614 |
| El Salvador | 2018, 2021 | None | Local (municipal council) | Polling Station | 1,600 |  | ✅ | |  |
| Estonia | 2013, 2017, 2021 | All | Local (municipal council) | Polling Station | 630 |  | ✅ | | .769 |
| Finland | 2004 to 2022 | All | Local (municipal council), Regional (regional council, wellbeing services county council) | Voting Districts (2019), Municipality | 1,500 |  | ✅ | | 1 |
| France | 2004 to 2021 | All | Local (departmental council, metropolitan council, municipal council), Regional (regional council) | Polling Station | 70,000| ✅ |  ✅ | | .965 |
| Georgia | 2014 to 2024 | 2016, 2020, 2021, 2022, 2023, 2024 | Local (mayor, municipal council) | Polling Station | 1,200 |  | ✅ | | .965 |
| Greece | 2019, 2023 | >= 2023 | Local (governor, mayor) | Polling Station | 23,000 |  | ✅ | | .893 |
| Greenland | 2005 to 2025 | All | Local (municipal council) | Settlements | 75 |  | ✅ | | .996 |
| Guatemala | 2023 | None | Local (municipal corporation) | Polling Station | 24,000 |  | ✅ | |  |
| Guyana | 2015, 2025 | None | Regional (regional council) | Polling Station | 2,500 |  | ✅ | |  |
| Honduras | 2021 | None | Local (municipal corporation) | Polling Station | 18,000 |  | ✅ | |  |
| Hong Kong | 2017, 2018, 2019 | All | Local (district council) | Polling Station | 200 |  | ✅ | | 1 |
| Hungary | 2002 to 2026 | All | Local (budapest assembly, county assembly, mayor, minority self-government, municipal council) | Polling Station | 8,900 |  | ✅ | | .923 |
| Iceland | 2002 to 2022 | None | Local (municipal council) | Parliamentary Constituency | 55 |  | ✅ | |  |
| India | 2019, 2020, 2021, 2022 | !(2020, 2021, 2022) | Regional (parliament) | Polling Station | 61,000 |  | ✅ | | .573 |
| Italy | 1964 to 2022 | >= 1991 | Local (mayor, municipal council, provincial council, provincial president), Regional (governor, regional council) | Municipality (commune) | 4,500 |  | ✅ | | .997 |
| Jamaica | 2007 to 2024 | 2013 | Local (mayor, parish council) | Polling Station | 1,100 |  | ✅ | | .875 |
| Kosovo | 2017 to 2025 | None | Local (mayor, municipal council) | Polling Station | 1,500 |  | ✅ | |  |
| Kyrgyzstan | 2016 to 2024 | All | Local (municipal council, village council) | Polling Station | 810 |  | ✅ | | .918 |
| Latvia | 2017, 2020, 2021, 2025 | All | Local (municipal council) | Polling Station | 730 |  | ✅ | | .962 |
| Liechtenstein | 2003 to 2023 | All | Local (mayor, municipal council) | Municipality | 11 |  | ✅ | | 1 |
| Lithuania | 2017, 2019, 2021, 2023 | !(2017, 2023) | Local (mayor, municipal council) | Precinct (apylinkės) | 1,000 |  | ✅ | | .996 |
| Luxembourg | 2005, 2011, 2017, 2023 | All | Local (municipal council) | Municipality (commune) | 100 |  | ✅ | | 1 |
| Madagascar | 2019, 2024 | None | Local (mayor, municipal council) | Polling Station | 1,700 |  | ✅ | |  |
| Malawi | 2019, 2025 | All | Local (municipal council) | Polling Station | 13,000 |  | ✅ | | .980 |
| Malaysia | 2008 to 2022 | != 2020 | Regional (parliament) | Polling District | 14,000 |  | ✅ | | .899 |
| Malta | 2003 to 2024 | None | Local (municipal council) | Electoral Division | 33 |  | ✅ | |  |
| Mexico | 2019 | None | Local (mayor), Regional (governor) | Polling Station | 2,700 |  | ✅ | |  |
| Moldova | 2015 to 2025 | None | Local (district council, mayor, municipal council) | Polling Station | 850 |  | ✅ | |  |
| Mongolia | 2020 | None | Local (district council, provincial council) | Polling Station | 2,400 |  | ✅ | |  |
| Montenegro | 2021, 2022 | None | Local (municipal council) | Polling Station | 180 |  | ✅ | |  |
| Namibia | 2015, 2020 | None | Local (municipal council, regional council) | Parliamentary Constituency | 120 |  | ✅ | |  |
| Nepal | 2017, 2022 | All | Local (deputy mayor, mayor, ward chair, ward member), Regional (parliament) | Parliamentary Constituency | 790 |  | ✅ | | .999 |
| Netherlands | 2012 to 2023 | All | Local (municipal council), Regional (provincial council, water board) | Polling Station | 5,100 |  | ✅ | | .980 |
| Nigeria | 2019 | None | Regional (parliament) | Parliamentary Constituency | 390 |  | ✅ | |  |
| North Macedonia | 2021, 2022 | All | Local (mayor, municipal council) | Polling Station | 1,800 |  | ✅ | | .949 |
| Norway | 2011, 2015, 2017, 2019, 2023 | All | Local (county council, municipal council) | Electoral District | [4, 1,550] | ✅ |  ✅ | | .999 |
| Pakistan | 2018 | None | Regional (parliament) | Polling Station | 77,000 |  | ✅ | |  |
| Panama | 2004, 2009, 2014, 2019, 2024 | None | Local (corregimiento representative, mayor) | Electoral Circuit | 700 |  | ✅ | |  |
| Paraguay | 2003 to 2018 | None | Local (mayor, municipal council), Regional (departmental council, governor) | Polling Station | 13,000 |  | ✅ | |  |
| Peru | 2006 to 2025 | None | Local (district council, provincial council), Regional (governor, regional council) | Polling Station | 29,000 |  | ✅ | |  |
| Philippines | 2025 | All | Local (deputy mayor, governor, mayor, municipal council, provincial council, vice governor) | Polling Station | 92,000 |  | ✅ | | .861 |
| Poland | 1998 to 2024 | >= 2006 | Local (county council, mayor, municipal council, regional council) | Village | [15,000, 30,000]| ✅ |  ✅ | | .999 |
| Portugal | 1976 to 2025 | All | Local (municipal assembly, municipal chamber, parish assembly), Regional (parliament) | Parish | 3,000| ✅ |  ✅ | | 1 |
| Romania | 2016, 2020, 2021, 2024, 2025 | >= 2020 | Local (county council, governor, mayor, municipal council) | Polling Station | 12,000 |  | ✅ | | .997 |
| Russia | 2013, 2019, 2020, 2022, 2023 | !(2013, 2023) | Local (municipal council), Regional (governor) | Polling Station | 10,000 |  | ✅ | | .868 |
| Slovakia | 2006 to 2024 | All | Local (mayor, municipal council), Regional (governor, regional council) | Polling Station | 1,500 |  | ✅ | | 1 |
| South Africa | 2004 to 2024 | All | Local (district council, municipal council), Regional (parliament) | Voting Districts | 21,000 |  | ✅ | | .999 |
| South Korea | 2002 to 2025 | 2012, 2014, 2016 to 2018, 2020 to 2025 | Local (education council, education superintendent, governor, mayor, municipal council, provincial council) | Neighborhood (dong) | 3,300 | ✅ |  ✅ | | .997 |
| Spain | 1983 to 2023 | >= 2003 | Local (island council, municipal council, provincial assembly), Regional (parliament) | Polling Station | 56,000| ✅ |  ✅ | | .988  |
| Sweden | 2002 to 2026 | >= 2006 | Local (municipal council), Regional (regional council) | Electoral District | 5,900| ✅ |  ✅ | | .998  |
| Taiwan | 2014 to 2022 | All | Local (mayoral, municipal council, village head) | Polling Station| [1,200, 18,000] | ✅ |  ✅ | | .994 |
| Trinidad and Tobago | 2021, 2022, 2023, 2024 | None | Local (municipal council), Regional (parliament) | Parliamentary Constituency | 580 |  | ✅ | |  |
| Turkey | 2014, 2019 | All | Local (mayor, municipal council, provincial council) | Polling Station | 190,000 |  | ✅ | | .927 |
| United Kingdom | 2006 to 2021 (!2020) | 2011, >= 2015 | Local (general) | Ward | 4,000 |  ✅ |  ✅ | | .995 (!2017), .829 (2017) |
| United States of America | 2015 to 2024 | All | Local (mayor, municipal council), Regional (governor, parliament, parliament (upper house), state boards and commissions, state executive, state judiciary) | Precinct | 35,000 |  | ✅ | | 1 |
| Uruguay | 2020 | None | Local (governor, mayor) | Polling Station | 7,300 |  | ✅ | |  |

</details>

## Acknowledgements

In addition to each of the sources listed, I thank Brian Engelsma for his African parliamentary constituency shapefiles, Adrian Frith for South African voting district shapefiles, and Walter Mebane and Rod Alence for 2022 Kenyan presidential election results.
