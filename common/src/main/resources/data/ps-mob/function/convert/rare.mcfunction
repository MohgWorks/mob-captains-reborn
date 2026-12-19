# Mob Captains Reborn, a 26.4 port of MobCaptains v3.4.0 by PuckiSilver (MIT)
attribute @s max_health modifier add ps-mob:captain 1.8 add_multiplied_total
attribute @s armor modifier add ps-mob:captain 8 add_value
attribute @s movement_speed modifier add ps-mob:captain 0.4 add_multiplied_total
attribute @s attack_damage modifier add ps-mob:captain 2.1 add_multiplied_total
attribute @s knockback_resistance modifier add ps-mob:captain 0.5 add_value
tag @s add ps-mob.rare
team join ps-mob.rare @s
data modify entity @s DeathLootTable set value "ps-mob:captain/rare"
execute if score .notify_on_spawn ps-mob.config matches 2.. at @s run tellraw @a[distance=..128] ["", {text: "\u2620", color: "#B400FF"}, {text: " A ", color: "white"}, {text: "rare Mob Captain", color: "#B400FF"}, {text: " has spawned nearby!", color: "white"}]
execute if score .notify_on_spawn ps-mob.config matches 2.. if score .notify_with_sound ps-mob.config matches 1 at @s run playsound entity.wither.spawn ambient @a[distance=..128] ~ ~ ~ 0.5 1.8 0.5
execute if score .beam_on_spawn ps-mob.config matches 1 at @s run particle dust{scale: 4, color: [0.7d, 0.0d, 1.0d]} ~ ~ ~ 0 200 0 0 300 force
function ps-mob:convert/captain
# Mob Captains Reborn, a 26.4 port of MobCaptains v3.4.0 by PuckiSilver (MIT)
