#executed by bot entity

#do this again in a random amount of time
execute store result score @s sab.botCheckNearbyThinkTime run random value 60..80


#random chance of doing nothing, influenced by skill
execute unless function sa_bots:bot/class_logic/random_chance_skill_based_very_likely run return 0
#=====

#do nothing if we're in a scripted action
execute if score @s sab.botScriptedAction matches 1.. run return 0
#=====

#do nothing if we're in combat
execute if score @s sab.lockedOntoEnemy matches 1.. run return 0
#=====

#do nothing if something else is holding our attention
execute if score @s sab.botIgnoreAimTime matches 1.. run return 0
execute if score @s sab.botForceAngleTime matches 1.. run return 0
#=====

#do nothing if we already have a stickybomb quota
execute if score @s sab.botShootStickyBombQuota matches 1.. run return 0
#=====

#do nothing if we just spawned in
execute if score @s sab.botLifetime matches ..100 run return 0
#=====


#remember what team we are
scoreboard players operation #team sab.var = @s Team

#we may want to shoot stickybombs at a point that is both
# 1) an objective point or choke point
# 2) not already occupied by friendly sticky bombs

#keep track of how many candidate targets exist
scoreboard players set #count sab.var 0

#if the enemy team is within 2 sectors of us, we might shoot stickybombs at waypoints with only 1 or 2 outgoing connections
scoreboard players operation #sector sab.var = @s sab.botInSector
execute if score @s Team matches 2 run function sa_bots:bot/entity_task/log_possible_destination/add_danger_blue
execute if score @s Team matches 1 run function sa_bots:bot/entity_task/log_possible_destination/add_danger_red
execute unless score @s Team matches 1..2 store result score @s sab.markDangerEnemyOnly run random value 1..12
#50% chance to do it if 2 sectors away
execute if score @s sab.markDangerEnemyOnly matches 8 store result score @s sab.markDangerEnemyOnly run random value 8..9
execute if score @s sab.markDangerEnemyOnly matches 9.. as @e[type=marker,tag=sab.botWaypointGeneric,distance=..14] \
    run function sa_bots:bot/class_logic/4_bomber/validate_possible_stickybomb_target
#if the enemy team is within 2 sectors of us, we might also booby trap health packs!
execute if entity @s[scores={sab.markDangerEnemyOnly=8..,sab.botSkill=5..}] as @e[type=item_frame,tag=health_pack,distance=..14] \
    run function sa_bots:bot/class_logic/4_bomber/validate_possible_stickybomb_target

#-------------------------------
#gamemode-specific stuff

#control point: put sticky bombs on control points
#(type=marker,tag=gamemode.setback.point)
execute if data storage space_aces:selected_gamemode gamemode{name:"setback"} as @e[type=marker,tag=gamemode.setback.point,distance=..14] \
    run function sa_bots:bot/class_logic/4_bomber/validate_possible_stickybomb_target

#payload: red team puts sticky bombs on the payload
execute if score @s Team matches 2 if data storage space_aces:selected_gamemode gamemode{name:"payload"} as @e[type=pig,tag=payload,distance=..14] \
    run function sa_bots:bot/class_logic/4_bomber/validate_possible_stickybomb_target

#TODO: ctf, guard our flag with sticky bombs
#execute if data storage space_aces:selected_gamemode gamemode{name:"ctf"}
#-------------------------------

#if we tagged at least 1 viable target, pick one at random and shoot at it
execute if score #count sab.var matches 1.. at @e[distance=..14,tag=sab.possibleStickyBombTarget,limit=1,sort=random] run \
    function sa_bots:bot/class_logic/4_bomber/shoot_sticky_bombs_at_execution_location

#cleanup
scoreboard players reset @s sab.markDanger
scoreboard players reset @s sab.markDangerEnemyOnly
execute if score #count sab.var matches 1.. run tag @e[distance=..14,tag=sab.possibleStickyBombTarget] remove sab.possibleStickyBombTarget
