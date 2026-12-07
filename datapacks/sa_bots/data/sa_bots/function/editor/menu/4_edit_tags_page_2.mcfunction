#executed by player

#remember what page we're on
scoreboard players set @s sab.menuPage 5


#---------------------------------
#handle signals before anything else
execute if score @s sab.signal matches -2147483648..2147483647 run scoreboard players operation #signal sab.var = @s sab.signal
execute if entity @s[scores={sab.signal=0..,sab.waypointEditFocus=1..}] run function sa_bots:editor/utility/run_command_waypoint_short_macro \
    {player_score:"@s sab.waypointEditFocus",command:"function sa_bots:editor/menu/edit/node_interpret_signal_tag",context:"as"}
scoreboard players reset @s sab.signal
#---------------------------------

#heading
tellraw @s "\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n"
tellraw @s [{text:"==\\/==",color:red,bold:true}," ",{translate:"sa_bot.heading.edit_waypoint",color:red,bold:true}," ",{text:"==\\/==",color:red,bold:true}]


#look up basic data on the selected node
tag @s add sab.tellMe
execute if score @s sab.waypointEditFocus matches 1.. run function sa_bots:editor/utility/run_command_waypoint_short_macro \
    {player_score:"@s sab.waypointEditFocus",command:"function sa_bots:editor/menu/edit/node_return_data_tags_page_2",context:"as"}
tag @s remove sab.tellMe

#...


#notify user if they tried and failed to define an endpoint
function sa_bots:editor/tools/edit/subroute/endpoint_defined_status

#page 2 of 2
tellraw @s ["\n", \
    {translate:"sa_bot.generic.button",color:yellow,with:[{text:"<"}],click_event:{action:"run_command",command:"/trigger botPathEdit set 8"},hover_event:{action:"show_text",value:{translate:"sa_bot.menu.next"}}}, \
    {text:" 2/2 ",color:white,italic:true}, \
    {text:"[>]",color:dark_gray,italic:false} \
    ]

#back
tellraw @s [{translate:"sa_bot.generic.button",color:red,with:[{translate:"sa_bot.menu.back"}],click_event:{action:"run_command",command:"/trigger botPathEdit set 6"},hover_event:{action:"show_text",value:{translate:"sa_bot.menu.back"}}}]