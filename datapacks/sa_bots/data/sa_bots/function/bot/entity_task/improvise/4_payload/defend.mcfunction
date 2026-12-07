execute store result score #random sab.var run random value 1..100

#don't follow nearest teammate if we just did that
execute if score @s sab.botPreviousTask matches 3 run scoreboard players set #random sab.var 1

#high chance we go to a patrol point near the front line
execute if score #random sab.var matches 1..30 run scoreboard players set #choice sab.var 22

#chance we go to the front line
execute if score #random sab.var matches 31..70 if score @s Team matches 1 run scoreboard players set #choice sab.var 12
execute if score #random sab.var matches 31..70 if score @s Team matches 2 run scoreboard players set #choice sab.var 13

#chance we go near the payload
execute if score #random sab.var matches 71..90 run scoreboard players set #choice sab.var 21

#chance we go at nearest teammate
execute if score #random sab.var matches 91..100 run scoreboard players set #choice sab.var 3

#go toward the front lines if it's been a long time since we've been in combat
execute if score @s sab.botTimeSinceCombat matches 750.. if score @s Team matches 1 run scoreboard players set #choice sab.var 12
execute if score @s sab.botTimeSinceCombat matches 750.. if score @s Team matches 2 run scoreboard players set #choice sab.var 13


#---------------------------------
#follow behavior

execute store result score #random sab.var run random value 1..100

#if we're following someone else's lead, there's a high chance we go to their sector
execute if score @s sab.botFollowingPlayerDefensive matches 1.. if score #random sab.var matches 1..80 run scoreboard players set #choice sab.var 26

#if we're the defending leader, there's a higher change we go at the payload or near the front line
execute if score @s sab.botFollowersDefensive matches 1.. if score #random sab.var matches 1..33 if score @s Team matches 1 run scoreboard players set #choice sab.var 12
execute if score @s sab.botFollowersDefensive matches 1.. if score #random sab.var matches 1..33 if score @s Team matches 2 run scoreboard players set #choice sab.var 13
execute if score @s sab.botFollowersDefensive matches 1.. if score #random sab.var matches 34..66 run scoreboard players set #choice sab.var 21
#---------------------------------


#---------------------------------
#class-specific

execute store result score #random sab.var run random value 1..100

#sniper might go sniping
execute if entity @s[tag=sab.botShootsAtLongDistance] if score #random sab.var matches 1..50 run scoreboard players set #choice sab.var 24

#mechanic is likely to seek a turret spot
execute if entity @s[scores={Class=9,sab.hasTurret=0}] if score #random sab.var matches 1..50 run scoreboard players set #choice sab.var 23
execute if entity @s[scores={Class=9,sab.hasTurret=1..}] if score #random sab.var matches 1..10 run scoreboard players set #choice sab.var 23

#explosive class might go for a vantage point near front line
execute if entity @s[tag=sab.botLikesHighGround] if score #random sab.var matches 1..25 run scoreboard players set #choice sab.var 25
#---------------------------------



#blue team defensive lead only beyond this point
execute unless entity @s[scores={Team=1,sab.botFollowersDefensive=1..}] run return 1
#=====

#active payload point must exist
execute unless entity @n[type=marker,tag=active_payload_path,distance=..300] run return 1
#=====

#don't rally teammates if we were forced to do the objective
execute if entity @s[tag=sab.botMustDoObjective] run return 1
#=====

#blue team: if nobody is near the payload, there's a chance we will rally some of our bot teammates to get them to push the cart
scoreboard players set #count sab.var 0
execute at @n[type=marker,tag=active_payload_path] store result score #count sab.var run \
    execute if entity @e[type=#projectile:players,tag=sab.activePlayer,scores={Team=1},distance=..18]
execute store result score #random sab.var run random value 1..100
#if nobody is near the cart and we roll a low number, rally teammates
tag @s add sab.botRallyLead
execute if score #count sab.var matches ..0 if score #random sab.var matches ..40 run scoreboard players set #choice sab.var 20
execute if score #count sab.var matches ..0 if score #random sab.var matches ..33 at @n[type=marker,tag=active_payload_path] as @e[type=#projectile:players,tag=sab.botEntity,tag=!sab.botRallyLead,scores={Team=1}] run function sa_bots:bot/entity_task/improvise/4_payload/rally_teammate_chance
execute if score #count sab.var matches ..0 if score #random sab.var matches ..33 at @n[type=marker,tag=active_payload_path] as @e[type=#projectile:players,tag=sab.botEntity,tag=!sab.botRallyLead,scores={Team=1},limit=1,sort=nearest] run function sa_bots:bot/entity_task/improvise/4_payload/rally_teammate_forced
execute if score #count sab.var matches ..1 if score #random sab.var matches ..20 at @n[type=marker,tag=active_payload_path] as @e[type=#projectile:players,tag=sab.botEntity,tag=!sab.botRallyLead,scores={Team=1},limit=1,sort=furthest] run function sa_bots:bot/entity_task/improvise/4_payload/rally_teammate_forced
tag @s remove sab.botRallyLead