# Ancient Borders

Vanilla-only Minecraft Java Edition datapack (functions, scoreboards, storage,
advancements — no mods). Creates hidden, deadly "ancient border" zones that
players discover by dying, not by any UI, chat message, or coordinate.

## Install

1. Unzip `AncientBorders.zip`.
2. Put the resulting `ancient_borders` folder into:
   `.minecraft/saves/<world>/datapacks/`
3. In-game: `/reload` (or restart the world).
4. Make sure `/gamerule commandBlockOutput false` if you don't want load
   messages spamming ops in the log (they're chat-only to players tagged
   `ab_admin`, but the load function still runs a couple of harmless commands
   silently for everyone).
5. Give yourself the admin tag so you see load/status messages:
   `/tag @s add ab_admin`

## Creating a border (as an operator)

```
/function ancient_borders:border/add {name:"pale"}
```
This opens a new zone called `pale` and hands you a **Border Marker**
(a rigged Echo Shard). Walk to each corner/vertex of the shape you want and
right-click air to drop a point (up to 64 per zone). You'll see a private
"Point N placed" message and a faint particle — visible only to you, since
it's tied to your own editing session.

```
/function ancient_borders:border/close
```
Closes the polygon and activates it immediately. From this moment it spans
the full world height (bedrock to build limit) — no flying over, digging
under, or swimming around it.

```
/function ancient_borders:border/style {name:"pale",particle:"minecraft:sculk_soul",sound:"minecraft:ambient.cave.cave"}
```
Sets the ambient particle/sound this specific zone uses when players get
close. Any vanilla particle/sound resource id works — e.g.
`minecraft:sculk_soul`, `minecraft:mycelium`, `minecraft:ash`,
`minecraft:ambient.cave.cave`, `minecraft:ambient.basalt_deltas.additions`,
`minecraft:music_disc.pigstep` (as a one-off "ancient city"-style stinger),
etc. There is no single built-in "pale garden ambience" or "ancient city
ambience" sound event name in vanilla to date — pick whichever existing
ambience event fits best, or swap in your own resource pack's custom sound
event id here later.

```
/function ancient_borders:border/update {name:"pale"}
/function ancient_borders:border/remove {name:"pale"}
/function ancient_borders:border/info
/function ancient_borders:border/points {name:"pale"}
/function ancient_borders:admin/set_safe
/function ancient_borders:give_tool
```
- `update` — recomputes the zone's cached bounding box (run after editing
  points directly in storage, or just as maintenance). Anyone who ends up
  inside gets nudged out automatically within about a quarter second.
- `remove` — deletes a zone by name.
- `info` — lists every zone: id, name, point count, active/editing state.
- `points` — point count for one zone.
- `admin/set_safe` — stand where you want players teleported to if they ever
  end up *inside* an active border (portal, bug, `/tp`, etc — see below).
  Defaults to `0 100 0` (overworld) if never set — **set this on a real
  server**, or players could land somewhere unsafe.
- `give_tool` — reissues the Border Marker if you lose it.

You can have as many zones as you want; 10+ is fine. Each is independent,
gets its own id, points, particle, and sound.

## What players experience

- **Nothing** until they're close. No messages, no coordinates, no HUD hints.
- **10–50 blocks out**: rare (throttled, randomized — not constant),
  quiet atmosphere using that zone's own particle/sound: occasional
  Darkness, a faint sound, a few stray particles.
- **Within ~10 blocks**: Warden roar, Darkness, particles, a short pause —
  then they die. The death message is a plain "<Player> was killed" (vanilla
  `generic_kill`, the same cause `/kill` produces) rather than anything that
  names the border, mirroring "died to an unknown cause." A fully custom
  death string (e.g. "was taken by an unknown force") needs a resource pack
  lang entry — a datapack alone can't add new translated text that reaches
  clients without one, so this is the closest vanilla-only equivalent.
- **After death**: their items drop normally. A ghostly, invisible marker
  is left where they died — approach within 12 blocks and you won't be
  killed again there for as long as the marker exists (5 minutes), long
  enough to grab your things. There's a small (15%) chance of a "gift"
  (pufferfish / rotten flesh / a stick) as a bit of a taunt, which also
  consumes the marker early.
- **If a player ends up inside an active zone** without dying to the
  approach sequence (elytra clipping through mid-teleport, a portal, an
  admin `/tp`, a bug) — they are *not* killed. They get a few seconds of
  Darkness and are teleported to the configured safe point instead.

## Performance notes (built for Aternos-class servers)

- Only survival/adventure players are checked (creative & spectator are
  exempt — treated as builders/admins).
- The expensive polygon test runs at most every 5 ticks (4×/second) per
  player, and only after a cheap bounding-box distance check first — most
  players most of the time never reach the real point-in-polygon math.
- The point-in-polygon test is a standard even-odd ray-casting algorithm,
  implemented with integer scoreboard math (block-level precision, not
  sub-block) since vanilla commands have no floating point arithmetic.
  Coordinate products can in theory overflow the 32-bit scoreboard range on
  extremely large zones (very roughly, when two point coordinates differ by
  more than ~40,000 blocks) — fine for any realistically sized ancient-ruin
  or forbidden-forest style zone.
- The 50-block/10-block proximity thresholds are measured against each
  zone's cached axis-aligned bounding box, not true distance-to-polygon-edge.
  This is a deliberate simplification (exact point-to-polygon distance is
  very expensive to compute in mcfunction) — for roughly convex/compact
  shapes it's close to exact; for long, thin, or very concave shapes the
  warning zone may feel slightly uneven along the edges. The pass/fail
  inside/outside test used for the actual "you crossed it" logic is always
  the exact polygon test, not the bounding box.

## File structure

```
ancient_borders/
  pack.mcmeta
  data/
    minecraft/tags/function/   load.json, tick.json
    ancient_borders/
      advancement/              detect_tool_use.json  (fires on marker right-click)
      function/
        load.mcfunction         scoreboards + storage init
        tick.mcfunction         main loop, staggered
        give_tool.mcfunction
        border/                 admin-facing commands (add, close, update,
                                 remove, info, points, style)
        admin/                  set_safe
        internal/                the actual mechanics: geometry, proximity
                                 effects, death sequence, graves, teleport
```

Zone data lives entirely in datapack storage at `ancient_borders:data`
(persists in the world save, survives `/reload`).

## Known limitations / honest caveats

- Border-point precision is whole blocks (no sub-block coordinates).
- The safe-teleport-back-in destination is one fixed, admin-set point per
  world (not "nearest bed," which would need much more complex and less
  reliable safety checking in pure vanilla commands).
- Death message text can't be fully custom without a resource pack.
- Only one polygon shape per zone (no multi-part zones with holes).

This was built and reasoned through carefully, but a datapack this size is
genuinely easy to get one command syntax detail wrong in — test it on a
throwaway world first, and check the server log after `/reload` for any red
error text if something doesn't fire as expected.
