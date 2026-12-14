#return 1 if safe
#return 0 if not safe

#we can assume the bot entity is on the ground when running this


#deny if on jump cooldown
execute if score @s sab.botJumpCooldown matches 1.. run return 0
#=====

#deny if we're holding still
execute if score @s sab.botPauseTime matches 1.. run return 0
#=====

#deny if we're stuck on something
execute if entity @s[scores={sab.botNavigationMode=1..3,sab.botTimeSinceProgress=1..}] run return 0
#=====

#deny if we may need to sneak
execute if entity @s[tag=sab.botSneakIfStuck] run return 0
#=====

#deny if we're about to jump at a ledge
execute if entity @s[tag=sab.botJumpNextLedge] run return 0
execute if entity @s[tag=sab.botCoyoteJump] run return 0
execute if score @s sab.botIgnoreAimTime matches 1.. run return 0
#=====

#deny during scripted actions
execute if score @s sab.botScriptedAction matches 1.. run return 0
#=====

#navigation 0_roam: deny if we still care about ledges
execute if entity @s[scores={sab.botNavigationMode=0,sab.botRoamTime=..139}] run return 0
#=====

#navigation 1_follow_waypoints: deny if we're too close to our movement target
execute if entity @s[scores={sab.botNavigationMode=1,sab.botBestDistanceToTargetX=-25..25,sab.botBestDistanceToTargetZ=-25..25}] run return 0
#=====

#navigation 4_manual_control: always deny
execute if score @s sab.botNavigationMode matches 4 run return 0
#=====

#deny if there isn't solid ground surrounding us
execute if block ~2 ~-.2 ~1 #sa_bots:bot_avoid_standing_on run return 0
execute if block ~2 ~-.2 ~0 #sa_bots:bot_avoid_standing_on run return 0
execute if block ~2 ~-.2 ~-1 #sa_bots:bot_avoid_standing_on run return 0

execute if block ~-2 ~-.2 ~1 #sa_bots:bot_avoid_standing_on run return 0
execute if block ~-2 ~-.2 ~0 #sa_bots:bot_avoid_standing_on run return 0
execute if block ~-2 ~-.2 ~-1 #sa_bots:bot_avoid_standing_on run return 0

execute if block ~1 ~-.2 ~2 #sa_bots:bot_avoid_standing_on run return 0
execute if block ~0 ~-.2 ~2 #sa_bots:bot_avoid_standing_on run return 0
execute if block ~-1 ~-.2 ~2 #sa_bots:bot_avoid_standing_on run return 0

execute if block ~1 ~-.2 ~-2 #sa_bots:bot_avoid_standing_on run return 0
execute if block ~0 ~-.2 ~-2 #sa_bots:bot_avoid_standing_on run return 0
execute if block ~-1 ~-.2 ~-2 #sa_bots:bot_avoid_standing_on run return 0
#=====


#approve the jump if we made it here
return 1