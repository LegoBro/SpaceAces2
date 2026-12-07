#executed by target waypoint
#we will report back to players with "tag=sab.tellMe"


#node name
data modify storage sa_bots:generic string set from entity @s data.uuid4
tellraw @a[tag=sab.tellMe] [{translate:"sa_bot.menu.focused_on_waypoint",color:white,with:[\
    {nbt:"string",storage:"sa_bots:generic",interpret:true,color:red} \
    ]}]

#require onground
data modify storage sa_bots:waypoint_info text_builder set value []
data modify storage sa_bots:waypoint_info text_builder append value \
    ["\n",{translate:"sa_bot.generic.button",color:gray,with:[{text:"wp.requireOnGround"}],click_event:{action:"run_command",command:"/trigger botPathEdit set 42"},hover_event:{action:"show_text",value:{text:"wp.requireOnGround"}}}]
execute if entity @s[tag=wp.requireOnGround] run data modify storage sa_bots:waypoint_info text_builder[0][1].color set value "yellow"
#don't reroute
data modify storage sa_bots:waypoint_info text_builder append value \
    ["  ",{translate:"sa_bot.generic.button",color:gray,with:[{text:"wp.dontReRouteHere"}],click_event:{action:"run_command",command:"/trigger botPathEdit set 43"},hover_event:{action:"show_text",value:{text:"wp.dontReRouteHere"}}}]
execute if entity @s[tag=wp.dontReRouteHere] run data modify storage sa_bots:waypoint_info text_builder[1][1].color set value "yellow"

#print this row
tellraw @a[tag=sab.tellMe] {nbt:"text_builder",storage:"sa_bots:waypoint_info",interpret:true}



#patrol point
data modify storage sa_bots:waypoint_info text_builder set value []
data modify storage sa_bots:waypoint_info text_builder append value \
    ["\n",{translate:"sa_bot.generic.button",color:gray,with:[{text:"wp.patrolPoint"}],click_event:{action:"run_command",command:"/trigger botPathEdit set 50"},hover_event:{action:"show_text",value:{text:"wp.patrolPoint"}}}]
execute if entity @s[tag=wp.patrolPoint] run data modify storage sa_bots:waypoint_info text_builder[0][1].color set value "yellow"
#blue patrol point
data modify storage sa_bots:waypoint_info text_builder append value \
    ["  ",{translate:"sa_bot.generic.button",color:gray,with:[{text:"wp.patrolPoint.blue"}],click_event:{action:"run_command",command:"/trigger botPathEdit set 51"},hover_event:{action:"show_text",value:{text:"wp.patrolPoint.blue"}}}]
execute if entity @s[tag=wp.patrolPoint.blue] run data modify storage sa_bots:waypoint_info text_builder[1][1].color set value "yellow"
#red patrol point
data modify storage sa_bots:waypoint_info text_builder append value \
    ["  ",{translate:"sa_bot.generic.button",color:gray,with:[{text:"wp.patrolPoint.red"}],click_event:{action:"run_command",command:"/trigger botPathEdit set 52"},hover_event:{action:"show_text",value:{text:"wp.patrolPoint.red"}}}]
execute if entity @s[tag=wp.patrolPoint.red] run data modify storage sa_bots:waypoint_info text_builder[2][1].color set value "yellow"

#print this row
tellraw @a[tag=sab.tellMe] {nbt:"text_builder",storage:"sa_bots:waypoint_info",interpret:true}



#defense point start
data modify storage sa_bots:waypoint_info text_builder set value []
data modify storage sa_bots:waypoint_info text_builder append value \
    ["\n",{translate:"sa_bot.generic.button",color:gray,with:[{text:"wp.defensePoint.start"}],click_event:{action:"run_command",command:"/trigger botPathEdit set 66"},hover_event:{action:"show_text",value:{text:"wp.defensePoint.start"}}}]
execute if entity @s[tag=wp.defensePoint.start] run data modify storage sa_bots:waypoint_info text_builder[0][1].color set value "yellow"
#defense point 1
data modify storage sa_bots:waypoint_info text_builder append value \
    ["  ",{translate:"sa_bot.generic.button",color:gray,with:[{text:"wp.defensePoint.1"}],click_event:{action:"run_command",command:"/trigger botPathEdit set 67"},hover_event:{action:"show_text",value:{text:"wp.defensePoint.1"}}}]
execute if entity @s[tag=wp.defensePoint.1] run data modify storage sa_bots:waypoint_info text_builder[1][1].color set value "yellow"
#2
data modify storage sa_bots:waypoint_info text_builder append value \
    ["  ",{translate:"sa_bot.generic.button",color:gray,with:[{text:"wp.defensePoint.2"}],click_event:{action:"run_command",command:"/trigger botPathEdit set 68"},hover_event:{action:"show_text",value:{text:"wp.defensePoint.2"}}}]
execute if entity @s[tag=wp.defensePoint.2] run data modify storage sa_bots:waypoint_info text_builder[2][1].color set value "yellow"
#3
data modify storage sa_bots:waypoint_info text_builder append value \
    ["  ",{translate:"sa_bot.generic.button",color:gray,with:[{text:"wp.defensePoint.3"}],click_event:{action:"run_command",command:"/trigger botPathEdit set 69"},hover_event:{action:"show_text",value:{text:"wp.defensePoint.3"}}}]
execute if entity @s[tag=wp.defensePoint.3] run data modify storage sa_bots:waypoint_info text_builder[3][1].color set value "yellow"
#4
data modify storage sa_bots:waypoint_info text_builder append value \
    ["  ",{translate:"sa_bot.generic.button",color:gray,with:[{text:"wp.defensePoint.4"}],click_event:{action:"run_command",command:"/trigger botPathEdit set 70"},hover_event:{action:"show_text",value:{text:"wp.defensePoint.4"}}}]
execute if entity @s[tag=wp.defensePoint.4] run data modify storage sa_bots:waypoint_info text_builder[4][1].color set value "yellow"

#print this row
tellraw @a[tag=sab.tellMe] {nbt:"text_builder",storage:"sa_bots:waypoint_info",interpret:true}
