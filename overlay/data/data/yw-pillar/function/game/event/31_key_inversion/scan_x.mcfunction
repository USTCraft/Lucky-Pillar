scoreboard players operation #invY math = #invMinY math
execute if function yw-pillar:game/event/31_key_inversion/scan_y run return 1
execute if score #invX math >= #invMaxX math run return 0
scoreboard players add #invX math 1
execute positioned ~1 ~ ~ run return run function yw-pillar:game/event/31_key_inversion/scan_x
