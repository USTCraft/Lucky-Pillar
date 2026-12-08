scoreboard players add #wineBeat math 1
execute if score #wineBeat math matches 10 run scoreboard players set #wineBeat math 0
execute as @a[tag=ingame,tag=!out] run scoreboard players operation @s WinePhase = #wineBeat math
execute as @a[tag=ingame,tag=!out] run function yw-pillar:game/event/32_friends_wine/apply_scale
