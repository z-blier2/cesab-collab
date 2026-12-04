###################################################################
#
# functions to set up the contact webpage
#
###################################################################

create_interactive_map <- function(longitude, latitude) {
  library(leaflet)
  link <- "https://maps.app.goo.gl/4DvoDLxstjf6XVev9"
  map <- leaflet() |>
    addProviderTiles(providers$Esri.WorldStreetMap) |>
    addMarkers(
      lng = longitude,
      lat = latitude,
      popup = paste("<a href=\"", link, "\">", "Deuit amañ !", "</a>")
    ) |>
    setView(longitude, latitude, zoom = 15)
  return(map)
}
