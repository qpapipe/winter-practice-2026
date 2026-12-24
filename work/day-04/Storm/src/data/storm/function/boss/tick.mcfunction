# Вход от имени игрока. Не вызываем update без активного боя.
execute unless entity @s[tag=storm.fight] if entity @e[type=minecraft:husk,tag=storm.boss,limit=1] run function storm:boss/reset
execute unless entity @s[tag=storm.fight] run return 0
execute unless entity @e[type=minecraft:husk,tag=storm.boss,distance=..40] run return run function storm:boss/reset
execute as @e[type=minecraft:husk,tag=storm.boss,distance=..40,limit=1] at @s run function storm:boss/update
