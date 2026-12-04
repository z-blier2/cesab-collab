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
        name = "food_lover_age",
        command = food_lover_model(data_customer_with_age)
    ),

    tar_target(
        name = "tab_food_lover_age",
        command = tab_food_lover_model(food_lover_age)
    ),

    tar_target(
        name = "plot_age",
        command = plot_food_lover_age(food_lover_age, data_customer_with_age)
    ),

    tar_target(
        name = "save_plot_age",
        command = save_plot(plot_age)
    )
)
