#executed by a newly spawned bot


#get class
execute store result score @s Class run data get storage sa_bots:bot_data this.class


#if we change classes, our ultimate charge gets set to 0
#execute unless score @s Class = #previous_class sab.var run data modify storage sa_bots:bot_data this.game.ultimate_charge set value 0
#get ultimate charge froms storage
execute store result score @s ultimate_charge run data get storage sa_bots:bot_data this.game.ultimate_charge

#remember the last 10 classes this bot played as (record a new entry each time we change class)
execute unless data storage sa_bots:bot_data this.class_history[0] run data modify storage sa_bots:bot_data this.class_history set value []
execute unless score @s Class = #previous_class sab.var run data modify storage sa_bots:bot_data this.class_history prepend from storage sa_bots:bot_data this.class
execute if data storage sa_bots:bot_data this.class_history[10] run data remove storage sa_bots:bot_data this.class_history[10]


#fallback data
function sa_bots:bot/setup/class/fallback_data

#run class select function
execute if score @s Class matches 1..15 run function class:reselect

#apply armor
execute if score @s Class matches 1 run function class:4/scout/equip
execute if score @s Class matches 2 run function class:4/soldier/equip
execute if score @s Class matches 3 run function class:4/sniper/equip
execute if score @s Class matches 4 run function class:4/bomber/equip
execute if score @s Class matches 5 run function class:4/gunner/equip
execute if score @s Class matches 6 run function class:4/healer/equip
execute if score @s Class matches 7 run function class:4/brawler/equip
execute if score @s Class matches 8 run function class:4/mobility/equip
execute if score @s Class matches 9 run function class:4/mechanic/equip
execute if score @s Class matches 10 run function class:4/scientist/equip
execute if score @s Class matches 11 run function class:4/infiltraitor/equip
execute if score @s Class matches 12 run function class:4/pyro/equip
execute if score @s Class matches 13 run function class:4/seeker/equip
execute if score @s Class matches 14 run function class:4/shocksmith/equip
execute if score @s Class matches 15 run function class:4/rocketeer/equip

#some classes may want to target teammates for some abilities
execute if score @s Class matches 6 run tag @s add sab.botMayShootTeammates

#some classes may want to flank the enemy team
execute if score @s Class matches 1 run tag @s add sab.botWantsToFlankEnemy
execute if score @s Class matches 8 run tag @s add sab.botWantsToFlankEnemy
execute if score @s Class matches 11 run tag @s add sab.botWantsToFlankEnemy
execute if score @s Class matches 13 run tag @s add sab.botWantsToFlankEnemy

#some classes may want to get up in people's faces
execute if score @s Class matches 1 run tag @s add sab.botWantsToGetCloseToEnemy
execute if score @s Class matches 7 run tag @s add sab.botWantsToGetCloseToEnemy
execute if score @s Class matches 11 run tag @s add sab.botWantsToGetCloseToEnemy
execute if score @s Class matches 13 run tag @s add sab.botWantsToGetCloseToEnemy

#some classes want to get in melee range
execute if score @s Class matches 7 run tag @s add sab.botWantsToGetInMeleeRange

#some classes may want to avoid enemies
execute if score @s Class matches 3 run tag @s add sab.botWantsToAvoidEnemy

#some classes want to keep their distance
execute if score @s Class matches 3 run tag @s add sab.botWantsToKeepDistanceFromEnemy
execute if score @s Class matches 4 run tag @s add sab.botWantsToKeepDistanceFromEnemy
execute if score @s Class matches 6 run tag @s add sab.botWantsToKeepDistanceFromEnemy

#some classes have movement abilities
execute if score @s Class matches 1 run tag @s add sab.botHasMovementAbilities
execute if score @s Class matches 3 run tag @s add sab.botHas6BlockJump
execute if score @s Class matches 4 run tag @s add sab.botHasMovementAbilities
execute if score @s Class matches 6..8 run tag @s add sab.botHasMovementAbilities
execute if score @s Class matches 15 run tag @s add sab.botHasMovementAbilities

#some classes have explosive weapons and might prefer the high ground
execute if score @s Class matches 4 run tag @s add sab.botLikesHighGround
execute if score @s Class matches 15 run tag @s add sab.botLikesHighGround

#some classes look for long-distance targets
execute if score @s Class matches 3 run tag @s add sab.botShootsAtLongDistance

#some classes go for headshots at long range
execute if score @s Class matches 3 run tag @s add sab.botLikesHeadshotsAtLongRange

#some classes monitor deployables
execute if score @s Class matches 4 run tag @s add sab.botMonitorsStickyBombs

#some classes will not jump while in combat
execute if score @s Class matches 3 run tag @s add sab.botWillNotJumpDuringCombat
execute if score @s Class matches 5 run tag @s add sab.botWillNotJumpDuringCombat

#some classes will jump outside of combat
execute if entity @s[scores={sab.botSkill=5..,sab.botAggression=6..}] run tag @s add sab.botMightJumpOutsideOfCombat

#some classes may tweak aggression or cooperativeness when at skill 4+
execute if score @s sab.botSkill matches 4.. run function sa_bots:bot/setup/class/set_class_behavior_adjustments

#some waypoint events will want to know what our class' move speed is
execute store result score @s sab.botClassMoveSpeed run data get storage class:speed speed 100
# 10 = med speed
# 30 = fast speed

#---example (9/23/2026)
#scout 0.4
#soldier 0.1
#sniper 0.1
#bomber 0.0
#gunner 0.0
#healer 0.3
#brawler 0.1
#mobility 0.2
#mechanic -0.05
#scientist 0.1
#infiltraitor 0.25
#pyro -0.1
#seeker 0.3
#shocksmith 0.15
#rocketeer 0.0

#scout = 40
#soldier = 10