#executed by a bot when we've reached a waypoint
#executed with data entity @s data.move_targets[0]
#   $(uuid4) = name of the waypoint we're collecting
#   $(x) $(y) $(z) = the coordinates of our movement target. this might be different than the position of the waypoint!


#must be above target, otherwise kick out
execute unless score @s sab.botMoveTargetDY matches -10.. run return 0
#=====

#remember our height relative to the waypoint
scoreboard players operation #bot_move_target_dy sab.var = @s sab.botMoveTargetDY

#reset sub-target look state
scoreboard players set @s sab.botLookingForSubTargets 0
#note about sab.botLookingForSubTargets:
# -1 = don't generate sub-targets until we reach our next primary target
# 0 = not looking, but will look if stuck
# 1 = actively looking
# 2 = already generated a sub-target

#are we chasing a sub-target? simply pop it off the stack and go for the next target we have. no need for all the complicated nonsense in this function
execute unless data entity @s data.move_targets[0].metadata{is_sub_target:0} run \
    return run function sa_bots:bot/waypoint_nav/pop_move_target_off_stack
#=====

#if in navigation mode 2 or 3, force back to 1 if we collected a primary target
execute if score @s sab.botNavigationMode matches 2..3 run scoreboard players set @s sab.botNavigationMode 1

#are we in the air?
scoreboard players operation #on_ground sab.var = @s sab.onGround

#we can be blocked from collecting this waypoint based on several factors...
$execute as b-0-0-0-$(uuid4) unless function sa_bots:bot/navigation_mode/1_follow_waypoints/collect_waypoint/target_waypoint_gatekeeping run return 0
#=====

#final check: LOS must exist to move_target coordinates (#found_target sab.var will be 1 if true)
scoreboard players set #found_target sab.var 0
$execute positioned 0.0 0.0 0.0 positioned ~$(x) ~$(y) ~$(z) run tp e-0-0-0-10 ~ ~ ~ 
execute as e-0-0-0-10 run function sa_bots:bot/waypoint_nav/check_los_to_waypoint
tp e-0-0-0-10 0 50 0
execute if score #found_target sab.var matches 0 run return 0
#=====


#remember whether we're using unconditional nav or not
scoreboard players operation #using_unconditional_nav sab.var = @s sab.botUsingUnconditionalNav

#remember what specific tags we're looking for
scoreboard players operation #look_for_waypoint_tag sab.var = @s sab.botLookingForWaypointTag

#remember what team we're on
scoreboard players operation #team sab.var = @s Team

#by default: do not force using a subroute (some destination actions might change this)
scoreboard players set #force_subroute sab.var 0

#determine what our destination is
scoreboard players set #goal_sector sab.var 0
scoreboard players set #goal_id sab.var -1
scoreboard players operation #prev_goal_id sab.var = @s sab.botLastDestinationUUID
execute if data entity @s data.destinations[0] store result score #goal_sector sab.var run data get entity @s data.destinations[0].sector
execute if data entity @s data.destinations[0] store result score #goal_id sab.var run data get entity @s data.destinations[0].id
execute if score #goal_id sab.var matches -1 run tellraw @a[gamemode=!adventure] [{text:"[ ! ] Bot reached a waypoint and doesn't have a destination!",color:red},"\n",{text:"sab.botTask=",color:white},{score:{name:"@s",objective:"sab.botTask"}}]



#get data from waypoint
tag @s add sab.self
$execute as b-0-0-0-$(uuid4) run function sa_bots:bot/navigation_mode/1_follow_waypoints/collect_waypoint/fetch_data

#update what sector the bot is in
execute if score #collected_waypoint_sector sab.var matches 1.. run function sa_bots:bot/utility/bot_update_sector_and_nav_preference


#make sure we're reading the correct distance at this waypoint based on the nav type we're using
execute if score #using_unconditional_nav sab.var matches ..0 run scoreboard players operation #distance_at_this_waypoint_confirm sab.var = #distance_at_this_waypoint sab.var
execute if score #using_unconditional_nav sab.var matches 1..2 run scoreboard players operation #distance_at_this_waypoint_confirm sab.var = #distance_at_this_waypoint_uc sab.var
execute if score #using_unconditional_nav sab.var matches 3 run scoreboard players operation #distance_at_this_waypoint_confirm sab.var = #distance_at_this_waypoint_open sab.var

#get variables ready
scoreboard players set #found_target sab.var 0
scoreboard players set #chosen_outgoing sab.var -1
scoreboard players set #chosen_event sab.var 0
scoreboard players set #event_failed sab.var 0

#if we were told to avoid certain routes, we may ignore this advice if we're low skill or highly confident
execute if function sa_bots:bot/navigation_mode/1_follow_waypoints/collect_waypoint/check_if_bot_ignores_danger run \
    tag @e[type=marker,distance=..1,tag=sab.markAvoidWaypoint] remove sab.markAvoidWaypoint

#now sort through generated sab.routeSort markers to see which ones we want to take
#note: "#distance_at_this_waypoint_confirm sab.var" is the distance to destination at this waypoint
scoreboard players set #count sab.var 0
scoreboard players set #count_valid sab.var 0
scoreboard players set #count_avoid sab.var 0
execute unless entity @s[tag=sab.botRunAwayFromDestination] as @e[type=marker,distance=..1,tag=sab.routeSort] run function sa_bots:bot/navigation_mode/1_follow_waypoints/collect_waypoint/routes_count_valid
execute if entity @s[tag=sab.botRunAwayFromDestination] as @e[type=marker,distance=..1,tag=sab.routeSort] run function sa_bots:bot/navigation_mode/1_follow_waypoints/collect_waypoint/routes_count_valid_avoid_destination
#pick a route
execute if score #count_valid sab.var matches 1.. run function sa_bots:bot/navigation_mode/1_follow_waypoints/collect_waypoint/routes_pick_from_valid
execute unless score #count_valid sab.var matches 1.. if score #count sab.var matches 1.. run function sa_bots:bot/navigation_mode/1_follow_waypoints/collect_waypoint/routes_pick_random

#if we were using unconditional nav (mode 2) or open-pathway nav (mode 3), failed to execute an event, and got sent down a random pathway: go back to using conditional nav
execute if score #using_unconditional_nav sab.var matches 2..3 if score #count_valid sab.var matches 0 \
    if score #event_failed sab.var matches 1.. run scoreboard players set @s sab.botUsingUnconditionalNav 0

#clean up tags
tag @s remove sab.self
tag @s[tag=sab.botRunAwayFromDestination] remove sab.botRunAwayFromDestination

#debug, say which outgoing was chosen
execute if score #debug_show_junction_decisions sab.var matches 1 run \
    tellraw @a[gamemode=spectator,distance=..3] [{translate:"sa_bot.debug.chosen_outgoing",with:[{score:{name:"#chosen_outgoing",objective:"sab.var"}}],color:yellow}]

#mutate spread bias x and z each time we go after a waypoint
execute if score #chosen_outgoing sab.var matches 0.. run function sa_bots:bot/navigation_mode/1_follow_waypoints/spread/spread_bias_think

#look up the direction we chose
execute store result storage sa_bots:generic index int 1 run scoreboard players get #chosen_outgoing sab.var
$execute if score #chosen_outgoing sab.var matches 0.. as b-0-0-0-$(uuid4) run \
    function sa_bots:bot/navigation_mode/1_follow_waypoints/collect_waypoint/get_chosen_target with storage sa_bots:generic

#adopt target data
execute unless score #found_target sab.var matches 1.. if entity @s[tag=sab.doNotUpdateMoveTarget] run function sa_bots:bot/navigation_mode/1_follow_waypoints/collect_waypoint/adopt_target_data
execute if score #found_target sab.var matches 1.. run function sa_bots:bot/navigation_mode/1_follow_waypoints/collect_waypoint/adopt_target_data

#check if there's an easy path from us to the target. if not, we might need to improvise down the road
execute if score #found_target sab.var matches 1.. if score @s sab.botMoveState matches 0..1 run \
    function sa_bots:bot/waypoint_nav/sub_target/check_for_direct_path_to_waypoint_prep

#execute event, if we have one
execute if score #chosen_event sab.var matches 1.. run function sa_bots:bot/navigation_mode/1_follow_waypoints/event/_event_execute_index

#if we found a specific waypoint tag we were looking for, bot will respond accordingly
execute if score #look_for_waypoint_tag sab.var matches 100000.. run \
    function sa_bots:bot/navigation_mode/1_follow_waypoints/collect_waypoint/bot_react_to_specific_waypoint_tag with storage sa_bots:generic


#if we didn't find anything valid, go into "roam" mode for a while
execute if score #found_target sab.var matches 0 unless score #count_avoid sab.var matches 1.. unless entity @s[tag=sab.doNotUpdateMoveTarget] run function sa_bots:bot/navigation_mode/0_roam/enter_roam_forget_move_targets
#...or wait for a second, in the case that we're avoiding some obstacle
execute if score #found_target sab.var matches 0 if score #count_avoid sab.var matches 1.. run scoreboard players set @s sab.botPauseTime 3
#if we had multiple options and all of them were dangerous, try to find safety!
execute if score #found_target sab.var matches 0 if score #count_avoid sab.var matches 2.. unless score @s sab.botTask matches 28 run function sa_bots:bot/entity_task/add_non_base_task_macro {choice:28}


#cleanup
scoreboard players reset * sab.markDistance
scoreboard players reset * sab.markIndex
kill @e[type=marker,distance=..1,tag=sab.routeSort]
tag @s[tag=sab.doNotUpdateMoveTarget] remove sab.doNotUpdateMoveTarget

#man, this function and its subroutines were a piece of work...