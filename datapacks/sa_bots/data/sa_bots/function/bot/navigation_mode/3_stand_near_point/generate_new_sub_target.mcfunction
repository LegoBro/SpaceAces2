#executed by a bot
#executed with data.move_targets[0]


#move execution location to the point we're trying to stand near
$execute unless score @s sab.botNavigationSubMode matches 5 positioned 0.0 0.0 0.0 positioned ~$(x) ~$(y) ~$(z) if loaded ~ ~ ~ run function sa_bots:bot/navigation_mode/3_stand_near_point/generate_new_sub_target_go

#exceptions:
#if we're following the payload, place the point near the payload!
execute if score @s sab.botNavigationSubMode matches 5 at @n[type=pig,tag=payload,distance=..30] if loaded ~ ~ ~ run function sa_bots:bot/navigation_mode/3_stand_near_point/generate_new_sub_target_go
#...