
#> stewbeet_smithed_direct:v1.0.0/minute
#
# @within	stewbeet_smithed_direct:v1.0.0/tick
#

# Reset timer
scoreboard players set #minute stewbeet_smithed_direct.data 1

execute if score #spam stewbeet_smithed_direct.data matches 1 run say This is a message every minute

