title @a title {"text":"邦友の酒","color":"gold"}
title @a subtitle {"text":"人生几十年总会有风雨来陪","color":"white"}
tellraw @a {"text":"[邦友の酒] ","color":"gold"}
data modify storage yw-pillar:settings game.event_name set value "邦友の酒"
scoreboard players set #wineBeat math 9
stopsound @a record yw-pillar:main
stopsound @a record yw-pillar:sea
stopsound @a record yw-pillar:soft
stopsound @a record yw-pillar:battle
stopsound @a[scores={WineLeft=1..}] record yw-pillar:meme.friends_wine
execute as @a at @s run playsound yw-pillar:meme.friends_wine record @s ~ ~ ~ 1 1 1
