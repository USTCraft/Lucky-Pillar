$give @s minecraft:$(item) 1
$tellraw @a ["",{"selector":"@s"}," 拆开了信封，获得了",{"text":"【$(name)】","color":"$(color)"},"。"]
