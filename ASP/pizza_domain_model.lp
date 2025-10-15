% Pizza Workflow Test Case (2-Dimensional)

% ############# TAXONOMY DEFINITIONS #############

% --- Dimension Roots ---
taxonomy_type_root("Type").
taxonomy_type_root("State").

% --- State Hierarchy ---
taxonomy("raw", "State").
taxonomy("mixed", "State").
taxonomy("kneaded", "State").
taxonomy("risen", "State").
taxonomy("rolled", "State").
taxonomy("sauced", "State").
taxonomy("base_sauced", "State").
taxonomy("cheesed", "State").
taxonomy("topped", "State").
taxonomy("hot", "State").
taxonomy("in_oven", "State").
taxonomy("baked", "State").
taxonomy("out_of_oven", "State").
taxonomy("sliced", "State").
taxonomy("served", "State").
taxonomy("consumed", "State").

% --- Type Hierarchy (all are direct children of Type) ---
taxonomy("Flour", "Type").
taxonomy("Salt", "Type").
taxonomy("Yeast", "Type").
taxonomy("Water", "Type").
taxonomy("Tomatoes", "Type").
taxonomy("Herbs", "Type").
taxonomy("Oil", "Type").
taxonomy("Cheese", "Type").
taxonomy("Toppings", "Type").
taxonomy("Oven_cold", "Type").
taxonomy("Plates", "Type").
taxonomy("DryMix", "Type").
taxonomy("KneadedDough", "Type").
taxonomy("RisenDough", "Type").
taxonomy("PizzaBase", "Type").
taxonomy("TomatoSauce", "Type").
taxonomy("SaucedPizzaBase", "Type").
taxonomy("CheesedPizza", "Type").
taxonomy("ReadyToBakePizza", "Type").
taxonomy("PreHeatedOven", "Type").
taxonomy("InsertedPizza", "Type").
taxonomy("BakedPizza", "Type").
taxonomy("ReadyPizza", "Type").
taxonomy("SlicedPizza", "Type").
taxonomy("ServedPizza", "Type").
taxonomy("EatenPizza_1", "Type").


% ############# WORKFLOW I/O #############

% --- Initial Inputs ---
out((0,1), ("Type", "Flour"), ("State", "raw")).
out((0,2), ("Type", "Salt"), ("State", "raw")).
out((0,3), ("Type", "Yeast"), ("State", "raw")).
out((0,4), ("Type", "Water"), ("State", "raw")).
out((0,5), ("Type", "Tomatoes"), ("State", "raw")).
out((0,6), ("Type", "Herbs"), ("State", "raw")).
out((0,7), ("Type", "Oil"), ("State", "raw")).
out((0,8), ("Type", "Cheese"), ("State", "raw")).
out((0,9), ("Type", "Toppings"), ("State", "raw")).
out((0,10), ("Type", "Toppings"), ("State", "raw")).
out((0,11), ("Type", "Oven_cold"), ("State", "raw")).
out((0,12), ("Type", "Plates"), ("State", "raw")).

% --- Final Output ---
in((-1,1), ("Type", "EatenPizza_1"), ("State", "consumed")).


% ############# TOOL ANNOTATIONS #############

annotated("mix_dry_ingredients").
tool_mode("mix_dry_ingredients", 1).
mode_input("mix_dry_ingredients", 1, 1, ("Type", "Flour"), ("State", "raw")).
mode_input("mix_dry_ingredients", 1, 2, ("Type", "Salt"), ("State", "raw")).
mode_input("mix_dry_ingredients", 1, 3, ("Type", "Yeast"), ("State", "raw")).
mode_output("mix_dry_ingredients", 1, 1, ("Type", "DryMix"), ("State", "mixed")).

annotated("add_water_and_knead").
tool_mode("add_water_and_knead", 1).
mode_input("add_water_and_knead", 1, 1, ("Type", "DryMix"), ("State", "mixed")).
mode_input("add_water_and_knead", 1, 2, ("Type", "Water"), ("State", "raw")).
mode_output("add_water_and_knead", 1, 1, ("Type", "KneadedDough"), ("State", "kneaded")).

annotated("let_dough_rise").
tool_mode("let_dough_rise", 1).
mode_input("let_dough_rise", 1, 1, ("Type", "KneadedDough"), ("State", "kneaded")).
mode_output("let_dough_rise", 1, 1, ("Type", "RisenDough"), ("State", "risen")).

annotated("roll_dough").
tool_mode("roll_dough", 1).
mode_input("roll_dough", 1, 1, ("Type", "RisenDough"), ("State", "risen")).
mode_output("roll_dough", 1, 1, ("Type", "PizzaBase"), ("State", "rolled")).

annotated("prepare_sauce").
tool_mode("prepare_sauce", 1).
mode_input("prepare_sauce", 1, 1, ("Type", "Tomatoes"), ("State", "raw")).
mode_input("prepare_sauce", 1, 2, ("Type", "Herbs"), ("State", "raw")).
mode_input("prepare_sauce", 1, 3, ("Type", "Oil"), ("State", "raw")).
mode_input("prepare_sauce", 1, 4, ("Type", "Water"), ("State", "raw")).
mode_output("prepare_sauce", 1, 1, ("Type", "TomatoSauce"), ("State", "sauced")).

annotated("add_sauce").
tool_mode("add_sauce", 1).
mode_input("add_sauce", 1, 1, ("Type", "PizzaBase"), ("State", "rolled")).
mode_input("add_sauce", 1, 2, ("Type", "TomatoSauce"), ("State", "sauced")).
mode_output("add_sauce", 1, 1, ("Type", "SaucedPizzaBase"), ("State", "base_sauced")).

annotated("add_cheese").
tool_mode("add_cheese", 1).
mode_input("add_cheese", 1, 1, ("Type", "SaucedPizzaBase"), ("State", "base_sauced")).
mode_input("add_cheese", 1, 2, ("Type", "Cheese"), ("State", "raw")).
mode_output("add_cheese", 1, 1, ("Type", "CheesedPizza"), ("State", "cheesed")).

annotated("add_toppings").
tool_mode("add_toppings", 1).
mode_input("add_toppings", 1, 1, ("Type", "CheesedPizza"), ("State", "cheesed")).
mode_input("add_toppings", 1, 2, ("Type", "Toppings"), ("State", "raw")).
mode_input("add_toppings", 1, 3, ("Type", "Toppings"), ("State", "raw")).
mode_output("add_toppings", 1, 1, ("Type", "ReadyToBakePizza"), ("State", "topped")).

annotated("preheat_oven").
tool_mode("preheat_oven", 1).
mode_input("preheat_oven", 1, 1, ("Type", "Oven_cold"), ("State", "raw")).
mode_output("preheat_oven", 1, 1, ("Type", "PreHeatedOven"), ("State", "hot")).

annotated("insert_pizza_in_oven").
tool_mode("insert_pizza_in_oven", 1).
mode_input("insert_pizza_in_oven", 1, 1, ("Type", "ReadyToBakePizza"), ("State", "topped")).
mode_input("insert_pizza_in_oven", 1, 2, ("Type", "PreHeatedOven"), ("State", "hot")).
mode_output("insert_pizza_in_oven", 1, 1, ("Type", "InsertedPizza"), ("State", "in_oven")).

annotated("bake_pizza").
tool_mode("bake_pizza", 1).
mode_input("bake_pizza", 1, 1, ("Type", "InsertedPizza"), ("State", "in_oven")).
mode_output("bake_pizza", 1, 1, ("Type", "BakedPizza"), ("State", "baked")).

annotated("takeout_pizza").
tool_mode("takeout_pizza", 1).
mode_input("takeout_pizza", 1, 1, ("Type", "BakedPizza"), ("State", "baked")).
mode_output("takeout_pizza", 1, 1, ("Type", "ReadyPizza"), ("State", "out_of_oven")).

annotated("slice_pizza").
tool_mode("slice_pizza", 1).
mode_input("slice_pizza", 1, 1, ("Type", "ReadyPizza"), ("State", "out_of_oven")).
mode_output("slice_pizza", 1, 1, ("Type", "SlicedPizza"), ("State", "sliced")).

annotated("serve_pizza").
tool_mode("serve_pizza", 1).
mode_input("serve_pizza", 1, 1, ("Type", "SlicedPizza"), ("State", "sliced")).
mode_input("serve_pizza", 1, 2, ("Type", "Plates"), ("State", "raw")).
mode_output("serve_pizza", 1, 1, ("Type", "ServedPizza"), ("State", "served")).

annotated("eat_pizza").
tool_mode("eat_pizza", 1).
mode_input("eat_pizza", 1, 1, ("Type", "ServedPizza"), ("State", "served")).
mode_output("eat_pizza", 1, 1, ("Type", "EatenPizza_1"), ("State", "consumed")).
