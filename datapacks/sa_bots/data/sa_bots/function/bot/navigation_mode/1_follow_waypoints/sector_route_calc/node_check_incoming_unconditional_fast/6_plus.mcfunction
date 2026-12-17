#executed by a bot waypoint


#use the old slow method iterate through incoming connections beyond [6]
data modify storage sa_bots:waypoint i set value 6
scoreboard players set #i sab.var 7
execute store result storage sa_bots:waypoint iplus1 int 1 run scoreboard players get #i sab.var
function sa_bots:editor/nav/node_check_incoming_unconditional_iterate with storage sa_bots:waypoint