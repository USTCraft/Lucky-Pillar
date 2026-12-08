tag @s add wine.sender
execute as @r[tag=ingame,tag=!out,tag=!wine.sender,gamemode=!spectator] at @s run function yw-pillar:utils/game/item/friends_wine/receive
tag @s remove wine.sender
