scoreboard players set #found_destination sab.var 0

#path to the nearest waypoint that isn't dangerous to us (must be within 50m)
execute if score @s Team matches 1 as @e[type=marker,tag=sab.botWaypointGeneric,tag=!wp.dontReRouteHere,tag=!sab.avoidWaypoint,tag=!sab.avoidWaypoint.notRed,limit=1,sort=nearest,distance=..50] run function sa_bots:bot/utility/waypoint_get_id_and_sector
execute if score @s Team matches 2 as @e[type=marker,tag=sab.botWaypointGeneric,tag=!wp.dontReRouteHere,tag=!sab.avoidWaypoint,tag=!sab.avoidWaypoint.notBlue,limit=1,sort=nearest,distance=..50] run function sa_bots:bot/utility/waypoint_get_id_and_sector
execute unless score @s Team matches 1..2 as @e[type=marker,tag=sab.botWaypointGeneric,tag=!wp.dontReRouteHere,tag=!sab.avoidWaypoint,tag=!sab.avoidWaypoint.notRed,tag=!sab.avoidWaypoint.notBlue,limit=1,sort=nearest,distance=..50] run function sa_bots:bot/utility/waypoint_get_id_and_sector

#think again in 0.6 seconds
scoreboard players set @s sab.botNavThinkTime 12

#set id and sector from storage
scoreboard players set @s sab.botLastDestinationUUID -1
execute if score #found_destination sab.var matches 1 run data modify entity @s data.destinations set value []
execute if score #found_destination sab.var matches 1 run \
    data modify entity @s data.destinations prepend from storage sa_bots:generic get_waypoint


#fallback: end task, go one layer down on the task list
execute if score #found_destination sab.var matches 0 run function sa_bots:bot/entity_task/complete_non_base_task