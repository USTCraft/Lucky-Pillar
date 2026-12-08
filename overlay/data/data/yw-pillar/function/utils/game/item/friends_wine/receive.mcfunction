execute store result score #wineGiven math run loot give @s loot yw-pillar:special/friends_wine
execute if score #wineGiven math matches 0 run loot spawn ~ ~ ~ loot yw-pillar:special/friends_wine
tellraw @s [{"text":"[邦友の酒] ","color":"gold"},{"selector":"@a[tag=wine.sender,limit=1]"},{"text":"送给你一瓶「邦友の酒」"}]
