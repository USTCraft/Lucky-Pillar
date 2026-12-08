execute store result storage yw-pillar:cow_horn reply.id int 1 run scoreboard players get @s CowReply
data modify storage yw-pillar:cow_horn reply.uuid set from entity @s UUID
scoreboard players reset @s CowReply
function yw-pillar:utils/game/item/cow_horn/reward with storage yw-pillar:cow_horn reply
