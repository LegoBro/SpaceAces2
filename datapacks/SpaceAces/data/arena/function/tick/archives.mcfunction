## Ticks the Archives Map when it is active



#only run logic at 5Hz
execute unless score #5Hz sab.var matches 2 run return 1
#=====


#open the sewer path if using random spawnpoints OR if we're on the first point of payload

#check if the game is using random spawnpoints
execute store result score #random_spawn sab.var if data storage space_aces:selected_gamemode gamemode{respawn:"random"}
#override to "yes" on the first point of payload
execute if data storage space_aces:selected_gamemode gamemode{name:"payload"} if score current_game_time benchmark matches 20..550 run \
    scoreboard players set #random_spawn sab.var 1

#if spawnpoints are random, open the sewer tunnel
execute if score #random_spawn sab.var matches 1 unless block 19452 74 7 air run clone 19451 75 7 19455 75 11 19451 74 7
#otherwise close the tunnel
execute if score #random_spawn sab.var matches 0 if block 19452 74 7 air run clone 19451 74 51 19455 74 55 19451 74 7