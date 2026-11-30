<p align="center"><img src="https://github.com/noahdasanaike/sage/assets/23142832/7a7357f5-d14a-4808-abd8-eb3c866a5da9" width="200" height="200" /></p>

# Small-Area Global Elections (SAGE) Dataset

[![Version](https://img.shields.io/badge/version-1.4-blue.svg)](https://github.com/noahdasanaike/sage)
[![License](https://img.shields.io/badge/license-MIT-green.svg)](https://opensource.org/licenses/MIT)

Granular, geocoded, and standardized electoral returns for **134 countries**, covering more than 600 country-elections from 1948 to 2026. Each row is a (country, electoral unit, year, election type, party-or-candidate) tuple.

The [project website](https://noahdasanaike.github.io/sage.html) has per-country downloads and an interactive map; the complete release is hosted at <https://storage.googleapis.com/sage-archive/> with anonymous read access. The R and Python packages load any set of countries, years, and columns. The [build log](https://noahdasanaike.github.io/posts/building-sage.html) records, country by country, when I assembled each part of the dataset. 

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
| `parquet/` | hive-partitioned by `country` × `year`, with `_index.csv` | 1.2 GiB | most users; the R/Python `sage_load()` default |
| `zip/` | one Parquet bundle per country (votes, coordinates, party IDs; no geometry) | 1.2 GiB | per-country point-and-click download from the website |
| `polygons/` | one geoparquet per country (Japan + USA year-sharded due to Arrow's 2 GB single-array limit) | 15 GiB | choropleth users; the R/Python `sage_polygons()` default |
| `rds/` | full Output_c with inline `sf` polygon geometry | 64 GiB | R users who want native sf objects |

Each row has `country`, `iso3`, hierarchical admin names (`NAME1` … `NAME$k$`), `year`, `election_type`, `special_type` / `special_type_b`, `party`, `party_b`, `party_c`/`party_d`/`candidate` where applicable, `votes`, `total_votes`, `reg`/`turnout_reg`, `evp`/`turnout_evp`, `latitude`/`longitude`, `geometry_type`/`geometry_type_b`/`geometry_level`, and the cross-source identifiers `partyfacts_id` / `partyfacts_name` / `match_confidence` (Party Facts hub) plus `geocode_duplicates` (the number of distinct units that share the row's coordinate; 1 means the point is unique, more than 1 means several units share one point).

See the codebook at `gs://sage-archive/codebook.pdf` for the full per-column definitions and per-country notes.

---

## Change Log

#### v2.0 (unreleased)
- Python package: `sage_load()` silently dropped every column the first file of the release (Afghanistan) lacks, so `month`, `reg`, `turnout_reg`, `special_type_b` and `party_c` never reached Python users for any country. It now reads the union of the requested country's own files, as the R package already did. `sage_columns(country)` lists one country's columns, and an unknown country or column now raises `KeyError` instead of returning an empty or partial frame.
- Germany: new optional add-on file `Germany_wahlbezirke.parquet` (GeoParquet, EPSG:4326) with the official polling-district (Wahlbezirk) polygons of the urn districts of 17 cities (Hamburg, Köln, München, Leipzig, Dortmund, Frankfurt am Main, Nürnberg, Bremen, Duisburg, Essen, Düsseldorf, Stuttgart, Aachen, Bochum, Karlsruhe, Rostock, Potsdam) for 2017, 2021 and 2025 (4,826, 5,406 and 5,475 districts), one row per district and election with the main data's NAME keys, source, vintage and a point inside the district; a left join on the keys adds district geometry without adding rows (see its README). Postal districts and Berlin are not covered.
- Germany: the main Germany data is unchanged: every polling district still sits on its municipality polygon (geometry_level 4).
- Russia 2016 and 2018: 4,915 polling stations in Belgorod, Ingushetia, Khanty-Mansi and Yaroslavl, regions that had no locations at all in these years, now have one from the election commission's coordinates for their own address of the time (about 3.7M votes), with Thiessen cells clipped to the region boundary.
- Russia 2016 and 2018: the address (NAME3_b) of 289 polling stations without a location, which showed another station's address, is now empty.
- Russia 2016 and 2018: the address (NAME3_b) of the polling stations whose point was moved or removed in the previous fix now gives that station's own address of the time, not the address of another station with the same number (about 41,200 stations).
- Russia 2016 and 2018: 9,935 polling stations that had no location now have one, from the election commission's coordinates for their own address of the time (about 5.0M votes), with their Thiessen cells.
- Russia 2012, 2016 and 2018: the imputed municipality (NAME2_imp) is recomputed from the corrected points (167,934 rows).
- Italy 2022 Chamber: the single-member candidate Antonella Pepe in Moncalieri (Piemonte 1 - U05) is now labelled Five Star Movement, the party she ran for; she had been labelled Centre-Left Coalition because a namesake ran for the centre-left in Benevento (103 rows, 33,789 votes). The Benevento candidate stays Centre-Left Coalition, and her list string no longer includes the Five Star Movement.
- Russia 2016 and 2018: about 17,600 polling-station points per year that belonged to a different station (station numbers were matched without the territorial commission, against a list numbered after later renumbering) now sit at the right station's CEC location; about 3,000 per year with no right location found are now Missing. Points more than 25 km from their own commission's area fell from about 5,700 to under 30 per year.
- Russia 2012: 1,606 polling stations geocoded to a same-named settlement elsewhere now carry the location of the same address in 2016/2018 or the CEC lists; 1,195 others are now Missing. Thiessen cells around all changed points were rebuilt; votes and rows are unchanged.
- **United States of America**: Arkansas 2012 no longer counts 19,500 votes twice. The build's unattributed state pool for the two unread counties was removed, and the state residual now carries the two counties by candidate.
- **United States of America**: Alabama 2000, Butler County: the ticket votes, published under the running mates' names, now count for their tickets (Bush 4,127, Gore 3,606, ...). The state residual rows that had put them back a second time were dropped (-7,732 votes).
- **United States of America**: Florida 2016, Polk County: over- and under-votes (2,029) are no longer counted as votes.
- **United States of America**: North Carolina 2000, Haywood CLYDE SOUTH: a corrupt Browne count of 1,587 is now 3, the value implied by the certified state total.
- **United States of America**: Documented negative adjustments are back as labelled residual units with no location: Minnesota 1992/1996 undervote inside the source's PresOther column (-28,547), the Missouri 2004 SoS addendum (-98), Florida 1992/2000 rounding (-59), and the county rows where a precinct file is above the certified county canvass (72 rows, -6,364).
- **United States of America**: In 22 state-years, the precinct sources count write-ins that the certified total leaves out. One negative "STATE RESIDUAL (WRITE-INS NOT IN CERTIFIED TOTAL)" row per state-year (-378,292 votes in all) now brings the state to its certified total, and the precinct write-in rows stay as published. State-years above certified fall from 61 to 21 (14,936 votes, all state-level source differences such as New York and Ohio 2000).
- **Spain**: Two minor lists now carry their Party Facts ids: Extremadura Unida 1993 (Party Facts 449; 6,463 rows, 11,154 votes) and Los Verdes Ecologistas 1989 (2455; 1,339 rows, 2,522 votes). Rows with a Party Facts id go from 3,995,427 to 4,003,229. The nine matches that fell away in fix pass 22 were all wrong and stay unmatched.
- **Italy**: Chamber 2018 and 2022: ballots marked only for the single-member candidate (no list mark) are now in the Proportional rows, as one "Candidate only (<coalition or list>)" row per comune, single-member district and candidate (2018: 85,358 rows, 1,259,167 votes; 2022: 70,539 rows, 1,027,135 votes). Each row holds the candidate's votes minus the direct votes of that candidate's lists in the comune, which is exact. They are not split among the lists, because the Ministry publishes that split only at district level. Proportional total_votes per comune now equals the single-member total (except in 91 comuni of two 2018 districts, where a two-list coalition had no candidate and its 680 list votes have no single-member counterpart), and 2018 Proportional equals the official national list total (32,841,705).
- **Canada**: 1997, four Quebec ridings whose Elections Canada poll records are corrupt are now flagged in a new column special_type_b. In Hochelaga--Maisonneuve and Hull--Aylmer, the rows of the first two candidates (PC and Marxist-Leninist; Reform and CHP) are marked "Unreliable count (EC 1997 poll data)": their poll sums exceed EC's riding count, while every other candidate's polls add up exactly.
- **Canada**: 1997, Louis-Hébert and Manicouagan: the corrupt blocks of polls (121 and 109 polls, checked poll by poll) were dropped. Each riding gets one row per party with no location, "RIDING RESIDUAL", flagged "Riding residual (corrupt EC poll block replaced)", holding EC's official riding count less the polls kept (30,566 and 21,783 votes). Every party's riding total now equals EC's official result.
- **Turkey**: No data change. The 2023 legislative total (54,442,588 valid votes) equals the valid total YSK certified in decision 2023/1255. It is 479,818 above Wikipedia's figure because Wikipedia leaves the 479,814 alliance-only ballots out of its valid total; SAGE keeps them as separate "(alliance-only votes)" rows, which YSK counts as valid.
- **Australia**: 2004-2025 now include declaration votes (absent, provisional, declaration pre-poll and postal; 2.0-3.2 million formal votes a year), one unit per division and vote type, without location. Their special_type is the vote type in first preferences and "Two Candidate Preferred" in the two-candidate-preferred count, where NAME3 names the vote type. First preferences and two-candidate-preferred votes now equal the AEC's national formal totals in every year.
- **Australia**: 2025: votes for candidates without a party name at 199 polling places (10,447 votes) are now included as "Independent", as in 2004-2022.
- **France**: 2024 legislative election: every consulate abroad now carries its own constituency (one of the 11 constituencies of French residents abroad) in both rounds. In round 1, 55 consulates had carried another constituency (e.g. London, Madrid, Tel Aviv); in round 2 none had one. Votes are unchanged.
- **Indonesia**: 2019 now includes votes cast abroad, marked special_type "Abroad" with no location: presidential 3,068 overseas polling stations (785,550 votes: Jokowi 564,293, Prabowo 221,257) and DPR 2,812 stations (697,157 votes). They come from a third-party copy of the election commission's provisional Situng count (May 2019), the same source as the rest of 2019. Stations with no figures yet in that copy are not included (87 presidential, 343 DPR).
- **Argentina**: All contests (2011-2025) are the national electoral directorate's provisional count (resultados provisionales), not the definitive count. Positive votes are 0.6-3.4% below the definitive totals per contest, because tables not transmitted on election night are missing or show zero votes.
- United States 2016: New York no longer counts the 27,695 Women's Equality Party votes twice. The 57 county rows that move that line from "other" to the Democratic ticket are restored, and New York 2016 now equals the certified total for every candidate.
- United States, Arizona 2016 and 2024: precinct shapes now come from the counties' own published precinct maps (Maricopa, Pima, Pinal, Yavapai, Cochise, Gila, Coconino, Mohave, Graham, Navajo, Greenlee) or Census 2020 voting districts, for 87.5% (2016) and 92.6% (2024) of placed precincts. geometry_type_b names the source. The rest keep their earlier VEST shape.
- United States, all years: precinct polygons are clipped to the coastline (Census cartographic boundary shoreline, Great Lakes included), so coastal precincts no longer reach out to sea. No unit was dropped. Where a precinct's point fell in the water it was moved inside the clipped shape.
- **Australia**: 2010-2019 first preferences now include the ordinary votes cast at divisional offices before polling day ("Divisional Office (PREPOLL)", 187,080 votes, no location), which the two-candidate-preferred rows already had; first preferences now equal the AEC's ordinary-vote totals in 2004-2022.
- **Australia**: 2022 and 2025 telephone votes (electronically assisted voting, 79,649 first-preference votes) no longer sit on the AEC's Canberra office with a map cell in every division; they have no location and special_type "Telephone Voting".
- **Canada**: 1997: 882 advance polls that had been merged into the ordinary poll with the same number are now separate units; every 1997 advance poll is labelled NAME4 "ADV-<number>". In 1997 and 2000, total_votes is now the poll's own total on rows that combine several independent candidates (it had been doubled or tripled).
- **Canada**: 2000 Longueuil now includes the Bloc Québécois winner (Caroline St-Hilaire, 20,868 votes) and the NDP candidate (655), whose party was missing in the source; 2000 equals Elections Canada's totals.
- **Canada**: 2004: 20 polls whose station name contains a comma (e.g. "Anson, Hindon and Minden") had each candidate's votes shifted to the next candidate; they are now correct, and 2004 equals Elections Canada's table 12.
- **Canada**: special-voting-rules votes (mail, abroad, Canadian Forces, incarcerated electors) are flagged special_type "Special Voting" in every year, and their 2019-2025 total_votes is filled. 2000 special-voting units and 2025 mobile polls no longer carry the polygon of an ordinary poll.
- **Canada**: 1997: in four Quebec ridings (Hochelaga--Maisonneuve, Hull--Aylmer, Louis-Hébert, Manicouagan) Elections Canada's own poll-level results do not add up to its riding totals (net 13,499 votes short); SAGE keeps the poll results as published.
- **Indonesia**: 2019 results are KPU's provisional Situng count (scanned tally forms), not the official recapitulation, as 2024 is Sirekap's. They are incomplete: domestic presidential votes are 1.3 million (0.9%) below the official count (Papua 23% below), and the legislative contest has no rows for four kabupaten (Puncak, Asmat, Kepulauan Yapen, Maybrat) and under 90% of TPS in thirteen more. Votes cast abroad in 2019 (778,280 presidential votes) are not included.
- **Mexico**: 2024: 12,263 casillas whose geocode put them on a point shared with other states or with ten or more sections, or more than 50 km from their own section (for example Tijuana casillas on a "Mazatlán" point in Sinaloa), no longer have a location, in both the presidential and lower-house results; neighbouring map cells were redrawn.
- **Mexico**: 2000 presidential casillas that lacked a municipality (27,136 casillas, 8.7 million votes) now have it in NAME3_imp, taken from the 2000 lower-house results.
- **Mexico**: presidential district codes (NAME2) in 2000, 2006, 2012 and 2018 now use the same state x 100 + district numbering as the lower house and 2024, so contests of a year join by district.
- **Philippines**: 2022 and 2025: 753 precincts that had been geocoded to a town of the same name in another province (for example Taytay, Rizal placed in Taytay, Palawan) no longer have a location; neighbouring map cells were redrawn.
- **Philippines**: 2025 local absentee votes (police, military, election staff, media; 47,524 party-list votes) are flagged special_type "Special Voting" and no longer appear as a place called "Lav".
- **Russia**: 2012: 35 polling stations whose geocode put them in another district, on a point shared with many other stations (e.g. Orsk stations on an Orenburg point, northern Krasnoyarsk stations on Krasnoyarsk city), no longer have a location; neighbouring map cells were redrawn.
- **Russia**: 2021 remote e-voting units each have their own key (NAME3 = the number of their single-member constituency), so units of the same region no longer merge.
- **Russia**: 2003 Baikonur is listed as Baikonur (special_type "Other", as in 2004-2024), not under Moscow Oblast.
- **Russia**: candidate names corrected: Sergey Glazyev (2004), Grigory Yavlinsky (2000, now spelled as in 2018), Nikolay Kharitonov (2004, 2024).
- **India**: 2024 now includes Mizoram, Sikkim and Tripura (3,132,990 votes) as assembly-segment totals from the official Form 20 Part II, because polling-station results are not published for them. The rows have no geometry and are marked "AC segment total" in a new `special_type` column. Every candidate matches ECI's count. Jammu & Kashmir and Ladakh are still missing for 2024.
- **India**: 2019 Bhopal and Rewa: six candidates who carried the wrong party label (e.g. Mahendra Kumar Tiwari, Kisan Raj Party, not Sapaks Party) now carry ECI's party.
- **United States of America**: Wyoming 1992, Indiana 1996 and Tennessee 1996 are now included, one state-level row per candidate from the FEC's official totals (4,230,534 votes; no county or precinct results are available for them), with no geometry, like the other state residual rows.
- **Japan**: Single-member-district party labels now follow MIC's candidate tables: 2017 Shiga 3 had the LDP and JCP candidates' votes swapped (78,724 now LDP), 2021 Yamagata 2 is LDP / Democratic Party for the People (was CDP / LDP), 2009 Hiroshima 4's 沖ゆり is Happiness Realization Party, and 2017 Fukushima 3's 玄葉光一郎 is Independent (was the dissolved Democratic Party). Votes unchanged.
- **Japan**: Candidates of minor political groups who carried "Independent" now carry their group (2009: 23 Happiness Realization Party candidates in Hokkaido, Miyagi, Toyama and Aomori; 2021: 6 candidates; 2024: 6 candidates). Prefecture-by-party SMD totals now equal MIC's in every year except 2009 Tokyo.
- **Japan**: Each party has one party_b spelling within a year (e.g. five spellings of 幸福実現党 in 2009, five of the NHK party in 2021).
- **Japan**: Municipality names (NAME4, 2009-2021) and 2009 district names (NAME3) no longer contain spaces, so they join across years.
- **India**: 2024 now includes Arunachal Pradesh (2,226 polling stations, 683,037 votes), from the Chief Electoral Officer's polling-station tables (Statistical Hand Book 2024). Both constituencies match ECI's count for every candidate. Jammu & Kashmir, Ladakh, Mizoram, Sikkim and Tripura are still missing for 2024, and Dadra & Nagar Haveli and Lakshadweep for 2019, because no polling-station results are available for them.
- **India**: 2019 Ghosi: the BSP winner Atul Kumar Singh's 572,519 votes were labelled with his CPI namesake's party; they are now Bahujan Samaj Party.
- **India**: 2019 Bhopal Dakshina-Pashchim: every row had carried one minor candidate's name; candidates and parties are now set by the Form 20 column order.
- **India**: 2019 Gujarat Lathi and Savarkundla now have their 541 polling stations from the Form 20 (they had been two station entries per assembly segment); votes equal ECI's for every candidate.
- **India**: 2024 Punjab's Ghanaur stations now carry their assembly segment name, and 12 segment names lost a double space (e.g. "Andheri West"), so they now match 2019.
- **United States of America**: 11 precinct units (4,152 votes, 2000-2016) that sat on another precinct's area taken from a different TIGER VTD vintage are now Missing; each was checked against the TIGER layer nearest the election year. 308 such pairs could not be resolved and are unchanged.
- **United States of America**: Honolulu precinct 51-07 (1996, 2000) is now placed in Waimanalo; its point had been the centre of a polygon reaching into the Northwestern Hawaiian Islands, about 1,470 km away.
- **United States of America**: Wyoming 1992, Indiana 1996 and Tennessee 1996 are still absent (4.23 million votes; no source in the collection), so 1992 covers 50 states and 1996 49.
- **Brazil**: 2026 Deputado Federal now includes the 22,846 votes of four candidates whose registration TSE validated after election night (Divaldo Lara, Republicanos RS, 21,473; Renato Garcia, PSD RJ, 934; Cristiane do Roberto Jefferson, DC RJ, 237; Valmir de Almeida, Novo RJ, 202), as in TSE's results of 15 November 2026.
- **Brazil**: Nine 2022/2026 polling-place addresses with a "¿" in place of a letter are corrected (e.g. "Jo¿O Alves" -> "João Alves", "Jer¿Nimo" -> "Jerônimo").
- **Brazil**: The PSTU presidential candidate (1998, 2002, 2010, 2014) is now labelled "ALMEIDA, José Maria", not "Maria, Zé".
- **France**: 2002 legislative round 2, 2002 and 2007 presidential and 2007 legislative now include New Caledonia, French Polynesia, Saint-Pierre-et-Miquelon, Wallis and Futuna (and Mayotte in 2002) and, for the presidential elections, French voters abroad, from the Interior Ministry's results (2,233,962 votes in all). They are given at collectivity or constituency level, without geometry.
- **France**: 2017: eight single-bureau communes had every result row counted twice (14,571 votes); each now appears once, and 2017 national totals equal the official results.
- **France**: Montbéliard's and Chambéry's lettered bureaux (E11-E41, E1-E2), whose codes had been read as "0" and merged into one unit in 2002, 2007, 2012 and 2024, are separate units again; in 2024 Montbéliard's bureaux also get their own totals and cells.
- **France**: 2024 legislative first round: 12 consulates abroad (e.g. Buenos Aires, Los Angeles, Québec) now carry their consulate code and constituency.
- **France**: 2002: 14 commune names lost a trailing tab or space, so they match the same commune in later years.
- **Germany**: Erststimme votes for local voter groups and individual candidates ("Wählergruppen und Einzelbewerber") are now labelled "Independents" in 2021 and 2025 too, as in 1998-2017; they had been labelled "others" (2021 110,894 votes, 2025 70,163 votes).
- **United Kingdom**: 2010-2024 seat results now equal the House of Commons Library's official candidate counts in every constituency; 46 seat-years carried typing slips from Electoral Calculus's files (e.g. 2017 Stratford-on-Avon Conservatives 1,000 short, 2024 Cornwall North Liberal Democrats 810 over, 2015 Burton Conservatives 360 over). National totals now match the official valid vote (2010 -133, 2015 -329, 2017 +1,313, 2024 -744 votes). 2001 keeps Electoral Calculus's figures, as decided earlier.
- **United Kingdom**: 2010 South Shields: the Green candidate's 762 votes, filed under "other party", are now under the Green Party.
- **Argentina**: Province names now have one spelling in every year. 2021 had been upper case, and 2013/2017 used "Ciudad Autónoma Bs.As.", "Santiago del Estero" and "Tierra del Fuego". 2025 department names are no longer upper case and use the 2023 spellings.
- **Argentina**: 2011 and 2015 circuit codes (NAME4) are five digits with no trailing space ("00354", not "0354 "), so circuits join across years.
- **Argentina**: 2015 deputies no longer carry "First Round": there is no second round for deputies.
- **Argentina**: Foreigner-only polling tables, which vote only in provincial and local races, were removed from the national contests, where they showed 0 votes: 2015 deputies and president first round, 1,364 tables each; 2017 deputies, 1,619.
- **Argentina**: 2025: 75 school locations more than 3 km outside their own province (wrong namesake geocodes; 5,715 rows, 95,495 votes) are now Missing, and the 2025 Thiessen cells were rebuilt.
- **Argentina**: Stray spaces were removed from 2019 department names and 2023 school names.
- **Argentina**: Counts remain DINE's provisional count (escrutinio provisorio): the definitive count is not published as per-table files.
- **Turkey**: Abroad and customs-gate ballots, missing from every contest, were added from YSK's own results as units per representation (abroad) or gate (customs), flagged in a new column special_type_b ("Abroad" / "Customs"), with no location. The total added over the 9 contests is 11,549,673 votes; 2023 presidential round 2, for example, gains 1,920,757. The added votes equal YSK's own abroad and customs totals column by column. Contest totals now match the official totals (Wikipedia, citing YSK) in 2011, 2014, both 2015 elections and both 2023 presidential rounds; 2018 is within about 900 votes. 2023 legislative is 479,818 votes above Wikipedia's figure.
- **Turkey**: 2023 presidential total_votes and turnout_reg are now per round. They had summed both rounds.
- **Turkey**: 2018 and 2023 legislative: "Bursa-1" / "Bursa-2" are now "Bursa", as in every other contest.
- **Turkey**: The presidential candidate labels "DEMİRTAŞ, Selahattin" and "PERİNÇEK, Doğu" are now NFC (single-character İ).
- **Turkey**: Points lying more than 10 km outside their own district (checked one by one against GADM; e.g. Erzincan "Mustafa Kemal Paşa Mah." placed in Bursa, prisons placed in Şanlıurfa) are now Missing, and every contest's Thiessen cells were rebuilt.
- **Turkey**: Double spaces were removed from neighbourhood names (NAME3).
- **Spain**: Community and province names have their accents back (Andalucía, Aragón, Castilla y León, País Vasco, Región de Murcia; Almería, Ávila, Cáceres, Cádiz, Córdoba, Jaén, León, Málaga, Araba / Álava, Castellón / Castelló, Valencia / València), and "A Corunya" is now "A Coruña".
- **Spain**: Municipality names for 1982-1996 and 2015, which were upper case without accents, now take the Ministry's current spelling for the same INE code (e.g. "SAN GUIM DE FREIXANET" -> "Sant Guim de Freixenet"), so names match across years. Missing names are filled: Eivissa in 2000-2023, and 16 municipalities in 1982 and 1986.
- **Spain**: Votes of residents abroad (CERA) are now flagged with special_type "Abroad" and NAME3 "CERA". This is a new column for Spain.
- **Spain**: Lists that shared one party label on the same ballot (1982-2008, e.g. Falange Española Independiente and FE-JONS, several Green lists) now carry their own Ministry names. 1982's Catalan and Canarian lists, which were labelled "Canarian Coalition" (a party founded in 1993), carry their own names too. 2015 CERA votes, all labelled "other" so far, now carry their party.
- **Italy**: Valle d'Aosta's 2006 single-member result had been filed under 2008. It is now in 2006 (78,661 votes), so 2008 holds only the 2008 result (74,925 votes); both now have registered voters.
- **Italy**: 1979: PDUP rows that appeared twice in 282 comuni of Udine-Belluno-Gorizia-Pordenone, as in the Ministry file, were counted once (-10,814 votes).
- **Italy**: Region names now have one spelling from 1994 on: Valle d'Aosta, Trentino-Alto Adige/Südtirol, Friuli-Venezia Giulia, Emilia-Romagna.
- **Italy**: 1994: a -7 list vote from the source file is now 0. Stray spaces were removed from place and candidate names, and the 2018 placeholder candidate "Candidato Non Presente" is now empty.
- **New Zealand**: 1999 East Coast: total_votes of the two special-vote units ("Special Votes BEFORE polling day" and "ON polling day") had been swapped. They now equal each unit's party votes (0 and 1,905). Votes are unchanged.
- **South Korea**: 2004 constituency: the 제천시 subtotal row (mistyped "게" in the NEC sheet), read as a polling station, was removed (61,410 votes counted twice).
- **South Korea**: 2016 constituency: overseas absentee votes (국외부재자투표, 52,224 votes) were added as "Absentee Voting" rows, as in 2012, 2020 and 2024. 2016 now matches NEC except for the misplaced ballots SAGE always drops.
- **South Korea**: 2012, 2020, 2024 constituency: units in constituencies that span several counties had shared one key. Their NAME3 now carries the county (2012, 2020) or the constituency (2024), so every unit has a distinct key. Votes are unchanged.
- **Lebanon**: one 2022 station name (Bcharre, "دير آالباء الكرمليين", rooms 5-8) is now in standard Unicode form (NFC), so it matches searches for the same spelling; votes unchanged.
- **Israel**: 2009 no longer counts invalid ballots as a party ("invalid") or in total_votes and turnout, so 2009 equals the CEC valid-vote total (3,373,490; 43,097 votes removed). The 2009 double-envelope unit is now flagged "Double Envelope Voting", as in the other years.
- **Myanmar**: 2015 now includes advance votes (1,394,395, as separate rows with special_type "Advance votes", new column), the missing Mongmit constituency (Shan) and a Latha candidate who had been dropped. 312 empty duplicate rows for Myanaung were removed. 2015 now totals 22,418,432 votes.
- **Tunisia**: first-round Jedaida (Manouba) was counted twice and now appears once, with the count the official bureau PV supports (11,803 votes removed). Abroad votes are flagged with special_type_b "Abroad" (new column). Second-round constituency and delegation names now match the first round's, so the two rounds join; abroad zones sit under "Etranger" in both rounds.
- **South Africa**: 2009 now includes the out-of-country votes of all nine provinces (9,246 votes added; 2009 equals the IEC total). 2024 rows now carry their district municipality (NAME2). Province names are the same in every year ("Limpopo" in 2004, "KwaZulu-Natal" in 2014).
- **Afghanistan**: 546 polling stations (2018 240, 2019 306) whose geocode fell in another province no longer have a location (62,419 votes); Thiessen cells were rebuilt for both years. Votes unchanged.
- **Greece**: two lists that the build dropped because their names contain "του" were added: 2012 June ΚΟΙΝΩΝΙΑ (Society, 17,770 votes) and 2015 September Ο.Α.Κ.Κ.Ε. (2,230 votes).
- **Greece**: candidates' preference votes that were read as party lists (2012 May, 2015 January, 2019, 2023 May; 51,390 votes, rows labelled "unknown"/"Independent", one labelled Syriza) were removed, and the list votes they had displaced were restored (Syriza Magnesia 2012 May; New Democracy Xanthi, KIDISO Lasithi and Rethymno, KKE Chios, Greens-DIMAR Kerkyra 2015 January). Every election now equals the ypes.gr valid list votes (2015 January and 2019 differ by 1 and 43 votes inside the source files).
- **Greece**: 2012 May, 2012 June, 2015 January: about 220 out-of-district (Ετερ.) polling stations per election had been merged into an ordinary station of the same number; they are now separate units without geometry and flagged special_type_b "Unknown", as in later elections.
- **Greece**: 2012-2019 municipality names (NAME2) now carry accents as in 2023 (Αθηναίων, not Αθηναιων).
- **Greece**: special_type "Snap Election" is now set for every election, since all seven followed an early dissolution of parliament (May 2012, January 2015 and 2019 had lacked it).
- **Greece**: the 2015 September independent candidates (846 votes) are labelled "Independent"; they had carried Ο.Α.Κ.Κ.Ε.'s name.
- **Lithuania**: single-member (2016, 2020, 2024) and presidential (2019 second round, 2024 both rounds) results no longer count the supplementary postal protocols of abroad polling districts, which the official results exclude (68,440 votes). All 13 contests now equal the official totals.
- **Lithuania**: in list results, each abroad district's supplementary-protocol votes are added into its main row, so every district x list appears once. Votes unchanged.
- **Lithuania**: 2020 Vilkaviškio rytų now has its polygon (it was Missing), and its name no longer has a double space in 2016 and 2019.
- **Slovakia**: the obec name "Nechválova Polianka" no longer has a double space in 2016-2024, and the 2023 abroad unit is labelled "Zahraničie" like 2016 and 2020 (was "Cudzina"). Votes unchanged.
- **Austria**: 1999: the small lists are now labelled correctly in every Land (NEIN and CWG had been labelled DU) and the missing ones were added (48,901 votes), so 1999 equals the official BMI total (4,622,354).
- **Austria**: 2013: the Socialist Left Party (SLP, Vienna only, 947 votes) was added; 2013 now equals the official total.
- **Austria**: the 2016 presidential rows (the repeated runoff of 4 December 2016) now carry round = 2 (special_type_b "Second Round").
- **Austria**: 1999 and 2006 municipality names use German letters (Großhöflein, not Grosshoeflein) where the name is otherwise the same as in later years. Votes unchanged.
- **Belgium**: six commune names are now spelled the same in every year (Glabbeek, De Haan, La Bruyère, La Hulpe, Saint-Nicolas (Liège), Saint-Josse-ten-Noode). Votes unchanged.
- **Belgium**: Belgische Unie / Union Belge is "Belgian Union" in every year (2019 had it under two labels, "B.U.B" and "BUB Belgische Unie"), and Lutte Ouvrière has one spelling. Votes unchanged.
- **Belgium**: the 2024 party label "Reprise en Main Citoyenne" no longer ends in a tab.
- **Hong Kong**: 2021: three candidates who ran without a party (Fong Lung-fei, Lau Cheuk-yu, Wong Sing-chi; 26,675 votes) are now "Independent" instead of the camp label "pro-democracy camp", like every other 2021 independent.
- **Hong Kong**: a trailing no-break space was removed from one 2016 station name (J1402). Votes unchanged.
- **Costa Rica**: 2018 abroad votes added for both presidential rounds (42 countries, 4,391 and 4,776 votes) and the 2022 second-round abroad vote (52 consulates, 5,369 votes), so all three contests equal the TSE totals.
- **Costa Rica**: two different 2018 centres named "Escuela Otto Hubbe" (Uruca) are now separate units with their own totals; three 2018 district names use the 2022 spelling (Santa Lucía, Bahía Drake, San José (Pizote)). Votes unchanged.
- **Dominican Republic**: 2020 overseas deputies added (1,115 colegios, 121,907 votes), so the 2020 lower-house total equals the JCE figure. 2024 overseas deputies are still missing.
- **Dominican Republic**: abroad colegios in 2020 and 2024 not previously marked are flagged "Abroad"; the 2016 and 2024 prison vote is flagged "Prison".
- **Dominican Republic**: 2000 rows now carry province and municipality names; province names are spelled the same in every year (La Altagracia, El Seibo, Monte Cristi, San Juan, Santiago).
- **El Salvador**: 2018 legislative results now include the coalition lists and non-party candidates (121,277 votes), so the total equals the TSE's valid vote; rows are one per voting centre and list (they were one per polling table).
- **El Salvador**: 2014 municipality names corrected (they had been shifted between municipalities); 2014 centres whose point lay outside their own municipality now have no location (743 centres).
- **El Salvador**: abroad votes flagged consistently (special_type_b "Abroad", no location) in 2014 and 2019.
- **Guatemala**: polling tables (mesas) are now attached to their own voting centre, using the TSE's table ranges; about 9,900 tables per contest had another centre's name and location, and every table now has a centre name. Votes unchanged; results remain the TSE's preliminary count.
- **Honduras**: three 2021 presidential candidate names corrected: Carlos Mauricio Portillo, Lempira Cuauhtemoc Viana, Julio López Casaca. Votes unchanged.
- **Uruguay**: 18 circuits of 2019 that were counted twice (listed under two localities) now appear once, so both 2019 contests equal the Corte Electoral totals (5,097 votes removed).
- **Uruguay**: observed-vote circuits (numbers 9001+) are flagged with special_type_b "Observed votes" (new column) and no longer sit on a department-level placeholder point; they have no location.
- **Ecuador**: 2021 place names with "ã" in place of "ñ" (Cañar, Oña, Piñas, Baños, ...) repaired, so they match the other years.
- **Ecuador**: presidential candidates now carry one label each across years, as "PATERNAL MATERNAL, Given" (e.g. LASSO MENDOZA, Guillermo; GUTIÉRREZ BORBÚA, Lucio; NOBOA AZÍN, Daniel; GONZÁLEZ ALCÍVAR, Luisa). Votes unchanged.
- **Ecuador**: "Canar" (2002, 2006) is now "Cañar", and the three abroad regions use the CNE's 2025 names in every year from 2009.
- **Albania**: municipality (NAME2) and administrative-unit (NAME3) names are spelt the same way in 2017, 2021 and 2025 (e.g. "Divjakë", "Këlcyrë", "Krujë", "Vau-Dejës"; stray spaces removed). Votes unchanged.
- **Armenia**: 2012 precinct 27/44, counted twice, now appears once (-131 votes); the penitentiary precinct 27/45 takes its own settlement, address and point.
- **Armenia**: 2018 and 2021 electronic-voting results added as one unit per year (465 and 455 votes), so both years now equal the CEC totals; e-voting units of 2018, 2021 and 2026 are flagged special_type "Electronic voting" (new column).
- **Armenia**: settlement names (NAME2) are free of stray spaces and line breaks and no longer end in "գյուղ"/"քաղաք" in some years only; a town and village of the same name in one marz read "Name (քաղաք)" / "Name (գյուղ)" in every year. Votes unchanged.
- **Kosovo**: 2021 now has all 2,786 polling stations (601 added: 11 municipalities missing until now, plus conditional and postal pools; +147,186 votes), so 2021 equals the KQZ total; the added stations have no location.
- **Kosovo**: special voting pools are flagged in a new special_type column ("Postal", "Conditional", "Abroad", "Special needs") in 2019, 2021 and February 2025.
- **Kosovo**: each municipality has one name in every election (the KQZ 2026 spelling); 2021 Shtërpcë stations and the February 2025 postal pools of Kllokot and Mitrovicë e Veriut are under their own municipality. Votes unchanged.
- **Montenegro**: 2020 polling stations that share a venue are now separate units, with the DIK station number appended to NAME3 (e.g. "... - Bar (12)"; 75 venues, 229 stations). Votes unchanged.
- **Montenegro**: 2023 station names are NFC-normalised and free of double spaces and line breaks (74 names). Votes unchanged.
- **North Macedonia**: no change in this pass (2016 special-voting and diaspora results remain missing: no official file available).
- **Serbia**: 2007 and 2008 legislative: voters abroad, in prisons and (2008) internally displaced voters added as one aggregate unit per group (special_type_b "Abroad", "Prison", "Displaced voters"; 71,348 votes), so both elections now equal the official RZS totals.
- **Serbia**: 2008 presidential first round: the 27 prison polling stations added (5,552 votes); the round now equals the official total.
- **Serbia**: 2000 polling-station names (NAME3) are now readable Serbian Cyrillic instead of the YUSCII code page (e.g. "Plo~a" -> "Плоча"). Votes unchanged.
- **Serbia**: the 2017 candidate label "JANKOVIĆ, Saša" no longer contains a tab.
- **Bosnia and Herzegovina**: 2018 municipality names "Doboj - Istok" and "Doboj - Jug" are now "Doboj Istok" and "Doboj Jug", as in 2022; double spaces removed from settlement names (NAME4). Votes unchanged.
- **Georgia**: 2012 and 2016 abroad precincts added (47 and 57 precincts, 7,814 and 4,701 votes; special_type "Abroad", new column), so both years equal the CEC totals. 2020 and 2024 abroad results are still missing.
- **Georgia**: 2012 precincts numbered 100 and above, which had been merged into two-digit numbers in seven districts, are separate units again with their own totals and addresses (97 precincts); those numbered 100+ have no location.
- **Georgia**: 2024 lists Georgian Unity and Left-Wing Alliance now carry their English names; 2012 "People's Movement" lost a stray tab; 2020 precinct codes lost trailing spaces. Votes unchanged.
- **Belize**: 1984: UDP votes in Collet, Lake Independence, Mesopotamia, Queen's Square and Port Loyola had been rotated among the five divisions; each now has its own count from the EBD's 1984 layer (National Archives), with total_votes recomputed (5 vote rows; 1984 total 47,658 -> 47,660).
- **Bhutan**: 2018 General Round: the constituencies "Jomotsangkha_Martshala" and "Phuentshogpelri_Samtse" lose a stray space before the underscore (82 rows; votes unchanged).
- **Dominica**: 2019 and 2022: the constituency " St. Joseph" loses its leading space and now joins 2014's "St. Joseph" by name (78 rows); trailing and doubled spaces removed from one polling-division name and 24 station locations (NAME3_b). Votes unchanged.
- **Guyana**: 2015: two polling stations the build had dropped (521210 (ii) Calcutta Nursery School, 187 votes; 661112 Kanakaburi, 2 votes) are added from GECOM's final-results workbooks; the 2015 total is now 411,970, equal to GECOM (12 rows; Kanakaburi has no geocode).
- **Iceland**: 1983 and 1987: Bandalag jafnaðarmanna is labelled "Alliance of Social Democrats" (Party Facts 854), no longer "Social Democratic Alliance" (Samfylkingin, 1999-); 1967: the Reykjavík I-list ("Outside parties - People's Alliance", 3,520 votes) is no longer merged into People's Alliance. Votes unchanged.
- **Iceland**: 1959-1999: 192 zero-vote rows that duplicated a party label in a constituency are dropped (People's Alliance and "other"), so each constituency has one row per party.
- **Iceland**: presidential 1952-1996: the old constituencies are named "North East" and "North West", as in the 1959-1999 legislative rows, so they no longer join by name to the different 2003+ Northeast and Northwest (30 rows).
- **Jamaica**: 2007: 12 electoral divisions take their 2011-2025 spelling (e.g. Balacarres -> Balcarres, Sav-La-Mar -> Savanna-La-Mar, Red Hill -> Red Hills (St. Catherine)), so they join across years by name (692 rows; votes unchanged).
- **Trinidad and Tobago**: 2025: votes are now the EBC's final count (Parliamentary Elections Report 2025, Appendices I and II), replacing the preliminary results; 14 party rows in 8 districts change and the national valid vote is 620,262 (was 620,180). 2020 is still the preliminary count.
- **Cyprus**: ballot boxes that shared every name at one polling centre are now separate units, labelled "Centre Α (1)", "Centre Α (2)" and so on in NAME5, each with its own total_votes and turnout_reg from the MoI results (91 keys; 2001-2023 total_votes had been summed over the boxes, with turnout up to 2.5). Votes unchanged.
- **Cyprus**: 2026: boxes abroad (Greece, United Kingdom, Belgium) are flagged special_type_b "Abroad" (311 rows); NAME2 is the district of the polling centre as in earlier years, "Keryneia" is "Kerinia" and box labels read "Centre Α" as in 2001-2023.
- United States of America: replaced by a new precinct build from the states' own result documents (OpenElections, HEDA and Ansolabehere-Rodden where those were the only source; California from the Statewide Database), now covering nine presidential elections, 1992-2024 (1992, 1996, 2000 and 2004 are new). Every state-year is reconciled to certified totals; 2012 gains the 7.9 million votes the old file lacked.
- United States of America: a shortfall against certified ships as a labelled `STATE RESIDUAL (UNRECONCILED)` row (or a county residual row) with no county and no geometry; residual rows carry the party's Party Facts id. Negative adjustments printed by an official source (Michigan statistical adjustments, the Georgia 2020 recount) are kept; 62 state-years whose collected lines exceed certified ship above it (486,846 votes in all, mostly uncertified write-ins).
- United States of America: units with no boundary (absentee, early and provisional pools, residual rows, and precincts whose boundary could not be placed) are now `Missing` with no coordinates instead of being given a shape. Share of votes on Missing rows: 1992 6.5%, 1996 8.6%, 2000 9.4%, 2004 14.6%, 2008 9.9%, 2012 7.7%, 2016 5.7%, 2020 6.1%, 2024 3.7%.
- United States of America: `geometry_type_b` names each polygon's source and vintage, e.g. `Government (TIGER VTD; 2020)` or `Other (NYT 2024 precincts; 2024)`. VEST precinct polygons are used for geometry only, where a unit's Democratic and Republican votes match a VEST precinct uniquely within its county (`Other (VEST <year> precinct polygon via SAGE US polygons ...)`; 0.9-3.2% of 2016-2024 votes, including Arizona 2016 and 2024).
- United States of America: county names are in `NAME2_b` for every year; `NAME2_imp` marks only counties taken from a matched boundary. US polygons are not coastline-clipped.
- Venezuela 2013: voting centres in the country sit on parish-level points, not their own locations (13,622 centres on 2,366 points; 87% of votes are on shared points). Their Thiessen cells describe parishes, not centres. They are kept until centre-level locations are available.
- Lesotho: each constituency carries its district polygon (10 district polygons cover all 80 constituencies), because no official constituency boundaries are published. Use Lesotho geometry at district level only.
- Fiji 2022 is incomplete: it has 991 of the 1,464 polling venues on the Fijian Elections Office list, 316,594 of the 470,584 official valid votes (67%). The original download stopped short and the official results app has since been taken down, so the missing venues cannot be added until the Elections Office supplies results by venue. Do not compare Fiji 2022 vote totals with national figures.
- Norway: Sámi Parliament (Sámediggi) results 2013-2025 now have `election_type` "Sami Parliament" (were "Legislative (unicameral)" with `special_type` "Sami Parliament"), so a sum by election type no longer adds them to the Storting vote. Their `partyfacts_id` is now empty (the Party Facts link is made for legislative and presidential contests only).
- Norway: Sámi Parliament constituencies have one name in every year ("Østre valgkrets", "Ávjovárri valgkrets", "Nordre valgkrets", "Gáisi valgkrets", "Vesthavet valgkrets", "Sørsamisk valgkrets", "Sør-Norge valgkrets").
- Norway 2001 and 2005: county and municipality names now match the valg.no names used from 2009 (e.g. "Troms Romsa", "Finnmark Finnmárku", "Våler" instead of "Våler (Østfold)", "Snåsa" instead of "Snåase - Snåsa"); every municipality code has one name across years, except the renamed Borre (now Horten) and Våle (now Re).
- **Thailand**: 2023 and 2026: total_votes is now the unit's total for its own ballot (constituency or party list); it had been the sum of both ballots, about twice the true figure.
- **Thailand**: 2026: Suphan Buri constituency 2 has no constituency result (votes NA) instead of zero for every candidate; the Election Commission certified the seat only after a recount, after SAGE's data were fetched, and no certified count is published in open sources. Its party-list result is unaffected.
- Bangladesh 2018: removed double-counted votes (Narsingdi-1, Bogura-4 and Chapai Nawabganj-2 were included twice), separated the two candidates both named Mostafizur Rahman in Naogaon-1 whose votes had been crossed, and added candidates and polling centres that had been cut off (including BNP in Brahmanbaria-2). Valid votes are now 82,645,218, the Election Commission's centre results (was 83,616,317). `total_votes` is now each centre's own total.
- Bangladesh 2024: added Mymensingh-3 (92 polling centres, 120,155 votes, without location); the total now equals the Election Commission's 49,094,285.
- Bangladesh: Naogaon (2018) and Madaripur-3 (2018, 2024) are now spelt as in the other years, so each district has a single NAME2.
- Benin 2023 and 2026: party, department and constituency names have their French accents again (e.g. "Bloc Républicain", "Les Démocrates", "Ouémé", "1ère circonscription"); votes unchanged.
- Bolivia 2020: `total_votes` is now each mesa's total for its own contest (it had added the presidential and deputy ballots), and mesas of two different polling places with the same name are no longer added together.
- Bolivia 2020 presidential: the two withdrawn candidacies (0 votes) are named (SCHABIB, Ismael for ADN; ÁÑEZ, Jeanine for JUNTOS) instead of "unknown".
- Bolivia 2019 and 2020: polling places now use the electoral body's official coordinates where the place matches its 2025 list (87% of 2019 places, 89% of 2020); places that had only a town-centre point shared with other places now have no location (474 in 2019, 423 in 2020). Areas rebuilt from these points.
- Bulgaria: polling sections abroad (all 15 contests) are now marked `special_type` "Abroad"; for the presidential rounds abroad the round label moved to `special_type_b` (`round` unchanged). Abroad sections now always have NAME1 "Извън Страната" and NAME2 "Country, City" (2013 and 2026 had the city only, 2013 the country in NAME1, part of 2014 no NAME1).
- Bulgaria 2014: the "НОВА СИЛА" (New Force) list had been labelled People's Voice, which ran separately; it is now "New Force" (57,335 votes).
- Cabo Verde 2021 and 2026: polling places abroad now name their country in NAME2 (e.g. "Portugal", "Guiné-Bissau"); 2021 had two-letter election-commission codes and 2026 had none. Polling-place addresses no longer show "¿" for a lost apostrophe or dash (e.g. "Escola Primaria Riba D'Olte").
- Chile 2017 and 2021 presidential: added the votes cast abroad (both rounds; 2017: 162 mesas, 23,063 and 21,037 votes; 2021: 248 mesas, 33,908 and 34,708 votes), from Servel's definitive results, with no location, like 2025.
- Chile presidential abroad mesas (2017, 2021, 2025) are marked `special_type` "Abroad", with the round in `special_type_b` (`round` unchanged); 2025 had them the other way round.
- Colombia 2018 Cámara: `total_votes` is now each mesa's total within its own circumscription (territorial, indigenous or Afro-descendant); it had been the mesa's total over all three.
- Colombia 2026 Cámara abroad: the indigenous and Afro-descendant list votes cast at consulates are told apart from the international circumscription in a new column `special_type_b` ("International circumscription", "Indigenous circumscription", "Afro-descendant circumscription"); `special_type` stays "Abroad".
- Croatia 2011: list names have their š and ž again (e.g. "Hrvatska Demokršćanska Stranka", "Udruga Roma Zagreb I Zagrebačke Županije"); they had been dropped.
- Croatia 2011, 2016 and 2020: lists and minority candidates that had the party label "unknown" now carry the label SAGE uses for the same list or candidate elsewhere, where there is one (24,978 votes); 11,922 (2011), 5,074 (2016) and 2,669 (2020) votes stay "unknown".
- Croatia 2015-2024: the special in-country stations for the diaspora and minority ballots have NAME1 missing instead of an empty string.
- Czechia: votes cast abroad (2002-2025, all 13 contests; 162,757 votes) are now marked `special_type` "Abroad". For the presidential rounds abroad the round label moved to a new column `special_type_b`; `round` is unchanged.
- Democratic Republic of the Congo 2023: each voting site's area is its territory's boundary (the province for Lumumba Ville), not the site's own area; `geometry_level` now says so (2, or 1 for Lumumba Ville; was 0). Thirteen voting-site names with garbled accented letters are spelt correctly (e.g. "Centre de Sante Evêché", "EP Mosaïque").
- Egypt 2014 and 2018 presidential: embassy (abroad) rows now have `reg` and `turnout_reg` NA. Before, they had 0 and infinite turnout, because the official files record no register for voters abroad.
- Estonia 2015: station votes no longer lose candidates that had the same vote count as a party colleague at the same station (+17,044 votes), and paper votes cast abroad (1,234) and e-votes not attributed to a station (2,744) are added as district rows (`special_type_b` "Abroad" / "E-vote", no geometry). 2015 now equals the official valid total (574,153).
- Estonia 2011 and 2023: `total_votes` on the district abroad / e-vote / other rows is now the total of that pool alone; before, it was the total of two pools combined.
- Finland 2019: two joint lists of constituency associations (REF in Häme, Reform in Uusimaa; 525 votes) are no longer labelled as Blue Reform ("Finnish Reform Movement"); they are now "REF yhteislista" and "Reform yhteislista" with no Party Facts id.
- Ghana 2012 presidential: Akuapem South's votes were a copy of Abuakwa South's (38,051 votes); they are now NA because no official constituency figure could be found.
- Hungary 2014, 2018, 2022: precinct results of 1,000 votes or more were missing (341 rows, 452,170 votes, mostly the largest parties in the largest precincts); restored, with those precincts' total votes and turnout.
- Hungary 2018: the 243 precincts of the 107 settlements whose names begin with A or Á (Aba ... Átány) added on both ballots (list 105,046 votes, individual 105,707), with points and Thiessen cells; neighbouring 2018 cells shrink accordingly.
- Hungary 2022: national-list results added for 49 precincts that had only individual-ballot rows (12,345 votes). Precinct votes 2014-2022 now equal the NVI precinct protocols on every row.
- Hungary 2014-2022: postal list votes of voters with no Hungarian address added as one national unit per year (special_type "National List", special_type_b "Abroad", no geometry): 128,429 / 225,025 / 267,834 votes. Nationality-list votes are still not included.
- Iran 2017: no-break spaces removed from 4 province names and 8 county names (e.g. "مشگین شهر"), so they now join to other sources by name.
- Iraq 2021: 86 party labels that were machine transliterations of the Arabic (e.g. "Tjm Al Dalt Walwhdt") are now English names (e.g. "Justice and Unity Gathering"); the Arabic name stays in `party_b`. 14 lists with no English name keep their old label.
- Iraq 2021: the minority-quota seat units no longer end in a stray "0" (e.g. "Christian Seats - All Iraq").
- Ivory Coast 2025: circonscription 115 (Abengourou sous-préfecture, Amélékia, Aniassué, Ebilassokro, Niablé, Yakassé-Féyassé, Zaranou) was merged into 114 (Abengourou commune) and its PDCI-RDA list was missing; it is now its own unit with both lists. The national total is now 2,916,603 votes, equal to the official result.
- Ivory Coast 2025: four candidate rows filed under the wrong circonscription moved to their own (two from 181 to 182, two from 060 to 061); vote totals of these units now match the CEI.
- Ivory Coast 2025: seven circonscription polygons no longer include a same-named sous-préfecture of another department (Santa, Lolobo, N'Guessankro, Guézon). Commune circonscriptions whose polygon is the whole sous-préfecture shared with a neighbouring circonscription are labelled as such in `geometry_type_b`.
- Kenya 2022: 6,831 polling stations whose location was wrong (more than 5 km outside their county, a town-level geocode shared by stations of several constituencies, or the centre of Kenya) no longer have a location (2.05 million votes); the polling-station areas of the remaining stations were redrawn. Located domestic stations: 84.9%.
- Kenya 2022: votes cast abroad (27 diaspora stations, 5,988 votes) are marked "Abroad" in the new `special_type` column.
- Kyrgyzstan 2025: added nine candidates who were missing (one in each of okrugs 13, 16, 18, 20, 22, 23, 24, 28 and 29; 48,467 votes) and the "against all" votes (20,120) at every polling station.
- Kyrgyzstan 2025: added the votes cast away from the voter's own polling station (at another station, abroad or at special stations; 187,527 votes) as one row per okrug and candidate, marked "Remote voting" in the new `special_type` column and without location. 2025 now totals 1,563,307 valid votes, equal to the Central Election Commission.
- Kyrgyzstan: polling stations abroad (МИД КР) are marked "Abroad" in `special_type` in 2015-2021.
- Kyrgyzstan 2025: candidates named "X uulu/kyzy Y" are now labelled "X UULU, Y" (e.g. "CHOLPONBAY UULU, Bekmyrza") instead of "X, Uulu".
- Lesotho 2022: added the constituencies Moselinyane (No.16) and Tsolo (No.35), which were missing (9,105 votes; 2022 now has all 80 constituencies). 2017 still lacks constituency No.44, for which the IEC publishes no result sheet.
- Lesotho: candidates of parties whose name was not known now carry the IEC party abbreviation (2017 HDP, MDM, SSD, WHP; 2022 PC, TEB) instead of an empty party; "IND PR" is Independent.
- Liberia: fixed the name of precinct 3048 ("Beajojo's Clinic, Beajojo"), which had an unreadable character in 2011, 2017 and 2023.
- Madagascar 2024 legislative: every list is now included. Lists in ballot positions 5 to 9 (82 lists in 40 districts) and four districts (Antananarivo I, Toliara I, Ankazoabo Sud and one Maintirano polling station) were missing; 2024 now has 27,993 polling stations and 5,233,291 votes, equal to CENI's total (was 4,690,342).
- Madagascar 2024: region, district and commune names are no longer in upper case or cut short, and match the 2023 names.
- Madagascar 2018 first round: Marc Ravalomanana's name and party were swapped and are now in the same columns as the other candidates; "RAJOELINA, Andry Nirina" is now "RAJOELINA, Andry" as in the runoff and 2023. The 2018 first round still lacks about 6,150 polling stations (24% of the vote), which CENI does not publish at polling-station level.
- Malawi 2019: `total_votes` was missing for 2,835 polling stations and too low for 10; it is now the sum of the candidates' votes at every station. Vote counts are unchanged.
- Malawi 2019: six constituency names that had been cut short are complete again (e.g. "Lilongwe City South East" and "Lilongwe City South West", which had shared the name "Lilongwe City South"), and the constituency code column holds just the code.
- Malaysia: removed trailing spaces from eight candidate names (e.g. "M. Kulasegaran a/l V. Murugeson"), so each candidate has one spelling across years.
- Maldives 2024: added constituency A02 Ihavandhoo, which was missing (103 ballot boxes, 2,734 votes); the national total is now 212,979 valid votes, equal to the Elections Commission's result.
- Maldives 2024: new `candidate` column with each candidate's name, so several independents standing in one constituency are now distinguishable.
- Moldova 2016 presidential (both rounds): Hîncești stations 29 and 30 (Ciuciuleni) added as one unit "20/29+30" (1,223 and 1,319 votes, no location); totals now equal the CEC's (1,418,518 and 1,600,674).
- Moldova 2014 and 2016: `NAME2` is now "circumscription/station" (e.g. "20/29"), as in 2019 and 2025, so stations of homonymous villages in different districts (Alexandreni 7, Chetrosu 12, Rădeni 35) are separate units.
- Moldova: place names (`NAME1`, `NAME2_b`) use the Romanian comma-below letters ș and ț in every year; some CEC files used the cedilla forms ş and ţ, so one locality had two spellings.
- Mongolia 2021 presidential: added the 10 central counting devices of the General Election Commission (ICP-1 to ICP-10, 5,419 votes, no location); totals now equal the GEC result (1,143,126).
- Morocco 2016: the Renaissance and Virtue Party (PRV) list in El Hajeb (303 votes) added; it was missing from the compilation El Hajeb was taken from. 2016 local-list votes now equal the official total (5,790,552).
- Mozambique: geometry_level now names the level of the polygon a unit sits on (3 = posto, 2 = district) instead of 0 on every located row; geocode_duplicates now counts postos or districts per point. Votes and geometry unchanged. The CNE's requalified votes (published only as one national figure per contest, 407,995 votes over 1994-2009) are not in SAGE, so contest totals stay that much below the official totals.
- Namibia 2014: RDP votes in the eight Zambezi constituencies and WRP votes in Grootfontein and Okahandja (2,470 votes) restored from the ECN results; they were lost converting the ECN PDF.
- Namibia 2014 and 2019: votes cast abroad added as one "International" unit per contest with no location, as in 2024 (2014 2,567; 2019 National Assembly 1,289, presidential 1,294).
- Namibia: one spelling per constituency in every year, as the ECN 2024 results spell them (Opuwo Rural, Ncamagoro, Okarukambe, Okatyali).
- Namibia: 26 constituencies whose geocode was a town shared with other constituencies (e.g. Kabbe North and South, three Windhoek constituencies) now have no location, and the other constituencies' Thiessen cells were rebuilt; the Urban constituency keeps its town's point (e.g. Rundu Urban).
- Nepal: new column `candidate` (name in Devanagari, as the Election Commission prints it) on every House of Representatives FPTP row of 2017, 2022 and 2026, so the several independents of one constituency can be told apart.
- Netherlands: 2010 adds the five gemeenten that were missing (het Bildt, Someren, Veldhoven, Gemert-Bakel, Bergeijk; 68,835 votes) as gemeente-level units, so 2010 now equals the official national total; the Caribbean islands (Bonaire, Sint Eustatius, Saba) are added at island level for 2012 and 2021, and Sint Eustatius and Saba for 2023 (no map geometry, as in other years). 2021: nine station codes that two stations shared in the Kiesraad's files are now distinct (the second carries "-2"). 2017 gemeente-level units now have geometry_level 2.
- Nicaragua 2001: registered voters (`reg`, `turnout_reg`) added for every polling station (JRV) from the CSE file.
- Nicaragua 2001: the third presidential line, labelled "Otros", is now Alberto Saavedra of the Partido Conservador de Nicaragua (PCN), the only other candidate; accents restored in names (León, Río San Juan, Bolaños, Liberación, four municipios).
- Nigeria 2019: three constituency results that INEC posted twice are no longer counted twice; three results filed under the wrong constituency (two in another state) now sit in their own constituencies (Egbado South/Ipokia, Mikang/Qua'an Pan/Shendam, Katsina Central); two senatorial-district results (Oyo Central, Oyo North) filed as House seats are removed; seven constituencies whose INEC declarations had not been read are added (Afikpo North/South, Ihiala, Kaduna North, Kauru, Wukari/Ibi, Gusau/Tsafe, Koko/Besse/Maiyama). 345 of 360 constituencies, 26,112,873 votes (was 26,366,470). geometry_level is now 2 (constituency); the five Lagos/Rivers I/II pairs that share one LGA polygon are labelled as such in geometry_type_b.
- Pakistan 2018: the two Islamabad seats (NA-52, NA-53) are now under Islamabad Capital Territory instead of Punjab.
- Pakistan 2018: `special_type` no longer marks 46,018 rows of ordinary single-sex polling stations as "Male/Female Polling Station" (the flag covered only stations in 30 Khyber Pakhtunkhwa seats whose names carried "(Male)"/"(Female)"); it is now empty for every row.
- Pakistan 2018: seat names corrected (e.g. NA-70 "Gujrat-III", which had NA-69's name; NA-176/NA-178 "Rahim Yar Khan-II/-IV"; Sahiwal, Khushab, Jhelum, Gujranwala, Bahawalpur, Karachi Central, Tribal Area spellings) and Roman numerals upper-cased ("Lahore-XIV", not "Lahore-Xiv"); station names have no stray "??" or double spaces.
- Pakistan 2018: 18 contested National Assembly seats (about 3.6 million votes) are still missing; the source file lacks them and no official ECP result file was obtainable.
- Palestine 2006: each polling station now carries its CEC polling-centre number (`NAME4_b`, new column). Three pairs of stations at two same-named schools in Jabalya and Rafah had shared one unit and are now separate. Votes are unchanged.
- Papua New Guinea: `total_votes` is now the sum of valid votes in each electorate and count. It previously included informal ballots in 1992-2017, and one 1987 Central Bougainville row had a wrong total.
- Papua New Guinea 1987-2007: Jimi now has its own location and Thiessen cell. It had shared Dei's point and polygon.
- Papua New Guinea: parties now keep one name across years (e.g. National Alliance Party, People's National Congress, Star Alliance Party, Papua New Guinea Greens), and the 1992 missing-party code is "unknown", as in other years.
- Paraguay: votes cast abroad (2013 and 2018 presidential, region "Exterior") are now flagged `special_type` "Abroad" (new column for Paraguay).
- Paraguay lower house: four list names are corrected. In 2008, the Humanist Party and the Tetã Pyahu Movement had each other's votes, and the Presidente Hayes APC list is now "Patriotic Alliance for Change". In 2018, Unámonos and the Plurinational Indigenous Political Movement had each other's votes, and the Boquerón list is now "All for Boquerón Alliance" (it had been called "Ganar Alliance").
- Peru 2021 and 2026: two polling-place names had a broken "Ñ" (Niño, Muñoz); they are now spelled correctly.
- Peru 2016 presidential first round: the four tickets withdrawn before the vote (National Solidarity Alliance, Peruvian Humanist Party, Libertarian Peru, Peru Nation) are now named, with 0 votes in every polling table. They had been labelled "unknown". ONPE's own name, with its withdrawal asterisk, is in `party_c`.
- Poland Sejm 1993, 1997, 2005, 2007, 2011, 2015 and 2023: committees that stood in only some constituencies (German Minority lists, Partia Kobiet, Prawica, Ruch Dobrobytu i Pokoju and others) had kept about one vote per polling district where they had votes; their votes are restored (e.g. German Minority 2023 814 -> 25,778, 2015 752 -> 27,530; 1997 Opole German list 585 -> 51,027). National totals now equal the PKW obwód files (1993 13,796,227; 1997 13,088,231; 2005 11,804,676; 2007 16,142,202; 2011 14,369,503; 2015 15,200,671; 2023 21,596,382).
- Poland Sejm 2005: the German Minority (34,469 votes, Opole) and Społeczni Ratownicy (982, Łódź) had each other's votes; swapped back.
- Poland Sejm 1993: list number 25 was ten different regional committees (German Minority of Opole, Częstochowa and Olsztyn, Belarusian Union, Niemiecka Wspólnota Pojednanie i Przyszłość and five others) and was all labelled German Minority; each now has its own label, in its own constituency only.
- Poland: voivodeship (NAME1) filled in every year (1990-1997 with the 49 voivodeships of 1975-1998), powiat (NAME2) filled for 2011 and 2015 Sejm. Before 1999 there were no powiats; 2015 presidential keeps NAME2 empty.
- Poland 2015 presidential: polling districts of eight pairs of same-named gminas in one voivodeship (e.g. two gm. Adamów in lubelskie) now have their gmina code; in the second round they had been merged in pairs (70 units -> 114 polling districts, votes unchanged).
- Poland 1990 presidential: five polling-district numbers used twice within a gmina are now told apart by the source's 7-digit code in NAME4 (e.g. "1 (0754995)").
- Portugal: votes cast abroad added, one unit per consular post with no location (`special_type` "Abroad", NAME1 "Estrangeiro", NAME2 "Europa"/"Fora da Europa"): legislative 2009 (21,552 votes), 2011 (28,102), 2015 (25,098), 2019 (119,668), 2022 (249,697), 2024 (209,327), 2025 (237,422); presidential 2011 (12,410), 2016 (13,949), 2021 (28,788). Earlier elections' source files exclude the emigration circles, and 2026 abroad results are not yet included.
- Portugal: 1991 legislative election added (concelho level, as the other elections before 2001; 5,563,094 votes).
- Portugal: lists that stood in only some districts had lost most of their votes; restored: 2002 B.E.-UDP 53 -> 3,934 and PNR 812 -> 3,962, 2005 PDA 382 -> 1,603, 2009 MPT 153 -> 3,240 and PTP 1,012 -> 4,789.
- Portugal: each parish now has one name per election (about 20 parishes per year had two spellings, e.g. "Carvalhas"/"Carvalhos", "Serpins *)").
- Portugal 2025 legislative: the Democratic Alliance no longer has a second, empty row in every parish (its mainland and Azores lists were both listed everywhere).
- Romania: county names now use the standard Romanian comma-below letters (ș, ț) in every year. Bucharest is "Municipiul București" in every year, with its sector in NAME2 ("București Sectorul 1" ... 6), and abroad is "Străinătate" in every year (2016 said "Diaspora"). Regions now join across elections.
- Saint Lucia: candidate surnames are cleaned and spelled the same way in 2021 and 2025. Incumbent "+" markers are removed and names are corrected, e.g. Chastanet, Stanislas, London, Flood-Beaubrun, Jean Baptiste. Votes are unchanged.
- Samoa 2025: the parties TPRRP and CDRP now carry their full names (Tumua ma Pule Reform Republican Party; Constitution Democracy Republic Party), with the abbreviation in `party_b`.
- **Slovenia**: 2026 legislative: added the 26,762 votes the okraj commissions counted outside polling stations (postal, abroad, OMNIA, special register), one row per okraj and list without geometry; the contest and every list now equal DVK's final result (1,179,769 valid votes).
- **Slovenia**: 2022 presidential: electoral units "Ljubljana Bežigrad" and "Ljubljana Center" renamed "Ljubljana-Bežigrad" and "Ljubljana-Center", as in every other contest.
- **Solomon Islands**: North East Guadalcanal now has its own polygon and point in every year (2006-2019); it had carried North West Guadalcanal's.
- **Sri Lanka**: 2020 parliamentary: Bentara-Elpitiya polling division (61,605 votes) restored as its own unit with its own polygon; it had been filed as a second copy of Balapitiya.
- **Suriname**: 2025: new NAME4 column holds the stembureau (polling-station) number, so each of the 673 stations is its own unit with its own total_votes; stations sharing a building were indistinguishable before.
- **Sweden**: 2002: each municipal vote pool's total_votes is now its own sum (e.g. Stockholm 8,555); since 2026-11-13 all 290 pools had carried the national pool total, 69,135.
- Switzerland 1971-2011: the canton (NAME1, NAME1_b) is now filled for the 7,341 communes and abroad units that had none (communes merged away before 2015; 8-9% of each election's votes 1971-2003), from the BFS historicized commune register, so canton totals are complete.
- Taiwan 2004 presidential: 27 polling stations serving several villages were listed once per village with the full station result; each now appears once (village names joined), removing 28,947 double-counted votes so the contest equals the CEC total (12,914,422).
- Taiwan 1996 and 2004 presidential: total_votes and turnout for the two 東區 東山里 stations (Chiayi City and Hsinchu City) no longer combine both cities' stations.
- **Timor-Leste**: 2018: the postos Dom Aleixo (53,482 votes) and Zumalai (7,358) now sit under their own municipalities, Dili and Cova Lima, instead of Liquiçá and Ainaro.
- Uganda 2021: district, constituency, sub-county and parish names (NAME1-NAME4), missing from every row, are filled from the UEDP 2016 station file (2016 boundaries); 157 stations in merged parishes keep the parish name blank.
- **Vanuatu**: the Southern Islands constituency (Erromango, Aniwa, Futuna, Aneityum) now has its own polygon in every year; it had the whole Tafea province including Tanna (2012-2025) or lacked Erromango (2002, 2004).
- **Vanuatu**: one name per constituency across years: Banks-Torres (was "Banks And Torres" in 2002), Malo-Aore (was "Maloiaore" in 2004), Southern Islands (was "Erromango, Aniwa, Futuna, Aneitymn" in 2002/2004 and "Southern Outer Islands" in 2012/2016).
- **Vanuatu**: 2016: two candidates coded Independent now carry their parties, Natatok Party (593 votes) and Friend Melanesian Party (761).
- Venezuela 2013: Nueva Esparta and Delta Amacuro are spelled out (were "Nva.esparta"/"Nueva Esparta" and "Delta Amac"); ñ restored in place names where the source wrote "#" or a replacement character (e.g. Cedeño, Peñalver).
- Venezuela 2013: abroad mesas (60,662 votes) now carry the country (NAME2) and consulate city (NAME3) and special_type "Abroad"; mesas of different consulates in one country no longer share a key.
- Zimbabwe 2018: polling stations of urban councils, town boards and local boards (1,317 stations, 15% of the vote) are now drawn on their own ward polygon instead of the rural-council ward with the same number; Harare ward 1 (104 stations, 75,025 votes) is no longer Missing. Geometry is now 100% ward level.
- Ecuador: legislative now covers every tier, labelled in `special_type` ("National list", "Provincial list", "Provincial district list"; 2002/2006 "Provincial deputies"); added the 2002 and 2006 National Congress, the 2017 Assembly, and the provincial and district lists of 2009-2025 (746,151 rows). Earlier legislative rows were the national list only, unlabelled. Assembly members abroad are "Provincial list" rows with `special_type_b` "Abroad".
- Ecuador: legislative votes are CNE candidate preference marks (open lists 2002-2017: a list vote counts once for every candidate on the list), so party sums can exceed valid ballots; never add tiers together. 2009 national-list votes now include list (plancha) votes: 10,078,882 -> 64,463,992, CNE's published total.
- Ecuador: `evp` holds CNE "sufragantes" (ballots cast), not registered electors, where it is filled (2017 second round, 2021-2025); `turnout_evp` there is valid votes over ballots cast.
- France: polling stations whose official code contains a letter (e.g. Montbéliard "A11", Toulouse "49A"; 2002-2012 and 2024) now have their station code; before, every such station in a commune shared an empty code. In 2024 their first-round total votes are now each station's own total, and 41 of them now have the polling-station area that the other 2024 stations already had
- Hong Kong 2016: Kowloon West, Kowloon East, New Territories West and New Territories East now have their counting stations as separate units with REO codes and names (565 stations instead of 104); votes unchanged.
- Hong Kong 2016 and 2021: Station points are now the REO's official polling-station coordinates (all 1,221 stations) instead of Google geocodes, and Thiessen cells are clipped to each geographical constituency's official boundary. Misplaced-ballot counts (2016) and the boundary-control-point and central stations (2021) have no cell.
- India: fixed station numbering in two Odisha 2019 assembly segments to match the Election Commission's Form 20. In Brajarajnagar, an empty station was removed and stations 11 to 257 were renumbered (they had been off by one). In Patnagarh, four station numbers and nine stations' votes were corrected (+236 votes, now equal to the official count).
- India 2024: removed stray spaces from 147 assembly segment names (e.g. "Khair "), so they now match 2019. The two Andhra Pradesh segments both named Gannavaram are now "Gannavaram, East Godavari" and "Gannavaram, Krishna", as in 2019.
- Japan: 2012, 2014, 2017, 2021, 2024 and 2026 now use the official municipal boundaries in force at each election (MLIT N03), as 2009 already did. Same-named wards of different cities no longer share one polygon (Osaka and Sakai 北区/西区, Yokohama and Sagamihara 南区/緑区 had Sapporo's or Saitama's), Tokyo's special wards are no longer shifted, and 越前町 (Fukui) has a polygon in 2024 and 2026. Votes and rows are unchanged
- Mexico 2024 presidential: votes of the 2,724 extraordinary contiguous casillas (were merged into their extraordinaria, 76,089 votes lost) and of Mexicans abroad (182,462 votes, one Missing-geometry unit per state, NAME5 "M" as in 2018) restored; totals now equal INE's cómputos (58,631,926).
- Mexico: 1994 presidential election added (95,509 casillas, 34,233,285 votes, IFE official totals; no geometry, like 1994 lower house).
- Mexico: 2024 lower house (diputados MR) added (170,465 casillas, 56,823,281 votes; Thiessen cells of the 2024 presidential casillas).
- New Zealand: the party vote of every election from 1996 to 2023 now includes the votes that were not cast at an ordinary voting place: special votes, overseas votes, hospital votes, advance votes reported by electorate (up to 2014), postal votes and the votes of mobile teams. They are listed under their electorate with no location and labelled in `special_type_b` ("Special Voting", "Abroad", "Advance Voting", "Hospital", "Postal"). Every electorate now matches the Electoral Commission's totals (2023: 2,851,211 party votes, up from 2,245,860; 2014: 2,405,622, up from 1,475,722). The exception is 2020, which is 377 votes short at five voting places. Four voting places that had been left out are restored, among them Wellington's Overseas Terminal in 2005 and 2008
- Philippines 2022: 47 precincts that were counted twice in the presidential race now appear once; their House and party-list results now sit under the right precinct (they had been filed under a neighbouring precinct's ID)
- Philippines 2022: of the 2,358 precincts added in 1.5 for the presidential race only, 204 now have party-list results and 19 have House results, taken from an earlier copy of the COMELEC results site and from COMELEC's municipal canvass; House results are still missing for 2,292 precincts (party list for 2,107) because no local copy of the source holds them
- Russia 2024 presidential: 130 polling stations (104,422 votes) missing from the March-20 source snapshot were added from the CEC station table. 99 have locations and the rest are Missing; 9 are abroad and 6 are ship commissions. 2024 now has 91,946 stations and matches the CEC station table outside the occupied Ukrainian regions, where the CEC publishes no station results.
- Russia 2024: the 7 Baikonur stations are flagged special_type "Other" (NAME1_b "Baikonur") instead of "Abroad", as in other years.
- South Korea 2024 legislative: out-of-district early votes (관외사전투표), home/ship votes and overseas votes were missing; added (constituency +3,313,093 votes, PR +3,246,390). Totals now match NEC except misplaced ballots (constituency 29,232,308; PR 28,344,258).
- South Korea 2024 legislative constituency: 12,231 rows (1,565,392 votes) carried another district's party labels (every district was labelled with Jongno's ballot); relabelled from each district's own ballot. Independents and the Progressive Party now appear in 2024.
- South Korea legislative constituency rows 2004-2024: new `candidate` column (candidate name in Hangul, from NEC); multiple independents in one unit are now distinguishable (filled on 99.98% of rows).
- South Korea 2002 and 2007 presidential: province (NAME1) taken from the polling unit rather than its geocode (was missing on 19,674 / 19,700 rows and wrong on 5,076 / 7,460 rows); 2002 names such as "중구(서울)" are now "중구"; 2007 absentee rows' total_votes no longer sum namesake districts.
- South Korea: NAME1_raw in Unicode NFC in every year (2008 had two polygon rows per station); district-name typos fixed (2008 "홍청군", "정성군", spaced city names; 2020 "군창군", "홍성군횡성군…").
- United States of America 2020: added Arizona's 14 Navajo County precincts, which were missing (51,767 presidential votes; Arizona now has 1,489 precincts).
- United States of America 2016/2020: precincts that shared a name and had been merged into one unit are now separate units with their own polygon and votes: Pennsylvania 2016 (49 units become 98 precincts), Pennsylvania 2020 (52 become 104) and Minnesota 2016 (4 become 8). They are told apart by `NAME3_b` (PA VTD code) or `NAME3_c` (MN VTD ID). State totals are unchanged, and `reg`/`turnout_reg` are empty for the split units.
- Russia: the 2012 presidential election now includes 3,647 polling stations that were missing (stations abroad, Baikonur and 3,262 in Russia; 1.49 million votes); totals now match the Central Election Commission (70,864,974 votes). 94 Moscow Oblast stations that had been labelled as Moscow city are back in Moscow Oblast
- Russia: polling stations abroad are now marked as abroad in 2016 and 2021, and the territorial commission (NAME2) is now filled in 2021 and 2024
- Russia: the 2000 presidential election still lacks Chechnya, Yakutia and some other territories (2.9 million registered voters), for which no station-level results are published
- Germany: the 1998-2017 elections now include both ballots (first and second vote); only one had been included for each year (1998's first vote is by municipality)
- Germany: each polling district is now its own row; districts that shared a code (joint postal-vote districts) are no longer added together, and two new columns hold the Verbandsgemeinde (NAME4_c) and the constituency number (NAME5_b)
- Germany: municipality areas now come from the boundaries in force on election day, so municipalities merged later in the election year now have an area; geometry_level is now the municipality level (4). Berlin and Hamburg rows name the city in NAME4; the Berlin 2021 districts whose result was annulled and rerun on 11 February 2024 are marked in special_type_c
- Germany: party names corrected ("Human Environment Animal Protection" in 2017, "From Now… Democracy by Referendum" in 2009-2021)
- Japan: proportional-representation totals for 2009 now match the Ministry of Internal Affairs (Niigata had included 2017 votes; Tochigi had been missing the Democratic Party, Social Democratic Party and Happiness Realization Party); 2017 Niigata is no longer counted twice, and 2017 Fukui 1 and three 2021 districts no longer include subtotal rows or non-candidates. All years now match the Ministry's totals
- Japan: single-member district rows now name the candidate (new `candidate` column), so independents in the same district are separate rows; party labels harmonised (New Party Kunimori, People's New Party, one spelling for independents) and the parties of 2021 Fukuoka 4 and Kagoshima 3 corrected
- Japan: 2009 now uses the municipal boundaries in force at that election
- Philippines 2022: in about 1,750 precincts the votes had been attached to a neighbouring precinct; each precinct now carries its own results (all contests). 2,358 missing precincts are added for the presidential race (1.15 million votes)
- Philippines 2025: polling places in Metro Manila and Maguindanao del Norte and del Sur now have locations (they had none)
- France: the 2002, 2007, 2012 and 2017 results now have their commune areas in the polygon files; they had been published with empty areas
- France: the 2024 legislative election now includes every candidate; candidates listed ninth or later on a polling station's results (and the fourth candidate in second-round three-way races) had been left out, about 1 million first-round votes. Totals now match the Ministry of the Interior
- France: commune names in 2002-2012 keep their accents (L'Abergement-Clémenciat, not L'Abergement-Clmenciat); Corsica and the overseas departments are no longer marked as votes cast abroad in 2002-2012; in 2022 and 2024 the overseas departments and French residents abroad have their own codes (ZA-ZX, ZZ) instead of "97"
- Brazil: municipality names in 2006 and 2010 are now written without accents, as in every other year, so they match across elections; two municipalities spelled two ways in 2002 now have one spelling each
- Brazil: in 2010, votes cast in transit (by voters away from home, in state capitals) are now listed under their capital and marked as transit votes (special_type "Transit"); they had no state ("unknown")
- Brazil: three 2026 polling places on the coast or the Uruguay border now have areas; they had a location but no area. Votes are unchanged
- Indonesia: the 2024 presidential election is now included at polling-station (TPS) level, from the election commission's Sirekap provisional count; it holds about 84% of the official vote (stations missing from Sirekap are not included), and votes cast abroad are marked
- Indonesia: villages are now placed on the official 2020 village boundaries by name; village locations that shared one area with other villages or lay in the wrong regency have been removed (2019 located share of votes 86-87%). Votes are unchanged
- United Kingdom: the Speaker's votes (Martin 2001/2005, Bercow 2010-2017, Hoyle 2019/2024) are now labelled "Speaker" instead of Labour or Conservative
- United Kingdom: Northern Ireland's 2001 and 2005 results now use the 1995 Westminster constituencies in force then; 2001 Northern Ireland had no location and 2005 used the post-2010 boundaries
- Argentina: the 2013 and 2021 national deputy elections are now included (polling-table results, no locations, like 2011-2019); circuit and table codes now have the same zero-padding in every year
- Canada: the 2008 election now includes British Columbia, Yukon, the Northwest Territories and Nunavut, which were missing (1.83 million votes); 2000 riding names now come from that election's own list (each district number had carried several riding names); 2025 polling divisions now have their names
- Uruguay: the presidential runoffs (2014, 2019, 2024) are now their own contest (Presidential, Second Round); they had been merged with the first-round vote. Candidate names with two surnames are now complete (LACALLE POU, MANINI RÍOS, PÉREZ BANCHERO)
- South Korea: presidential candidates are now written surname first (ROH, Moo-hyun rather than MOO-HYUN, Roh); district names in 2012, 2016 and 2020 now use the standard Hangul encoding, so they match other years; "Millennium Democratic Party" spelling corrected
- South Africa: votes cast abroad are now included (2009, 2014, 2019, 2024; e.g. 39,084 in 2024), and 19 voting districts missing from 2019 because commas in their station names broke the source file are restored (24,335 votes)
- Botswana: the 2014 election was re-read from the electoral commission's results. Votes had been attached to the wrong candidates in some constituencies, each row's total equalled that candidate's own votes, and registered voters were wrong; totals now match the commission (BDP 320,647)
- Zambia: the 2021 presidential election now includes Mandevu constituency, which was missing; national totals now match the official results
- Myanmar: the eight Naypyitaw constituencies and Seikkan now have their township areas in 2015 (they had no location)
- Afghanistan: in 2018, candidates for the Kuchi and the Sikh and Hindu seats are now labelled (special_type), and each polling station's total counts each ballot separately (they had been added together with the general ballot)
- Australia: informal ballots no longer appear as a party, and are no longer counted in totals; candidates listed without a party (16,233 votes in 2004-2022) are now included as independents
- Mexico: Cuauhtémoc Cárdenas is now named as the 2000 Alianza por México candidate (the rows said Felipe Calderón), and presidential candidates with two surnames are named in full (López Obrador, Peña Nieto, Vázquez Mota and others)
- Turkey: the legislative elections (2011, June and November 2015, 2018, 2023) now include votes for independent candidates, and for 2018 and 2023 the ballots cast for an alliance without choosing a party, which had been left out (2011 alone was missing 2.8 million votes). Totals now match the Supreme Election Council's in-country results
- Turkey: Bursa was counted twice in the 2018 and 2023 legislative elections; each ballot box is now counted once, under its own Bursa district
- Turkey: place and candidate names now use Turkish spelling (Siirt, Recep Tayyip Erdoğan, Kemal Kılıçdaroğlu instead of "Si̇i̇rt", "Tayyi̇p", "Kiliçdaroğlu"); Muharrem İnce's 2018 party is now CHP, not the Homeland Party he founded in 2021
- Ireland: Dún Laoghaire was counted twice in the 2016 and 2020 general elections; it is now counted once. Registered voters for 2016 now come from the 2016 electorate (they had been the 2020 figures, and missing for Laois and Offaly)
- Restored the polling station locations and areas that earlier v2.0 changes had removed from whole elections because they could not be confirmed against an outside source: Greece (2012-2023), Bosnia and Herzegovina (2018, 2022), Georgia (2012), Albania (2021, 2025), Kosovo (2017-2026), Montenegro (2020, 2023), Serbia (2017), Israel (2006-2022), Dominica, El Salvador, Honduras, Guatemala, the Dominican Republic, Senegal, Cyprus, Guyana, Lebanon, Bhutan, Costa Rica (2018, 2022), Tunisia (2014), Armenia (2012, 2013, 2026), Jamaica (2007, 2025), Slovenia (2012, 2014) and Romania (2014). Official coordinates and checked locations from those changes are kept. Only stations whose own location is wrong now have none: those placed more than 1 km outside their own municipality, those on a known placeholder point (such as the centre of the country), and those sharing one point with stations of other municipalities. Areas were redrawn around the remaining locations. Votes are unchanged
- Located share of votes after this check: Greece 89-93%, Bosnia and Herzegovina 74-76%, Georgia 2012 28% (most of its stations had been placed at the centre of the country or in another municipality), Albania 92-93%, Kosovo 87-99%, Montenegro 91-99%, Serbia 2017 97%, Israel 76-89%, Dominica 92-94%, El Salvador 76-85%, Honduras 95%, Guatemala 93%, the Dominican Republic 93-97%, Senegal 91% (its 19 départements without polling stations again have their département areas), Cyprus 96-97%, Guyana 94-98%, Lebanon 77-78%, Bhutan 63%, Costa Rica 99-100%, Tunisia 96%, Armenia 2012 and 2026 98-99%, Jamaica 2007 and 2025 96-99%, Slovenia 87-90%, Romania 2014 99%
- Checked the polling place locations in the Dominican Republic's elections (2002-2024), which had been geocoded from place names and often shared a point with other places; see the restored locations above. Votes are unchanged
- Checked the polling place locations in Senegal's 2024 legislative election, which had been geocoded from place names; see the restored locations above. The election authorities publish no coordinates. Votes are unchanged
- Checked the voting centre locations in Guatemala's 2023 elections, which had been geocoded from centre names; see the restored locations above. The Supreme Electoral Tribunal publishes no coordinates. Votes are unchanged
- Checked the voting centre locations in Costa Rica's 2018 and 2022 elections against mapped venues in each canton; see the restored locations above. The Supreme Electoral Tribunal publishes no centre coordinates. Votes are unchanged
- Trinidad and Tobago's 2015 and 2020 elections now use the constituency boundaries in force at each election, from the Elections and Boundaries Commission's own maps; both had used the 2015 boundaries, so the 2020 results for Laventille and four other constituencies were drawn on outdated areas. The 2025 election still has no boundaries: the old map does not match the 2024 boundaries (five constituencies were redrawn and renamed), and the Commission has published no map of them. Votes are unchanged
- Armenia's 2018 and 2021 polling stations now sit at the Central Electoral Commission's own coordinates, with new areas drawn around them; rural stations had been placed on village centres. 2012, 2013 and 2026 also use the Commission's coordinates where they match and otherwise keep their checked location (they had first been removed). Votes are unchanged
- Checked the polling station locations in Bhutan's 2018 National Assembly election; only 63% of votes have a location, and the Election Commission publishes no coordinates; see above. Votes are unchanged
- Checked the polling station locations in Guyana's 2015 and 2025 elections and Lebanon's 2018 and 2022 elections, which had been geocoded from venue or village names; see the restored locations above. Neither election authority publishes station coordinates. Votes are unchanged
- Checked the voting centre locations in El Salvador's 2014-2021 elections, which had been geocoded from centre names; see the restored locations above. The Supreme Electoral Tribunal publishes no coordinates. Votes are unchanged
- Checked the polling centre locations in Cyprus's elections (2001-2026), which had been geocoded from venue names; see the restored locations above. The Ministry of Interior publishes no coordinates. Votes are unchanged
- Checked the voting centre locations in Honduras's 2021 elections, which had been geocoded from centre names; see the restored locations above. The National Electoral Council publishes no coordinates. Votes are unchanged
- Checked the polling station locations in Dominica's 2014, 2019 and 2022 elections, which had been geocoded from building names; see the restored locations above. The Electoral Office publishes no coordinates. Votes are unchanged
- Tunisia's 2014 presidential polling centres now sit at the electoral commission's own coordinates (2024 list) where the centre's name matches, and otherwise keep their checked location; see above. Votes are unchanged
- Jamaica's 2011, 2016 and 2020 polling stations now sit at the Electoral Office of Jamaica's own polling-location coordinates, with new areas drawn around them; they had been geocoded from venue names, and many venues shared one point. 2007 and 2025 also use the official locations where they match and otherwise keep their checked location (they had first been removed). Votes are unchanged
- Checked the polling station locations in Israel's Knesset elections (2006-2022) against the Central Elections Committee's station addresses; stations placed at a verified street address keep it, and the others keep their location unless it is wrong; see above. Votes are unchanged
- Senegal's 2024 legislative election now covers all 46 départements: the 27 that had polling stations were re-read from the official results and gain the smaller lists' missing votes, and the other 19 are added as département totals from the Constitutional Council (3,513,031 votes cast in Senegal, up from 2,184,241). Votes cast abroad are still not included
- Nepal's 2017 and 2022 House of Representatives elections now come from the Election Commission's results, with every candidate and all 165 constituencies (2017: 10,045,474 votes); they had come from Wikipedia, with minor candidates grouped as "Others" and some constituencies missing
- Restored eight party results in Sri Lanka's 2020 parliamentary election that had been lost when reading the official sheets, among them the Sri Lanka Podujana Peramuna in Kesbewa, Kotte, Ratgama, Hakmana and Nuwara Eliya's postal votes; party totals now match the Election Commission's
- Papua New Guinea: removed invalid ballots that had been counted as votes with no party, empty rows for the failed 2002 Southern Highlands elections and four 1992 Goroka rows that held vote shares instead of votes; the count labels now say "First Preferences" and "After preferences" (2007-2017) instead of rounds, and 1987-2002 single counts carry no round label
- Vanuatu's 2020 candidates of smaller parties (for example in Maewo, Shepherds and Torres) had been labelled independents and now carry their party
- Label fixes: Solomon Islands 2006 candidates with no recorded party are now "unknown" rather than Independent; Cabo Verde's 2021 constituencies and municipalities now have their correct full names; Costa Rica party name typos; Guatemala's congressional votes marked as the national list; Luxembourg's Habscht and Préizerdaul; Kyrgyzstan Party; Armenia's Republican Party of Armenia; Abidjan in Ivory Coast; two party names in Trinidad and Tobago
- The Dominican Republic's 2002, 2006 and 2010 congressional elections also contained the municipal ballot cast the same day, roughly doubling their votes; they now hold the congressional ballot only, and party totals match the Central Electoral Board's
- Removed two duplicate candidate rows with zero votes from Ghana's parliamentary elections (Ekumfi 2020, Lower West Akim 2024)
- Lithuania's 2024 presidential election now uses the Central Electoral Commission's own May 2024 boundaries for 11 polling districts whose boundaries changed before the October 2024 map that had been used (among them Raseiniai 9 and 10 and Vilnius 159)
- Lebanon's 2022 election was missing six lists, among them the Amal-Hezbollah list in Baalbek-Hermel and Beirut Madinati, and now has all lists in every polling station (1,874,675 votes, up from 1,689,784)
- Bhutan's 2018 National Assembly results were the primary round and are now labelled "Primary Round"; added the general round of 18 October 2018 (313,129 votes) by polling station, with postal votes by constituency. Corrected one polling station's People's Democratic Party count (23 to 231), so the party's total matches the Election Commission's
- Belize's 1984-2003 elections now use the division boundaries in force at the time, from the Elections and Boundaries Department's own maps. They had used today's 31 divisions, so Belize Rural South (1984, 1989), Cayo North and Cayo South (1984-2003) were drawn without the areas later split off into Belize Rural Central, Cayo North East and Belmopan
- Iceland's 2004, 2012, 2016 and 2020 presidential results now carry their constituency boundaries and points; they had been labelled as mapped but had no geometry
- Guyana's 2025 general election was missing the Lower Corentyne sub-district of Region 6 (22,503 votes), for which the Guyana Elections Commission publishes no box-by-box results; it is now included as one sub-district total without a location, and the election totals 438,472 valid votes (official 438,468). Registered voters had been inflated where several divisions share a polling station and are now each station's own electorate
- Slovakia's 2016-2024 polling districts now carry their municipality's official boundary for the election year (Eurostat GISCO), as the 2002-2012 elections already did. They had areas drawn around one point per municipality, but about half of all municipalities shared a point with another town (up to 88 villages on Rimavská Sobota), so their areas were merged. Votes are unchanged
- Checked the polling station locations in Montenegro's 2020 and 2023 parliamentary elections, which had been geocoded from station names; see the restored locations above. The State Election Commission publishes no station coordinates. Votes are unchanged
- Checked the polling station locations in Serbia's 2017 presidential election, the only Serbian election that has them, against each station's address; stations at a verified address keep it; see above. Votes are unchanged
- Checked the polling centre locations in Albania's 2021 and 2025 parliamentary elections against each centre's address; see the restored locations above. The Central Election Commission publishes no centre coordinates. Votes are unchanged
- Kosovo's polling centres (2017, 2019, 2021, February and December 2025, June 2026) now sit at the Central Election Commission's own centre coordinates where the centre matches its published lists; the other centres keep their location, except those placed on a municipality's centre or on the commission's shared Rahovec point. Votes are unchanged
- Serbia's 2012 results labelled as the presidential first round were the parliamentary election held the same day, and are now labelled as the parliamentary election, with the names of the 18 lists. Added the real first round of the 2012 presidential election (3,733,992 votes; Boris Tadić 989,454, Tomislav Nikolić 979,216). Labelled the first round of the September 2002 presidential election, and labelled votes cast abroad and in prisons in every election from 2004. Districts (`NAME1`) now follow each municipality's code: many municipalities, all units abroad and all prisons had been filed under the Nišava district, among them most of 2012. Corrected "Timoslav" to "Tomislav" Nikolić and restored the municipality names Veliko Gradište and Stari Grad and the district name Severnobački okrug. Gave Kragujevac and Niš their municipality codes where they had none, and separated the Palilula municipalities of Belgrade and Niš, whose codes had been swapped in 2014, 2016 and 2020
- Added the votes cast abroad to Italy's Chamber of Deputies elections from 2006 to 2022, by country of residence (between 971,152 and 1,123,429 votes per election), labelled "Abroad" in the new `special_type_b` column and with no location
- Corrected Ukraine's 2019 results against the Central Election Commission's polling station records. In 15 polling stations the party-list votes had been assigned to the wrong parties, and in 11 the number of registered voters was wrong. Poroshenko's runoff total now matches the official 4,522,450. Removed four polling stations whose results the Commission annulled, and filled in the region of polling stations that had none. The English names of the Social Justice and Patriot parties had been swapped
- Labelled the postal votes cast from abroad in Slovakia's 2016, 2020 and 2023 parliamentary elections as "Abroad" in `special_type_b`
- Labelled Austria's 2008 postal votes counted by district as postal votes in `special_type`, as they are in every other year
- North Macedonia's 2024 special polling units for prisoners, care-home residents and voters ill at home are now labelled "Special Voting" in `special_type_b` and filed under their electoral unit; they had been labelled as votes cast abroad. Gordana Siljanovska-Davkova's name is now spelled correctly. 86 polling stations in Aerodrom now carry their own settlement, Skopje - Aerodrom, instead of Kisela Voda, and the municipality codes in `NAME2_c` are the same in the presidential and parliamentary elections. Votes are unchanged
- Rebuilt Montenegro's 2020 parliamentary election from the State Election Commission's final results by polling station. About a third of stations had been missing, among them all of Tuzi and most of Podgorica, so the election had 219,041 of its 409,393 valid votes; it now matches the official count for every list (for example the Democratic Party of Socialists, 143,515). Stations that cannot be placed have no location (92% of votes are located). Prison polling stations in 2020 and 2023 are now labelled "Prison" in `special_type`, with their region and no location
- Added the second round of Poland's 2020 presidential election (20,458,480 votes), on the same polling districts as the first round. Restored four committees to the 2019 Sejm election that had no votes, among them the German Minority (32,094 votes), so its total is now 18,469,909. The 2019 list of the Nonpartisans and Local Government Activists had been labelled as the German Minority. Filled the 2023 Sejm committee names in `party_b`, corrected "Patia Kobiet" to "Partia Kobiet" in 2007, wrote the municipality (gmina) codes in `NAME3_b` with their leading zeros in every election, and added them to the 2000, 2010 and 2015 presidential elections
- Austria's regional names now follow each municipality's code in every election: `NAME1` is the state, `NAME3` the district and `NAME2` the regional electoral district (Regionalwahlkreis). Many districts had been filed under the wrong regional district (for example Eisenstadt under "Burgenland Süd") and postal-vote rows under unrelated names. Rebuilt Austria's 2002 parliamentary election from the Interior Ministry's results: the statutory cities, Vienna and the whole state of Salzburg had been missing and postal votes counted twice, so the results now match the official count for every party (for example the Freedom Party, 491,328 votes). Restored the umlauts in party abbreviations from 2013 on (for example "ÖVP" rather than "VP") and corrected "MATIN" to "MARTIN" in 2006. Added municipality boundaries to the 2002, 2006 and 2008 parliamentary elections, which had none, and moved the 2010 presidential election to the 2011 municipal map; municipalities whose boundaries changed between the election and 2011 have no location. 91-99.7% of votes are located
- Added municipality boundaries to Switzerland's National Council elections from 1971 to 2007 (except 1991), which had none, from the Federal Statistical Office's historical municipal boundaries in force on each election day: 97-99.7% of votes are located. Results reported for several municipalities together, or for a municipality whose territory changed later, have no location. Votes are unchanged
- Finland's municipality boundaries in 2015, 2018, 2023 and 2024 now follow the official municipal division of each election year; they had been taken from older maps, so municipalities merged since (for example Kankaanpää with Honkajoki and Nurmes with Valtimo) were drawn without the merged area. In 2019, voting districts whose results include a neighbouring district (for example Österhankmo with Köklot) now cover both districts, and the absorbed districts, which report no votes, have no location. Votes are unchanged
- Italy's municipality boundaries are now matched by exact name to the official ISTAT map in force at each Chamber of Deputies election; a looser name match had given some municipalities a different municipality's boundary (for example Garniga in 2001 and Monte Grimano in 2008). Added municipality boundaries to the 1992, 1994 and 1996 elections, which had none, and to most of the 2001 cities divided between constituencies. More than 99.5% of votes are now located in every election from 1992 to 2022. Votes are unchanged
- Gave 8 union parishes in Barcelos, Portugal, their official codes and their own boundaries: in 2015-2024 they had shared the code "0000NA" with no location, and in 2026 7 of them had the code and boundary of only one of their former parishes. Restored the same 8 parishes to the 2025 legislative election, where they were missing (11,023 votes)
- Gave Slovenia's polling stations their electoral district (okraj) code in `NAME2_b` for 2012-2022. Several districts share a name (seven are called Maribor), so their stations had been indistinguishable and looked like duplicate rows. Ordinary polling stations housed in post offices are no longer labelled postal votes and are placed by their street address, and special stations (the special register, cross-district and postal ballots) no longer have a location; polygons around them were redrawn. Restored the national postal, abroad and cross-district votes to the 2017 presidential election (2,802 votes in the first round, 1,425 in the second), which now matches the official result
- Added party names to Taiwan's 1995, 1998, 2001 and 2004 Legislative Yuan elections, from the Central Election Commission's candidate files; every candidate had been labelled "unknown". Also gave 925 votes in Taipei's 1st district in 2004 back to the Taiwan Independence Party candidate Chen Chien-ming, which had been counted for another candidate, and filled the township name (`NAME2`), which was blank in the 2008, 2012 and 2016 legislative elections. Vote totals are unchanged
- Corrected the native name of Partiet De Kristne in Norway: "De Kristne" in 2013 and "Partiet De Kristne" in 2017 and 2021, where the dataset had used its later name, "Konservativt"; from 2025 the party appears in English as "Conservative"
- Added India's 2024 Lok Sabha election from the Election Commission's polling station results (Form 20): 1,018,010 polling stations and 619.1 million votes. 975,197 stations have a location. 238,363 of these come from government station locations, and 713,161 are inferred from the station's position in its assembly segment's station list (`geometry_type_b` "Inferred"). The rest take a matched 2019 location. All other stations are Missing
- Replaced the polling station locations in the Netherlands' Tweede Kamer elections. About 15% of stations in 2010, 2012 and 2021, and about 5% in 2023 and 2025, had been placed outside their own municipality, some by over 100 km. Stations now take the government's official station coordinates (WaarIsMijnStemlokaal) in 2021, 2023 and 2025. Otherwise they are placed by their postcode or street address, by the same venue in the municipality's official station lists of other elections (2014-2026), by a named venue in the ESRI address database, or, in 2010-2021, keep their old location if it lies inside their municipality. Every location now lies in or within 1 km of the station's municipality. A location shared by three or more different venues is treated as a placeholder. Stations that cannot be placed are Missing, as are postal and abroad votes. Located votes: 2010 93%, 2012 97%, 2021 96%, 2023 and 2025 99%. Votes are unchanged
- Upgraded the Netherlands' 2017 Tweede Kamer election from municipality-level to polling station-level, using the Electoral Council's per-station results: 8,495 stations in 340 municipalities, with 96% of station votes located. The other 48 municipalities and the three Caribbean islands stay at municipality level. Their per-station results were unavailable, unreadable, differed from the official municipal count, or named stations only by number. In The Hague, the postal votes of voters abroad are one row without a location. Municipal and national totals are unchanged
- Added polling station locations to Israel's 2006, 2013, 2015, April 2019, September 2019 and 2022 Knesset elections, which had none, using the Central Elections Committee's station addresses. Between 83% and 91% of stations in each election now have a polygon. The 2009 election still has no locations, because no list of its station addresses survives. Stations in West Bank settlements fall outside the Israel boundary used to draw the polygons, so in every year they are now Missing with their coordinates kept; they had been labelled Thiessen with an empty polygon. Also gave the two halves of split polling stations in 2006, 2009 and 2015 their own station numbers, where they had shared one. Votes are unchanged
- Added Moldova's 2019 single-member district votes (51 districts, 1,379,930 votes, matching the Central Electoral Commission's district results), with candidate names; the 2019 party-list votes are now labelled "National List". Renamed "Uta Uta Transnistria" to "UTA Transnistria" in 2019-2024
- Added the second-round votes of Hungary's 2002, 2006 and 2010 parliamentary elections in the single-member districts, which match the National Election Office's district results; first and second rounds are now labelled in `special_type_b` and `round`. Added candidate names to the 2002 and 2006 single-member district results, which had none. Budapest's districts are now named the same way in every year ("Budapest III. Kerület")
- Added the second round of Romania's 2025 presidential election (11,504,848 votes in 19,944 polling stations). Romania's 2024 parliamentary results, labelled as the Chamber of Deputies, are the Senate results and are now labelled "Legislative (upper house)". Corrected Marcel Ciolacu's name (it read "Giolacu") and used "Save Romania Union" throughout, removed a stray "-voturi" from the 2024 parliamentary party names, and gave Bucharest the same name and code in the 2024 presidential election as in the parliamentary one
- Labelled the votes for Colombia's indigenous and Afro-descendant seats in the Chamber of Representatives (2018 and 2026) in `special_type`; they had been mixed in with the departmental lists, and in 2018 a party that ran in two of them at one polling table had a single row. Removed doubled quotation marks from party and polling-place names, and wrote out Norte de Santander in full. Votes are unchanged
- Used one English name, "Freedom and Justice", for Lithuania's Laisvė ir teisingumas party in 2020 and 2024
- Added the votes cast abroad to Estonia's 2019 Riigikogu election, on paper (2,078) and online (4,343), so the total now matches the official 561,141; they had been missing. Spelled the Estonian names of Isamaa, the United Left Party and independent candidates the same way in every year
- Czechia's `NAME1` is now the district (okres) code in every election; it had been the region (kraj) code in parliamentary elections, the district code in presidential ones, and blank for some 2002 and 2006 polling districts. Votes are unchanged
- Added the second round of Peru's 2006 presidential election (13,235,097 votes, matching the official result), labelled the 2006 first round as such, gave Peru's 2006 congressional results their district codes (`NAME3_b`), which had read "0000NA", and swapped back the English names of the Independent Moralizing Front and Democratic Force in 2006, which had been exchanged
- Removed the polling station areas from the second rounds of Hungary's 2002 and 2006 parliamentary elections, which could be located for only 79% and 89% of votes; those years' first rounds already had none. Filled in the number of registered voters for Hungary's 2014, 2018 and 2022 elections from the National Election Office's precinct records; it had been missing for every party-list row and about a quarter of the single-member district rows, and in some precincts it had been lower than the number of votes
- Czechia's polling district areas now follow the map in force at each election. Elections from 2002 to 2021 have no district map of their own (the 2017, 2018 and 2021 elections had been drawn on the 2022 map, on which most districts had changed), so their results are now given by municipality, with municipal boundaries; votes are unchanged. The 2023 presidential election keeps the 2022 district map, and the 2025 election now uses the Czech Statistical Office's 2025 district map
- Added Romania's 2024 Chamber of Deputies election (9,239,605 votes in 19,918 polling sections; the official total also counts 4,036 postal votes). Restored the Democratic Alliance of Hungarians in Romania (338,883 votes) to Romania's 2020 Chamber of Deputies election, where it had been missing
- Checked the polling station locations in Bosnia and Herzegovina's 2018 and 2022 elections against each station's venue; see the restored locations above. The Central Election Commission publishes no station coordinates. Votes are unchanged
- Georgia's 2016, 2020 and 2024 polling stations now sit at the Central Election Commission's official precinct coordinates, which replace locations geocoded from addresses; their areas have been redrawn. Located votes: 2016 99.6%, 2020 96.2%, 2024 99.6%. The 2012 election has no official coordinates; its stations keep their location except those placed at the centre of the country or outside their own municipality (see above). Also corrected "Tbilsi" to "Tbilisi", gave 2016 stations their region in `NAME1` (it held district numbers), removed attached-precinct notes from 11 station codes in 2016, and corrected "Free Georgie" to "Free Georgia" in 2024. Votes are unchanged
- Moved Estonia's 2019 polling station locations to the addresses in the electoral commission's station list; 81 stations had been placed more than 2 km from their own address, some over 40 km, and their areas have been redrawn
- Sweden's results now count valid votes only in every year: blank and invalid ballots, which had been included from 2002 to 2018, are no longer in the vote counts. Added the late postal and advance votes that were missing from the 2006 Riksdag election (104,834 votes in 394 municipal collection districts, with no location). Labelled the votes for other parties in 2006-2018, some of which had no party name, and filled in the 2022 municipality codes
- Moved Latvia's 2014 polling stations to the street addresses published by the Central Election Commission; many had been placed by venue name, some on another station's venue or on a shared town-centre point, and 43 stations carried another station's venue name. Removed shared placeholder locations from 125 stations in 2018 and 2022, re-locating 28 of them by their venue
- Replaced Colombia's 2026 Chamber of Representatives results, which were the preliminary count by polling place, with the official final count by polling table (18,921,380 votes for lists, matching the official result)
- Replaced Norway's 2017 polling district boundaries, which did not match the official 2017 districts, with the official boundaries. Moved one 2013 Trondheim polling station that had shared another station's location and set the other to no location. The geometry source column now names the source (government boundaries or geocoded points) instead of repeating the geometry type
- Fixed Croatia's polling station types: regular stations had been marked as minority or diaspora stations in every election where a station with the same number had served those ballots in any parliamentary election, which left 222 presidential stations and a few hundred parliamentary stations a year without a location; they now have locations and areas. Fixed the spelling of Croatian county, municipality, station and party names, where č, ć, đ, š and ž had been garbled or dropped (for example "Upanija" for "Županija")
- Moved Latvia's 2018 and 2022 polling stations to the street addresses published by the Central Election Commission; they had been placed by venue name, often more than 1 km away. Stations whose address could not be matched have no location. Located votes: 2018 98%, 2022 99% (Riga 100%, up from 78%)
- Portugal's elections from 1976 to 1999 are now given by municipality (concelho), on the census municipal boundaries in force at each election (1991 census map for 1976-1996, with Amadora still part of Oeiras in 1976; 2001 census map for 1999); they had been drawn on the 2001 parish map, which did not exist then. Machico and Santa Cruz (Madeira) have no boundary from 1976 to 1987, when part of a parish moved between them. Removed a duplicate count of Oeiras in the 1986 presidential first round (90,400 votes). Gave the Azores and Madeira parishes of 1976-2006 their region names, and parish boundaries in 2001-2006 where that year's parish map matches the results
- Added polling station locations to Hungary's 2006 parliamentary election (both rounds), which had none, from the National Election Office's station addresses: 92% of votes are located. The 2002 election still has no locations, because only 88% of its votes could be placed. Station addresses now fill `NAME3_b` in 2002 and 2006. Votes are unchanged
- Moved Slovenia's polling stations to their own street addresses in 2022 and 2026: up to a fifth of stations had been placed on a location shared by many stations, usually about 20 km away. Stations whose address could not be placed have no location (located votes: 2022 92% and 95-96%, 2026 96%). The 2012 and 2014 elections use these addresses where they could be placed and otherwise keep their checked location (they had first been removed). Gave the 2026 stations their electoral district (okraj) code in `NAME2_b`. Votes are unchanged
- Checked every polling station location in Hungary's 2010-2026 parliamentary elections against the station's own address. About one station in eight had been placed more than 1 km away, often in another town. These stations now sit at their address; stations whose location could not be confirmed have none (located votes: 2010 96%, 2014-2026 97%). Votes are unchanged
- Checked the polling station locations in Romania's 2014-2025 elections against each venue; see the official locations below and the restored 2014 locations above. Votes are unchanged
- Moved Colombia's 2018 polling places to the Registraduría's official coordinates where the place's code and name match; the old locations were a median 1.1 km away and over a third were more than 5 km off. Places without an official match are located by their street address or name, or keep their old location if it lies in their own municipality; otherwise they have none (located votes: 2018 97%, 2026 99.9%). Polling place areas in 2018 and 2026 no longer cut off central Santa Marta, Cartagena and San Andrés. Votes are unchanged
- Named two Peruvian districts created in 2021, Boquerón and Huipoca (Padre Abad, Ucayali), which read "Ucayali" in 2026, and gave each district and overseas city in 2026 one name, the same as in 2021 (for example Balsapuerto rather than "Balsa Puerto", Nueva Jersey rather than "Harrison, N.J."). Votes are unchanged
- Restored polling station locations to Slovenia's 2017 presidential and 2018 parliamentary elections: rural stations named only by village and venue are now placed at the same venue in the electoral commission's other station lists or in the address database. 94-95% of votes are located. Votes are unchanged
- Restored polling station locations and areas to Romania's 2019-2025 elections, using the Permanent Electoral Authority's own coordinates for each polling section where the section's county, commune and venue match, and otherwise a location confirmed against the venue. 97-99.7% of votes are located. The 2014 election also uses these coordinates where they match and otherwise keeps its checked location (see above); 2016 has no venue names and still has no locations. Votes are unchanged
- Replaced Denmark's 2011 Folketing election, which had been the 2015 polling districts with 2011 votes estimated from the change between elections, with Statistics Denmark's 2011 results: 1,449 polling districts and 3,542,039 votes. Polling districts take the location of the same district in the next election; 98% of votes are located
- Added the votes for candidates outside the parties to Denmark's 1979-2007 Folketing elections (56,944 votes in total, 32,451 of them in 1994), so each polling district's party votes now add up to its valid votes
- Moved Denmark polling places that had been placed outside their own municipality, some by over 100 km, to their street address; those that could not be placed have no location. Municipality names (`NAME3`) are now the Danish municipality name in every year, without "Kommune" (for example "København" rather than "Copenhagen Kommune"), and polling districts that carried a neighbouring municipality's name, or "Rønnede" for Rønne in 1979-2001, now carry their own
- Spain's votes from voters resident abroad (CERA) are now counted once in every Congress of Deputies election from 1986 to 2023. They had been counted three times, once by province, again by autonomous community and again for the whole country; only the provincial rows remain. In 2023 the People's Party now has 8,161,117 votes (8,093,469 in Spain and 67,648 from abroad). Filled in the election month, which was missing in every year except 2019
- Belgium's municipality boundaries now come from the National Geographic Institute's official map, joined by municipality code: the 2019 and 2024 elections use the municipalities of 2019-2024, and 2014 the municipalities as they were before the 2019 mergers. Several municipalities had been drawn with the wrong area, among them Sint-Niklaas (drawn as Saint-Nicolas near Liège), Tongeren, Borgloon and Galmaarden (drawn as their town centres), and Aalter and Deinze in 2019 and 2024 (drawn without Knesselare and Nevele). Regions now follow each municipality's code, which moves six municipalities, for example Berchem-Sainte-Agathe to Brussels and Sint-Niklaas to Flanders. The 2024 postal votes from abroad (80,548 votes, listed under city names with "(E5)") are now marked as abroad, with no location. Added the votes cast abroad that are not counted in any municipality, one row per constituency and list (2014: 22,680; 2019: 32,726; 2024: 20,565), so totals now match the official count (in 2014, to within 6 votes). Corrected "Montigne-le-Tilleul" to Montigny-le-Tilleul in 2014
- Checked every polling station location in Greece's 2012-2023 parliamentary elections against the station's own address. Several hundred stations in each election had been placed more than 1 km outside their municipality, some over 600 km away in a village of the same name, and others shared one location with stations in other villages. Stations far from their address were moved to it, and stations more than 1 km outside their own municipality or sharing a location with stations of another municipality have none; all other locations are kept, with areas redrawn (see above). Filled in the month of the 2019 election (July). Votes are unchanged

#### v1.4 (November 1st, 2026)
- Replaced South Africa's 2024 election, which had been a copy of 2019 with some voting districts missing, with the Electoral Commission's results: 23,291 voting districts and 16,039,009 votes (corrected November 5th, 2026)
- Replaced Japan's 2024 House of Representatives election, which had been a copy of 2021, with the official results: 54,261,878 single-member district votes and 54,549,720 proportional representation votes (corrected November 5th, 2026)
- Replaced every Greenland election, each of which had held the 2022 result, with official polling station results for 13 elections from 2005 to 2026. This adds the 2025 Inatsisartut and 2026 Folketing elections and removes 2002, which was not a real result. Station locations were checked and corrected, and polygons rebuilt for each election (corrected November 5th, 2026)
- Added the state codes missing from the United States' 2024 election in the `NAME1_b` column for Alabama, Arizona and Georgia. Votes and all other columns are unchanged (corrected November 6th, 2026)
- Rebuilt India's 2019 Lok Sabha election from the Election Commission's polling station results (Form 20): 1,020,235 polling stations and 590.8 million votes, up from 867,645 stations and 463.6 million votes. In 3,681 of the 4,126 assembly segments, the total is within 0.5% of the official count. A station has a location where the Election Commission's station coordinates, Karnataka's polling area maps or the national school directory place it, or where two independent sources agree. All other stations are Missing. 658,615 stations now have a location, up from 456,395
- Added Brazil's 2026 presidential runoff at polling station-level; the totals match the official results nationally and in every state and municipality
- Restored Saône-et-Loire (251,471 votes) to France's 2002 first round, where the department had been missing
- Set France's 2022 and 2024 consulate polling stations to Missing; they had been placed on polygons in Guadeloupe and Martinique
- Fixed Slovakia 2016, where `total_votes` had held each party's own votes instead of the district total, and gave Slovak municipalities with the same name in 2002-2012 their own codes and polygons; they had shared one
- Restored Techiman South to Ghana's 2020 presidential election from the Electoral Commission's results; every candidate there had zero votes
- Restored 49 Arizona precincts in Navajo, Pinal and Santa Cruz counties to the 2024 presidential election
- Moved Alaska's Aleutians No. 1 district back to Alaska in 2016-2024; it had been placed in Quebec and Ontario
- Relocated a Romanian 2014 polling station that had been placed in Indonesia, a Lithuanian 2019 precinct whose polygon reached far into the Baltic Sea, and 11 Papua New Guinea island districts in 1987-2017 whose locations were in the sea
- Set 273,167 rows of the Philippines 2025 election to Missing; these barangays had been placed on the centre of the municipality
- Stored every polygon file in metres; files for 28 countries had been in degrees, and Bolivia 2025 polygons had been in degrees while labelled as metres
- Stored place name columns as text in every file; official codes in Mexico, Kenya, Sweden, and Bosnia and Herzegovina have their leading zeros again
- Labelled rows that had no geometry type as Missing in 10 countries, including Indonesia, Italy 1948-1996 and Switzerland 1971-2007
- Fixed South Korea's `NAME1_imp`: Gwangju had been labelled South Jeolla in every year, and some 2012 Sejong rows North Chungcheong
- Updated the per-country RDS downloads, which for many countries had not included changes made since July; Isle of Man, Malta and Morocco had no RDS download before

#### v1.3 (October 9th, 2026)
- Added 3 new countries: Malta (general elections 2003-2022 at electoral division-level), Morocco (House of Representatives 2016, 2021, and 2026 at the level of the 92 local constituencies), and the Isle of Man (House of Keys 2016, 2021, and 2026 at candidate level in the 12 constituencies), bringing total coverage to 134 countries
- Added Sweden's 2026 Riksdag election at electoral district-level, with official 2026 district boundaries; parties outside the Riksdag are grouped as "other", with their own names kept in `party_b`
- Added Latvia's 2026 Saeima election at polling station-level, with the Central Election Commission's own station coordinates (provisional count)
- Added the newest elections for Malta (2026), Saint Lucia (2025), Belize (2025), Barbados (2026), Benin (2026 legislative), Albania (2025, polling centre-level), Namibia (2024 presidential and National Assembly), Ghana (2024 presidential and parliamentary), and Sri Lanka (2024 presidential and parliamentary)
- Added Seychelles' 2025 presidential election, both rounds, and its 2025 National Assembly election
- Added Kyrgyzstan's November 2021 parliamentary election (national party lists) at precinct level
- Added Moldova's 2019 parliamentary election (national party lists) at polling station-level
- Added Mongolia's 2020 parliamentary election at polling station-level, with votes for every candidate
- Added El Salvador's 2019 presidential and 2021 legislative elections at voting centre-level
- Added Jamaica's 2025 general election at polling station-level
- Added Chile's 2025 Chamber of Deputies election and both rounds of its 2025 presidential election at polling table-level, including votes cast abroad
- Added Bangladesh's 2026 parliamentary election at polling centre-level
- Added Malawi's 2025 presidential and parliamentary elections at polling station-level
- Added Brazil's 2026 election (first round) and labelled every Brazilian presidential election from 2002 onward as first or second round, including votes cast abroad. Brazil's 1998-2022 totals now match the official results in every state and round: votes cast for a party rather than a candidate and the 1998 abroad votes are added, and annulled votes for federal deputy in 2014-2022 are removed
- Added New Zealand's 1996 general election, its first under mixed-member proportional representation, at polling place-level (party vote)
- Added Egypt's 2015 House of Representatives election at polling station-level (both the individual seats, with runoffs, and the party lists) and its 2018 presidential election at polling committee-level
- Upgraded Barbados 2022 from constituency to polling division-level, using the Electoral and Boundaries Commission's official report and polling district boundaries, and corrected several vote counts, party labels, and candidate names
- Replaced Kyrgyzstan's geocoded polling station locations in every election with the Central Election Commission's own published coordinates; 2015 now has geometry, and stations are no longer stacked on town centres
- Replaced Moldova's geocoded polling station locations with the Central Election Commission's official station points; 2014 and 2016, which had no locations before, now have them for about half and a quarter of stations, and 2019-2025 stations are no longer placed in the wrong district
- Fixed Egypt 2014's district geometry: 30 districts had been placed on the wrong polygon, usually a rural district on the town polygon of the same name and twice in another governorate; the same check corrected or placed 11 more districts in 2018
- Re-geocoded 115 Iranian county seats in 2017 that had been placed on a province-level point or on a different place with the same name
- Fixed Zambia 2021's geometry: many constituencies had another area's district polygon; each now has its own constituency polygon, or is Missing where the 2016 redistricting changed it, and eight constituencies' provinces are corrected
- Made Sweden's 2002-2018 constituency codes match those of 2022 and 2026; each constituency now has the same code in every year
- Fixed Jamaica 2007-2020's locations: polling places that had been geocoded outside their parish, many of them onto a single country-level point, are now relocated or Missing, and each division's parish is now taken from the Electoral Commission's own numbering
- Replaced Panama's 2004 and 2009 data, which had been local corregimiento representative races rather than national elections, with presidential and National Assembly results by electoral circuit, and added Panama's 2014, 2019, and 2024 elections the same way
- Fixed Chile 2013-2021: repaired garbled accented characters in place names, gave coastal and island polling places the Thiessen polygons they had been missing, and relocated polling places that had been geocoded outside their own commune
- Fixed New Zealand 1996-2023 locations. Polling places that had been geocoded to a single default point offshore are now Missing, and coastal polling places have their Thiessen polygons again. About 950 polling places that had been stacked on a shared town point or placed far from the venue are now at the venue's official Electoral Commission location, or at a school directory or map location, where one could be confirmed
- Replaced Bangladesh's geocoded polling centre locations in 2018, 2024, and 2026 with the Election Commission's official centre coordinates; up to 1,098 centres had been stacked on a single town point, and many were placed in the wrong district
- Replaced Malawi's geocoded polling centre locations in 2019 and 2025 with surveyed coordinates: the Malawi Electoral Commission's polling centre map for 2025, and the commission's 2019 coordinates from Yeandle's replication data for 2019. The geocodes had placed most centres many kilometres away, often stacked on a single village or town point. Also repaired truncated 2019 polling centre names and codes and made the 2019 region labels match 2025
- Fixed Pakistan 2018, whose constituencies had been drawn with the 2002 boundaries; seats are now on 2018 boundaries where those can be verified and Missing otherwise
- Updated two Ivory Coast 2025 legislative constituencies to their February 2026 re-run results
- Corrected several Moldovan party labels, including two 2021 parties whose names had been swapped, and labelled Moldova's 2016 presidential runoff as the second round (it had been labelled as part of the first)
- Gave Jamaica's two Red Hills divisions distinct names in 2011-2020
- Rebuilt Jamaica's 2007, 2011, 2016, and 2020 results from the Electoral Commission's box-by-box returns: in about 20 constituencies a year, votes had been assigned to the wrong party and rejected ballots counted as independent votes, and minor parties, some independents, and up to 185 polling stations a year were missing. Every division and constituency total now matches the official returns, and each candidate is named in a `candidate` column
- Fixed Albania 2021: restored the 4,247 votes for independent candidates that had been dropped, gave every polling centre its full official code (centres with similar numbers had been confused), and relocated polling centres that had been placed outside their own municipality
- Fixed Albania 2025's polling centre locations and addresses: centres that were split off from another centre had been given that centre's 2021 location and address; each now has its own address, and its own location where one can be verified
- Fixed Mongolia's 2021 polling station names and geometry: stations in Uvs had no names, several areas were mislabelled, place names had broken spellings, and some stations had been given a coarser polygon than the rest
- Fixed the two Grand Anse areas in Seychelles 2020, whose locations had been swapped
- Made Hungary 2026's election type match its other years ("Legislative (unicameral)")
- Fixed Bulgaria 2021: the April parliamentary election had every row twice, doubling its votes, and the July and November 2021 parliamentary elections were missing; all of Bulgaria's 2021 elections are now included once and match the official totals. Bulgaria 2022's votes, split across voting machines, are now combined per section and match the official total, and the independent candidates dropped from Bulgaria's 2013, 2022, 2023, and 2024 data are restored
- Relocated Bulgaria's 2013-2024 polling sections to the Central Election Commission's official coordinates; 2013-2017 now have locations for 75-92% of sections, where they had none before, and no section is placed outside its own settlement. Section, settlement, and district codes now keep their leading zeros, and every district has its official name in every year
- Replaced Bosnia and Herzegovina's data, which had been the two entity parliaments, with the House of Representatives of Bosnia and Herzegovina and the three members of the Presidency, 2018 and 2022, at polling station-level; polling stations are now located by building, and stations that could not be found are Missing
- Gave polling places in Greece, Argentina, Denmark, and Bosnia and Herzegovina the Thiessen polygons they had been missing, including all of Greece 2019, and set polling places located outside their own province in Argentina 2023 to Missing
- Removed locations from 33,353 rows across 14 countries that had no polygon and whose location was wrong: outside the country, stacked on one town point, or in the wrong region (Peru, Senegal, Colombia, Romania, South Korea, Philippines, Russia, Mexico, Poland, Hungary, Cyprus, Guyana, Netherlands, Dominica)
- Fixed France 2022 and Slovakia 2024 presidential results, whose two rounds had been stored together with no round label; each round now matches the official results
- Fixed Ecuador 2006, whose second round results had been a copy of the first round
- Fixed Austria's 2010, 2016, and 2022 presidential results, which had counted postal ballots two or three times, and Poland's 2005-2023 results, in which polling stations geocoded twice had been counted twice
- Fixed Peru's 2011, 2016, and 2021 presidential results, in which several candidates' votes had been credited to other candidates, and added missing candidates to Iceland's 2016, 2020, and 2024 presidential elections
- Removed duplicated parishes from Portugal 1976-2001, and added missing round labels to Serbia 2004 and 2008 and Madagascar 2018
- Added each Malawian parliamentary candidate's name in a `candidate` column; independent candidates in the same constituency had been indistinguishable
- Restored Germany 2025's polygons, which had been missing from the polygon files, and filled in the place names missing from Cabo Verde 2026's polygons; both now join to their vote data again
- Repaired garbled accented place names in Peru and Italy; the polygon files for both had not joined to the vote data
- Labelled Suriname 2025's polygons correctly as Thiessen polygons, and added the country code to Norway's data files
- Restored six Iranian provinces (Qom, Lorestan, Hormozgan, Hamadan, Golestan, and Yazd; 58 counties and about 4.8 million votes) that had been dropped from the 2017 election by a number reading error; a county with an unknown location is now Missing instead of having a placeholder coordinate, and one county that had been placed in the wrong province is now located correctly
- Added the UK's 2001 general election, completing UK coverage for 2001-2025
- Extended Luxembourg back to 2004 and 2009, Norway back to 2001 and 2005, Finland back to 2003 and 2007, and Sweden back to 2002
- Completed Slovakia for 2001-2025 by adding 2002, 2006, 2010, and 2012 at municipality level
- Added Hungary's 2002 and 2006 elections at polling station-level, and Estonia's 2011 and 2023 elections
- Deepened Malaysia's 2008 election from constituency to polling stream-level
- Fixed Northern Ireland's parties in every UK year: they had been recorded under British party labels, Sinn Féin had been dropped, and turnout in Northern Irish seats was understated as a result
- Moved Luxembourg onto the official historical commune boundaries (merged communes had shared the shape of the commune they merged into), and made `total_votes` mean the same thing in every Luxembourg year
- Added geometry for Finland's 2007, 2011, and 2012 elections, and fixed Swedish-language place names that had been garbled in every Finnish year
- Fixed Norway 2017, whose real district boundaries were labelled as Thiessen polygons, and removed whole municipality shapes from Norway's 2021 advance vote pools
- Fixed missing district boundaries in Sweden 2018 and stopped labelling Sweden's vote pools as having boundaries
- Added the municipality boundaries that Slovakia's 2002-2012 elections were labelled as having but did not include
- Added the county to every Estonian polling station in 2011, 2015, and 2023
- Fixed polygons for Bangladesh 2024, Bolivia 2025, Hungary 2010, and every Estonian year that were stored in degrees while labelled as metres
- Relabelled rows across 27 countries that were marked as Thiessen polygons but had no geometry

#### v1.2 (July 24th, 2026)
- Added 21 new countries: Barbados, Belize, Benin, Cambodia, Democratic Republic of the Congo, Egypt, Gambia, Grenada, Iraq, Ivory Coast, Liberia, Maldives, Mozambique, Nicaragua, Palestine, Saint Lucia, Samoa, Seychelles, Suriname, Timor-Leste, Zimbabwe — bringing total coverage to 131 countries
- Added Brazil's 1998-2010 presidential and legislative elections at electoral zone-level, extending coverage back from 2014 to 1998
- Added two-candidate-preferred results by polling place for every Australian House election, 2004-2025
- Added the Madagascar 2024 legislative election at polling station-level with each candidate matched to their party
- Deepened Malaysia's 2013, 2018, and 2022 elections from constituency to polling district-level (daerah mengundi)
- Added Austrian presidential elections (2010, 2016, 2022) at municipality level
- Added Dominica's 2014 general election, extending coverage back from 2019
- Added Argentina's 2023 presidential election, both rounds, at polling table-level
- Extended Danish parliamentary coverage back to 1979
- Added the older Icelandic presidential elections, 1952-1996
- Added Bangladesh's 2024 general election
- Added Ireland's 2024 general and 2025 presidential elections
- Added Hungary's 2010 parliamentary election
- Added Trinidad and Tobago's 2025 general election
- Added the Czech Republic's 2025 parliamentary election
- Extended Luxembourg back to 2013 and 2018
- Extended Montenegro back to 2020
- Extended Liberia to three presidential elections (2011, 2017, 2023)
- Added Cabo Verde's 2026 legislative election
- Fixed a bug that corrupted the "other"/third-party vote column in the 2024 USA presidential results across 27 states
- Fixed Mongolia's polling station geocoding, which had fallen back to district level even though finer official boundaries were available
- Filled in the candidates' party affiliations for Kyrgyzstan's 2025 election, which had all been missing
- Fixed a bug in the polygon code that could assign Thiessen polygons to the wrong unit near a country's border or across separate territories such as offshore islands
- Fixed Lebanon's 2022 election, which had no geometry at all; every polling station now has a location, 80% of them at station level
- Fixed missing 2024 presidential election geometry in Lithuania
- Finished harmonizing Spanish party names, matching 912 codes that had been unmatched
- Switched Brazil's polling station coordinates to a more accurate independent geocoding source
- Standardized election type labels across the dataset
- Changed the release process so that updating one country can no longer rewrite the whole dataset

#### v1.1 (July 7th, 2026)
- Added 2025 national elections: Germany, Vanuatu, Ecuador, Australia, Philippines, Portugal, Singapore, Poland (presidential), Kosovo (February and December), Bolivia, Norway, Moldova, Argentina, Netherlands (2023 and 2025), Kyrgyzstan
- Added 2026 national elections: Portugal (presidential), Japan, Thailand, Nepal, Colombia, Slovenia, Denmark, Hungary, Peru (presidential), Bulgaria, Cyprus, Armenia, Kosovo (June)
- Expanded Taiwan to full legislative coverage across all tiers and years, with candidates
- Switched Malaysia to per-election parliamentary boundaries
- Refreshed the 2024 United States presidential precincts from the final results
- Minor fixes: Japan geometry type, Swiss commune codes, Ukraine embassy geocoding, schema consistency

#### v1.0 (June 30th, 2026)
- First release of SAGE!

#### v0.99 (April 29th, 2026)
- Paper revise and resubmit at Nature Scientific Data
- Built out full R and Python packages for querying data

#### v0.900 (November 14th, 2025)
- The table-level election results compiled for Spain and published in Pérez et a. (2021) are very incorrect for 2011, and possibly for other years as well. All data using these sources has been removed and Spain has been re-constructed from scratch
- Added 2025 Canadian legislative election results

#### v0.895 (September 30th, 2025)
- Fixed Croatian vote-share aggregation

#### v0.89 (August 25th, 2025)
- Fixed party names in Chile and Slovakia; minor party name adjustments elsewhere
- Fixed issue where South Korean Voronoi polygons were not merging in correctly
- LSAGE: added 2014 and 2018 local elections to Taiwan, added 2022 local elections to the United Kingdom, added local election results for Canada (Quebec)

#### v0.88 (July 14th, 2025)
- Added 2025 South Korean presidential election
- Fixed Danish eligible voter and turnout calculation
- LSAGE: added local election results for Chile, Croatia, Denmark, South Korea, and Taiwan

#### v0.875 (July 9th, 2025)
- Added Portugal parish boundaries back to 1976, fixed independent candidate reference

#### v0.87 (May 30th, 2025)
- Added elections for the Kyrgyz Republic, Liechtenstein, Mauritania, Uganda, making 110 total countries
- Added 2024-2025 Croatian presidential election, 2025 Romanian presidential election (first round), 2021 Peruvian presidential election
- Fixed Canadian polling station matching to shapefiles
- Added election (spatial) level indicator to LSAGE elections in the United Kingdom and Sweden

#### v0.86 (May 6th, 2025)
- Added registered voter turnout in the United States for 2012 to 2020

#### v0.85 (April 5th, 2025)
- Redid all of the United States; presidential results only from 2008 to 2024 (last year missing several states)

#### v0.81 (March 24th, 2025)
- Redid all of Greece from scratch, and added 2023 elections
- LSAGE: added local election results for Poland

#### v0.80 (March 17th, 2025)
- Added registered/eligible voter counts to elections in: Canada, Denmark, Finland, Hungary
- Corrected issues with Norwegian vote count numeric conversion
- Re-geocoded 2021 Albanian legislative elections with Google instead of ESRI
- Manually corrected coordinates of several Argentine polling stations
- Corrected source for French municipal boundaries <= 2017
- LSAGE: added local election results for Spain and Norway

#### v0.78 (March 12th, 2025)
- Changed party columns corresponding to candidates in Myanmar to candidate columns
- Various party and NAME fixes in Madagascar, Uruguay, Honduras
- Corrected duplicate party tallies in Belgium
- Added month information to Greek snap elections
- Added geometry to all election years in Norway

#### v0.75 (February 4th, 2025)
- Added turnout for most Russian elections

#### v0.7 (January 24th, 2025)
- Fixed Bosnia and Herzegovina Thiessen polygons to use only Republika Srpska or Federation of Bosnia and Herzegovina boundaries, rather than generation across the country at-large
- Added (incomplete) 2024 Senegalese legislative election results
- Added 2018 results for Costa Rica
- Added polling station addresses as NAME columns to Brazil and Argentina
- Changed party columns corresponding to candidates in Afghanistan, Botswana, Dominica, Ghana, Italy, Lesotho, Malaysia, and Thailand to candidate columns
- Corrected Afghan, Croatian, and Italian party names
- Added geometry to 2021 and 2024 Russian elections
- Fixed strange nested list state of Argentine geometry column
- Added actual section ("polling station" equivalent) boundaries to all Spanish elections from 2004 onwards
- Added 2014 to 2022 parliamentary and presidential elections in Slovenia

#### v0.6 (January 15th, 2025)
- Fixed bug in Thiessen generation code affecting polygon edges and applied fix to all 67 affected countries
- Added 2023 general election results for Spain
- Added Kenya (2022 presidential elections)
- Reduced floating point precision of Indian polling station coordinates to 1e-6, fixing errors in Thiessen polygon generation with deldir claiming non-unique points

#### v0.5 (January 9th, 2025)
- Added 2024 election results for United Kingdom, Taiwan, Japan, South Korea, Portugal, Austria, Iceland, Georgia, Finland, Lithuania, Croatia, Bulgaria, Mexico, Dominican Republic, Romania, North Macedonia, France, South Africa, and Moldova
- Added 2023 Spanish general election results
- Added Polish parliamentary elections back to 1991, and presidential elections to 1990
- Added second rounds and polling station addresses/coordinates for both of the 2014, 2019 elections in Uruguay
- Re-generated Thiessen polygons for Taiwan using year-dated updated boundaries
- Corrected Ukrainian Thiessen polygons with 2019-dated country boundary

#### v0.4 (January 7th, 2025)
- Added 2014 and 2018 Hungarian elections
- Fixed Croatian party coalition names
- Added polling station locations to 2020 Dominican Republic election, and 2016 election without known coordinates/polling "recinto"
- Corrected polling station boundaries for France in 2022, which were then used for the 2024 election; downgraded 2017 election to municipal boundaries only
- Added all Argentine elections between 2011 and 2023
- Corrected place names for Bangladesh
- Added geocoded Ecuadorian elections back to 2002, fixed NAME2 being set to NAME3

#### v0.3 (December 20th, 2024)
- Added Icelandic presidential elections

#### v0.2 (December 8th, 2024)
- Fixed overseas France geometry (meridian Thiessen issues)

#### LSAGE Announcement (November 15th, 2024)
- Began data collection for LSAGE: local-level election (mayor, municipal council, etc.) returns
- Completed LSAGE data for United Kingdom, France, and Sweden

#### v0.1 (September 5th, 2024)
- Fixed vote count totals for Uruguay and the Solomon Islands
- Added 2023 general elections for New Zealand

#### v0.0 (August 6th, 2024)
- Initial completion of the data

## Coverage map

![current_coverage](fig1_alt.jpg)

## SAGE Country Coverage

| Country      | Years |  Polygon Years | Election Types | Smallest Physical Unit (Data) | Units per Year (approximate average) | Progress | Additional Source | Geographic Coverage (non-missing years) |
| :---        |    :----:   |          :---: |  :---: |:---: | :---:| :---: | :---: | ---:|
| Afghanistan | 2018, 2019 | All | Legislative, Presidential | Polling Station | 20,000 |  ✅ | Colin Cookman | .999 |
| Albania | 2017, 2021, 2025 | >= 2021 | Legislative | Polling Station | 5,200 | ✅ |  | .983 |
| Argentina | 2011 to 2025 | 2023, 2025 | Legislative, Presidential | Polling Station | 100,000 | ✅ | | .98 |
| Armenia | 2012, 2013, 2018, 2021, 2026 | All |Legislative, Presidential | Polling Station | 2,000 | ✅ | | .999 |
| Australia   | 2004 to 2025 | All | Legislative | Polling Station | 8,000 | ✅ | | 1 |
| Austria | 1999 to 2024 | >= 2013 | Legislative | Municipality (gemeinde) |2,000 |  ✅ | | 1 |
| Bangladesh | 2018, 2024, 2026 | All | Legislative | Polling Station | 42,000 | ✅ |  | .921 |
| Barbados | 2022, 2026 | All | Legislative | Polling Division (2022), Constituency (2026) | 313 (2022), 30 (2026) | ✅ |  | 1 |
| Belgium | 2014, 2019, 2024 | All | Legislative | Municipality (gemeente) | 590 | ✅ | | 1 |
| Belize | 1984 to 2025 | All | Legislative | Constituency | 30 | ✅ |  | 1 |
| Benin | 2023, 2026 | All | Legislative | Constituency | 24 | ✅ |  | 1 |
| Bhutan | 2018 | All | Legislative | Polling Station | 865| ✅ | | .999 |
| Bolivia | 2019, 2020, 2025 | All | Legislative, Presidential | Polling Station | 68,000 (geocode level: 6,600) | ✅ | | 1 |
| Bosnia and Herzegovina | 2018, 2022 | None | Legislative, Presidential | Polling Station | 5,500 | ✅ | | 0 |
| Botswana | 2014, 2019 | All | Legislative | Parliamentary Constituency | 57 | ✅ | | 1 |
| Brazil | 1998 to 2026 | All | Legislative, Presidential | Polling Station | 93,000 |✅ | | .989 |
| Bulgaria | 2013 to 2026 | All | Legislative, Presidential | Polling Station | 12,000 | ✅ | | .999 |
| Cabo Verde | 2021 | All | Presidential | Polling Station | 1,000| ✅ | | .966 |
| Cambodia | 2013 | All | Legislative | Commune | 1,600 | ✅ | | 1 |
| Canada   | 1997 to 2021 |>= 2000 | Legislative, Presidential | Polling Station | 70,000 | ✅ | | .990 |
| Chile | 2013, 2017, 2021, 2025 | All | Legislative, Presidential | Polling Station | 43,000 | ✅ |  | .993 |
| Colombia | 2018, 2026 | All | Legislative | Polling Station | 102,000 (ballot boxes; 11,000 unique places) | ✅ || .993 |
| Costa Rica | 2018, 2022 | All | Legislative, Presidential | Polling Station | 2,101 | ✅ | | .999 |
| Croatia | 2011 to 2025 | All | Legislative, Presidential | Polling Station | 6,100 |  ✅ | | 1 |
| Cyprus | 2001 to 2026 | All | Legislative, Presidential | Polling Station | 1,000 (geocode leve: 400) | ✅ | | 1 |
| Czechia | 2002 to 2021 | 2017, 2021 | Legislative | Election Precinct (okrsek) | 14,800 | ✅ | | .989 |
| Democratic Republic of the Congo | 2023 | All | Presidential | Polling Station | 20,000 | ✅ | | 1 |
| Denmark | 2011 to 2026 | All  | Legislative | Polling Station | 1,300 |  ✅ || 1 |
| Dominica | 2019, 2022 | All | Legislative | Polling Station  |230 |  ✅ | | .986 |
| Dominican Republic | 2000 to 2024 | !(2000, 2010, 2016) | Legislative, Presidential | Polling Station |12,000 | ✅ | | .995 |
| Ecuador | 2002 to 2025 | All | Legislative, Presidential | Parish |1,220 | ✅ | | 1 |
| Egypt | 2014, 2015, 2018 | All | Legislative, Presidential | Polling Station | 14,000 | ✅ |  | .952 |
| El Salvador | 2014, 2018, 2019, 2021 | All | Legislative, Presidential | Polling Station | 1,600 | ✅ |  | 1 |
| Estonia | 2011, 2015, 2019, 2023 | >= 2019 | Legislative | Polling Station | 500 | ✅ |  | .896 |
| Fiji | 2022 | All | Legislative | Polling Station | 991 | ✅ | | 1 |
| Finland | 2011 to 2024 | >= 2015 | Legislative, Presidential | Voting Districts (2019), Municipality | 1,900 (2019); 310 (>= 2015) | ✅ | | .996 |
| France | 2002 to 2024 | All | Legislative, Presidential | Polling Station | 70,000 (> 2017); 35,000 (<=2017) | ✅ | | .95 (>= 2022); .988 (<= 2017) |
| Gambia | 2021 | All | Presidential | Constituency | 53 | ✅ | | 1 |
| Georgia | 2012 to 2024 | >= 2016 | Legislative | Polling Station | 2,000 | ✅ | | .996 (2016, 2024), .962 (2020) |
| Germany | 1983 to 2025 | >= 1998 | Legislative | Polling Station | 80,000 (geocode level: 11,000) | ✅ | | .989 |
| Ghana | 2012, 2016, 2020, 2024 | All | Legislative, Presidential | Parliamentary Constituency | 275 | ✅ |  | .999 |
| Greece | 2012 to 2023 | All | Legislative | Polling Station | 20,000 | ✅ | | .973 |
| Greenland | 2002 to 2022 | All | Legislative | Settlements | 72 | ✅ | | 1 |
| Grenada | 2022 | All | Legislative | Constituency | 15 | ✅ | | 1 |
| Guatemala | 2023 | All | Legislative | Polling Station | 24,000 (geocode level: 3,500) |  ✅ | | .928 |
| Guyana | 2015 | All | Legislative | Polling Station | 2,000 |  ✅ | | .999 |
| Honduras | 2021 | All | Legislative, Presidential | Polling Station | 18,300 (geocode level: 5,700)| ✅ | | 1 |
| Hong Kong | 2016, 2021 | All | Legislative | Polling Station | (2021: 650, 2016: 100) | ✅ | | 1 |
| Hungary | 2014, 2018, 2022, 2026 | All | Legislative | Polling Station | 10,000 | ✅ | | .999 |
| Iceland | 1959 to 2021 | All | Legislative, Presidential | Parliamentary Constituency | (8 < 2003, 6  >= 2003) | ✅ | | 1 |
| India | 2019, 2024 | All | Legislative | Polling Station  | 1,020,000 | ✅ | | .944 |
| Indonesia | 2019 | All | Legislative, Presidential | Polling Station | 800,000 (geocode level: 80,000) | ✅ | | .997 |
| Iran | 2017 | All | Presidential | County | 430 | ✅ |  | 1 |
| Iraq | 2021 | All | Legislative | Constituency | 92 | ✅ | | .902 |
| Ireland | 2002 to 2020| 2016, 2020 | Legislative | Parliamentary Constituency | 40 | ✅ | | 1 |
| Isle of Man | 2016, 2021, 2026 | All | Legislative | Constituency | 12 | ✅ |  | 1 |
| Israel | 2006 to 2022 | 2020, 2021 | Legislative | Polling Station | 11,000 | ✅ | | 1 |
| Italy | 1953 to 2022 | >= 2002 | Legislative | Municipality (commune) | 8,000 | ✅ | | .96 |
| Ivory Coast | 2025 | All | Legislative | Constituency | 200 | ✅ | | 1 |
| Jamaica | 2007 to 2025 | All | Legislative | Polling Station | 6,800 | ✅ |  | .938 |
| Japan | 2009 to 2026 | All | Legislative | Municipality (市区町村) | 2,000 | ✅ | | 1 |
| Kenya | 2022 | All | Presidential | Polling Station | 46,000 |✅ | | .996 |
| Kosovo | 2017, 2019, 2021, 2025, 2026 | All | Legislative | Polling Station | 2,500 | ✅ | | 1 |
| Kyrgyzstan | 2015 to 2025 | All | Legislative, Presidential | Polling Station | 2,500 | ✅ |  | .961 |
| Latvia | 2014, 2018, 2022, 2026 | All | Legislative | Polling Station | 1,060 | ✅ |  | .998 |
| Lebanon | 2018, 2022 | All | Legislative | Polling Station | 6,800| ✅ | | .998|
| Lesotho | 2017, 2022 | All | Legislative | Parliamentary Constituency | 80 (geocode level: 10) | ✅ | | 1 |
| Liberia | 2011, 2017, 2023 | All | Presidential | Polling Station | 5,200 | ✅ | | 1 |
| Liechtenstein | 2001 to 2025 | All | Legislative | Municipality | 11 | ✅ | | 1 |
| Lithuania | 2016 to 2024 | All | Legislative, Presidential | Precinct (apylinkės) | 2,000 | ✅ | | 1 |
| Luxembourg | 2004, 2009, 2013, 2018, 2023 | All | Legislative | Municipality (commune) | 108 | ✅ |  | 1 |
| Madagascar | 2018, 2023 | All | Presidential | Polling Station | 25,000 | ✅ | | .997 |
| Malawi | 2019, 2025 | All | Legislative, Presidential | Polling Station | 13,000 | ✅ |  | .980 |
| Malaysia | 2008, 2013, 2018, 2022 | All | Legislative | Polling District | 6,300 | ✅ | ElectionData.MY; Tindak Malaysia | .97 |
| Maldives | 2024 | All | Legislative | Ballot Box | 8,800 | ✅ | | .986 |
| Malta | 2003 to 2026 | None | Legislative | Electoral Division | 13 | ✅ |  | 0 |
| Mauritania | 2024 | All | Presidential | Polling Station | 4,500 (geocode level: 250) | ✅ | | 1 |
| Mexico   | 1991 to 2024 | 2006, 2009, 2015, 2018, 2024 | Legislative, Presidential | Polling Station | 150,000| ✅ |  | .999 |
| Moldova | 2014 to 2025 | All | Legislative, Presidential | Polling Station | 2,150 | ✅ |  | .739 |
| Mongolia | 2020, 2021 | All | Legislative, Presidential | Polling Station | 2,100 | ✅ |  | .986 |
| Montenegro | 2020, 2023 | All | Legislative | Polling Station | 824-1,000 | ✅ | | 1 |
| Morocco | 2016, 2021, 2026 | All | Legislative | Constituency | 92 | ✅ | Hespress | .957 |
| Mozambique | 1994, 1999, 2004, 2009 | All | Legislative, Presidential | Polling Station | 4,800 | ✅ | | .994 |
| Myanmar | 2010, 2015 | All | Legislative | Parliamentary Constituency | 320 | ✅ | | .980 |
| Namibia | 2014, 2019, 2024 | All | Legislative, Presidential | Parliamentary Constituency | 121 | ✅ |  | 1 |
| Nepal | 2017, 2021, 2026 | All | Legislative | Parliamentary Constituency | 165| ✅ | | 1 |
| Netherlands | 2010 to 2025 | All | Legislative | Polling Station | 8,500 (2017), 10,000 (others) | ✅ | | .999 |
| New Zealand | 1996 to 2023 | All | Legislative | Polling Station | 5,500 | ✅ |  | .834 |
| Nicaragua | 2001 | All | Presidential | Polling Station | 9,500 | ✅ | | 1 |
| Nigeria | 2019 | All | Legislative | Parliamentary Constituency | 350 | ✅ | | 1 |
| North Macedonia | 2016, 2024 | All | Legislative, Presidential | Polling Station | 3,500 | ✅ | | .999 |
| Norway | 2009, 2013, 2017, 2021, 2025 | All | Legislative | Municipality (<= 2013), Electoral District (>= 2017) | 650 (<= 2013), 1,250 (>= 2017) | ✅ | | .993 |
| Pakistan | 2018 | All | Legislative | Polling Station | 72,000 (geocode level: 250) | ✅ | Colin Cookman | .673 |
| Palestine | 2006 | All | Legislative | Polling Station | 1,000 | ✅ | | .956 |
| Panama | 2004, 2009, 2014, 2019, 2024 | All | Legislative, Presidential | Electoral Circuit | 40 | ✅ |  | .949 |
| Papua New Guinea | 1987 to 2017 | All | Legislative | Electorate | 100 |✅ | Wood (2019) | 1 |
| Paraguay | 2003, 2008, 2013, 2018 | All | Legislative, Presidential | Polling Station | 17,000 | ✅ | | .999 |
| Peru | 2006, 2011, 2016, 2021, 2026 | 2021, 2026 | Legislative, Presidential | Polling Station | 150,000 (<= 2016), 83,000 (2021) | ✅ | | 1 |
| Philippines | 2022, 2025 | All | Legislative, Presidential | Polling Station | 104,000 (geocode level: 50,000) | ✅ | | 1 |
| Poland | 1990 to 2025 | All | Legislative, Presidential | Polling Station | 27,000 | ✅ | | .999 |
| Portugal | 1976 to 2026 | All | Legislative, Presidential | Parish | 4,000 | ✅ | | .997 (>= 2009), .950 (< 2009) |
| Romania | 2014 to 2025 | != 2016 | Legislative, Presidential | Polling Station | 18,500 | ✅ | | 1 |
| Russia | 2000 to 2024 | >= 2012 | Legislative, Presidential | Polling Station | 95,000 |✅ |  | 1 (2012), .893 (2016, 2018) |
| Saint Lucia | 2021, 2025 | All | Legislative | Polling District | 110 | ✅ |  | 1 |
| Samoa | 2025 | All | Legislative | Constituency | 50 | ✅ | | 1 |
| Senegal | 2024 | All | Legislative | Polling Station | 10,000 (incomplete data) | ⚠️ |  | .996 |
| Serbia | 2000 to 2022 | 2017 | Legislative, Presidential | Polling Station | 8,000 | ✅ | | .987 |
| Seychelles | 2020, 2025 | All | Legislative, Presidential | District | 26 | ✅ |  | .962 |
| Singapore | 2020, 2025 | All | Legislative | Constituency | 31 | ✅ | | 1 |
| Slovakia | 2016 to 2024 | All | Legislative, Presidential | Polling Station | 6,000 (geocode level: 1,500) | ✅ | | 1 |
| Slovenia | 2012 to 2026 | All | Legislative, Presidential | Polling Station | 3,700 | ✅ | | .995 |
| Solomon Islands | 2006, 2010, 2014, 2019 | All |Legislative | Parliamentary Constituency | 50 |✅ | Wood (2019) | 1 |
| South Africa | 2004 to 2024 | All | Legislative | Voting Districts | 20,000 | ✅ | | 1 |
| South Korea | 2002 to 2025 | >= 2007 | Legislative, Presidential | Polling Station | 13,000 to 34,000 | ✅ | | .99 |
| Spain | 1982 to 2023 | >= 2004 | Legislative | Polling Station | 36,000 | ✅ | | .998 |
| Sri Lanka | 2020, 2024 | All | Legislative, Presidential | Polling Division | 160 | ✅ |  | .844 |
| Suriname | 2025 | All | Legislative | Polling Station | 430 | ✅ | | 1 |
| Sweden | 2002 to 2026 | >= 2006 | Legislative | Electoral District | 6,200 | ✅ |  | .998 |
| Switzerland | 1971 to 2023 | >= 2011 | Legislative | Municipality | 2,400 | ✅ | | 1 |
| Taiwan | 1996 to 2024 | >= 2020 | Legislative, Presidential | Polling Station | 15,000 | ✅ | | .989 |
| Thailand | 2023, 2026 | All | Legislative | Parliamentary Constituency | 400 | ✅ | | 1 |
| Timor-Leste | 2018 | All | Legislative | Administrative Post | 67 | ✅ | | .97 |
| Trinidad and Tobago | 2015, 2020 | All | Legislative | Parliamentary Constituency | 40 | ✅ | | 1 |
| Tunisia | 2014 | All | Presidential | Polling Station | 19,000 | ✅ | | .999 |
| Turkey | 2011, 2014, 2015, 2018, 2023 | All | Legislative, Presidential | Polling Station | 190,000 (geocode level: 50,000) | ✅ | | 1 |
| Uganda | 2006 to 2021 | All | Presidential | Polling Station | 26,000 (geocode level: 7,200)  | ✅ | Uganda Elections Data Portal | 1 |
| Ukraine | 2019 | All | Legislative, Presidential | Polling Station | 30,000 |  ✅ | | .996 |
| United Kingdom | 2005 to 2024 | All | Legislative | Parliamentary Constituency | 650 | ✅ | | 1 |
| United States of America  | 2016, 2020, 2024  | All | Presidential  | Precinct | 170,000 | ✅ | VEST, Joshua Metcalf, Jonathan Rodden | .999 |
| Uruguay | 2014, 2019, 2024 | All | Legislative | Polling Station | 7,200 | ✅ | | .991 |
| Vanuatu | 2002 to 2020, 2025 | All | Legislative | Parliamentary Constituency | 17 | ✅ |  | 1 |
| Venezuela | 2013 | All | Presidential | Polling Station | 40,000 | ✅ | | .991 |
| Zambia | 2021 | All | Presidential | Parliamentary Constituency | 155 | ✅ |  | .910 |
| Zimbabwe | 2018 | All | Presidential | Ward | 1,900 | ✅ | | .999 |

## LSAGE Country Coverage

| Country      | Years |  Polygon Years | Election Types | Smallest Physical Unit (Data) | Units per Year (approximate average) | Projected to Formal Boundary | Progress | Additional Source | Geographic Coverage (non-missing years) |
| :---        |    :----:   |          :---: |  :---: |:---: | :---:| :---: | :---: | :---: | ---:|
| Canada (Quebec) | 2017, 2021 | All | Local (mayoral) | Polling Station |4,000 | ✅ |  ✅ | | 1.0 |
| Chile | 2012 to 2024 | All | Local (mayoral, municipal council) | Polling Station | 42,600| ✅ |  ✅ | | .988 |
| Croatia | 2013 to 2021 | All | Local (mayoral, municipal council, county and city council | Polling Station | 28,000| ✅ |  ✅ | | .999 |
| Denmark | 2009 to 2021 | All | Local (municipal council) | Polling Station | 17,150| ✅ |  ✅ | | .987 |
| France | 2014, 2020 | All | Local (municipal council) | Polling Station | 70,000| ✅ |  ✅ | | .965 |
| Norway | 2011 to 2023 | 2019, 2023 | Local (municipal council) | Electoral District | [4, 1,550] | ✅ |  ✅ | | .999 |
| Poland | 2014 to 2024 | All | Local (mayoral, municipal council) | Village | [15,000, 30,000]| ✅ |  ✅ | | .999 |
| Portugal | 2009 to 2021 | All | Local (parish council) | Parish | 3,000| ✅ |  ✅ | | 1 |
| South Korea | 2018, 2022 | All | Local (mayoral, municipal council) | Neighborhood (dong) | 3,300 | ✅ |  ✅ | | .997 |
| Taiwan | 2014 to 2022 | All | Local (mayoral, municipal council, village head) | Polling Station| [1,200, 18,000] | ✅ |  ✅ | | .994 |
| Spain | 2003 to 2023 | All | Local (municipal council) | Polling Station | 56,000| ✅ |  ✅ | | .988  |
| Sweden | 2010 to 2022 | All | Local (municipal council) | Electoral District | 5,900| ✅ |  ✅ | | .998  |
| United Kingdom | 2006 to 2021 (!2020) | 2011, >= 2015 | Local (general) | Ward | 4,000 |  ✅ |  ✅ | | .995 (!2017), .829 (2017) |


## Acknowledgements

In addition to each of the sources listed, I thank Brian Engelsma for his African parliamentary constituency shapefiles, Adrian Frith for South African voting district shapefiles, and Walter Mebane and Rod Alence for 2022 Kenyan presidential election results.
