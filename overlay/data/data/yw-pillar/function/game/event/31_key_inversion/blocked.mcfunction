# Each axis moves at most half a block. Visit every touched cell in its destination
# envelope, including tall fences in the layer below. Positions are in world space.
function yw-pillar:game/event/31_key_inversion/bounds with storage yw-pillar:inversion step
execute at @s align xyz run return run function yw-pillar:game/event/31_key_inversion/scan_x
