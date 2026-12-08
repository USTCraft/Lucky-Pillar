$execute unless data storage yw-pillar:cow_horn calls[{id:$(id)}].waiting[{uuid:$(uuid)}] run return 0
$data remove storage yw-pillar:cow_horn calls[{id:$(id)}].waiting[{uuid:$(uuid)}]
give @s minecraft:cow_spawn_egg 1
