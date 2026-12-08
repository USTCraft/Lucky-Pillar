advancement revoke @s only yw-pillar:game/item/friends_wine
execute unless score @s WineLeft matches 1.. run function yw-pillar:utils/game/item/friends_wine/start
execute if entity @s[tag=ingame,tag=!out] if score #Game GameStatus matches 1 if predicate {type:"random_chance",chance:0.6} run function yw-pillar:utils/game/item/friends_wine/gift
