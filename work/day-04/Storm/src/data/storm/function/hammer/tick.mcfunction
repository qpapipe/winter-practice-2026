# Вход из общего тика. Отсчёт продолжается и при смене предмета в руке.
execute if score @s stHamCd matches 1.. run scoreboard players remove @s stHamCd 1
execute unless entity @e[type=minecraft:item_display,tag=storm.hammer] run return 0
scoreboard players add @e[type=minecraft:item_display,tag=storm.hammer] stHamAge 1
kill @e[type=minecraft:item_display,tag=storm.hammer,scores={stHamAge=80..}]

# Сначала обрабатываем те молоты, которые уже летят назад.
execute as @e[type=minecraft:item_display,tag=storm.hammer,tag=storm.back] at @s run function storm:hammer/back

# Два полушага за тик. При первом попадании второй шаг пропускается.
execute as @e[type=minecraft:item_display,tag=storm.hammer,tag=!storm.back] at @s run function storm:hammer/step
execute as @e[type=minecraft:item_display,tag=storm.hammer,tag=!storm.back] at @s run function storm:hammer/step
tag @e[type=minecraft:item_display,tag=storm.hammer,tag=!storm.back,scores={stHamAge=16..}] add storm.back
