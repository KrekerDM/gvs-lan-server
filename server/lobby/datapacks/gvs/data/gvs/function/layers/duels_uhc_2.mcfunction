function gvs:row/duels_uhc_2 with storage gvs:reset duels_uhc_2
scoreboard players remove duels_uhc_2 gvs_y 1
execute store result storage gvs:reset duels_uhc_2.y int 1 run scoreboard players get duels_uhc_2 gvs_y
execute if score duels_uhc_2 gvs_y matches 77.. run schedule function gvs:layers/duels_uhc_2 1t replace
