execute if function yw-pillar:game/event/31_key_inversion/cell run return 1
execute if score #invZ math >= #invMaxZ math run return 0
scoreboard players add #invZ math 1
execute positioned ~ ~ ~1 run return run function yw-pillar:game/event/31_key_inversion/scan_z
