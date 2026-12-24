execute unless entity @s[advancements={storm:guardian=true}] run return 0
advancement revoke @s only storm:guardian
execute unless entity @s[tag=storm.fight] run return 0
tag @s remove storm.fight
kill @e[type=minecraft:marker,tag=storm.circle]
bossbar set storm:keeper visible false
execute at @s run function storm:give/core
playsound minecraft:entity.player.levelup player @s ~ ~ ~ 1 1
tellraw @s {"text":"Хранитель повержен. Сохраните ядро грозы для своего артефакта.","color":"gold"}
