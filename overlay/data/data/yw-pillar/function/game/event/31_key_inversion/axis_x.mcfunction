data modify storage yw-pillar:inversion step.compare set from storage yw-pillar:inversion step.x
execute store success score #invChanged math run data modify storage yw-pillar:inversion step.compare set from storage yw-pillar:inversion step.targetX
execute if score #invChanged math matches 0 run return 0
$execute positioned 0.0 ~ 0.0 positioned ~$(targetX) ~ ~$(z) if function yw-pillar:game/event/31_key_inversion/blocked run return 0
data modify storage yw-pillar:inversion step.x set from storage yw-pillar:inversion step.targetX
scoreboard players set #invMoved math 1
