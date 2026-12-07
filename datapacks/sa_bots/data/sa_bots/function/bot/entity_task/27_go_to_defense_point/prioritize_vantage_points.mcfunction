#set destination action (stand there menacingly)
scoreboard players set #destination_action sab.var 5


#start
execute if score #current_defend_point sab.var matches 0 \
    as @e[type=marker,tag=wp.defensePoint.start,tag=wp.explosiveVantagePoint,distance=..250] at @s if loaded ~ ~ ~ run function sa_bots:bot/entity_task/log_possible_destination/_go
execute if score #current_defend_point sab.var matches 0 \
    as @e[type=marker,tag=wp.defensePoint.start,tag=wp.leadsToExplosiveVantagePoint,distance=..250] at @s if loaded ~ ~ ~ run function sa_bots:bot/entity_task/log_possible_destination/_go
#1
execute if score #current_defend_point sab.var matches 1 \
    as @e[type=marker,tag=wp.defensePoint.1,tag=wp.explosiveVantagePoint,distance=..250] at @s if loaded ~ ~ ~ run function sa_bots:bot/entity_task/log_possible_destination/_go
execute if score #current_defend_point sab.var matches 1 \
    as @e[type=marker,tag=wp.defensePoint.1,tag=wp.leadsToExplosiveVantagePoint,distance=..250] at @s if loaded ~ ~ ~ run function sa_bots:bot/entity_task/log_possible_destination/_go
#2
execute if score #current_defend_point sab.var matches 2 \
    as @e[type=marker,tag=wp.defensePoint.2,tag=wp.explosiveVantagePoint,distance=..250] at @s if loaded ~ ~ ~ run function sa_bots:bot/entity_task/log_possible_destination/_go
execute if score #current_defend_point sab.var matches 2 \
    as @e[type=marker,tag=wp.defensePoint.2,tag=wp.leadsToExplosiveVantagePoint,distance=..250] at @s if loaded ~ ~ ~ run function sa_bots:bot/entity_task/log_possible_destination/_go
#3
execute if score #current_defend_point sab.var matches 3 \
    as @e[type=marker,tag=wp.defensePoint.3,tag=wp.explosiveVantagePoint,distance=..250] at @s if loaded ~ ~ ~ run function sa_bots:bot/entity_task/log_possible_destination/_go
execute if score #current_defend_point sab.var matches 3 \
    as @e[type=marker,tag=wp.defensePoint.3,tag=wp.leadsToExplosiveVantagePoint,distance=..250] at @s if loaded ~ ~ ~ run function sa_bots:bot/entity_task/log_possible_destination/_go
#4
execute if score #current_defend_point sab.var matches 4 \
    as @e[type=marker,tag=wp.defensePoint.4,tag=wp.explosiveVantagePoint,distance=..250] at @s if loaded ~ ~ ~ run function sa_bots:bot/entity_task/log_possible_destination/_go
execute if score #current_defend_point sab.var matches 4 \
    as @e[type=marker,tag=wp.defensePoint.4,tag=wp.leadsToExplosiveVantagePoint,distance=..250] at @s if loaded ~ ~ ~ run function sa_bots:bot/entity_task/log_possible_destination/_go


#cancel destination action if nothing was found
execute if score #count_destination_published sab.var matches 0 run scoreboard players set #destination_action sab.var 0