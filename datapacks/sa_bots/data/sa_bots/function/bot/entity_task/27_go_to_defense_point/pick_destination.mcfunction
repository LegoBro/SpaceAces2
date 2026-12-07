scoreboard players set #found_destination sab.var 0


#we want to pick a defense point

#possible targets:
# @e[type=marker,tag=wp.defensePoint.start]     (0)
# @e[type=marker,tag=wp.defensePoint.1]         (1)
# @e[type=marker,tag=wp.defensePoint.2]         (2)
# @e[type=marker,tag=wp.defensePoint.3]         (3)
# @e[type=marker,tag=wp.defensePoint.4]         (4)

#relevant:
#payload -- checkpoint Numbers <number>
#   0 = attackers are going for checkpoint 1
#   1 = attackers are going for checkpoint 2
#   etc...

#general -- current_game_time benchmark



#figure out what point we're on
scoreboard players set #current_defend_point sab.var -1
execute if data storage space_aces:selected_gamemode gamemode{name:"payload"} if score checkpoint Numbers matches 0 run scoreboard players set #current_defend_point sab.var 0
execute if data storage space_aces:selected_gamemode gamemode{name:"payload"} if score checkpoint Numbers matches 0 if score current_game_time benchmark matches 800.. run scoreboard players set #current_defend_point sab.var 1
execute if data storage space_aces:selected_gamemode gamemode{name:"payload"} if score checkpoint Numbers matches 1 run scoreboard players set #current_defend_point sab.var 2
execute if data storage space_aces:selected_gamemode gamemode{name:"payload"} if score checkpoint Numbers matches 2 run scoreboard players set #current_defend_point sab.var 3
execute if data storage space_aces:selected_gamemode gamemode{name:"payload"} if score checkpoint Numbers matches 3 run scoreboard players set #current_defend_point sab.var 4


#Earl will help us keep this optimized by being a point where we can teleport stuff and then do distance=..1
execute if loaded ~ ~ ~ run tp e-0-0-0-1 ~ ~ ~


#get ready to keep track of how many viable options we have
scoreboard players set #count_destination_published sab.var 0

#remember what Team we are and what sector we're in
scoreboard players operation #team sab.var = @s Team
scoreboard players operation #bot_in_sector sab.var = @s sab.botInSector

#figure out how dangerous this sector is
scoreboard players set #danger sab.var 0
scoreboard players set #count_less_dangerous sab.var 0
scoreboard players set #count_more_dangerous sab.var 0
execute if score @s Team matches 2 run function sa_bots:bot/entity_task/log_possible_destination/get_sector_danger_blue
execute if score @s Team matches 1 run function sa_bots:bot/entity_task/log_possible_destination/get_sector_danger_red


#-----------------------------------
#random chance of doing a class-related thing (influenced by cooperativeness)
execute store result score #random sab.var run random value 1..20
scoreboard players operation #random sab.var += @s sab.botCooperativeness

#sniper may want a defense point that is also a sniper spot
execute if entity @s[tag=sab.botShootsAtLongDistance] if score #random sab.var matches 9.. run function sa_bots:bot/entity_task/27_go_to_defense_point/prioritize_sniper_spots

#mechanic may want a defense point that is also a turret spot
execute if entity @s[scores={Class=9}] if score #random sab.var matches 9.. run function sa_bots:bot/entity_task/27_go_to_defense_point/prioritize_turret_spots

#explosive classes may want a defense point that is also a vantage point
execute if entity @s[tag=sab.botShootsAtLongDistance] if score #random sab.var matches 15.. run function sa_bots:bot/entity_task/27_go_to_defense_point/prioritize_vantage_points
#-----------------------------------


#log all possible targets if we didn't already prioritize other stuff
#start
execute if score #current_defend_point sab.var matches 0 if score #count_destination_published sab.var matches 0 \
    as @e[type=marker,tag=wp.defensePoint.start,distance=..250] at @s if loaded ~ ~ ~ run function sa_bots:bot/entity_task/log_possible_destination/_go
#1
execute if score #current_defend_point sab.var matches 1 if score #count_destination_published sab.var matches 0 \
    as @e[type=marker,tag=wp.defensePoint.1,distance=..250] at @s if loaded ~ ~ ~ run function sa_bots:bot/entity_task/log_possible_destination/_go
#2
execute if score #current_defend_point sab.var matches 2 if score #count_destination_published sab.var matches 0 \
    as @e[type=marker,tag=wp.defensePoint.2,distance=..250] at @s if loaded ~ ~ ~ run function sa_bots:bot/entity_task/log_possible_destination/_go
#3
execute if score #current_defend_point sab.var matches 3 if score #count_destination_published sab.var matches 0 \
    as @e[type=marker,tag=wp.defensePoint.3,distance=..250] at @s if loaded ~ ~ ~ run function sa_bots:bot/entity_task/log_possible_destination/_go
#4
execute if score #current_defend_point sab.var matches 4 if score #count_destination_published sab.var matches 0 \
    as @e[type=marker,tag=wp.defensePoint.4,distance=..250] at @s if loaded ~ ~ ~ run function sa_bots:bot/entity_task/log_possible_destination/_go


#-----------------------------------
#pick one at random
execute as @e[type=marker,tag=sab.decisionMaker,distance=..1,limit=1,sort=random] run function sa_bots:bot/entity_task/log_possible_destination/choose_viable_option

#set id and sector from storage
scoreboard players set @s sab.botLastDestinationUUID -1
execute if score #found_destination sab.var matches 1 run data modify entity @s data.destinations set value []
execute if score #found_destination sab.var matches 1 run \
    data modify entity @s data.destinations prepend from storage sa_bots:generic get_waypoint

#internalize destination id as score
scoreboard players set @s sab.botDestinationUUID -2
execute if score #found_destination sab.var matches 1 store result score @s sab.botDestinationUUID run data get entity @s data.destinations[0]

#did mechanic go for a turret spot? modify our task data to reflect this change
execute if score #destination_action sab.var matches 1 run data modify entity @s data.tasks[0] merge value {flags:{force_build:1}}
#-----------------------------------

#cleanup
kill @e[type=marker,tag=sab.decisionMaker,distance=..1]
scoreboard players set #destination_action sab.var 0


#Earl can go home now
tp e-0-0-0-1 0 50 0

#fallback: pick another task
execute if score #found_destination sab.var matches 0 run function sa_bots:bot/entity_task/_improvise_base_task_and_forget_destinations