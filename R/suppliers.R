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
load_supp_data <- function(path) {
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
format_coord <- function(df) {
  df <- df |>
    tidyr::separate(
      col = supplier_location,
      into = c("longitude", "latitude"),
      sep = ", "
    )

  df$longitude <- as.numeric(df$longitude)
  df$latitude <- as.numeric(df$latitude)

  return(df)
}


#' make_suppliers_map
#'
#' @param df
#'
#' @returns a map of suppliers
#'
#'
make_suppliers_map <- function(df) {
  df_sf <- sf::st_as_sf(df, coords = c("latitude", "longitude"), crs = 4326)

  france <- sf::st_read(here::here("data", "france.shp"))

  bbox <- sf::st_bbox(france)

  bbox[["ymax"]] <- 51.432218
  bbox[["ymin"]] <- 40.759476
  bbox[["xmax"]] <- 10.134604
  bbox[["xmin"]] <- -5.144793
  bbox <- sf::st_as_sfc(bbox)

  map <- tmap::tm_shape(france, bbox = bbox) +
    tmap::tm_polygons(fill = "#78c2ad", col = NULL) +
    tmap::tm_shape(df_sf) +
    tmap::tm_dots(size = 0.5, fill = "#f8f9fa") +
    tmap::tm_text("supplier_name", ymod = -0.8, col = "#343a40", size = 0.5) +
    tmap::tm_layout(frame = F)

  return(map)
}

#' save_map
#'
#' @param map
#'
#' @returns 
#'
#'
save_map <- function(map) {
  tmap::tmap_save(map,
    file = here::here("outputs", "suppliers_map.jpeg"),
    width = 2000,
    height = 1200)
}
