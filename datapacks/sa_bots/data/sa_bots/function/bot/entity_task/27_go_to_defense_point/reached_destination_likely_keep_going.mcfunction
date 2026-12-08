execute store result score #random sab.var run random value 1..7
#less likely to keep doing task if less cooperative
execute if score @s sab.botCooperativeness matches 6..7 store result score #random sab.var run random value 1..8
execute if score @s sab.botCooperativeness matches 1..5 store result score #random sab.var run random value 1..9
#less likely if we're blue team
execute if score @s Team matches 2 run scoreboard players add #random sab.var 3


#pick task
execute if score #random sab.var matches 1..3 run return run function sa_bots:bot/entity_task/switch_base_task_forced_macro {choice:27}
execute if score #random sab.var matches 4..5 if data storage space_aces:selected_gamemode gamemode{name:"payload"} run return run function sa_bots:bot/entity_task/switch_base_task_forced_macro {choice:21}
execute if score #random sab.var matches 4..5 unless data storage space_aces:selected_gamemode gamemode{name:"payload"} run return run function sa_bots:bot/entity_task/switch_base_task_forced_macro {choice:27}
execute if score #random sab.var matches 6.. run return run function sa_bots:bot/entity_task/_improvise_base_task_and_forget_destinations