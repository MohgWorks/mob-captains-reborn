# Mob Captains Reborn, a 26.4 port of MobCaptains v3.4.0 by PuckiSilver (MIT)
attribute @s max_health modifier add ps-mob:captain 2.7 add_multiplied_total
attribute @s armor modifier add ps-mob:captain 15 add_value
attribute @s movement_speed modifier add ps-mob:captain 0.8 add_multiplied_total
attribute @s attack_damage modifier add ps-mob:captain 3 add_multiplied_total
attribute @s knockback_resistance modifier add ps-mob:captain 1 add_value
tag @s add ps-mob.legendary
team join ps-mob.legendary @s
data modify entity @s DeathLootTable set value "ps-mob:captain/legendary"
execute if score .notify_on_spawn ps-mob.config matches 1.. at @s run tellraw @a[distance=..128] ["", {text: "\u2620", color: "red"}, {text: " A ", color: "white"}, {text: "l", color: "#ff5151"}, {text: "e", color: "#ffb74d"}, {text: "g", color: "#ffff87"}, {text: "e", color: "#51ff51"}, {text: "n", color: "#4d4dff"}, {text: "d", color: "#9933cc"}, {text: "a", color: "#cc66cc"}, {text: "r", color: "#cc00cc"}, {text: "y", color: "#ff87ff"}, {text: " Mob Captain", color: "red"}, {text: " has spawned nearby!", color: "white"}]
execute if score .notify_on_spawn ps-mob.config matches 1.. if score .notify_with_sound ps-mob.config matches 1 at @s run playsound entity.wither.spawn ambient @a[distance=..128] ~ ~ ~ 0.5 1.8 0.5
execute if score .beam_on_spawn ps-mob.config matches 1 at @s run particle dust{scale: 4, color: [10, 10, 10]} ~ ~ ~ 0 200 0 0 300 force
function ps-mob:convert/captain
# Mob Captains Reborn, a 26.4 port of MobCaptains v3.4.0 by PuckiSilver (MIT)
