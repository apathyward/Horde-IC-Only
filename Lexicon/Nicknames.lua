-- Cute (never cruel) nicknames each voice uses for the other playable races.
-- Read by Loom.E.Nicknames(voiceKey) and applied as a phrase swap in each Voices/*.lua file.
local _, ns = ...

ns.nicknames = {
  -- Druid forms: none of them know a race by its real name, only by the shape of it.
  bear = {
    orc = "Toofman", orcs = "Toofmen",
    troll = "Greenie", trolls = "Greenies",
    tauren = { "Cow", "Bull" },
    undead = "Boneman", forsaken = "Boneman",
    ["blood elf"] = "Lost elf", ["blood elves"] = "Lost elves",
  },
  cat = {
    orc = "Tuskbrute", orcs = "Tuskbrutes",
    troll = "Longlegs", trolls = "Longlegs",
    tauren = "Moomoo", undead = "Rattlebones", forsaken = "Rattlebones",
    ["blood elf"] = "Sparkletail", ["blood elves"] = "Sparkletails",
  },
  chicken = {
    orc = "Tuskpecker", orcs = "Tuskpeckers",
    troll = "Longshanks", trolls = "Longshanks",
    tauren = "Big Horns", undead = "Clickbones", forsaken = "Clickbones",
    ["blood elf"] = "Shinyfeather", ["blood elves"] = "Shinyfeathers",
  },
  walrus = {
    orc = "Tusker", orcs = "Tuskers",
    troll = "Stilts", trolls = "Stilts",
    tauren = "Landwhale", undead = "Driftbones", forsaken = "Driftbones",
    ["blood elf"] = "Glimmerfin", ["blood elves"] = "Glimmerfins",
  },
  ghostwolf = {
    orc = "Tusk-runner", orcs = "Tusk-runners",
    troll = "Loping juju", trolls = "Loping juju",
    tauren = "Big-hoof", undead = "Boneswift", forsaken = "Boneswift",
    ["blood elf"] = "Fleetling", ["blood elves"] = "Fleetlings",
  },
  -- Class voices: universal flavor, available to any race playing that class. They nickname
  -- races the same way forms do, since class itself is not a race.
  warrior = {
    orc = "Tusked shield", orcs = "Tusked shields",
    troll = "Lanky blade", trolls = "Lanky blades",
    tauren = "Big shield", undead = "Bone-soldier", forsaken = "Bone-soldier",
    ["blood elf"] = "Pretty blade", ["blood elves"] = "Pretty blades",
  },
  paladin = {
    orc = "Tusked zealot", orcs = "Tusked zealots",
    troll = "Jungle zealot", trolls = "Jungle zealots",
    tauren = "Sun-horn", undead = "Faithful bones", forsaken = "Faithful bones",
    ["blood elf"] = "Sun-child", ["blood elves"] = "Sun-children",
  },
  hunter = {
    orc = "Tusk-tracker", orcs = "Tusk-trackers",
    troll = "Jungle-eyes", trolls = "Jungle-eyes",
    tauren = "Plains-tracker", undead = "Bone-tracker", forsaken = "Bone-tracker",
    ["blood elf"] = "Keen-eye", ["blood elves"] = "Keen-eyes",
  },
  rogue = {
    orc = "Quiet tusk", orcs = "Quiet tusks",
    troll = "Shadow-juju", trolls = "Shadow-juju",
    tauren = "Soft-hoof", undead = "Quiet bones", forsaken = "Quiet bones",
    ["blood elf"] = "Sly ear", ["blood elves"] = "Sly ears",
  },
  priest = {
    orc = "Calm tusk", orcs = "Calm tusks",
    troll = "Juju whisperer", trolls = "Juju whisperers",
    tauren = "Sun-horn kin", undead = "Mended bones", forsaken = "Mended bones",
    ["blood elf"] = "Light-child", ["blood elves"] = "Light-children",
  },
  shaman = {
    orc = "Earth-tusk", orcs = "Earth-tusks",
    troll = "Spirit-juju", trolls = "Spirit-juju",
    tauren = "Earth-horn", undead = "Spirit-bones", forsaken = "Spirit-bones",
    ["blood elf"] = "Wind-child", ["blood elves"] = "Wind-children",
  },
  mage = {
    orc = "Spellbrute", orcs = "Spellbrutes",
    troll = "Juju-scholar", trolls = "Juju-scholars",
    tauren = "Rune-horn", undead = "Clever bones", forsaken = "Clever bones",
    ["blood elf"] = "Sparkle-scholar", ["blood elves"] = "Sparkle-scholars",
  },
  warlock = {
    orc = "Dark tusk", orcs = "Dark tusks",
    troll = "Juju-pact", trolls = "Juju-pacts",
    tauren = "Shadow-horn", undead = "Pact-bones", forsaken = "Pact-bones",
    ["blood elf"] = "Shadow-child", ["blood elves"] = "Shadow-children",
  },
  monk = {
    orc = "Still tusk", orcs = "Still tusks",
    troll = "Calm juju", trolls = "Calm juju",
    tauren = "Steady-hoof", undead = "Balanced bones", forsaken = "Balanced bones",
    ["blood elf"] = "Breath-child", ["blood elves"] = "Breath-children",
  },
  druidclass = {
    orc = "Root-tusk", orcs = "Root-tusks",
    troll = "Vine juju", trolls = "Vine juju",
    tauren = "Earthen-hoof", undead = "Mossbones", forsaken = "Mossbones",
    ["blood elf"] = "Leaf-child", ["blood elves"] = "Leaf-children",
  },
  deathknight = {
    orc = "Frost tusk", orcs = "Frost tusks",
    troll = "Cold juju", trolls = "Cold juju",
    tauren = "Rime-horn", undead = "Kindred bones", forsaken = "Kindred bones",
    ["blood elf"] = "Frost-child", ["blood elves"] = "Frost-children",
  },
  demonhunter = {
    orc = "Fel tusk", orcs = "Fel tusks",
    troll = "Fel juju", trolls = "Fel juju",
    tauren = "Fel-horn", undead = "Fel bones", forsaken = "Fel bones",
    ["blood elf"] = "Fel-sighted kin", ["blood elves"] = "Fel-sighted kin",
  },
  evoker = {
    orc = "Wing-tusk", orcs = "Wing-tusks",
    troll = "Sky juju", trolls = "Sky juju",
    tauren = "Sky-horn", undead = "Wing-bones", forsaken = "Wing-bones",
    ["blood elf"] = "Sky-child", ["blood elves"] = "Sky-children",
  },
  -- Races: a friendly jab at everyone but their own kind.
  orc = {
    troll = "Juju-boy", trolls = "Juju-boys",
    tauren = "Hornhead", undead = "Deadbone", forsaken = "Deadbone",
    ["blood elf"] = "Prettyboy", ["blood elves"] = "Prettyboys",
  },
  troll = {
    orc = "Tuskman", orcs = "Tuskmen",
    tauren = "Big-horn", undead = "Bone-mon", forsaken = "Bone-mon",
    ["blood elf"] = "Shiny-ear", ["blood elves"] = "Shiny-ears",
  },
  tauren = {
    orc = "Tusk-brother", orcs = "Tusk-brothers",
    troll = "Jungle-kin", trolls = "Jungle-kin",
    undead = "Bone-walker", forsaken = "Bone-walker",
    ["blood elf"] = "Sun-child", ["blood elves"] = "Sun-children",
  },
  undead = {
    orc = "Livingtusk", orcs = "Livingtusks",
    troll = "Fleshjuju", trolls = "Fleshjujus",
    tauren = "Freshhide",
    ["blood elf"] = "Freshblood", ["blood elves"] = "Freshbloods",
  },
  skyborne = {
    orc = "Brute", orcs = "Brutes",
    troll = "Islander", trolls = "Islanders",
    tauren = "Bovine",
    undead = "the departed", forsaken = "the departed",
  },
}
