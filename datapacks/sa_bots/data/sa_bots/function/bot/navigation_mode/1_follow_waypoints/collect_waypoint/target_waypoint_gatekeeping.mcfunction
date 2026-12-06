#executed by a bot waypoint

#return 1 if we pass inspection


#require bot to be grounded?
execute if entity @s[tag=wp.requireOnGround] unless score #on_ground sab.var matches 1 run return fail
execute if entity @s[tag=wp.requireOnGround] if score #bot_move_target_dy sab.var matches 21.. run return fail
#=====


#good to go if we made it here
return 1