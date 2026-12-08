$execute unless data storage yw-pillar:cow_horn calls[0].waiting[{uuid:$(uuid)}] run return 0
summon minecraft:marker ~ ~ ~ {Tags:["cow.damage_source"],CustomName:{text:"小绳头"}}
damage @s 4 yw-pillar:cow_call by @n[type=minecraft:marker,tag=cow.damage_source,distance=..1]
kill @n[type=minecraft:marker,tag=cow.damage_source,distance=..1]
