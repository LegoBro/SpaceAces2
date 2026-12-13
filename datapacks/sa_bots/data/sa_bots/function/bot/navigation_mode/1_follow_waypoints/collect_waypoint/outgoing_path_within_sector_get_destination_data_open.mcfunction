#executed by target waypoint
#with storage sa_bots:waypoint
#$(channel) = the channel we're looking to follow
#$(i) = what index of the source waypoint's outgoing list we're on


#read data
scoreboard players set #distance_to_sector sab.var 2147483647
$execute if score @s sab.navSectorCacheChannelOpen$(channel) matches -2147483648..2147483647 run \
    scoreboard players operation #distance_to_sector sab.var = @s sab.navSectorCacheChannelOpen$(channel)
$scoreboard players set #set_index sab.var $(i)
execute store result score #mark_id sab.var run data get entity @s UUID[3]

#should this waypoint be avoided?
execute store result score #avoid_waypoint sab.var run execute if entity @s[tag=sab.avoidWaypoint]
execute if entity @s[tag=sab.avoidWaypoint.notBlue] unless score #team sab.var matches 1 run scoreboard players set #avoid_waypoint sab.var 1
execute if entity @s[tag=sab.avoidWaypoint.notRed] unless score #team sab.var matches 2 run scoreboard players set #avoid_waypoint sab.var 1

#store retreived data on a marker
execute summon marker run function sa_bots:bot/navigation_mode/1_follow_waypoints/collect_waypoint/marker_prepare_data