#' Cellphones decision matrix
#'
#' An example decision matrix comparing three cellphone models.
#'
#' @format A data frame with 5 rows (criteria) and 5 columns:
#' \describe{
#'   \item{criteria}{Criterion name (Price, Camera, Storage, Battery Life, Weight).}
#'   \item{Xiaomi, Samsung, iPhone}{Value of each criterion for each model.}
#'   \item{min_max}{Direction of each criterion: `"max"` (the higher the
#'     better) or `"min"` (the lower the better).}
#' }
#' @examples
#' cellphones
#' ahpgaussian(cellphones)
"cellphones"

#' Warships decision matrix
#'
#' Decision matrix used by dos Santos et al. (2021) to choose a new warship
#' for the Brazilian Navy. The first column lists the criteria, the next three
#' columns are the alternatives and the last column says whether each
#' criterion should be maximized or minimized.
#'
#' @format A data frame with 9 rows (criteria) and 5 columns:
#' \describe{
#'   \item{criteria}{Criterion name.}
#'   \item{model_1}{Replicate the current Corvette Barroso.}
#'   \item{model_2}{Build a slightly modernized ship (2,600 ton corvette).}
#'   \item{model_3}{Build a model with more significant modernizations
#'     (3,000 ton corvette).}
#'   \item{min_max}{Direction of each criterion: `"max"` (the higher the
#'     better) or `"min"` (the lower the better).}
#' }
#' @references dos Santos, M, Costa, I. P. de A., & Gomes, C. F. S. (2021)
#'   Multicriteria decision-making in the selection of warships: a new approach
#'   to the ahp method. *International Journal of the Analytic Hierarchy
#'   Process*, 13(1). \doi{10.13033/ijahp.v13i1.833}
#' @examples
#' warships
#' ahpgaussian(warships)
"warships"
