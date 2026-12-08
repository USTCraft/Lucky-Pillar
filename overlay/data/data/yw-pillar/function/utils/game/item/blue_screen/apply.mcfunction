execute if items entity @s armor.head carved_pumpkin[equippable={slot:"head",camera_overlay:"yw-pillar:item/special/blue_screen"}] run return run tellraw @a[tag=debuff.caster] {"text":"目标已蓝屏，持续时间不会叠加。","color":"gray"}
function yw-pillar:utils/game/item/blue_screen/equip
playsound yw-pillar:fail_start master @s
tellraw @a ["", {translate: "yw-pillar.function.init.9", fallback: "[Tips]", color: "gold", bold: true}, {selector: "@a[tag=debuff.caster,limit=1]", bold: true}, {translate: "yw-pillar.function.utils.game.item.blue_screen.2", fallback: "把", color: "blue"}, {selector: "@s", bold: true}, {translate: "yw-pillar.function.utils.game.item.blue_screen.3", fallback: "变成蓝屏了！", color: "blue"}]
tellraw @s {"text":"蓝屏将在 30 秒后自动解除。","color":"aqua"}
