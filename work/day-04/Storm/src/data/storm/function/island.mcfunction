# Только на открытом месте в отдельном учебном мире.
execute rotated 0 0 positioned ~ ~7 ~18 run fill ~-5 ~ ~-5 ~5 ~ ~5 minecraft:quartz_block keep
execute positioned ~ ~8 ~18 run fill ~-1 ~ ~-1 ~1 ~ ~1 minecraft:sea_lantern keep
tellraw @s {"text":"Площадка в 18 блоках на юг. Откройте F3 и найдите направление south (+Z).","color":"aqua"}
