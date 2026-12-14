#executed by bot entity
#executed at the position we want them to shoot at


#Earl! get over here
tp e-0-0-0-10 ~ ~ ~

#capture coordinates
execute store result score @s sab.botTargetLastSeenX run data get entity e-0-0-0-10 Pos[0] 100
execute store result score @s sab.botTargetLastSeenY run data get entity e-0-0-0-10 Pos[1] 100
execute store result score @s sab.botTargetLastSeenZ run data get entity e-0-0-0-10 Pos[2] 100

#shoot at a lower y to compensate for the built-in arc
scoreboard players remove @s sab.botTargetLastSeenY 250

#shoot a random number of sticky bombs
execute store result score @s[scores={sab.botSkill=..4}] sab.botShootStickyBombQuota run random value 1..5
execute store result score @s[scores={sab.botSkill=5..7}] sab.botShootStickyBombQuota run random value 2..5
execute store result score @s[scores={sab.botSkill=8..}] sab.botShootStickyBombQuota run random value 3..5

#ty bestie
tp e-0-0-0-10 0 50 0