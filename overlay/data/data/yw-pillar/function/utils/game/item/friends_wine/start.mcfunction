scoreboard players set @s WineLeft 440
execute if score #wineBeat math matches 0..9 run return 0
scoreboard players set @s WinePhase 9
stopsound @s record yw-pillar:main
stopsound @s record yw-pillar:sea
stopsound @s record yw-pillar:soft
stopsound @s record yw-pillar:battle
playsound yw-pillar:meme.friends_wine record @s ~ ~ ~ 1 1 1
