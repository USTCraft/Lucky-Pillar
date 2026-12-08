execute if score #invY math = #invMinY math if score #invFeet math matches ..499 if block ~ ~-1 ~ #minecraft:fences run return 1
execute if score #invY math = #invMinY math if score #invFeet math matches ..499 if block ~ ~-1 ~ #minecraft:walls run return 1
execute if score #invY math = #invMinY math if score #invFeet math matches ..499 if block ~ ~-1 ~ #minecraft:fence_gates[open=false] run return 1
execute if block ~ ~ ~ #yw-pillar:inversion_passable run return 0
execute if block ~ ~ ~ #minecraft:fence_gates[open=true] run return 0
execute if score #invY math = #invMinY math run return run function yw-pillar:game/event/31_key_inversion/floor_cell
return 1
