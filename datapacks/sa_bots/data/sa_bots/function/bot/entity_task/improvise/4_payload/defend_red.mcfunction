execute store result score #random sab.var run random value 1..100

#don't follow nearest teammate if we just did that
execute if score @s sab.botPreviousTask matches 3 run scoreboard players set #random sab.var 1

#low chance we go somewhere that's controlled by our team
execute if score #random sab.var matches 1..10 if score @s Team matches 1 run scoreboard players set #choice sab.var 9
execute if score #random sab.var matches 1..10 if score @s Team matches 2 run scoreboard players set #choice sab.var 10

#chance we go to the front line
execute if score #random sab.var matches 11..25 if score @s Team matches 1 run scoreboard players set #choice sab.var 12
execute if score #random sab.var matches 11..25 if score @s Team matches 2 run scoreboard players set #choice sab.var 13

#chance we go near the payload
execute if score #random sab.var matches 26..40 run scoreboard players set #choice sab.var 21

#high chance we go to a defense point
execute if score #random sab.var matches 41..90 run scoreboard players set #choice sab.var 27

#chance we go at nearest teammate
execute if score #random sab.var matches 91..100 run scoreboard players set #choice sab.var 3

#go near the payload if it's been a long time since we've been in combat
execute if score @s sab.botTimeSinceCombat matches 950.. run scoreboard players set #choice sab.var 21


#---------------------------------
#follow behavior

execute store result score #random sab.var run random value 1..100

#if we're following someone else's lead, there's a high chance we go to their sector
execute if score @s sab.botFollowingPlayerDefensive matches 1.. unless score #choice sab.var matches 27 if score #random sab.var matches 1..80 run scoreboard players set #choice sab.var 26

#if we're the defending leader, there's a higher change we go at the payload or to a defense point
execute if score @s sab.botFollowersDefensive matches 1.. if score #random sab.var matches 1..33 if score @s Team matches 1 run scoreboard players set #choice sab.var 21
execute if score @s sab.botFollowersDefensive matches 1.. if score #random sab.var matches 1..33 if score @s Team matches 2 run scoreboard players set #choice sab.var 27
execute if score @s sab.botFollowersDefensive matches 1.. if score #random sab.var matches 34..66 run scoreboard players set #choice sab.var 21
#---------------------------------


#ignore class-specific stuff if we want to go for a defend point
execute if score #choice sab.var matches 27 run return 1
#=====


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
