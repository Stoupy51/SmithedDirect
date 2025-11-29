
#> stewbeet_smithed_direct:v1.0.0/load/enumerate
#
# @within	#stewbeet_smithed_direct:enumerate
#

# If current major is too low, set it to the current major
execute unless score #stewbeet_smithed_direct.major load.status matches 1.. run scoreboard players set #stewbeet_smithed_direct.major load.status 1

# If current minor is too low, set it to the current minor (only if major is correct)
execute if score #stewbeet_smithed_direct.major load.status matches 1 unless score #stewbeet_smithed_direct.minor load.status matches 0.. run scoreboard players set #stewbeet_smithed_direct.minor load.status 0

# If current patch is too low, set it to the current patch (only if major and minor are correct)
execute if score #stewbeet_smithed_direct.major load.status matches 1 if score #stewbeet_smithed_direct.minor load.status matches 0 unless score #stewbeet_smithed_direct.patch load.status matches 0.. run scoreboard players set #stewbeet_smithed_direct.patch load.status 0

