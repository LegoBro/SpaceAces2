#executed by target waypoint
#with storage sa_bots:waypoint
#$(nav_index) = the sector we're trying to navigate towards
#$(i) = what index of the source waypoint's outgoing list we're on


#read data
$execute if score #using_unconditional_nav sab.var matches ..0 store result score #distance_to_sector sab.var run data get entity @s data.distanceToSector[$(nav_index)][0]
$execute if score #using_unconditional_nav sab.var matches 1..2 store result score #distance_to_sector sab.var run data get entity @s data.distanceToSector[$(nav_index)][1]
$execute if score #using_unconditional_nav sab.var matches 3 store result score #distance_to_sector sab.var run data get entity @s data.distanceToSector[$(nav_index)][2]
$scoreboard players set #set_index sab.var $(i)
execute store result score #mark_id sab.var run data get entity @s UUID[3]

#should this waypoint be avoided?
execute store result score #avoid_waypoint sab.var run execute if entity @s[tag=sab.avoidWaypoint]
execute if entity @s[tag=sab.avoidWaypoint.notBlue] unless score #team sab.var matches 1 run scoreboard players set #avoid_waypoint sab.var 1
execute if entity @s[tag=sab.avoidWaypoint.notRed] unless score #team sab.var matches 2 run scoreboard players set #avoid_waypoint sab.var 1

#store retreived data on a marker
execute summon marker run function sa_bots:bot/navigation_mode/1_follow_waypoints/collect_waypoint/marker_prepare_data