#executed by a possible target entity
#executed at the position of the bot (at feet/origin)


#invalid if we have 3+ outgoing connections
execute if data entity @s data.outgoing[2] run return fail
#=====

#invalid if we have big spread in x or z
scoreboard players set #test1 sab.var 0
execute if data entity @s data.spread store result score #test1 sab.var run data get entity @s data.spread[0]
execute if score #test1 sab.var matches 4.. run return fail
scoreboard players set #test1 sab.var 0
execute if data entity @s data.spread store result score #test1 sab.var run data get entity @s data.spread[1]
execute if score #test1 sab.var matches 4.. run return fail
#=====

#invalid if there isn't solid ground beneath us
execute at @s if block ~ ~-1 ~ #sa_bots:not_solid at @s if block ~ ~-2 ~ #sa_bots:not_solid run return fail
#=====


#valid nothing stopped us
return 1