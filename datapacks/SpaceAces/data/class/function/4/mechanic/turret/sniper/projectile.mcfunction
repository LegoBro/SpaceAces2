tag @s remove new
scoreboard players operation @s damage = class.mechanic.1.turret.sniper.damage Numbers
scoreboard players operation @s critMult = class.mechanic.1.turret.sniper.critMult Numbers
scoreboard players operation @s falloff = class.mechanic.1.turret.sniper.falloff Numbers
scoreboard players operation @s falloffStart = class.mechanic.1.turret.sniper.falloffStart Numbers
scoreboard players operation @s Team = #Class_Start Team
scoreboard players operation @s id = #Class_Start id
# Special projectile slot for helping mechanic bots monitor their turrets
scoreboard players set @s proj.slot 100

scoreboard players operation @s j = @s speed
function projectile:ray

return 1

