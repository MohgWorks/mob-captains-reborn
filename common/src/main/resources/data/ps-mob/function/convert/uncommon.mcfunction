# Mob Captains Reborn, a 26.4 port of MobCaptains v3.4.0 by PuckiSilver (MIT)
attribute @s max_health modifier add ps-mob:captain 0.9 add_multiplied_total
attribute @s armor modifier add ps-mob:captain 4 add_value
attribute @s movement_speed modifier add ps-mob:captain 0.25 add_multiplied_total
attribute @s attack_damage modifier add ps-mob:captain 1.2 add_multiplied_total
attribute @s knockback_resistance modifier add ps-mob:captain 0.1 add_value
tag @s add ps-mob.uncommon
team join ps-mob.uncommon @s
data modify entity @s DeathLootTable set value "ps-mob:captain/uncommon"
execute if score .notify_on_spawn ps-mob.config matches 3.. at @s run tellraw @a[distance=..128] ["", {text: "\u2620", color: "#00FF00"}, {text: " An ", color: "white"}, {text: "uncommon Mob Captain", color: "#00FF00"}, {text: " has spawned nearby!", color: "white"}]
execute if score .notify_on_spawn ps-mob.config matches 3.. if score .notify_with_sound ps-mob.config matches 1 at @s run playsound entity.wither.spawn ambient @a[distance=..128] ~ ~ ~ 0.5 1.8 0.5
execute if score .beam_on_spawn ps-mob.config matches 1 at @s run particle dust{scale: 4, color: [0, 1, 0]} ~ ~ ~ 0 200 0 0 300 force
function ps-mob:convert/captain
# Mob Captains Reborn, a 26.4 port of MobCaptains v3.4.0 by PuckiSilver (MIT)
