execute unless items entity @s armor.head carved_pumpkin[equippable={slot:"head",camera_overlay:"yw-pillar:item/special/blue_screen"}] run return 0
item replace entity @s armor.head with air
tellraw @s {"text":"蓝屏已解除。","color":"green"}
