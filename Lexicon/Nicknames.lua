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
