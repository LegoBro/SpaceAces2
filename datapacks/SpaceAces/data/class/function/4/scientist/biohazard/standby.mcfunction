## What a gooey mess
scoreboard players add @s i 1
execute if score @s i matches 200.. run kill @s
particle minecraft:block{block_state:{id:"minecraft:slime_block"}} ~ ~ ~ 0 0 0 1 1 normal @a

scoreboard players operation place_id id = @s id
scoreboard players operation #Team Team = @s Team
execute as @e[tag=!ignore,tag=!projectile.ignore,distance=..0.5,scores={health=1..}] unless score @s Team = #Team Team run function class:4/scientist/biohazard/apply

# Enemy bots are afraid of the goop
execute if score @s Team matches 1 as @e[type=marker,tag=sab.botWaypointGeneric,distance=..3] run function sa_bots:bot/utility/flag_waypoint_as_dangerous_to_non_blue_players
execute if score @s Team matches 2 as @e[type=marker,tag=sab.botWaypointGeneric,distance=..3] run function sa_bots:bot/utility/flag_waypoint_as_dangerous_to_non_red_players
execute unless score @s Team matches 1..2 as @e[type=marker,tag=sab.botWaypointGeneric,distance=..3] run function sa_bots:bot/utility/flag_waypoint_as_dangerous

return 1