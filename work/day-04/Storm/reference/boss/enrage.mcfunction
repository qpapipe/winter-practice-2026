scoreboard players set @s stBossPhase 2
attribute @s minecraft:movement_speed base set 0.27
bossbar set storm:keeper name {"text":"Хранитель бури · II"}
bossbar set storm:keeper color red
playsound minecraft:entity.ravager.roar hostile @p ~ ~ ~ 1 1.3
tellraw @p {"text":"Буря усилилась. Разряды будут чаще.","color":"red"}
