# Эта функция уже выполняется в восьми блоках перед игроком.
summon minecraft:husk ~ ~ ~ {Tags:["storm.enemy","storm.boss"],PersistenceRequired:1b,CanPickUpLoot:0b,IsBaby:0b,ArmorDropChances:[0.0f,0.0f,0.0f,0.0f],DeathLootTable:"minecraft:empty",CustomName:'{"text":"Хранитель бури","color":"aqua"}',CustomNameVisible:1b}
execute unless entity @e[type=minecraft:husk,tag=storm.boss,distance=..1] run return 0
execute as @e[type=minecraft:husk,tag=storm.boss,distance=..1,limit=1] at @s run function storm:boss/gear
tag @s add storm.fight
bossbar set storm:keeper name {"text":"Хранитель бури · I"}
bossbar set storm:keeper color blue
bossbar set storm:keeper max 60
bossbar set storm:keeper value 60
bossbar set storm:keeper players @s
bossbar set storm:keeper visible true
playsound minecraft:block.beacon.activate hostile @s ~ ~ ~ 1 0.8
tellraw @s {"text":"Как только увидите оранжевый круг, отойдите на четыре блока.","color":"gold"}
