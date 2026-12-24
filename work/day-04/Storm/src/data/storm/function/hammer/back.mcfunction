# Если игрок побежал вбок, молот на каждом тике поворачивает вслед за ним.
execute if entity @p[distance=..2] run playsound minecraft:item.trident.return player @p ~ ~ ~ 0.65 1.3
execute if entity @p[distance=..2] run return run kill @s
particle minecraft:end_rod ~ ~ ~ 0.04 0.04 0.04 0.01 2 force
execute facing entity @p eyes run tp @s ^ ^ ^1.2
