playsound minecraft:entity.breeze.wind_burst player @s ~ ~ ~ 0.8 1.1
particle minecraft:cloud ~ ~1 ~ 1.2 0.3 1.2 0.08 60 force
effect give @s minecraft:speed 3 1 true
tag @s add storm.caster
execute as @e[type=#storm:wind_targets,distance=..6] at @s run function storm:wind/push
tag @s remove storm.caster
title @s actionbar {"text":"Порыв ветра","color":"aqua"}
