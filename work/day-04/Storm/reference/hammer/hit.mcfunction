# Сразу разворачиваем молот. Разряд срабатывает один раз.
tag @s add storm.back
playsound minecraft:entity.lightning_bolt.thunder weather @p ~ ~ ~ 1.2 1.4 0.12
particle minecraft:flash ~ ~ ~ 0 0 0 0 1 force
particle minecraft:electric_spark ~ ~ ~ 0.55 0.36 0.55 0.18 42 force

# Зигзаг из искр. Настоящая молния могла бы поджечь площадку.
particle minecraft:end_rod ~0.10 ~0.5 ~ 0.04 0.26 0.04 0 13 force
particle minecraft:end_rod ~0.30 ~1.3 ~ 0.07 0.30 0.04 0 14 force
particle minecraft:end_rod ~-0.12 ~1.8 ~ 0.19 0.04 0.04 0 16 force
particle minecraft:end_rod ~-0.40 ~2.4 ~ 0.05 0.30 0.04 0 16 force
particle minecraft:end_rod ~-0.18 ~3.3 ~ 0.08 0.34 0.05 0 16 force
execute as @e[type=!minecraft:player,tag=storm.enemy,distance=..3] at @s run function storm:hammer/push
return 1
