# Здесь @s — молот. Сначала проверяем следующую точку полёта.
execute unless block ^ ^ ^0.5 minecraft:air run return run function storm:hammer/hit
tp @s ^ ^ ^0.5
execute at @s run particle minecraft:electric_spark ~ ~ ~ 0.07 0.07 0.07 0.02 3 force

# Проверяем пересечение с телом противника в кубе 1 × 1 × 1 вокруг молота.
execute at @s positioned ~-0.5 ~-0.5 ~-0.5 if entity @e[type=!minecraft:player,tag=storm.enemy,dx=0,dy=0,dz=0] at @s run function storm:hammer/hit
