data modify storage yw-pillar:inversion step.compare set from storage yw-pillar:inversion step.z
execute store success score #invChanged math run data modify storage yw-pillar:inversion step.compare set from storage yw-pillar:inversion step.targetZ
execute if score #invChanged math matches 0 run return 0
$execute positioned 0.0 ~ 0.0 positioned ~$(x) ~ ~$(targetZ) if function yw-pillar:game/event/31_key_inversion/blocked run return 0
data modify storage yw-pillar:inversion step.z set from storage yw-pillar:inversion step.targetZ
scoreboard players set #invMoved math 1
