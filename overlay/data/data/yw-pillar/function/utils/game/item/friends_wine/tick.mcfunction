scoreboard players remove @s WineLeft 1
execute if score @s WineLeft matches 0 run return run function yw-pillar:utils/game/item/friends_wine/stop
execute if score #wineBeat math matches 0..9 run return 0
scoreboard players add @s WinePhase 1
execute if score @s WinePhase matches 10 run scoreboard players set @s WinePhase 0
function yw-pillar:game/event/32_friends_wine/apply_scale
