# Один долгий щелчок не должен тут же высадить пассажира.
execute if score @s stFlyLock matches 1.. run return run scoreboard players set @s stFlyLock 10
scoreboard players set @s stFlyLock 10
execute if entity @s[tag=stFlyPilot] run return run function storm:flight/land
tag @s remove stFlyBusy
execute on vehicle on passengers if entity @s[type=minecraft:player] run tag @s add stFlyBusy
execute if entity @s[tag=stFlyBusy] run return run title @s actionbar {"text":"Сначала сойдите с транспорта","color":"yellow"}
execute positioned ~ ~0.65 ~ rotated ~ 0 if function storm:flight/clear run return run function storm:flight/mount
title @s actionbar {"text":"Для взлёта выйдите на открытое место","color":"yellow"}
