###################################################################
#
# set up de la carte de France des Crêperies
#
###################################################################

carte_france <- function() {
  library(leaflet)
  #set seed
  set.seed(4)

  #function to construct the map
  source(here::here("R", "interactive_map.R"))

  #data
  localisation <- read.csv("table/20230823-communes-departement-region.csv")
  nom <- read.csv("table/restaurants-noms.csv", sep = ";")
  ouverture <- c("Ouvert", "Bientôt ouvert", "Rénovation")

  lat_random <- sample(localisation$latitude, size = 45, replace = F)
  long_random <- sample(localisation$longitude, size = 45, replace = F)
  etiquette <- sample(x = nom$Nom.restaurant, size = 45, replace = F)
  ouverture_bis <- sample(x = ouverture, size = 45, replace = T)

  data <- cbind(lat_random, long_random, etiquette, ouverture_bis)

  df <- as.data.frame(data)
  df$lng <- as.numeric(df$long_random)
  df$lat <- as.numeric(df$lat_random)

  #color
  pal <- leaflet::colorFactor(
    palette = c("orange", "green", "red"),
    domain = df$ouverture_bis
  )

  #carte des crepes
  legend_colors <- pal(unique(df$ouverture_bis))
  legend_labels <- unique(df$ouverture_bis)

  m <- leaflet::leaflet(df) |>
    leaflet::addProviderTiles(providers$Esri.WorldStreetMap) |>
    leaflet::addTiles() |>
    leaflet::addCircleMarkers(
      lng = ~lng,
      lat = ~lat,
      color = pal(ouverture_bis),
      label = ~etiquette
    ) |>
    leaflet::addLegend(
      position = "bottomleft",
      colors = legend_colors,
      labels = legend_labels,
      title = "Ouverture des restaurants"
    )

  return(m)
}

#mapview::mapshot(m, file = "img/carte_france.png")

