summon minecraft:item_display ~ ~ ~ {Tags:["stFlySeat"],item_display:"none",item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"storm:flying"}},teleport_duration:1,NoGravity:1b}
ride @s mount @e[type=minecraft:item_display,tag=stFlySeat,distance=..1,sort=nearest,limit=1]
tag @s add stFlyPilot
tag @s remove stFlySoft
title @s actionbar {"text":"W — полёт   Ctrl — быстрее   Shift — сойти","color":"aqua"}
