simulate_consumer <- function() {
  nom_dep <- data.table::fread(here::here("table", "departements-region.csv"))
  id <- sample(c(100000:999999), 1000, replace = FALSE)
  dep <- sample(nom_dep$dep_name, 1000, replace = TRUE)
  data <- data.frame(id = id, dep = dep)
  data$nb_crepes_salee <- sample(0:3, 1000, replace = TRUE)
  data$nb_crepes_sucree <- rpois(1000, 1.2)
  data <- data |>
    dplyr::mutate(
      tot_crepes = nb_crepes_salee + nb_crepes_sucree
    )
  data$glyc <- rnorm(1000, 1.2, 0.3)

  return(data)
}

add_age <- function(data) {
  tranches <- c("18-30", "31-65", "65+")
  probas <- c(0.327, 0.553, 0.120)
  data <- data |>
    dplyr::mutate(
      age = sample(tranches, 1000, prob = probas, replace = TRUE),
      age = dplyr::case_when(
        age == "18-30" ~ sample(18:30, dplyr::n(), replace = TRUE),
        age == "31-65" ~ sample(31:65, dplyr::n(), replace = TRUE),
        age == "65+" ~ sample(66:99, dplyr::n(), replace = TRUE)
      )
    )

  return(data)
}
