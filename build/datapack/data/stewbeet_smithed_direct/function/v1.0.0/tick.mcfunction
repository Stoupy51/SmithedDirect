
#> stewbeet_smithed_direct:v1.0.0/tick
#
# @within	stewbeet_smithed_direct:v1.0.0/load/tick_verification
#

# Timers
scoreboard players add #tick_2 stewbeet_smithed_direct.data 1
scoreboard players add #second_5 stewbeet_smithed_direct.data 1
scoreboard players add #minute stewbeet_smithed_direct.data 1
execute if score #tick_2 stewbeet_smithed_direct.data matches 3.. run function stewbeet_smithed_direct:v1.0.0/tick_2
execute if score #second_5 stewbeet_smithed_direct.data matches 90.. run function stewbeet_smithed_direct:v1.0.0/second_5
execute if score #minute stewbeet_smithed_direct.data matches 1200.. run function stewbeet_smithed_direct:v1.0.0/minute

