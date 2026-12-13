effect give @s speed 1 2 true
effect give @s fire_resistance 5 0 true
scoreboard players set @s fire 5
function class:4/pyro/trailblazer/trail
scoreboard players set @s ultimate_charge 0

#pyro bot ignores all danger while navigating with trailblazer active
tag @s[tag=sab.botEntity] add sab.botIgnoreDangerAtNextMove

return 1