advancement revoke @s only yw-pillar:game/item/huaqiang_melon
execute store result score #melonClip math run random value 1..6
execute if score #melonClip math matches 1 as @a at @s run playsound yw-pillar:meme.huaqiang_melon_1 player @s ~ ~ ~ 1 1 1
execute if score #melonClip math matches 2 as @a at @s run playsound yw-pillar:meme.huaqiang_melon_2 player @s ~ ~ ~ 1 1 1
execute if score #melonClip math matches 3 as @a at @s run playsound yw-pillar:meme.huaqiang_melon_3 player @s ~ ~ ~ 1 1 1
execute if score #melonClip math matches 4 as @a at @s run playsound yw-pillar:meme.huaqiang_melon_4 player @s ~ ~ ~ 1 1 1
execute if score #melonClip math matches 5 as @a at @s run playsound yw-pillar:meme.huaqiang_melon_5 player @s ~ ~ ~ 1 1 1
execute if score #melonClip math matches 6 as @a at @s run playsound yw-pillar:meme.huaqiang_melon_6 player @s ~ ~ ~ 1 1 1
