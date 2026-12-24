summon minecraft:husk ~ ~ ~ {Tags:["storm.dummy","storm.enemy"],PersistenceRequired:1b,NoAI:1b,IsBaby:0b,Silent:1b,CustomName:'{"text":"Мишень · 45"}',CustomNameVisible:1b,DeathLootTable:"minecraft:empty"}
attribute @e[type=minecraft:husk,tag=storm.dummy,limit=1,sort=nearest] minecraft:max_health base set 45
attribute @e[type=minecraft:husk,tag=storm.dummy,limit=1,sort=nearest] minecraft:armor base set 0
data modify entity @e[type=minecraft:husk,tag=storm.dummy,limit=1,sort=nearest] Health set value 45.0f
