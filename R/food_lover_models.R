#' Food lover model
#'
#' @param data
#'
#' @returns
#'
#' @export
#' @examples
#'
food_lover_models <- function(data) {
  model <- glm(
    tot_crepes ~ age,
    data = data,
    family = poisson(link = "log")
  )
  return(model)
}

tab_food_lover_model <- function(model) {
  modelsummary::modelsummary(model)
}
