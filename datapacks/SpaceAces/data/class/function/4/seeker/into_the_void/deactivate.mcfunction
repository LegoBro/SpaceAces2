scoreboard players set @s ultimate_charge 0

effect give @s speed 1 0 true
scoreboard players set @s invis 5

#scoreboard players operation
scoreboard players operation place_id id = @s id
execute as @e[distance=..5,tag=hb] unless score @s Team = #Class_Start Team run function class:4/seeker/into_the_void/weaken

# Enemy bots are afraid and will avoid pathing into us
execute if score @s Team matches 1 as @e[type=marker,tag=sab.botWaypointGeneric,distance=..7] run function sa_bots:bot/utility/flag_waypoint_as_dangerous_to_non_blue_players
execute if score @s Team matches 2 as @e[type=marker,tag=sab.botWaypointGeneric,distance=..7] run function sa_bots:bot/utility/flag_waypoint_as_dangerous_to_non_red_players
execute unless score @s Team matches 1..2 as @e[type=marker,tag=sab.botWaypointGeneric,distance=..7] run function sa_bots:bot/utility/flag_waypoint_as_dangerous


particle white_smoke ~ ~ ~ 1.5 0 1.5 0.01 25 force @a
particle large_smoke ~ ~ ~ 1.5 0 1.5 0.01 25 force @a

return 1