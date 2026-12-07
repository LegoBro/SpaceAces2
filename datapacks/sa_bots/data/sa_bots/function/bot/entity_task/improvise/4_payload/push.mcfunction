execute store result score #random sab.var run random value 1..100

#chance we go into enemy front line
execute if score #random sab.var matches 1..10 if score @s Team matches 1 run scoreboard players set #choice sab.var 12
execute if score #random sab.var matches 1..10 if score @s Team matches 2 run scoreboard players set #choice sab.var 13

#chance we go to the payload
execute if score #random sab.var matches 11..59 run scoreboard players set #choice sab.var 20
#chance we go near the payload
execute if score #random sab.var matches 60..95 run scoreboard players set #choice sab.var 21

#might go right at the nearest enemy
execute if score #random sab.var matches 96..100 run scoreboard players set #choice sab.var 1


#player low in cooperativeness might go for a patrol point
execute store result score #random sab.var run random value 0..30
scoreboard players operation #random sab.var += @s sab.botCooperativeness
execute if score #random sab.var matches ..5 run scoreboard players set #choice sab.var 22

#---------------------------------
#class-specific

execute store result score #random sab.var run random value 1..100

#sniper might go sniping
execute if entity @s[tag=sab.botShootsAtLongDistance] if score #random sab.var matches 1..40 run scoreboard players set #choice sab.var 24

#mechanic is likely to seek a turret spot
execute if entity @s[scores={Class=9,sab.hasTurret=0}] if score #random sab.var matches 1..40 run scoreboard players set #choice sab.var 23
#---------------------------------


#---------------------------------
#follow behavior

#keep following the player we're following
execute if score @s sab.botFollowingPlayer matches 1.. run scoreboard players set #choice sab.var 4
#low skill bot might pause if we're reached the person we're following
execute if score @s sab.botSkill matches ..4 if score #choice sab.var matches 4 if score @s sab.botDestinationUUID = @s sab.botLastDestinationUUID store result score @s sab.botPauseTime run random value 5..25
#high skill bot will roam the sector for a brief moment if we're reached the person we're following
execute if score @s sab.botSkill matches 5.. if score #choice sab.var matches 4 if score @s sab.botDestinationUUID = @s sab.botLastDestinationUUID run scoreboard players set #choice sab.var 14

#if we are a leader (meaning we have followers), go directly for the payload
execute if score @s sab.botFollowers matches 1.. store result score #choice sab.var run random value 20..21
#---------------------------------


#blue team only beyond this point
execute unless score @s Team matches 1 run return 1
#=====

#active payload point must exist
execute unless entity @n[type=marker,tag=active_payload_path,distance=..300] run return 1
#=====

#don't rally teammates if we were forced to do the objective
execute if entity @s[tag=sab.botMustDoObjective] run return 1
execute if entity @s[tag=sab.botRolloutToMid] run return 1
#=====

#blue team: if nobody is near the payload, there's a chance we will rally some of our bot teammates to get them to push the cart
scoreboard players set #count sab.var 0
execute at @n[type=marker,tag=active_payload_path] store result score #count sab.var run \
    execute if entity @e[type=#projectile:players,tag=sab.activePlayer,scores={Team=1},distance=..18]
execute store result score #random sab.var run random value 1..100
execute if score @s sab.botFollowers matches 1.. run scoreboard players remove #random sab.var 15
#if nobody is near the cart and we roll a low number, rally teammates
tag @s add sab.botRallyLead
execute if score #count sab.var matches ..0 if score #random sab.var matches ..40 run scoreboard players set #choice sab.var 20
execute if score #count sab.var matches ..0 if score #random sab.var matches ..33 at @n[type=marker,tag=active_payload_path] as @e[type=#projectile:players,tag=sab.botEntity,tag=!sab.botRallyLead,scores={Team=1}] run function sa_bots:bot/entity_task/improvise/4_payload/rally_teammate_chance
execute if score #count sab.var matches ..0 if score #random sab.var matches ..33 at @n[type=marker,tag=active_payload_path] as @e[type=#projectile:players,tag=sab.botEntity,tag=!sab.botRallyLead,scores={Team=1},limit=1,sort=nearest] run function sa_bots:bot/entity_task/improvise/4_payload/rally_teammate_forced
execute if score #count sab.var matches ..1 if score #random sab.var matches ..20 at @n[type=marker,tag=active_payload_path] as @e[type=#projectile:players,tag=sab.botEntity,tag=!sab.botRallyLead,scores={Team=1},limit=1,sort=furthest] run function sa_bots:bot/entity_task/improvise/4_payload/rally_teammate_forced
tag @s remove sab.botRallyLead