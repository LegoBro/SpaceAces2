$execute unless data storage sa_bots:waypoint_nav sector_connections[$(sector)].list[{sector:12}] run data modify storage sa_bots:waypoint_nav sector_connections[$(sector)].list append value {sector:12}
$tag e-0-0-0-c add sab.connectedToSector.$(sector)
tag e-0-0-0-c add sab.sectorInformationValid