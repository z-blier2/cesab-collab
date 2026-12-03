dir.create(here::here("R"))
dir.create(here::here("analyses"))

## Ajout du package leaflet ----
usethis::use_package(package = "leaflet", type = "Imports")

## Installation des packages manquants ----
pak::local_install_deps()

## Chargement des packages et des fonctions R ----
devtools::load_all()

## Render everything in _quarto.yml ----
quarto::quarto_render()
