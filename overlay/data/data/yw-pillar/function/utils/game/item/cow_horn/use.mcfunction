advancement revoke @s only yw-pillar:game/item/cow_horn
execute unless score #Game GameStatus matches 1 run return 0
execute unless entity @s[tag=ingame,tag=!out,gamemode=!spectator] run return 0
execute unless data storage yw-pillar:cow_horn calls[0] run scoreboard players set #cowClock math 0
execute unless data storage yw-pillar:cow_horn calls run data modify storage yw-pillar:cow_horn calls set value []
scoreboard players add #cowID math 1
data modify storage yw-pillar:cow_horn new set value {waiting:[]}
execute store result storage yw-pillar:cow_horn new.id int 1 run scoreboard players get #cowID math
scoreboard players operation #cowDue math = #cowClock math
scoreboard players add #cowDue math 100
execute store result storage yw-pillar:cow_horn new.due int 1 run scoreboard players get #cowDue math
execute as @a at @s run playsound yw-pillar:meme.cow_mama player @s ~ ~ ~ 1 1 1
tag @s add cow.caller
execute as @a[tag=ingame,tag=!out,tag=!cow.caller,gamemode=!spectator] run function yw-pillar:utils/game/item/cow_horn/invite with storage yw-pillar:cow_horn new
tag @s remove cow.caller
data modify storage yw-pillar:cow_horn calls append from storage yw-pillar:cow_horn new
data remove storage yw-pillar:cow_horn new
