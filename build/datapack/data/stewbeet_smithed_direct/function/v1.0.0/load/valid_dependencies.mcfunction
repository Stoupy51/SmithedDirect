
#> stewbeet_smithed_direct:v1.0.0/load/valid_dependencies
#
# @within	stewbeet_smithed_direct:v1.0.0/load/secondary
#			stewbeet_smithed_direct:v1.0.0/load/valid_dependencies 1t replace [ scheduled ]
#

# Waiting for a player to get the game version, but stop function if no player found
execute unless entity @p run schedule function stewbeet_smithed_direct:v1.0.0/load/valid_dependencies 1t replace
execute unless entity @p run return 0
execute store result score #game_version stewbeet_smithed_direct.data run data get entity @p DataVersion

# Check if the game version is supported
scoreboard players set #mcload_error stewbeet_smithed_direct.data 0
execute unless score #game_version stewbeet_smithed_direct.data matches 4556.. run scoreboard players set #mcload_error stewbeet_smithed_direct.data 1

# Decode errors
execute if score #mcload_error stewbeet_smithed_direct.data matches 1 run tellraw @a {"translate": "stewbeet_smithed_direct_error_this_version_is_made_for_minecraft","color":"red"}
execute if score #dependency_error stewbeet_smithed_direct.data matches 1 run tellraw @a {"translate": "stewbeet_smithed_direct_error_libraries_are_missingplease_downlo","color":"red"}
execute if score #dependency_error stewbeet_smithed_direct.data matches 1 unless score #common_signals.major load.status matches 0.. run tellraw @a {"translate": "stewbeet_smithed_direct.common_signals_v0_2_0","color":"gold","click_event":{"action":"open_url","url":"https://github.com/Stoupy51/CommonSignals"}}
execute if score #dependency_error stewbeet_smithed_direct.data matches 1 if score #common_signals.major load.status matches 0 unless score #common_signals.minor load.status matches 2.. run tellraw @a {"translate": "stewbeet_smithed_direct.common_signals_v0_2_0","color":"gold","click_event":{"action":"open_url","url":"https://github.com/Stoupy51/CommonSignals"}}
execute if score #dependency_error stewbeet_smithed_direct.data matches 1 unless score #furnace_nbt_recipes.major load.status matches 1.. run tellraw @a {"translate": "stewbeet_smithed_direct.furnace_nbt_recipes_v1_9_1","color":"gold","click_event":{"action":"open_url","url":"https://github.com/Stoupy51/FurnaceNbtRecipes"}}
execute if score #dependency_error stewbeet_smithed_direct.data matches 1 if score #furnace_nbt_recipes.major load.status matches 1 unless score #furnace_nbt_recipes.minor load.status matches 9.. run tellraw @a {"translate": "stewbeet_smithed_direct.furnace_nbt_recipes_v1_9_1","color":"gold","click_event":{"action":"open_url","url":"https://github.com/Stoupy51/FurnaceNbtRecipes"}}
execute if score #dependency_error stewbeet_smithed_direct.data matches 1 if score #furnace_nbt_recipes.major load.status matches 1 if score #furnace_nbt_recipes.minor load.status matches 9 unless score #furnace_nbt_recipes.patch load.status matches 1.. run tellraw @a {"translate": "stewbeet_smithed_direct.furnace_nbt_recipes_v1_9_1","color":"gold","click_event":{"action":"open_url","url":"https://github.com/Stoupy51/FurnaceNbtRecipes"}}

# Load StewBeet Smithed Direct
execute if score #game_version stewbeet_smithed_direct.data matches 1.. if score #mcload_error stewbeet_smithed_direct.data matches 0 if score #dependency_error stewbeet_smithed_direct.data matches 0 run function stewbeet_smithed_direct:v1.0.0/load/confirm_load

