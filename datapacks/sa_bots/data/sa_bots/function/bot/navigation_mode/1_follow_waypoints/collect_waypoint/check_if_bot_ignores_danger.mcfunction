#executed by bot entity
#return 1 to ignore danger
#return 0 to avoid danger


#if we have a tag, ignore danger and clear tag
execute store success score #test sab.var run execute if entity @s[tag=sab.botIgnoreDangerAtNextMove] run tag @s remove sab.botIgnoreDangerAtNextMove
execute if score #test sab.var matches 1 run return 1
#=====

#skill 8+, always avoid danger
execute if score @s sab.botSkill matches 8.. run return 0

#random chance to avoid danger, influenced by confidence and skill
execute store result score #random sab.var run random value -5..5
scoreboard players operation #random sab.var += @s sab.botConfidence
scoreboard players operation #random sab.var -= @s sab.botSkill
#high roll means ignore danger
execute if score #random sab.var matches 10.. run return 1

#otherwise avoid danger
return 0