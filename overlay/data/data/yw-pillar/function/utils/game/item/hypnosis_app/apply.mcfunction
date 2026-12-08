execute if score @s HypnoGuard matches 1.. run return run tellraw @a[tag=debuff.caster] {"text":"对方刚被催眠，本次无效。","color":"gray"}
scoreboard players set @s HypnoGuard 400
effect give @s slowness 10
effect give @s mining_fatigue 15 2
function yw-pillar:utils/game/item/hypnosis_app/summon with entity @s
tellraw @a ["", {translate: "yw-pillar.function.init.9", fallback: "[Tips]", color: "gold", bold: true}, {selector: "@s"}, {translate: "yw-pillar.function.utils.game.item.hypnosis_app.1", fallback: "被", color: "light_purple"}, {selector: "@a[tag=debuff.caster,limit=1]"}, {translate: "yw-pillar.function.utils.game.item.hypnosis_app.2", fallback: "催眠了❤~", color: "light_purple"}]
tellraw @s {"text":"催眠：缓慢 10 秒，挖掘疲劳 15 秒。喝牛奶可以提前清醒。","color":"light_purple"}
