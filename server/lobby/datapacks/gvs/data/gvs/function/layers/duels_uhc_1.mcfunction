function gvs:row/duels_uhc_1 with storage gvs:reset duels_uhc_1
scoreboard players remove duels_uhc_1 gvs_y 1
execute store result storage gvs:reset duels_uhc_1.y int 1 run scoreboard players get duels_uhc_1 gvs_y
execute if score duels_uhc_1 gvs_y matches 77.. run schedule function gvs:layers/duels_uhc_1 1t replace
