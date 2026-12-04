###################################################################
#
# functions to set up the contact webpage
#
###################################################################

create_interactive_map <- function(longitude, latitude) {
  library(leaflet)
  map <- leaflet() |>
    addProviderTiles(providers$Esri.WorldStreetMap) |>
    addMarkers(lng = longitude, lat = latitude, popup = "Deuit amañ !") |>
    setView(longitude, latitude, zoom = 15)
  return(map)
}
