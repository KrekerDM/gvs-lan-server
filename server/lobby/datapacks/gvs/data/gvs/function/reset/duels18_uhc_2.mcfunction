execute in minecraft:duels18 run kill @e[x=731,y=60,z=219,dx=74,dy=100,dz=74,type=item]
execute in minecraft:duels18 run kill @e[x=731,y=60,z=219,dx=74,dy=100,dz=74,type=arrow]
execute in minecraft:duels18 run kill @e[x=731,y=60,z=219,dx=74,dy=100,dz=74,type=experience_orb]
execute in minecraft:duels18 run kill @e[x=731,y=60,z=219,dx=74,dy=100,dz=74,type=ender_pearl]
execute in minecraft:duels18 run kill @e[x=731,y=60,z=219,dx=74,dy=100,dz=74,type=wind_charge]
execute in minecraft:duels18 run kill @e[x=731,y=60,z=219,dx=74,dy=100,dz=74,type=splash_potion]
execute in minecraft:duels18 run kill @e[x=731,y=60,z=219,dx=74,dy=100,dz=74,type=falling_block]
scoreboard players set duels18_uhc_2 gvs_y 141
data modify storage gvs:reset duels18_uhc_2.y set value 141
schedule function gvs:layers/duels18_uhc_2 1t replace
scoreboard players set duels18_uhc_2 gvs_dirty 0
