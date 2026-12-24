execute store result score @s stBossHP run data get entity @s Health 1
execute store result bossbar storm:keeper value run scoreboard players get @s stBossHP
execute if score @s stBossHP matches ..30 if score @s stBossPhase matches 1 run function storm:boss/enrage
scoreboard players remove @s stBossTime 1
execute if score @s stBossTime matches 30 run function storm:boss/warn
execute if score @s stBossTime matches 1..30 at @e[type=minecraft:marker,tag=storm.circle,limit=1] run function storm:boss/ring
execute if score @s stBossTime matches 0 run function storm:boss/strike
