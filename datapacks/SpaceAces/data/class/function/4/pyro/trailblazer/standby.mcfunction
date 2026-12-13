## Standby for firebomb
particle minecraft:flame ~ ~ ~ 1 1.5 1 0.001 5
scoreboard players operation place_id id = @s id
scoreboard players operation Team Team = @s Team
execute as @e[distance=..3,tag=hb] unless score @s Team = Team Team run function class:4/pyro/trailblazer/damage
execute as @e[type=#projectile:players,tag=hb,distance=..3] if score @s id = place_id id run function class:4/pyro/trailblazer/damage
scoreboard players add @s i 1
#tp @s ~ ~ ~ ~5 ~
execute if score @s i matches 50.. run return run kill @s
#playsound minecraft:block.fire.ambient hostile @a ~ ~ ~ 1 1 0

# Enemy bots are afraid of the fire and will avoid pathing into it
execute if score @s Team matches 1 as @e[type=marker,tag=sab.botWaypointGeneric,distance=..7] run function sa_bots:bot/utility/flag_waypoint_as_dangerous_to_non_blue_players
execute if score @s Team matches 2 as @e[type=marker,tag=sab.botWaypointGeneric,distance=..7] run function sa_bots:bot/utility/flag_waypoint_as_dangerous_to_non_red_players
execute unless score @s Team matches 1..2 as @e[type=marker,tag=sab.botWaypointGeneric,distance=..7] run function sa_bots:bot/utility/flag_waypoint_as_dangerous

return 1