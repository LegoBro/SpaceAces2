#executed by a bot waypoint (sab.botWaypointGeneric)
#this will make bots avoid pathing to this waypoint for a short time


#gets tags
tag @s add sab.temporaryDanger
tag @s add sab.avoidWaypoint.notBlue

#tags will expire in 10 ticks
#unlike other entities with sab.lifespan, this entity will NOT get deleted when its timer expires. it will simply forget the tags we just gave it
scoreboard players set @s sab.lifespan 10