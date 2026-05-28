# rgph2014tn

<!-- badges: start -->
<!-- badges: end -->

**rgph2014tn** provides delegation-level socioeconomic data from Tunisia's
2014 General Census of Population and Housing (Recensement General de la
Population et de l'Habitat, RGPH 2014).

## Installation

Install the development version from GitHub:

```r
# install.packages("remotes")
remotes::install_github("MedDhia/rgph2014tn")
```

## Quick start

```r
library(rgph2014tn)

# 264 delegations x 169 variables
data(rgph_master)
dim(rgph_master)

# Explore variable definitions
cb <- rgph_codebook()
head(cb)

# Mean unemployment by governorate
tapply(rgph_master$pct_taux_chomage,
       rgph_master$governorate, mean, na.rm = TRUE)
```

## What is in the data?

| Domain | Example variables | Count |
|--------|-------------------|-------|
| Demography | Population, age structure, marital status | 15 |
| Education | Enrollment, literacy, educational attainment | 10 |
| Employment | Unemployment rate, sector, education of workers | 31 |
| Migration | International and internal flows and motives | 19 |
| Household | Water, energy, tenure, equipment, communications | 31 |
| Housing | Type, size, occupancy, infrastructure, facilities | 29 |
| Services | Distance to schools, health, sports, youth centres | 24 |

## Data source

Tunisia National Institute of Statistics (INS), RGPH 2014.
<https://www.ins.tn/>

## License

Data: CC BY 4.0. Package code: CC BY 4.0.
