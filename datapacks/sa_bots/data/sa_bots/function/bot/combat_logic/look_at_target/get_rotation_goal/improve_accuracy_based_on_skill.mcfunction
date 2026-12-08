#companion function for "reduce_accuracy_hitscan"

#random aim offset is made less bad in proportion to our skill level

#skill 1 bot will have multiplier reduced by 8%
#skill 5 bot will have multiplier reduced by 40%
#skill 10 bot will have multiplier reduced by 80%

scoreboard players operation #math sab.var = #skill sab.var
scoreboard players operation #math sab.var *= #8 sab.var
scoreboard players operation #multiplier_base sab.var -= #math sab.var