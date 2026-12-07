execute if score @s sab.botGoal matches 1 run function sa_bots:bot/entity_task/improvise/4_payload/push
execute if score @s sab.botGoal matches 2 unless score @s Team matches 2 run function sa_bots:bot/entity_task/improvise/4_payload/defend
execute if score @s sab.botGoal matches 2 if score @s Team matches 2 run function sa_bots:bot/entity_task/improvise/4_payload/defend_red
execute if score @s sab.botGoal matches 3 run function sa_bots:bot/entity_task/improvise/4_payload/pick

#blue team will do a last-minute push if time is running out
execute if entity @s[scores={Team=1,sab.botSkill=4..}] if score timer Numbers matches ..900 if score current_game_time benchmark matches 100.. store result score #choice sab.var run random value 20..21
execute if entity @s[scores={Team=1,sab.botSkill=4..}] if score timer Numbers matches ..400 if score current_game_time benchmark matches 100.. run scoreboard players set #choice sab.var 20

#red team respond to blue's last-minute push if time is running out
execute if entity @s[scores={Team=2,sab.botSkill=4..}] if score timer Numbers matches ..500 if score current_game_time benchmark matches 100.. store result score #choice sab.var run random value 20..21


#if told to rollout to mid, go straight to the payload
execute if entity @s[tag=sab.botRolloutToMid] run scoreboard players set #choice sab.var 21
execute if entity @s[tag=sab.botRolloutToMid,scores={Team=2}] run scoreboard players set #choice sab.var 27

#if told to do the objective, go straight at the payload
execute if entity @s[tag=sab.botMustDoObjective] store result score #choice sab.var run random value 20..21