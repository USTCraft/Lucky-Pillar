$execute positioned ~$(radius) ~$(height) ~$(radius) run tp @s ~-0.000001 ~-0.000001 ~-0.000001
execute store result score #invMaxX math run data get entity @s Pos[0]
execute store result score #invMaxY math run data get entity @s Pos[1]
execute store result score #invMaxZ math run data get entity @s Pos[2]
$execute positioned ~-$(radius) ~ ~-$(radius) run tp @s ~0.000001 ~0.000001 ~0.000001
execute store result score #invMinX math run data get entity @s Pos[0]
execute store result score #invMinY math run data get entity @s Pos[1]
execute store result score #invMinZ math run data get entity @s Pos[2]
execute store result score #invFeet math run data get entity @s Pos[1] 1000
scoreboard players set #invUnit math 1000
scoreboard players operation #invFeet math %= #invUnit math
scoreboard players operation #invX math = #invMinX math
