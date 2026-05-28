#' @title rgph2014tn: Tunisia 2014 Population and Housing Census Data
#'
#' @description
#' Delegation-level results from Tunisia's 2014 General Population and Housing
#' Census (Recensement General de la Population et de l'Habitat, RGPH). Contains
#' 264 delegations nested within 24 governorates and 169 variables spanning
#' demography, education, employment, migration, household characteristics,
#' housing conditions, and proximity to public services.
#'
#' @section Datasets:
#' The package provides one pre-merged \code{data.frame} loaded lazily:
#'
#' \describe{
#'   \item{\code{\link{rgph_master}}}{264 x 169 merged delegation-level dataset
#'     (total population, both sexes, communal milieu). One row per delegation.}
#' }
#'
#' Additional disaggregated tables (by sex, milieu) are available via
#' \code{\link{rgph_load_sheet}()}.
#'
#' @section Helper functions:
#' \describe{
#'   \item{\code{\link{rgph_sheets}()}}{List all available data sheets.}
#'   \item{\code{\link{rgph_load_sheet}()}}{Load any disaggregated sheet as a
#'     \code{data.frame}.}
#'   \item{\code{\link{rgph_codebook}()}}{Return a codebook \code{data.frame}
#'     documenting every variable.}
#' }
#'
#' @section Data source:
#' Institut National de la Statistique (INS), Republic of Tunisia.
#' Recensement General de la Population et de l'Habitat 2014.
#' \url{https://www.ins.tn/}
#'
#' @docType package
#' @name rgph2014tn-package
#' @aliases rgph2014tn
"_PACKAGE"
