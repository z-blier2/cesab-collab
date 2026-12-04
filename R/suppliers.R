#############################################
## suppliers.R: mapping crêperie suppliers ##
#############################################

#' load_supp_data
#'
#' @param path a character string containing the path to the supplier info
#'
#' @returns a data frame with supplier info
#'
#' @export
#' @examples
load_supp_data <- function(path){

  supp_data <- read.csv(file = here::here(path))
  return(supp_data)
  
}

#' format_coord
#'
#' @param df
#'
#' @returns the data frame with correctly formatted coordinates
#'
#' @export
#' @examples
format_coord <- function(df){

  df <- df |> tidyr::separate(col = supplier_location,
    into = c("longitude", "latitude"),
    sep = ", ")

  df$longitude <- as.numeric(df$longitude)
  df$latitude  <- as.numeric(df$latitude)

  return(df)

}

