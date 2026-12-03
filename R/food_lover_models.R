food_lover_models <- function(data) {
  model <- glmmTMB::glmmTMB(
    age ~ tot_crepes + dep,
    data = data,
    family = poisson(link = "log")
  )

  return(model)
}

food_lover_models_salt_or_sugar <- function(data) {
  model <- glmmTMB::glmmTMB(
    age ~ nb_crepes_salee + nb_crepes_sucree + dep,
    data = data,
    faimy = poisson(link = "log")
  )
  return(model)
}

pak::pak("glmmTMB")

data <- simulate_consumer()
data <- add_age(data)
colnames(data)
food_lover(data)
