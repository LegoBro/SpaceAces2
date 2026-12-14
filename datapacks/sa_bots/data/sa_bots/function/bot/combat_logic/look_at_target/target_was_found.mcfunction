#executed by bot


#line-of-sight found!

#reset time since we've seen target
scoreboard players set @s sab.botTimeSinceLOS 0
scoreboard players set @s sab.botTimeSinceCombat 0

#get target rot/yaw
scoreboard players operation @s sab.botTargetAngleYaw100 = #yaw_target sab.var
scoreboard players operation @s sab.botTargetAnglePitch100 = #pitch_target sab.var

#remember how far away the target is
scoreboard players operation @s sab.botTargetEntityDistance = #los_distance sab.var

#remember what the target's position was
execute if score #observe_player sab.var matches 1.. run function sa_bots:bot/combat_logic/look_at_target/remember_position_of_target

#we are looking at a thing
scoreboard players set @s sab.botLookTime 30

#if we lose line-of-sight later on, classes that monitor sticky bombs will shoot some sticky bombs
execute if score #found_target sab.var matches 1..2 if entity @s[tag=sab.botMonitorsStickyBombs,scores={sab.botSkill=2..4}] store result score @s sab.botShootStickyBombQuota run random value 0..3
execute if score #found_target sab.var matches 1..2 if entity @s[tag=sab.botMonitorsStickyBombs,scores={sab.botSkill=5..7}] store result score @s sab.botShootStickyBombQuota run random value 1..4
execute if score #found_target sab.var matches 1..2 if entity @s[tag=sab.botMonitorsStickyBombs,scores={sab.botSkill=8..}] store result score @s sab.botShootStickyBombQuota run random value 2..5

#when we make first LOS contact after not being able to see the enemy:
#we might move towards the target depending on how confident we are
execute unless score @s sab.botLookMode matches 2..3 unless score @s sab.botTask matches 2 \
    if score #found_target sab.var matches 2 if score #target_is_teammate sab.var matches 0 run \
    function sa_bots:bot/combat_logic/pursuit/consider_chasing_enemy_can_shoot
execute unless score @s sab.botLookMode matches 2..3 unless score @s sab.botTask matches 2 \
    if score #found_target sab.var matches 3 if score #target_is_teammate sab.var matches 0 run \
    function sa_bots:bot/combat_logic/pursuit/consider_chasing_enemy_cannot_shoot

#remember what "look" mode we're in
# 1 = targeting, no line-of-sight
# 2 = targeting, looking toward enemy and ready to shoot
# 3 = targeting, glance only
scoreboard players operation @s sab.botLookMode = #found_target sab.var

#consider chasing the target down directly
execute if entity @s[tag=sab.botWantsToGetInMeleeRange,scores={sab.botConfidence=3..,sab.botLookMode=2}] \
    if score #target_is_teammate sab.var matches 0 run function sa_bots:bot/navigation_mode/2_combat/consider_chasing_target

#run away from enemy if we don't want people up close to us
execute if entity @s[tag=sab.botWantsToAvoidEnemy,scores={sab.botLookMode=1..2,sab.botConfidence=..9,sab.botTargetEntityDistance=..12}] \
    if score #target_is_teammate sab.var matches 0 unless score @s sab.botTask matches 18..19 run function sa_bots:bot/navigation_mode/2_combat/avoid_target

#we might randomly jump while in combat
execute if entity @s[tag=sab.botShootingMovingOpponent,tag=!sab.botShootingFriendlyPlayer,tag=!sab.botWillNotJumpDuringCombat,scores={sab.groundedTime=1..,sab.botTimeSinceLOS=..5}] \
    if function sa_bots:bot/class_logic/random_chance_10hz_skill_based \
    if function sa_bots:bot/movement/misc/check_if_safe_to_randomly_jump run \
    tag @s add sab.botJump

#set cooldown for "glancing"
execute if score @s sab.botLookMode matches 3 store result score @s sab.botGlanceTime run random value 70..100