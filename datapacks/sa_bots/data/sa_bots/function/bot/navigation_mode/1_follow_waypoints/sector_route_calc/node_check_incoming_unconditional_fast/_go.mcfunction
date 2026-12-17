#executed by a bot waypoint


#we are going to check all of our incoming connections and see if this is a shorter route than previously thought


#this function has the potential to cause huge lag spikes!
#previously i was using a macro for-loop to iterate trhough incoming connections
#...but in this case, it'd be best to hard-code as much as possible.

execute unless data entity @s data.incoming[0] run return run execute unless score @s sab.navCalcNextTick matches 1 run tag @s remove sab.nav_calc_next_tick
#=====
#0
function sa_bots:bot/navigation_mode/1_follow_waypoints/sector_route_calc/node_check_incoming_unconditional_fast/0


execute unless data entity @s data.incoming[1] run return run execute unless score @s sab.navCalcNextTick matches 1 run tag @s remove sab.nav_calc_next_tick
#=====
#1
function sa_bots:bot/navigation_mode/1_follow_waypoints/sector_route_calc/node_check_incoming_unconditional_fast/1


execute unless data entity @s data.incoming[2] run return run execute unless score @s sab.navCalcNextTick matches 1 run tag @s remove sab.nav_calc_next_tick
#=====
#2
function sa_bots:bot/navigation_mode/1_follow_waypoints/sector_route_calc/node_check_incoming_unconditional_fast/2


execute unless data entity @s data.incoming[3] run return run execute unless score @s sab.navCalcNextTick matches 1 run tag @s remove sab.nav_calc_next_tick
#=====
#3
function sa_bots:bot/navigation_mode/1_follow_waypoints/sector_route_calc/node_check_incoming_unconditional_fast/3


execute unless data entity @s data.incoming[4] run return run execute unless score @s sab.navCalcNextTick matches 1 run tag @s remove sab.nav_calc_next_tick
#=====
#4
function sa_bots:bot/navigation_mode/1_follow_waypoints/sector_route_calc/node_check_incoming_unconditional_fast/4


execute unless data entity @s data.incoming[5] run return run execute unless score @s sab.navCalcNextTick matches 1 run tag @s remove sab.nav_calc_next_tick
#=====
#5
function sa_bots:bot/navigation_mode/1_follow_waypoints/sector_route_calc/node_check_incoming_unconditional_fast/5



#use the old slow method iterate through incoming connections beyond [4]
execute if data entity @s data.incoming[6] run function sa_bots:bot/navigation_mode/1_follow_waypoints/sector_route_calc/node_check_incoming_unconditional_fast/6_plus


#clean up tags on self (unless another node just told us to calc again next tick)
execute unless score @s sab.navCalcNextTick matches 1 run tag @s remove sab.nav_calc_next_tick