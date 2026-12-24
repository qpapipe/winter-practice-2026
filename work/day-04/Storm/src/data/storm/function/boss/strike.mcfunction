execute at @e[type=minecraft:marker,tag=storm.circle,limit=1] run function storm:boss/bolt
kill @e[type=minecraft:marker,tag=storm.circle]
scoreboard players set @s stBossTime 100
execute if score @s stBossPhase matches 2 run scoreboard players set @s stBossTime 60
