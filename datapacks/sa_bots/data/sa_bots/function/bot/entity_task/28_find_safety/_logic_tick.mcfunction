#do we have a destination? if not, get one
execute unless data entity @s data.destinations[0] run function sa_bots:bot/entity_task/28_find_safety/pick_destination

#update target every few seconds
scoreboard players remove @s sab.botNavThinkTime 2
execute if score @s sab.botNavThinkTime matches ..0 run function sa_bots:bot/entity_task/28_find_safety/pick_destination

#don't care about danger until we get OUT of danger!
tag @s add sab.botIgnoreDangerAtNextMove
#don't pause for any reason. just go
scoreboard players set @s sab.botPauseTime 0