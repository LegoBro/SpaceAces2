#executed by bot at 10Hz


#hold primary weapon by default
scoreboard players set @s SelectedItem 0

#when reloading while in combat, use dodge
execute if entity @s[tag=sab.botShootingActiveOpponent,scores={reload=1..,sab.lockedOntoEnemy=1..,ability.1.cooldown=..0}] run function sa_bots:bot/class_logic/use_ability_1

#high skill: reload when not in combat
execute if entity @s[scores={reload=0,totalShots=..6,sab.botSkill=6..}] unless entity @s[scores={sab.botTargetEntityID=1..}] run scoreboard players set @s reload 1

#shoot when we see someone
execute if entity @s[scores={SelectedItem=0,sab.lockedOntoEnemy=3..}] run scoreboard players set @s sab.botRightClick10Hz 1

#use melee dash when airborne and far away from move target
execute if entity @s[scores={sab.lockedOntoEnemy=0,sab.airTime=4..}] \
    if entity @s[tag=sab.botMightJumpOutsideOfCombat,scores={sab.botAngleDiffMoveAndFace=-25..25}] \
    unless entity @s[scores={sab.botBestDistanceToTargetX=-37..37,sab.botBestDistanceToTargetZ=-37..37}] \
    if function sa_bots:bot/class_logic/random_chance_10hz_skill_based_more_likely run \
    function sa_bots:bot/class_logic/use_melee

#todo: utilize double jump and melee movement



#use ultimate whenever ready
execute if score @s ultimate_charge >= class.scout.ultimate.charge Numbers \
    if function sa_bots:bot/class_logic/random_chance_10hz_skill_based_unlikely run function sa_bots:bot/class_logic/use_ultimate

#override behavior when doing a scripted action
execute if score @s sab.botScriptedAction matches 1.. run function sa_bots:bot/class_logic/1_scout/scripted_actions


#put the correct item in our hands
execute unless score @s SelectedItem matches 0 run item replace entity @s weapon.mainhand with air
execute if score @s SelectedItem matches 0 run item replace entity @s weapon.mainhand from block 15 -62 0 container.0