attribute @s minecraft:max_health base set 60
data modify entity @s Health set value 60.0f
attribute @s minecraft:armor base set 0
attribute @s minecraft:movement_speed base set 0.18
attribute @s minecraft:scale base set 1.35
item replace entity @s armor.head with minecraft:carved_pumpkin[minecraft:item_model="storm:mask"]
scoreboard players set @s stBossPhase 1
scoreboard players set @s stBossTime 100
