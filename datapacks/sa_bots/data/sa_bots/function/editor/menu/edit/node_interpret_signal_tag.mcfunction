#executed by target waypoint


#toggle corresponding tag
execute if score #signal sab.var matches 1 run return run function sa_bots:editor/menu/edit/node_toggle_tag {tag:"wp.requireOnGround"}
execute if score #signal sab.var matches 2 run return run function sa_bots:editor/menu/edit/node_toggle_tag {tag:"wp.dontReRouteHere"}
execute if score #signal sab.var matches 3 run return run function sa_bots:editor/menu/edit/node_toggle_tag {tag:"wp.sniperSpot"}
execute if score #signal sab.var matches 4 run return run function sa_bots:editor/menu/edit/node_toggle_tag {tag:"wp.sniperSpot.blue"}
execute if score #signal sab.var matches 5 run return run function sa_bots:editor/menu/edit/node_toggle_tag {tag:"wp.sniperSpot.red"}
execute if score #signal sab.var matches 6 run return run function sa_bots:editor/menu/edit/node_toggle_tag {tag:"wp.turretSpot"}
execute if score #signal sab.var matches 7 run return run function sa_bots:editor/menu/edit/node_toggle_tag {tag:"wp.turretSpot.blue"}
execute if score #signal sab.var matches 8 run return run function sa_bots:editor/menu/edit/node_toggle_tag {tag:"wp.turretSpot.red"}
execute if score #signal sab.var matches 9 run return run function sa_bots:editor/menu/edit/node_toggle_tag {tag:"wp.patrolPoint"}
execute if score #signal sab.var matches 10 run return run function sa_bots:editor/menu/edit/node_toggle_tag {tag:"wp.patrolPoint.blue"}
execute if score #signal sab.var matches 11 run return run function sa_bots:editor/menu/edit/node_toggle_tag {tag:"wp.patrolPoint.red"}
execute if score #signal sab.var matches 12 run return run function sa_bots:editor/menu/edit/node_toggle_tag {tag:"wp.leadsToTurretSpot"}
execute if score #signal sab.var matches 13 run return run function sa_bots:editor/menu/edit/node_toggle_tag {tag:"wp.leadsToTurretSpot.blue"}
execute if score #signal sab.var matches 14 run return run function sa_bots:editor/menu/edit/node_toggle_tag {tag:"wp.leadsToTurretSpot.red"}
execute if score #signal sab.var matches 15 run return run function sa_bots:editor/menu/edit/node_toggle_tag {tag:"wp.leadsToSniperSpot"}
execute if score #signal sab.var matches 16 run return run function sa_bots:editor/menu/edit/node_toggle_tag {tag:"wp.leadsToSniperSpot.blue"}
execute if score #signal sab.var matches 17 run return run function sa_bots:editor/menu/edit/node_toggle_tag {tag:"wp.leadsToSniperSpot.red"}
execute if score #signal sab.var matches 18 run return run function sa_bots:editor/menu/edit/node_toggle_tag {tag:"wp.leadsToExplosiveVantagePoint"}
execute if score #signal sab.var matches 19 run return run function sa_bots:editor/menu/edit/node_toggle_tag {tag:"wp.explosiveVantagePoint"}
execute if score #signal sab.var matches 20 run return run function sa_bots:editor/menu/edit/node_toggle_tag {tag:"wp.defensePoint.start"}
execute if score #signal sab.var matches 21 run return run function sa_bots:editor/menu/edit/node_toggle_tag {tag:"wp.defensePoint.1"}
execute if score #signal sab.var matches 22 run return run function sa_bots:editor/menu/edit/node_toggle_tag {tag:"wp.defensePoint.2"}
execute if score #signal sab.var matches 23 run return run function sa_bots:editor/menu/edit/node_toggle_tag {tag:"wp.defensePoint.3"}
execute if score #signal sab.var matches 24 run return run function sa_bots:editor/menu/edit/node_toggle_tag {tag:"wp.defensePoint.4"}