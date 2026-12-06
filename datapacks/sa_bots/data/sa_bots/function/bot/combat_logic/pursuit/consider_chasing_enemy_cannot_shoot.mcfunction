#roll random number, influenced by confidence
execute store result score #random sab.var run random value -5..5
scoreboard players operation #random sab.var += @s sab.botConfidence

#kick out if we rolled 12 or lower
execute if score #random sab.var matches ..12 run return fail
#=====

#random chance we might just... not
execute store result score #random sab.var run random value 1..5
execute if score #random sab.var matches ..2 run return fail
#=====

#kick out if we're doing a scripted action
execute if score @s sab.botScriptedAction matches 1.. run return fail
#=====

#kick out if we want to build something somewhere
execute if entity @s[tag=sab.botHasSpecificBuildSpot] run return fail
#=====

#kick out if we're in the middle of a sub-route
execute if entity @s[tag=sab.botFollowingSubRoute] run return fail
#=====

#higher skill OR higher cooperativeness: kick out if we're doing a task that shouldn't be interrupted
execute if score @s sab.botSkill matches 6.. if data entity @s data.tasks[0] \
    if data entity @s data.tasks[0].flags{cannot_interrupt:1} run return fail
execute if score @s sab.botCooperativeness matches 5.. if data entity @s data.tasks[0] \
    if data entity @s data.tasks[0].flags{cannot_interrupt:1} run return fail
#=====


#navigate to the person we're looking at
scoreboard players set #get_id sab.var -1
scoreboard players operation #target_id sab.var = @s sab.botTargetEntityID
execute as @e[type=#projectile:players,tag=sab.activePlayer] if score @s id = #target_id sab.var run \
    scoreboard players operation #get_id sab.var = @s id
execute if score #get_id sab.var matches 0.. run scoreboard players operation @s sab.botSeekingEnemy = #get_id sab.var
execute if score #get_id sab.var matches 0.. run function sa_bots:bot/entity_task/switch_base_task_macro {choice:2}