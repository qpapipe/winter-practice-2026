# Здесь @s — игрок. Каждый бросок получает отдельный визуальный объект.
execute if score @s stHamCd matches 1.. run title @s actionbar {"text":"Молот перезаряжается","color":"aqua"}
execute if score @s stHamCd matches 1.. run return 0
execute if entity @e[type=minecraft:item_display,tag=storm.hammer] run return 0

execute anchored eyes run summon minecraft:item_display ^ ^ ^ {Tags:["storm.hammer"],billboard:"center",teleport_duration:1,brightness:{block:15,sky:15},item:{id:"minecraft:carrot_on_a_stick",count:1,components:{"minecraft:item_model":"storm:hammer"}}}
data modify entity @e[type=minecraft:item_display,tag=storm.hammer,limit=1,sort=nearest] Rotation set from entity @s Rotation
scoreboard players set @e[type=minecraft:item_display,tag=storm.hammer] stHamAge 0
scoreboard players set @s stHamCd 40
playsound minecraft:item.trident.throw player @s ~ ~ ~ 0.7 0.85
