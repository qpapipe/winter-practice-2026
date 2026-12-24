# Здесь @s — ковёр. Координаты команды уже указывают на место, куда он собирается переместиться.
execute if function storm:flight/clear run return run function storm:flight/move
title @a[tag=stFlyPilot,distance=..3,limit=1] actionbar {"text":"Препятствие. Отпустите W и поверните","color":"yellow"}
