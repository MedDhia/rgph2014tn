#' List Available Data Sheets
#'
#' Returns a character vector of all disaggregated data sheet names available
#' in the package. These correspond to the original Excel worksheets from the
#' INS publication and can be loaded with \code{\link{rgph_load_sheet}}.
#'
#' @return A character vector of sheet names.
#'
#' @export
#'
#' @examples
#' rgph_sheets()
rgph_sheets <- function() {
  c(
    "master_merged", "demo1", "demo2", "educ1", "educ2",
    "emploi1", "emploi2", "emploi2_1", "emploi3", "emploi3_1",
    "mig_ext", "mig_inter",
    "menage_water", "menage_energy", "menage_tenure",
    "menage_entertainment", "menage_equipment", "menage_communication",
    "log_type", "log_rooms", "log_area", "log_occupation",
    "log_infrastructure", "log_facilities",
    "log_dist_primary", "log_dist_college", "log_dist_health",
    "log_dist_sports"
  )
}


#' Load a Disaggregated Data Sheet
#'
#' Loads one of the 28 available data sheets as a \code{data.frame}. These
#' sheets include disaggregations by sex (\code{male}, \code{female},
#' \code{total}), milieu (\code{communal}, \code{non_communal}, \code{total}),
#' and geographic level that are not present in the pre-merged
#' \code{\link{rgph_master}} dataset.
#'
#' @param sheet Character string. Name of the sheet to load. Use
#'   \code{\link{rgph_sheets}()} to see all available names.
#'
#' @return A \code{data.frame}.
#'
#' @details
#' The sheets are stored as gzip-compressed CSV files in \code{inst/extdata}
#' and are read with \code{\link[utils]{read.csv}} (R auto-detects gzip
#' compression). Sheet names match the original Excel
#' worksheet names.
#'
#' Available sheet categories:
#' \describe{
#'   \item{\code{demo1}, \code{demo2}}{Demography: age structure and marital
#'     status, disaggregated by sex and milieu.}
#'   \item{\code{educ1}, \code{educ2}}{Education: attainment, literacy,
#'     enrollment, and internet use.}
#'   \item{\code{emploi1} to \code{emploi3_1}}{Employment: labour force,
#'     sectoral composition, unemployment by education and age.}
#'   \item{\code{mig_ext}, \code{mig_inter}}{External and internal migration.}
#'   \item{\code{menage_*}}{Household characteristics: water, energy, tenure,
#'     entertainment, equipment, communication.}
#'   \item{\code{log_*}}{Housing: type, rooms, area, occupancy status,
#'     infrastructure, facilities, distance to services.}
#' }
#'
#' @export
#' @importFrom utils read.csv
#'
#' @examples
#' # Load demographic data disaggregated by sex and milieu
#' demo <- rgph_load_sheet("demo1")
#' head(demo)
#'
#' # Load employment data
#' emp <- rgph_load_sheet("emploi1")
#' dim(emp)
rgph_load_sheet <- function(sheet) {
  available <- rgph_sheets()
  if (!sheet %in% available) {
    stop(
      sprintf(
        "Sheet '%s' not found. Use rgph_sheets() to see available sheets.",
        sheet
      ),
      call. = FALSE
    )
  }
  path <- system.file(
    "extdata", paste0(sheet, ".csv.gz"),
    package = "rgph2014tn"
  )
  if (path == "") {
    stop(
      sprintf(
        "Data file for sheet '%s' not found in package installation.",
        sheet
      ),
      call. = FALSE
    )
  }
  utils::read.csv(path, stringsAsFactors = FALSE, check.names = FALSE)
}


#' Variable Codebook
#'
#' Returns a \code{data.frame} documenting every variable in
#' \code{\link{rgph_master}}, including the variable name, a
#' human-readable label in English, the thematic domain, the unit of
#' measurement, and a note on the denominator population where applicable.
#'
#' @return A \code{data.frame} with columns \code{variable}, \code{label},
#'   \code{domain}, \code{unit}, and \code{denominator}.
#'
#' @export
#'
#' @examples
#' cb <- rgph_codebook()
#' head(cb, 10)
#'
#' # Find all employment variables
#' cb[cb$domain == "employment", ]
rgph_codebook <- function() {
  path <- system.file("extdata", "codebook.csv", package = "rgph2014tn")
  if (path == "") {
    stop("Codebook file not found in package installation.", call. = FALSE)
  }
  utils::read.csv(path, stringsAsFactors = FALSE, check.names = FALSE)
}
