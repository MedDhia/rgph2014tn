## ------------------------------------------------------------------
## prepare_data.R
##
## Builds data/rgph_master.rda from inst/extdata/master_merged.csv.gz.
##
## Run once from the package root in an R session:
##   source("data-raw/prepare_data.R")
##
## No external packages required (base R only).
## ------------------------------------------------------------------

# --- 1. Read the master CSV ----------------------------------------
master_path <- file.path("inst", "extdata", "master_merged.csv.gz")
if (!file.exists(master_path)) {
  stop(
    "master_merged.csv.gz not found in inst/extdata/.\n",
    "Run this script from the package root directory.",
    call. = FALSE
  )
}

rgph_master <- read.csv(
  gzfile(master_path),
  stringsAsFactors = FALSE,
  check.names = FALSE
)

# --- 2. Enforce column types ----------------------------------------
char_cols <- c("governorate", "delegation_ar", "delegation_fr")
for (col in char_cols) {
  rgph_master[[col]] <- as.character(rgph_master[[col]])
}

int_cols <- c(
  "pop_15plus", "population", "pop_10plus_educ", "pop_15plus_econ",
  "pct_actifs_occupes", "pct_chomeurs", "pct_taux_activite",
  "occupes_15plus", "chomeurs_15plus"
)
for (col in int_cols) {
  if (col %in% names(rgph_master)) {
    rgph_master[[col]] <- as.integer(rgph_master[[col]])
  }
}

numeric_cols <- setdiff(names(rgph_master), c(char_cols, int_cols))
for (col in numeric_cols) {
  rgph_master[[col]] <- as.numeric(rgph_master[[col]])
}

# --- 3. Validate ---------------------------------------------------
stopifnot(
  is.data.frame(rgph_master),
  nrow(rgph_master) == 264L,
  ncol(rgph_master) == 169L,
  length(unique(rgph_master$governorate)) == 24L,
  all(c("governorate", "delegation_fr", "population") %in% names(rgph_master))
)

cat(sprintf(
  "rgph_master: %d rows x %d cols, %d governorates. OK.\n",
  nrow(rgph_master), ncol(rgph_master),
  length(unique(rgph_master$governorate))
))

# --- 4. Save as .rda with xz compression ---------------------------
dir.create("data", showWarnings = FALSE)
save(
  rgph_master,
  file = file.path("data", "rgph_master.rda"),
  compress = "xz"
)

cat("Created: data/rgph_master.rda\n")
cat("Done. You can now run: R CMD build . && R CMD check --as-cran rgph2014tn_1.0.0.tar.gz\n")
