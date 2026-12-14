#executed by a possible target entity
#executed at the position of the bot (at feet/origin)


#kick out if there are friendly stickybombs nearby already
scoreboard players set #test sab.var 0
execute at @s as @e[type=item_display,tag=standby_sticky_bomb,distance=..4] if score @s Team = #team sab.var run scoreboard players add #test sab.var 1
execute if score #test sab.var matches 1.. run return fail
#=====

#special rules for examining bot waypoints
execute if entity @s[tag=sab.botWaypoint] unless function sa_bots:bot/class_logic/4_bomber/validate_possible_stickybomb_target_waypoint run return fail
#=====

#kick out if no valid LOS
function sa_bots:bot/waypoint_nav/check_los_to_waypoint
execute if score #found_target sab.var matches 0 run return fail
#=====


#ok, we are valid
scoreboard players add #count sab.var 1
tag @s add sab.possibleStickyBombTarget