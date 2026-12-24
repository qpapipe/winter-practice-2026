# Четыре шага от владельца Печати. Перед каждым шагом проверяем путь.
execute at @s facing entity @a[tag=storm.caster,limit=1,sort=nearest] feet rotated ~ 0 run function storm:gust/step
execute at @s facing entity @a[tag=storm.caster,limit=1,sort=nearest] feet rotated ~ 0 run function storm:gust/step
execute at @s facing entity @a[tag=storm.caster,limit=1,sort=nearest] feet rotated ~ 0 run function storm:gust/step
execute at @s facing entity @a[tag=storm.caster,limit=1,sort=nearest] feet rotated ~ 0 run function storm:gust/step
effect give @s minecraft:slowness 2 1 true
execute at @s run particle minecraft:end_rod ~ ~1 ~ 0.4 0.6 0.4 0.03 15 force
