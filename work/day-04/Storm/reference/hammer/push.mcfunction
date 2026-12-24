# Здесь @s — один отмеченный противник. Источник урона — игрок.
execute unless entity @s[type=!minecraft:player,tag=storm.enemy] run return 0
damage @s 9 minecraft:player_attack by @p

# На ровной площадке отбрасываем врага от игрока, если путь свободен.
execute facing entity @p feet rotated ~ 0 if block ^ ^ ^-1 minecraft:air if block ^ ^1 ^-1 minecraft:air if block ^ ^2 ^-1 minecraft:air unless block ^ ^-1 ^-1 minecraft:air run tp @s ^ ^ ^-0.8
