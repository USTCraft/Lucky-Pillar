execute unless data storage yw-pillar:cow_horn calls[0] run return 0
execute store result score #cowDue math run data get storage yw-pillar:cow_horn calls[0].due
execute if score #cowDue math <= #cowClock math run function yw-pillar:utils/game/item/cow_horn/finish
