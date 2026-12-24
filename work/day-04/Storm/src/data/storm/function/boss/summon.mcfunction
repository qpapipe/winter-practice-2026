# Запускать от имени игрока в одиночном мире.
execute if entity @s[gamemode=spectator] run return run tellraw @s {"text":"Выйдите из режима наблюдателя.","color":"yellow"}
execute store result score #level stBossPhase run difficulty
execute if score #level stBossPhase matches 0 run return run tellraw @s {"text":"На мирной сложности Хранитель исчезнет. Введите /difficulty easy.","color":"yellow"}
execute if entity @e[type=minecraft:husk,tag=storm.boss,limit=1] run return run tellraw @s {"text":"Хранитель уже на поле. Для отмены боя введите /function storm:boss/reset.","color":"yellow"}
execute unless entity @s[nbt={OnGround:1b}] run return run tellraw @s {"text":"Встаньте на землю и повторите вызов.","color":"yellow"}
execute at @s rotated ~ 0 positioned ^ ^ ^8 if block ~ ~ ~ minecraft:air if block ~ ~1 ~ minecraft:air if block ~ ~2 ~ minecraft:air unless block ~ ~-1 ~ minecraft:air run return run function storm:boss/spawn
tellraw @s {"text":"Нужна открытая площадка. Освободите место в восьми блоках перед собой.","color":"yellow"}
