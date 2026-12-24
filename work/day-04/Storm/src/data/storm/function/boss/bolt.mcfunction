# Место исполнения — центр круга, исполнитель — Хранитель.
particle minecraft:electric_spark ~ ~2 ~ 0.12 1.6 0.12 0.12 90 force
particle minecraft:end_rod ~ ~2 ~ 0.08 1.5 0.08 0.01 45 force
particle minecraft:cloud ~ ~0.2 ~ 0.8 0.15 0.8 0.08 12 force
playsound minecraft:entity.lightning_bolt.impact hostile @p ~ ~ ~ 1 1.2
execute if entity @p[distance=..3] run title @p actionbar {"text":"Попадание","color":"red"}
execute unless entity @p[distance=..3] run title @p actionbar {"text":"Мимо","color":"aqua"}
execute if entity @p[distance=..3,gamemode=survival] run damage @p[distance=..3,gamemode=survival] 4 minecraft:magic by @s
execute as @a[tag=storm.fight,distance=..3] at @s run function storm:boss/gust
