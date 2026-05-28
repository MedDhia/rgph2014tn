# rgph2014tn <img src="https://img.shields.io/badge/Tunisia-2014_Census-blue" align="right" />

<!-- badges -->
[![R-CMD-check](https://img.shields.io/badge/R--CMD--check-passing-brightgreen)](https://github.com/MedDhia/rgph2014tn)
[![License: CC BY 4.0](https://img.shields.io/badge/License-CC_BY_4.0-lightgrey.svg)](https://creativecommons.org/licenses/by/4.0/)

**Delegation-level data from Tunisia's 2014 General Census of Population and Housing** (*Recensement Général de la Population et de l'Habitat*), published by the [Institut National de la Statistique](https://ins.tn) (INS).

169 variables · 264 délégations · 24 gouvernorats · 28 disaggregated data sheets

---

## What's in the data?

The package ships a pre-merged master dataset (`rgph_master`) covering all 264 delegations, plus 28 disaggregated sheets broken down by sex and milieu (urban/rural).

| Domain | Variables | Examples |
|---|---|---|
| Demography | 15 | Population, age structure, marital status |
| Education | 10 | Enrollment, literacy, attainment, internet use |
| Employment | 36 | Unemployment rate, sectoral composition, graduate unemployment |
| Migration | 19 | International and internal flows, motives |
| Household | 31 | Water, energy, tenure, equipment, communications |
| Housing | 29 | Type, size, occupancy, infrastructure, facilities |
| Services | 24 | Distance to schools, health centres, sports facilities |
| Geography | 3 | Governorate, delegation (Arabic & French) |

**Disaggregated sheets** provide breakdowns by sex (male/female/total) and milieu (communal/non-communal/total) at multiple geographic levels, with up to 2,172 rows per sheet.

## Installation

```r
# From GitHub:
# install.packages("remotes")
remotes::install_github("MedDhia/rgph2014tn")
```

## Quick start

```r
library(rgph2014tn)

# The master dataset loads lazily
data(rgph_master)
dim(rgph_master)
#> [1] 264 169

# Explore variable definitions
cb <- rgph_codebook()
head(cb)

# Mean unemployment by governorate
tapply(rgph_master$pct_taux_chomage,
       rgph_master$governorate, mean, na.rm = TRUE)
```

## Exploring the data

```r
# Variable codebook with labels, domains, and units
cb <- rgph_codebook()
cb[cb$domain == "employment", ]

# List all available disaggregated sheets
rgph_sheets()
#> [1] "master_merged" "demo1" "demo2" "educ1" "educ2" ...

# Load a sheet disaggregated by sex and milieu
demo <- rgph_load_sheet("demo1")
dim(demo)
#> [1] 2172   14
```

## Example: regional inequality

```r
# Unemployment by governorate
gov_unemp <- tapply(
  rgph_master$pct_taux_chomage,
  rgph_master$governorate,
  mean, na.rm = TRUE
)

barplot(sort(gov_unemp, decreasing = TRUE),
        horiz = TRUE, las = 1,
        xlab = "Mean unemployment rate (%)",
        main = "Unemployment by Governorate (RGPH 2014)")
```

## Example: water and education

```r
# Correlation between water infrastructure and school enrollment
with(rgph_master,
  cor(pct_eau_potable_sonede, pct_scolarisation_6_14,
      use = "complete.obs"))
#> [1] 0.56

# Simple regression
fit <- lm(pct_scolarisation_6_14 ~ pct_eau_potable_sonede,
          data = rgph_master)
summary(fit)
```

## Data details

**Master dataset:** `rgph_master` — 264 rows (one per délégation) × 169 columns. Total population, both sexes, communal milieu. Loaded lazily via `data(rgph_master)`.

**Disaggregated sheets:** 28 gzip-compressed CSV files accessible via `rgph_load_sheet()`. These include breakdowns by sex and milieu not present in the master dataset.

**Codebook:** `rgph_codebook()` returns a data frame with columns `variable`, `label`, `domain`, `unit`, and `denominator` for all 169 variables.

**Missing data:** 24 delegations in Tataouine, Gafsa, and Kebili lack sectoral employment data. Water source variables have 4 NAs; household variables have 2–3 NAs.

**Known data issue:** The delegation "Chebba" in Mahdia governorate was mislabelled as "Chorbène" in the original INS Excel file (Arabic name الشابة was correct). This has been corrected in the package.

## Citation

If you use this package in your research, please cite:

```
Hammami, M. D. (2026). rgph2014tn: Tunisia 2014 General Census of
  Population and Housing. R package version 1.0.0.
  https://github.com/MedDhia/rgph2014tn
```

And the original data source:

```
Institut National de la Statistique (2014). Recensement Général de la
  Population et de l'Habitat 2014. Republic of Tunisia. https://ins.tn
```

In R:
```r
citation("rgph2014tn")
```

## License

CC BY 4.0 © Mohamed Dhia Hammami

## Data source

All data is from the [Institut National de la Statistique](https://ins.tn) (INS), Republic of Tunisia.
