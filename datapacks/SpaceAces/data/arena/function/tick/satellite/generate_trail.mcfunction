#executed at the position of a fan that should make particles

spreadplayers ~ ~ 1 1 under 92 false e-0-0-0-10
data modify storage sa_bots:generic x set from entity e-0-0-0-10 Pos[0]
data modify storage sa_bots:generic y set from entity e-0-0-0-10 Pos[1]
data modify storage sa_bots:generic z set from entity e-0-0-0-10 Pos[2]
execute as e-0-0-0-10 at @s run function arena:tick/satellite/generate_trail_macro with storage sa_bots:generic

#remember to teleport e-0-0-0-10 back to "0 50 0" after running this!