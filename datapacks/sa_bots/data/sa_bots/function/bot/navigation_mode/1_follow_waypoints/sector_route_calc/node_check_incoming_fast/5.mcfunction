#executed by the source waypoint


#get distance to target (already pre-calculated and stored on incoming connection struct)
execute store result score #distance sab.var run data get entity @s data.incoming[5][2]
#now add to our own distance to sector which was calculated before
scoreboard players operation #distance sab.var += @s sab.navCalc

#is this a conditional connection OR and a connection that requires an open pathway? if so, ignore it.
execute store result score #read sab.var run data get entity @s data.incoming[5][3]

#run evaluation on the waypoint at index i
data modify storage sa_bots:waypoint waypoint_target_string set from entity @s data.incoming[5][1]
execute unless score #read sab.var matches 1..2 run function sa_bots:editor/utility/run_command_as_waypoint_macro with storage sa_bots:waypoint