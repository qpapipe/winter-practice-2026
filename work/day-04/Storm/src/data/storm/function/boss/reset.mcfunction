# Убираем метку противника до удаления, чтобы отменённый бой не принёс ядро.
tag @s remove storm.fight
tag @e[type=minecraft:husk,tag=storm.boss] remove storm.enemy
kill @e[type=minecraft:husk,tag=storm.boss]
kill @e[type=minecraft:marker,tag=storm.circle]
bossbar set storm:keeper visible false
bossbar set storm:keeper players
