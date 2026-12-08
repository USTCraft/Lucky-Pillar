scoreboard players operation #invZ math = #invMinZ math
execute if function yw-pillar:game/event/31_key_inversion/scan_z run return 1
execute if score #invY math >= #invMaxY math run return 0
scoreboard players add #invY math 1
execute positioned ~ ~1 ~ run return run function yw-pillar:game/event/31_key_inversion/scan_y
