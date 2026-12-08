$execute store result score #letterGiven math run loot give @s loot yw-pillar:special/$(item)
$execute if score #letterGiven math matches 0 run loot spawn ~ ~ ~ loot yw-pillar:special/$(item)
$tellraw @a ["",{"selector":"@s"}," 拆开了信封，获得了",{"text":"【$(name)】","color":"$(color)"},"。"]
