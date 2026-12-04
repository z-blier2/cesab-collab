library(targets)
library(tarchetypes)
targets::tar_source()


list(
    # CUSTOMER ANALYSES ##########################################################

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
    ),

    tar_target(
        name = "tab_food_lover",
        command = tab_food_lover_model(food_lover)
    )

    #     tar_target(
    #     name = "plot_age",
    #     command = plot_food_lover_age(food_lover)
    # )

     # SUPPLIERS MAPPING ##########################################################

    # tar_target(
    #     name = raw_suppliers_data,
    #     command = here::here("data", "suppliers_data.csv"),
    #     format = "file"
    # ),

    # tar_target(suppliers_data, command = load_supp_data(raw_suppliers_data)),

    # tar_target(formatted_suppliers_data, command = format_coord(suppliers_data)),

    # tar_target(suppliers_map, command = make_suppliers_map(formatted_suppliers_data))

)
