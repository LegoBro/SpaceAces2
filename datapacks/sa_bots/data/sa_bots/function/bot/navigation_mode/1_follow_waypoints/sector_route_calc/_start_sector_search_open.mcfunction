#first, check if the route we're looking at has already been generated
execute store result storage sa_bots:generic id int 1 run scoreboard players get #goal_id sab.var
execute store result score #use_channel_open sab.var run function sa_bots:bot/navigation_mode/1_follow_waypoints/sector_route_calc/check_if_target_already_cached_open with storage sa_bots:generic
#if so, get our channel and leave
execute if score #use_channel_open sab.var matches 1.. run \
    return 1
#=====


#if not generated already, we're gonna have some FUN

#find a new channel to generate stuff in
scoreboard players add #sector_nav_cache_channel_open sab.var 1
execute if score #sector_nav_cache_channel_open sab.var matches 21.. run scoreboard players set #sector_nav_cache_channel_open sab.var 1
#remember what channel that was
scoreboard players operation #use_channel_open sab.var = #sector_nav_cache_channel_open sab.var
execute store result storage sa_bots:waypoint channel int 1 run scoreboard players get #use_channel_open sab.var
#reset everything in the cache
#open
execute if score #use_channel_open sab.var matches 1 run scoreboard players reset * sab.navSectorCacheChannelOpen1
execute if score #use_channel_open sab.var matches 2 run scoreboard players reset * sab.navSectorCacheChannelOpen2
execute if score #use_channel_open sab.var matches 3 run scoreboard players reset * sab.navSectorCacheChannelOpen3
execute if score #use_channel_open sab.var matches 4 run scoreboard players reset * sab.navSectorCacheChannelOpen4
execute if score #use_channel_open sab.var matches 5 run scoreboard players reset * sab.navSectorCacheChannelOpen5
execute if score #use_channel_open sab.var matches 6 run scoreboard players reset * sab.navSectorCacheChannelOpen6
execute if score #use_channel_open sab.var matches 7 run scoreboard players reset * sab.navSectorCacheChannelOpen7
execute if score #use_channel_open sab.var matches 8 run scoreboard players reset * sab.navSectorCacheChannelOpen8
execute if score #use_channel_open sab.var matches 9 run scoreboard players reset * sab.navSectorCacheChannelOpen9
execute if score #use_channel_open sab.var matches 10 run scoreboard players reset * sab.navSectorCacheChannelOpen10
execute if score #use_channel_open sab.var matches 11 run scoreboard players reset * sab.navSectorCacheChannelOpen11
execute if score #use_channel_open sab.var matches 12 run scoreboard players reset * sab.navSectorCacheChannelOpen12
execute if score #use_channel_open sab.var matches 13 run scoreboard players reset * sab.navSectorCacheChannelOpen13
execute if score #use_channel_open sab.var matches 14 run scoreboard players reset * sab.navSectorCacheChannelOpen14
execute if score #use_channel_open sab.var matches 15 run scoreboard players reset * sab.navSectorCacheChannelOpen15
execute if score #use_channel_open sab.var matches 16 run scoreboard players reset * sab.navSectorCacheChannelOpen16
execute if score #use_channel_open sab.var matches 17 run scoreboard players reset * sab.navSectorCacheChannelOpen17
execute if score #use_channel_open sab.var matches 18 run scoreboard players reset * sab.navSectorCacheChannelOpen18
execute if score #use_channel_open sab.var matches 19 run scoreboard players reset * sab.navSectorCacheChannelOpen19
execute if score #use_channel_open sab.var matches 20 run scoreboard players reset * sab.navSectorCacheChannelOpen20

#reset variables
scoreboard players operation #nav_calc_sector sab.var = #goal_sector sab.var
scoreboard players set #nav_calc_sector_progress sab.var 0
scoreboard players set #nav_total_count sab.var 0
scoreboard players operation #nav_recursions sab.var = #MAX_NAV_CYCLES_WITHIN_SECTOR sab.var
scoreboard players set #nav_calc_phase sab.var 2

#we're going to generate a route starting from our destination node
execute store result storage sa_bots:waypoint nav_index int 1 run scoreboard players get #goal_sector sab.var
execute store result storage uuid:in UUID[3] int 1 run scoreboard players get #goal_id sab.var
function sa_uuid4:convert
data modify storage sa_bots:waypoint waypoint_target_string set from storage uuid:out plain
function sa_bots:bot/navigation_mode/1_follow_waypoints/sector_route_calc/prepare_for_first_cycle with storage sa_bots:waypoint


#alright, go for it
execute store result storage sa_bots:waypoint waypoint_target int 1 run scoreboard players get #goal_id sab.var
data modify storage sa_bots:waypoint command set value "function sa_bots:bot/navigation_mode/1_follow_waypoints/sector_route_calc/evaluate_waypoint_in_sector_open with storage sa_bots:waypoint"
function sa_bots:bot/navigation_mode/1_follow_waypoints/sector_route_calc/_sector_calc_cycle_open