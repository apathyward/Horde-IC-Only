-- Prints sample translations for a read-through: lua5.1 tests/samples.lua
local ns = {}
local frame = { RegisterEvent = function() end, SetScript = function() end }
CreateFrame = function() return frame end
UnitRace = function() return "Undead", "Scourge" end
UnitName = function() return "Barry" end
geterrorhandler = function() return error end
SlashCmdList = {}
for line in io.lines("HordeICOnly.toc") do
  if line:match("%.lua%s*$") and not line:find("Interface\\", 1, true) then
    assert(loadfile((line:gsub("\\", "/"):gsub("%s+$", ""))))("HordeICOnly", ns)
  end
end
math.randomseed(7)
local E = ns.Loom

local lines = {
  "hello, how are you today?",
  "im going to the inn, anyone want to come? i dont have much gold",
  "gg everyone, thank you for group! glhf next time",
  "brb need to log off soon, my phone is dying",
  "we wiped on the boss cuz the healer went afk, lol",
  "can you heal me? i'm low on mana",
  "wanna group up for the dungeon later? we need a tank",
  "I will crush the Alliance and bring honor to the Horde!",
  "what's the plan? tbh i dunno",
  "thanks for the help, that was a really good game",
}
local cases = {
  { "orc", "normal" }, { "orc", "thick" }, { "troll", "normal" }, { "troll", "thick" },
  { "tauren", "normal" }, { "tauren", "thick" }, { "undead", "normal" }, { "undead", "thick" },
  { "undead", "apothecary" }, { "skyborne", "normal" }, { "skyborne", "thick" },
  { "bear", "normal" }, { "cat", "normal" }, { "cat", "thick" }, { "walrus", "normal" }, { "chicken", "normal" },
}
for _, c in ipairs(cases) do
  print(("\n=== %s / %s"):format(c[1], c[2]))
  for _, s in ipairs(lines) do
    print("  > " .. s)
    print("    " .. tostring(E.Speak(c[1], c[2], s, 255, { ic = true })))
  end
end
