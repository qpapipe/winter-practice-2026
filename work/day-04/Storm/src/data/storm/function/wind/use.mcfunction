execute if score @s stWind matches 1.. run return run title @s actionbar {"text":"Печать перезаряжается","color":"yellow"}
scoreboard players set @s stWind 100
function storm:wind/pulse
