# По краям полотна и в середине проверяем, хватит ли места самому ковру.
execute unless block ^-0.74 ^-0.08 ^-1.11 minecraft:air run return 0
execute unless block ^-0.74 ^-0.08 ^-0.37 minecraft:air run return 0
execute unless block ^-0.74 ^-0.08 ^0.37 minecraft:air run return 0
execute unless block ^-0.74 ^-0.08 ^1.11 minecraft:air run return 0
execute unless block ^ ^-0.08 ^-1.11 minecraft:air run return 0
execute unless block ^ ^-0.08 ^-0.37 minecraft:air run return 0
execute unless block ^ ^-0.08 ^0.37 minecraft:air run return 0
execute unless block ^ ^-0.08 ^1.11 minecraft:air run return 0
execute unless block ^0.74 ^-0.08 ^-1.11 minecraft:air run return 0
execute unless block ^0.74 ^-0.08 ^-0.37 minecraft:air run return 0
execute unless block ^0.74 ^-0.08 ^0.37 minecraft:air run return 0
execute unless block ^0.74 ^-0.08 ^1.11 minecraft:air run return 0

# Отдельно проверяем ноги, корпус и голову пассажира по углам его габарита.
execute unless block ~-0.31 ~-0.4 ~-0.31 minecraft:air run return 0
execute unless block ~-0.31 ~-0.4 ~0.31 minecraft:air run return 0
execute unless block ~0.31 ~-0.4 ~-0.31 minecraft:air run return 0
execute unless block ~0.31 ~-0.4 ~0.31 minecraft:air run return 0
execute unless block ~-0.31 ~0.45 ~-0.31 minecraft:air run return 0
execute unless block ~-0.31 ~0.45 ~0.31 minecraft:air run return 0
execute unless block ~0.31 ~0.45 ~-0.31 minecraft:air run return 0
execute unless block ~0.31 ~0.45 ~0.31 minecraft:air run return 0
execute unless block ~-0.31 ~1.3 ~-0.31 minecraft:air run return 0
execute unless block ~-0.31 ~1.3 ~0.31 minecraft:air run return 0
execute unless block ~0.31 ~1.3 ~-0.31 minecraft:air run return 0
execute unless block ~0.31 ~1.3 ~0.31 minecraft:air run return 0
execute unless block ~-0.31 ~2.1 ~-0.31 minecraft:air run return 0
execute unless block ~-0.31 ~2.1 ~0.31 minecraft:air run return 0
execute unless block ~0.31 ~2.1 ~-0.31 minecraft:air run return 0
execute unless block ~0.31 ~2.1 ~0.31 minecraft:air run return 0
return 1
