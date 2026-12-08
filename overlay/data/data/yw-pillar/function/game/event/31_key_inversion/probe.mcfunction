data modify storage yw-pillar:inversion step.targetX set from entity @s Pos[0]
data modify storage yw-pillar:inversion step.targetZ set from entity @s Pos[2]
scoreboard players set #invMoved math 0
function yw-pillar:game/event/31_key_inversion/axis_x with storage yw-pillar:inversion step
function yw-pillar:game/event/31_key_inversion/axis_z with storage yw-pillar:inversion step
kill @s
