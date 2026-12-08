execute store result score #BlueAge math run time query gametime
$scoreboard players remove #BlueAge math $(start)
execute if score #BlueAge math matches ..-1 run scoreboard players add #BlueAge math 2147483647
execute if score #BlueAge math matches 600.. run function yw-pillar:utils/game/item/blue_screen/clear
