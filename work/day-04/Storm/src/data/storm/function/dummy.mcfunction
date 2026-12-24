function storm:clear_dummy
execute at @s rotated ~ 0 positioned ^ ^ ^6 if block ~ ~ ~ minecraft:air if block ~ ~1 ~ minecraft:air unless block ~ ~-1 ~ minecraft:air run function storm:place_dummy
execute unless entity @e[type=minecraft:husk,tag=storm.dummy] run tellraw @s {"text":"Встаньте на ровную площадку. Проверьте /difficulty easy.","color":"yellow"}
