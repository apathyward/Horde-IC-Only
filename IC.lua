-- Horde IC Only: out-of-world words become what a person in Azeroth would say.
local _, ns = ...
local E = ns.Engine

local rules = {
  -- the world itself
  { "world of warcraft", "Azeroth" }, { "wow", "by the spirits" },
  { "in game", "in Azeroth" }, { "in-game", "in Azeroth" }, { "ingame", "in Azeroth" },
  { "this game", "this world" }, { "the game", "Azeroth" }, { "game", "world" },
  { "in real life", "beyond the Veil" }, { "irl", "beyond the Veil" }, { "real life", "the world beyond" },
  { "server", "realm" }, { "servers", "realms" }, { "online", "abroad" }, { "offline", "away" },
  { "the internet", "the speaking stones" }, { "internet", "speaking stones" },
  { "discord", "the speaking stones" }, { "phone", "speaking stone" }, { "computer", "arcane device" },
  { "email", "letter" }, { "text", "message" }, { "texting", "sending word" },
  -- chat shorthand
  { "afk", "away for a moment" }, { "brb", "back shortly" }, { "bbl", "back later" }, { "gtg", "I must go" },
  { "g2g", "I must go" }, { "lol", "ha" }, { "lmao", "ha" }, { "rofl", "ha" }, { "haha", "ha" },
  { "omg", "by the ancestors" }, { "wtf", "what in the Nether" }, { "ty", "thanks" }, { "thx", "thanks" },
  { "tyvm", "thanks" }, { "pls", "please" }, { "plz", "please" }, { "np", "no trouble" }, { "yw", "you are welcome" },
  { "gg", "well fought" }, { "gl", "good fortune" }, { "hf", "enjoy yourselves" }, { "idk", "I do not know" },
  { "imo", "in my view" }, { "btw", "by the way" }, { "ik", "I know" }, { "rn", "right now" },
  { "u", "you" }, { "ur", "your" }, { "r", "are" }, { "k", "very well" }, { "kk", "very well" },
  { "yeah", "yes" }, { "yep", "yes" }, { "yup", "yes" }, { "nope", "no" }, { "nah", "no" },
  { "bye", "farewell" }, { "cya", "farewell" }, { "ooc", "outside the tale" }, { "rp", "tale" },
  { "roleplay", "tale-telling" }, { "guys", "friends" }, { "dude", "friend" }, { "bro", "friend" },
  -- players and roles
  { "players", "adventurers" }, { "player", "adventurer" }, { "toon", "hero" }, { "toons", "heroes" },
  { "alts", "other heroes" }, { "alt", "other hero" }, { "noob", "greenhorn" }, { "noobs", "greenhorns" },
  { "newbie", "greenhorn" }, { "newbies", "greenhorns" }, { "tank", "shield-bearer" }, { "tanks", "shield-bearers" },
  { "healer", "mender" }, { "healers", "menders" }, { "dps", "damage dealers" }, { "lfg", "seeking a group" },
  { "pug", "stranger band" }, { "pugs", "stranger bands" },
  -- game mechanics
  { "level up", "grow stronger" }, { "leveling", "growing stronger" }, { "leveled", "grown stronger" },
  { "lvl", "rank" }, { "xp", "experience" }, { "grinding", "toiling" }, { "grind", "toil" },
  { "mobs", "creatures" }, { "mob", "creature" }, { "respawn", "rise again" }, { "spawn", "appear" },
  { "debuff", "curse" }, { "debuffs", "curses" }, { "buff", "blessing" }, { "buffs", "blessings" },
  { "nerf", "weaken" }, { "nerfed", "weakened" }, { "patch", "change" }, { "lag", "delay" }, { "laggy", "slow" },
  { "cooldown", "recovery" }, { "cd", "recovery" }, { "hp", "health" }, { "aoe", "area" }, { "rng", "fortune" },
  { "dc", "lost" }, { "disconnected", "lost" }, { "inv", "invitation" },
  { "log in", "arrive" }, { "log out", "depart" }, { "logged in", "arrived" }, { "logged out", "departed" },
  { "login", "arrival" }, { "logout", "departure" }, { "quest log", "list of tasks" },
  -- the modern world
  { "car", "wagon" }, { "cars", "wagons" }, { "truck", "wagon" }, { "bus", "wagon" },
  { "airplane", "zeppelin" }, { "plane", "zeppelin" }, { "pizza", "roast boar" }, { "burger", "boar steak" },
  { "coffee", "strong tea" }, { "soda", "fizzy brew" }, { "beer", "ale" }, { "school", "academy" },
  { "job", "duty" }, { "weekend", "rest days" }, 
  { "okay", "very well" }, { "ok", "very well" },
}

ns.ICRules = E.Compile(rules)

function ns.TranslateIC(text)
  return E.Apply(text, ns.ICRules)
end
