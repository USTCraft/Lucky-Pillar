# Remove the entire rig when its original player is gone, eliminated, cured, or timed out.
$execute unless entity @a[tag=ingame,tag=!out,scores={HypnoGuard=101..},nbt={UUID:$(owner)},nbt=!{Health:0.0f},limit=1] run return run function animated_java:item_hypnosis_app/remove/this
$execute unless data entity @a[tag=ingame,tag=!out,scores={HypnoGuard=101..},nbt={UUID:$(owner)},nbt=!{Health:0.0f},limit=1] active_effects[{id:"minecraft:mining_fatigue"}] unless data entity @a[tag=ingame,tag=!out,scores={HypnoGuard=101..},nbt={UUID:$(owner)},nbt=!{Health:0.0f},limit=1] active_effects[{id:"minecraft:slowness"}] run return run function animated_java:item_hypnosis_app/remove/this
$tp @s @a[tag=ingame,tag=!out,scores={HypnoGuard=101..},nbt={UUID:$(owner)},nbt=!{Health:0.0f},limit=1]
