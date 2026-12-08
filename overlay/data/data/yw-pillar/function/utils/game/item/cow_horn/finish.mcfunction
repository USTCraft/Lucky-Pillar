execute as @a at @s run playsound yw-pillar:meme.cow_reply player @s ~ ~ ~ 1 1 1
execute as @a[tag=ingame,tag=!out,gamemode=!spectator] at @s run function yw-pillar:utils/game/item/cow_horn/check_miss
data remove storage yw-pillar:cow_horn calls[0]
function yw-pillar:utils/game/item/cow_horn/check_due
