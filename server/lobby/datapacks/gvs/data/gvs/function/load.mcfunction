scoreboard objectives add gvs_dirty dummy
scoreboard objectives add gvs_y dummy
execute in minecraft:duels run gamerule max_block_modifications 400000
execute in minecraft:duels run forceload add 987 219 1061 293
execute in minecraft:duels run forceload add -33 -33 33 33
execute in minecraft:duels run forceload add 223 -33 289 33
execute in minecraft:duels run forceload add 479 -33 545 33
execute in minecraft:duels run forceload add 735 -33 801 33
execute in minecraft:duels run forceload add -23 233 23 279
execute in minecraft:duels run forceload add 233 233 279 279
execute in minecraft:duels run forceload add 475 219 549 293
execute in minecraft:duels run forceload add 731 219 805 293
execute in minecraft:duels18 run gamerule max_block_modifications 400000
execute in minecraft:duels18 run forceload add 987 219 1061 293
execute in minecraft:duels18 run forceload add -33 -33 33 33
execute in minecraft:duels18 run forceload add 223 -33 289 33
execute in minecraft:duels18 run forceload add 479 -33 545 33
execute in minecraft:duels18 run forceload add 735 -33 801 33
execute in minecraft:duels18 run forceload add -23 233 23 279
execute in minecraft:duels18 run forceload add 233 233 279 279
execute in minecraft:duels18 run forceload add 475 219 549 293
execute in minecraft:duels18 run forceload add 731 219 805 293
execute in minecraft:mm_offices run forceload add -96 -304
execute in minecraft:mm_offices run forceload add -80 -368
execute in minecraft:mm_offices run forceload add -64 -304
execute in minecraft:mm_santafactory run forceload add -48 -32
execute in minecraft:mm_santafactory run forceload add -16 -16
execute in minecraft:mm_santafactory run forceload add 32 0
schedule function gvs:check 5s replace
