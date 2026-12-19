# Mob Captains Reborn, a 26.4 port of MobCaptains v3.4.0 by PuckiSilver (MIT)
data modify entity @s PersistenceRequired set value 1b
$execute store result score @s ps-mob.persistence run schedule function ps-mob:persistence/remove $(time) append
# Mob Captains Reborn, a 26.4 port of MobCaptains v3.4.0 by PuckiSilver (MIT)
