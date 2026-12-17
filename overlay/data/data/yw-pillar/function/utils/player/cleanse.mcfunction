# Harmful effects in 26.4.1. Leave beneficial and neutral effects intact.
effect clear @s slowness
effect clear @s mining_fatigue
effect clear @s instant_damage
effect clear @s nausea
effect clear @s blindness
effect clear @s hunger
effect clear @s weakness
effect clear @s poison
effect clear @s wither
effect clear @s levitation
effect clear @s unluck
effect clear @s darkness
effect clear @s wind_charged
effect clear @s weaving
effect clear @s oozing
effect clear @s infested
effect clear @s freezing
execute if items entity @s armor.head carved_pumpkin[equippable={slot:"head",camera_overlay:"yw-pillar:item/special/blue_screen"}] run function yw-pillar:utils/game/item/blue_screen/clear
