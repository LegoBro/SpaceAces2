#executed by a bot entity that we want to force to do the objective


#don't do anything if our current task can't be interrupted
execute unless function sa_bots:bot/entity_task/check_if_task_can_be_interrupted run return fail
#=====

#get tags
tag @s add sab.botMustPickNewTask
tag @s add sab.botMustDoObjective