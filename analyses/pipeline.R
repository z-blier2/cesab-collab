library(targets)
library(tarchetypes)
targets::tar_source()


list(
    tar_target(
        name = "data_customer",
        command = simulate_consumer()
    ),

    tar_target(
        name = "data_customer_with_age",
        command = add_age(data_customer)
    ),

    tar_target(
        name = "food_lover",
        command = food_lover_models(data_customer_with_age)
    )
)
