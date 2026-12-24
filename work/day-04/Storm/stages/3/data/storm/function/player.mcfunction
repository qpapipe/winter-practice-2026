function storm:flight/tick
function storm:hammer/tick
function storm:boss/tick
execute if score @s stUse matches 1.. if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{storm:"carpet"}] run function storm:flight/use
execute if score @s stUse matches 1.. if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{storm:"hammer"}] run function storm:hammer/use
execute if score @s stUse matches 1.. run scoreboard players set @s stUse 0
