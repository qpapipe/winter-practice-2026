execute if score @s stFlyLock matches 1.. run scoreboard players remove @s stFlyLock 1
execute if entity @s[tag=stFlySoft,nbt={OnGround:1b}] run tag @s remove stFlySoft
execute if entity @s[tag=stFlySoft] if block ~ ~ ~ minecraft:water run tag @s remove stFlySoft
execute if entity @s[tag=stFlySoft,gamemode=creative] run tag @s remove stFlySoft
execute if entity @s[tag=stFlySoft] run effect give @s minecraft:slow_falling 2 0 true
execute unless entity @s[tag=stFlyPilot] run return 0

# Сочетание on vehicle и on passengers возвращает контекст игрока, только пока он сидит на своём ковре.
tag @s remove stFlyRiding
execute on vehicle if entity @s[type=minecraft:item_display,tag=stFlySeat] on passengers if entity @s[type=minecraft:player] run tag @s add stFlyRiding
execute unless entity @s[tag=stFlyRiding] run return run function storm:flight/land
execute on vehicle run rotate @s ~ 0
function storm:flight/steer
