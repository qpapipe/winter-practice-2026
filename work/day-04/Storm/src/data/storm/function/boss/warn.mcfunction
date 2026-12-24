# Фиксируем точку под ногами игрока ровно один раз за цикл.
kill @e[type=minecraft:marker,tag=storm.circle]
execute at @p run summon minecraft:marker ~ ~ ~ {Tags:["storm.circle"]}
execute at @p run playsound minecraft:block.note_block.bell hostile @p ~ ~ ~ 1 1.5
title @p actionbar {"text":"Выйдите из круга!","color":"gold"}
