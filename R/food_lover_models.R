#' Food lover models
#'
#' @param data
#'
#' @returns
#'
#' @export
#' @examples
food_lover_models <- function(data) {
  model <- glmmTMB::glmmTMB(
    tot_crepes ~ age + dep,
    data = data,
    family = poisson(link = "log")
  )

  return(model)
}
