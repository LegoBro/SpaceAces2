#clear destinations
execute unless data entity @s data.tasks[0] run data modify entity @s data.destinations set value []
execute if data entity @s data.tasks[0].flags{is_base_task:1} run data modify entity @s data.destinations set value []

#now improvise
function sa_bots:bot/entity_task/_improvise_base_task