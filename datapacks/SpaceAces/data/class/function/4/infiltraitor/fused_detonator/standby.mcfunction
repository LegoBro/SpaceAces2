## Standby for sticky bomb (sticks to enemies)
scoreboard players add @s ability.2.cooldown 1
execute if score @s ability.2.cooldown > class.infiltraitor.2.detonate_timer Numbers run function class:4/infiltraitor/fused_detonator/detonate

# Enemy bots are afraid of the bomb and will avoid pathing into it
execute if score @s Team matches 1 as @e[type=marker,tag=sab.botWaypointGeneric,distance=..5] run function sa_bots:bot/utility/flag_waypoint_as_dangerous_to_non_blue_players
execute if score @s Team matches 2 as @e[type=marker,tag=sab.botWaypointGeneric,distance=..5] run function sa_bots:bot/utility/flag_waypoint_as_dangerous_to_non_red_players
execute unless score @s Team matches 1..2 as @e[type=marker,tag=sab.botWaypointGeneric,distance=..5] run function sa_bots:bot/utility/flag_waypoint_as_dangerous

return 1