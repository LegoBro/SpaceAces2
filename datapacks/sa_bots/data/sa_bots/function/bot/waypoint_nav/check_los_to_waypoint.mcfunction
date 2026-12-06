#executed by a bot waypoint OR the coordinates of data.move_targets[n]
#executed at the position of a bot

scoreboard players set #found_target sab.var 0

#max range of 80
scoreboard players set #recursions sab.var 80

#valid if we're, like, right here
execute if entity @s[distance=..1.5] run return run scoreboard players set #found_target sab.var 1
#=====

#start checking from eyes of the bot
execute positioned ~ ~1.5 ~ facing entity @s feet positioned ^ ^ ^1 if block ~ ~ ~ #sa_bots:not_solid run function sa_bots:bot/waypoint_nav/check_los_to_waypoint_recursive