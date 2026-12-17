$execute unless data storage sa_bots:waypoint_nav sector_connections[$(sector)].list[{sector:19}] run data modify storage sa_bots:waypoint_nav sector_connections[$(sector)].list append value {sector:19}
$tag e-0-0-0-13 add sab.connectedToSector.$(sector)
tag e-0-0-0-13 add sab.sectorInformationValid