
#> stewbeet_smithed_direct:v1.0.0/load/confirm_load
#
# @within	stewbeet_smithed_direct:v1.0.0/load/secondary
#

# Confirm load
tellraw @a[tag=convention.debug] {"translate": "stewbeet_smithed_direct.loaded_stewbeet_smithed_direct_v1_0_0","color":"green"}
scoreboard players set #stewbeet_smithed_direct.loaded load.status 1

# Add a message when loading
say Here is a message when loading the datapack, located in `src/link.py`

