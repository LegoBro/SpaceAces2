## Standby for sticky bomb (sticks to enemies)
particle minecraft:item{item:"minecraft:yellow_concrete_powder"} ~ ~ ~ 0.1 0.1 0.1 0.1 10 force @a
particle item{item:"yellow_stained_glass"} ~ ~ ~ 0.1 0.1 0.1 0.1 10 force @a

# Enemy bots are afraid of the projectile and will path away from it
execute if score @s Team matches 1 as @e[type=marker,tag=sab.botWaypointGeneric,distance=..15] run function sa_bots:bot/utility/flag_waypoint_as_dangerous_to_non_blue_players
execute if score @s Team matches 2 as @e[type=marker,tag=sab.botWaypointGeneric,distance=..15] run function sa_bots:bot/utility/flag_waypoint_as_dangerous_to_non_red_players
execute unless score @s Team matches 1..2 as @e[type=marker,tag=sab.botWaypointGeneric,distance=..15] run function sa_bots:bot/utility/flag_waypoint_as_dangerous

playsound block.amethyst_block.break master @a
scoreboard players add @s ultimate_charge 1
execute if score @s ultimate_charge > class.shocksmith.ultimate.duration Numbers positioned ^ ^ ^-1 run function class:4/shocksmith/shocksplosion/detonate
return 1