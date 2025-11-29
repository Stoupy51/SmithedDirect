
#> stewbeet_smithed_direct:v1.0.0/load/check_dependencies
#
# @within	stewbeet_smithed_direct:v1.0.0/load/secondary
#

## Check if StewBeet Smithed Direct is loadable (dependencies)
scoreboard players set #dependency_error stewbeet_smithed_direct.data 0
execute if score #dependency_error stewbeet_smithed_direct.data matches 0 unless score #common_signals.major load.status matches 0.. run scoreboard players set #dependency_error stewbeet_smithed_direct.data 1
execute if score #dependency_error stewbeet_smithed_direct.data matches 0 if score #common_signals.major load.status matches 0 unless score #common_signals.minor load.status matches 2.. run scoreboard players set #dependency_error stewbeet_smithed_direct.data 1
execute if score #dependency_error stewbeet_smithed_direct.data matches 0 unless score #furnace_nbt_recipes.major load.status matches 1.. run scoreboard players set #dependency_error stewbeet_smithed_direct.data 1
execute if score #dependency_error stewbeet_smithed_direct.data matches 0 if score #furnace_nbt_recipes.major load.status matches 1 unless score #furnace_nbt_recipes.minor load.status matches 9.. run scoreboard players set #dependency_error stewbeet_smithed_direct.data 1
execute if score #dependency_error stewbeet_smithed_direct.data matches 0 if score #furnace_nbt_recipes.major load.status matches 1 if score #furnace_nbt_recipes.minor load.status matches 9 unless score #furnace_nbt_recipes.patch load.status matches 1.. run scoreboard players set #dependency_error stewbeet_smithed_direct.data 1

