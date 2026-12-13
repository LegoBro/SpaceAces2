## Tornado is ticking

# Lifetime
scoreboard players add @s i 1
execute if score @s i >= class.brawler.ultimate.duration Numbers run return run kill @s

## Movement
tp @s ^ ^ ^0.125
execute at @s if block ~ ~-1 ~ air run tp @s ~ ~-.25 ~
execute at @s unless block ~ ~ ~ air run tp @s ~ ~.25 ~

## Damage
scoreboard players operation #team Team = @s Team
scoreboard players operation #id id = @s owner
scoreboard players operation damage Numbers = class.brawler.ultimate.damage Numbers
execute as @e[type=#projectile:players,tag=hb] if score @s id = #id id run tag @s add target.owner

execute as @a[scores={health=1..},distance=..4] at @s run function class:4/brawler/tornadic_disruption/pull_player
execute as @e[type=!player,tag=hb,tag=!tick.ignore,scores={health=1..},distance=..4] at @s run function class:4/brawler/tornadic_disruption/pull_entity
## Display
particle minecraft:sweep_attack ~ ~ ~ 0.5 1 0.5 1 3 normal
particle minecraft:sweep_attack ~ ~3 ~ 1 1 1 1 5 normal
particle minecraft:sweep_attack ~ ~6 ~ 2 1 2 1 8 normal
particle minecraft:sweep_attack ~ ~9 ~ 3 1 3 1 13 normal

# Enemy bots are afraid of the tornado and will avoid pathing into it
execute if score @s Team matches 1 as @e[type=marker,tag=sab.botWaypointGeneric,distance=..8] run function sa_bots:bot/utility/flag_waypoint_as_dangerous_to_non_blue_players
execute if score @s Team matches 2 as @e[type=marker,tag=sab.botWaypointGeneric,distance=..8] run function sa_bots:bot/utility/flag_waypoint_as_dangerous_to_non_red_players
execute unless score @s Team matches 1..2 as @e[type=marker,tag=sab.botWaypointGeneric,distance=..8] run function sa_bots:bot/utility/flag_waypoint_as_dangerous


tag @e[type=#projectile:players,tag=hb] remove target.owner