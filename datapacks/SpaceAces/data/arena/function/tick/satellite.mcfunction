## Ticks the Satellite Map when it is active



#give levitation to people in the tunnel with the fans
execute positioned 17402.5 84.0 -1.25 run effect give @e[type=#projectile:players,tag=sab.activePlayer,dx=9,dy=9,dz=2.66] levitation 1 7 true
#and clear levitation when players reach the top
execute positioned 17401.5 96.0 -2.25 run effect clear @e[type=#projectile:players,tag=sab.activePlayer,dx=11,dy=3,dz=4.66] levitation


#particle effects for fans
execute if score #10Hz sab.var matches 0 positioned 17405 84 -2 positioned ~.5 ~ ~.5 run function arena:tick/satellite/generate_trail
execute if score #10Hz sab.var matches 0 positioned 17408 84 1 positioned ~.5 ~ ~.5 run function arena:tick/satellite/generate_trail
execute if score #10Hz sab.var matches 1 positioned 17408 84 -2 positioned ~.5 ~ ~.5 run function arena:tick/satellite/generate_trail
execute if score #10Hz sab.var matches 1 positioned 17405 84 1 positioned ~.5 ~ ~.5 run function arena:tick/satellite/generate_trail
#we used this entity to grab position for a macro. now we need to send it back home
tp e-0-0-0-10 0 50 0