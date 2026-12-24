# Корректно работает и для повторного ПКМ, и после обычной высадки через Shift.
execute on vehicle if entity @s[type=minecraft:item_display,tag=stFlySeat] on passengers if entity @s[type=minecraft:player] run ride @s dismount
tag @s remove stFlyPilot
tag @s remove stFlyRiding
tag @s remove stFlyBusy
tag @s add stFlySoft
scoreboard players set @s stFlyLock 10
effect give @s minecraft:slow_falling 2 0 true
execute if entity @e[type=minecraft:item_display,tag=stFlySeat] run kill @e[type=minecraft:item_display,tag=stFlySeat]
