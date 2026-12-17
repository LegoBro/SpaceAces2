#executed by anything


#-------------------------
#party time

#run calculations on marked nodes
scoreboard players reset * sab.navCalcNextTick
scoreboard players set #nav_this_tick sab.var 0
execute as @e[type=marker,tag=sab.nav_calc_next_tick,distance=..100] run function sa_bots:bot/navigation_mode/1_follow_waypoints/sector_route_calc/node_check_incoming_unconditional_fast/_go

#nothing happened? finalize the current sector and quit out
execute if score #nav_this_tick sab.var matches 0 run \
    return run function sa_bots:bot/navigation_mode/1_follow_waypoints/sector_route_calc/finish_sector_route_unconditional with storage sa_bots:waypoint
#=====
#-------------------------


#repeat until done. we need the job done on this game tick!
scoreboard players remove #nav_recursions sab.var 1
execute if score #nav_recursions sab.var matches 1.. run function sa_bots:bot/navigation_mode/1_follow_waypoints/sector_route_calc/_sector_calc_cycle_unconditional