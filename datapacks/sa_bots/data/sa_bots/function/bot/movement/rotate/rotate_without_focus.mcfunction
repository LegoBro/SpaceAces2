#don't change rotation if we're at roughly the same x and z
#(this prevents bots from becoming a fidget spinner when above or below target)
execute if entity @s[scores={sab.botMoveTargetDX=-10..10,sab.botMoveTargetDZ=-10..10}] \
    unless score @s sab.botJumpCooldown matches 1.. run return 0
#=====
execute if entity @s[scores={sab.botMoveTargetDX=-15..15,sab.botMoveTargetDZ=-15..15,sab.botTimeSinceProgress=1..}] \
    unless score @s sab.botJumpCooldown matches 1.. run return 0
#=====

#face target, and use a y pitch roughly corresponding to how high up or down the target is compared to us

#we're below, look up
execute if score @s sab.botMoveTargetDY matches ..-11 facing entity e-0-0-0-2 eyes run rotate @s ~ ~-2
#middle
execute if score @s sab.botMoveTargetDY matches -10..11 facing entity e-0-0-0-2 eyes run rotate @s ~ 2
#we're above, look down
execute if score @s sab.botMoveTargetDY matches 12.. facing entity e-0-0-0-2 eyes run rotate @s ~ ~-2