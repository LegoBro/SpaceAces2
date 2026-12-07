#executed by a bot entity that we want to possibly to do the objective


#random chance
execute store result score #test2 sab.var run random value 1..10

#more likely if we have the PUSH goal
execute if score @s sab.botGoal matches 1 run scoreboard players remove #test2 sab.var 2

#slightly more likely if we have the PICK goal
execute if score @s sab.botGoal matches 3 run scoreboard players remove #test2 sab.var 1

#do the objective if we rolled low
execute if score #test2 sab.var matches ..3 run function sa_bots:bot/entity_task/improvise/4_payload/rally_teammate_forced