
#> stewbeet_smithed_direct:v1.0.0/load/tick_verification
#
# @within	#minecraft:tick
#

execute if score #stewbeet_smithed_direct.major load.status matches 1 if score #stewbeet_smithed_direct.minor load.status matches 0 if score #stewbeet_smithed_direct.patch load.status matches 0 run function stewbeet_smithed_direct:v1.0.0/tick

