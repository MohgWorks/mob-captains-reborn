# Mob Captains Reborn (26.4 port)

Rare and strong **Mob Captains** spawn in your world and drop gear with enchantments you can't get in vanilla. For Minecraft 26.4 on **Fabric** and **NeoForge**.

This is a port by **MohgWorks** of PuckiSilver's [Mob Captains](https://modrinth.com/datapack/mob-captains) data pack, which stopped at 1.21.10 and no longer loads on 26.4. The idea, balance and original data pack are PuckiSilver's, released under MIT (see `LICENSE`). This port is not affiliated with or endorsed by PuckiSilver.

## How it works

- Every second, hostile mobs that just spawned get a small chance (1% by default) to become a captain.
- Captains come in four rarities: **common** (gray), **uncommon** (green), **rare** (purple) and **legendary** (gold). Higher rarities get more health, armor, speed, damage and knockback resistance.
- Captains wear a ring of colored particles and a crown of flames. Rare and legendary ones are announced in chat with a sound.
- Kill one yourself and it drops a named, over-enchanted item, like the Ripper trident (Riptide V) or the Immortal chestplate.
- After a captain spawns, no new captain can appear within 24 blocks for 10 minutes, and captains won't despawn for their first 5 minutes.

Captains can be zombies, husks, drowned, zombie villagers, frostbites, skeletons, strays, boggeds, parched, wither skeletons, creepers, spiders, cave spiders, endermen, blazes, breezes, guardians, shulkers, silverfish, witches, evokers, vindicators, pillagers, ravagers, piglins, piglin brutes, zombified piglins, hoglins, zoglins, slimes, magma cubes and zombie nautiluses. The list is the entity type tag `ps-mob:captains`.

## Settings

Operators can run `/function ps-mob:config` for a clickable settings menu in chat, or set scores in the `ps-mob.config` objective directly and run `/reload`:

| Score | Default | What it does |
|---|---|---|
| `.spawn_chance` | 10 | Chance per new mob, 1 = 0.1%, 1000 = 100% |
| `.cool_down` | 60 | Seconds without captains after one spawns |
| `.notify_on_spawn` | 2 | 0 none, 1 legendary, 2 rare+, 3 uncommon+, 4 all |
| `.notify_with_sound` | 1 | Play a sound with the chat message |
| `.should_glow` | 0 | Captains glow through walls |
| `.beam_on_spawn` | 1 | Particle beam where a captain spawns |
| `.block_area` | 12000 | Ticks that block new captains within 24 blocks |
| `.exists_for` | 6000 | Ticks before a captain can despawn |
| `.weight_common` … `.weight_legendary` | 50 / 30 / 9 / 2 | Rarity weights |

Presets: `/function ps-mob:_/config/default`, `ps-mob:_/config/only_legendary`, `ps-mob:_/config/swift_spawn` (for testing).

Loot lives in `data/ps-mob/loot_table/captain/<rarity>.json` (which pool) and `data/ps-mob/loot_table/base/<rarity>.json` (the items). It uses the `ps-mob` namespace like the original, so worlds and edits from the old pack keep working.

## Changes from the original

- Updated every loot table and function to the 26.4 data format (the 1.21.10 pack fails to load on 26.4).
- The spawn chance check is now a plain command (26.4 removed the `value_check` predicate).
- Chat config menu uses the new click/hover text format so the buttons work again.
- New captain types: frostbite, parched, bogged (through the skeletons tag), breeze, pillager and zombie nautilus.
- Packaged as a Fabric and a NeoForge mod.

## Requirements

- Minecraft 26.4 or 26.4.1, Java 25
- Fabric Loader 0.20.1+ with Fabric API, or NeoForge 26.4.1.0-beta+
- Only the server needs it. In singleplayer, install it like any mod.

## Building

```
./gradlew build
```

## License

MIT, the same as the original data pack.
