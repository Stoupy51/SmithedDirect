
#> stewbeet_smithed_direct:v1.0.0/load/main
#
# @within	stewbeet_smithed_direct:v1.0.0/load/resolve
#

# Avoiding multiple executions of the same load function
execute unless score #stewbeet_smithed_direct.loaded load.status matches 1 run function stewbeet_smithed_direct:v1.0.0/load/secondary

