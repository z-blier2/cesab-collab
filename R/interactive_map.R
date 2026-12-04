###################################################################
#
# functions to set up the contact webpage
#
###################################################################

create_interactive_map <- function(longitude, latitude) {
  library(leaflet)
  map <- leaflet() |>
    addProviderTiles(providers$Esri.WorldStreetMap) |>
    addMarkers(lng = longitude, lat = latitude) |>
    setView(longitude, latitude, zoom = 15)
  return(map)
}

create_interactive_map_france <- function(longitude, latitude) {
  library(leaflet)
  map <- leaflet() |>
    addProviderTiles(providers$Esri.WorldStreetMap) |>
    addMarkers(lng = longitude, lat = latitude) |>
    setView(longitude, latitude, zoom = 15)
  return(map)
}
