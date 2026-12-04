#' Plot age food lover model
#'
#' @param model
#'
#' @returns
#'
#' @export
#' @examples
plot_food_lover_age <- function(model) {
  x <- visreg::visreg(model, "age", scale = "response")
  # return(plot(model$data$nb_crepes_salee, model$data$age))
  return(x)
}

#' Save plot food lover age
#'
#' @param path
#' @param plot
#'
#' @returns
#'
#' @export
#' @examples
save_plot <- function(plot) {
  ggplot2::ggsave(here::here("outputs", "plot_food_lover_age.png"), plot)
}
