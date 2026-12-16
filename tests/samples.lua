-- Audit run: lua5.1 tests/samples.lua [show]
-- Runs 50 situations through every voice and level, checks the output for defects, and
-- prints five example lines per voice ("show" prints them; defects are always printed).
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
  "good morning everyone, ready to start the quest?",
  "sorry im late, my internet was lagging",
  "can someone invite me to the raid please",
  "nobody knows where the vendor is, ive looked everywhere",
  "congrats on the new gear, you earned it!",
  "i cant come tonight, my boss made me work overtime",
  "does anyone have a spare mount or flying carpet?",
  "lets farm some herbs before the server restarts",
  "the dps is too low, we need more crowd control",
  "omg that was so close, we almost died",
  "see you tomorrow, gn all",
  "where is the auction house? i need to sell my loot",
  "stop pulling the whole room, you noob",
  "I love this city, the food is amazing",
  "hey friend, wanna grab a drink at the tavern?",
  "the weather is cold and my feet hurt",
  "please don't stand in the fire",
  "I've been waiting for an hour, what's taking so long?",
  "we should go to Orgrimmar and talk to the warchief",
  "just ignore him, he's a troll",
  "good job team! that boss was tough",
  "nothing is better than a warm bed after a long day",
  "everybody follow me, I know a shortcut",
  "my girlfriend is texting me, one sec",
  "I need to buy a new car and pay my rent",
  "no problem, happy to help anytime!",
  "ugh, the lag is killing me, I'm about to quit",
  "ty for the heal, you're the best healer ever",
  "who wants pizza? my treat",
  "lol that's hilarious, I can't stop laughing",
  "ready check, are we all here?",
  "I'll be right back, gotta use the bathroom",
  "they said the dungeon is bugged, so don't bother",
  "wow, nice mount! where did you get it?",
  "can you please stop spamming the chat",
  "yes, I agree, let's do it",
  "no way, that's not what happened",
  "the horde will never fall, for the warchief!",
  "I think we should rest, we've been grinding all night",
  "thanks everyone, that was fun, see you in the morning",
  "hellooooo, is anybody there? helloooo",
}

local cases = {
  { "orc", "normal" }, { "orc", "thick" }, { "troll", "normal" }, { "troll", "thick" },
  { "tauren", "normal" }, { "tauren", "thick" }, { "undead", "normal" }, { "undead", "thick" },
  { "undead", "apothecary" }, { "skyborne", "normal" }, { "skyborne", "thick" },
  { "bear", "normal" }, { "cat", "normal" }, { "cat", "thick" }, { "walrus", "normal" }, { "chicken", "normal" },
}

-- modern words that must never survive translation when the source had them
local mustChange = { "gg", "glhf", "brb", "lol", "omg", "tbh", "afk", "dps", "cuz", "noob", "phone", "server",
  "internet", "gn", "dont", "im", "cant", "ive", "dunno", "pizza", "car", "rent", "game", "lag", "lagging" }
local exempt = { undead_thick = true }

local problems, total = 0, 0
local function flag(voice, level, src, out, why)
  problems = problems + 1
  print(("PROBLEM [%s/%s] %s\n    in:  %s\n    out: %s"):format(voice, level, why, src, tostring(out)))
end

local okRepeat = { ha = true, no = true, me = true, zug = true, mew = true, buk = true, that = true, had = true }

for _, c in ipairs(cases) do
  local voice, level = c[1], c[2]
  for _, src in ipairs(lines) do
    for _ = 1, 6 do
      total = total + 1
      local out = E.Speak(voice, level, src, 255, { ic = true })
      if type(out) ~= "string" or out == "" then flag(voice, level, src, out, "empty output")
      else
        if #out > 255 then flag(voice, level, src, out, "over 255 bytes") end
        if out:find("[^%.]%.%.[^%.]") or out:find("[^%.]%.%.$") then flag(voice, level, src, out, "double period") end
        if out:find(",%s*,") or out:find("%s[,%.!%?]") then flag(voice, level, src, out, "bad spacing") end
        local lower = out:lower()
        for w1, w2 in lower:gmatch("(%a+) (%a+)") do
          if w1 == w2 and #w1 > 1 and not okRepeat[w1] then flag(voice, level, src, out, "repeated word '" .. w1 .. "'") end
        end
        if not exempt[voice .. "_" .. level] then
          for _, word in ipairs(mustChange) do
            if lower:find("%f[%a]" .. word .. "%f[%A]") and src:lower():find("%f[%a]" .. word .. "%f[%A]") then
              flag(voice, level, src, out, "untranslated '" .. word .. "'")
            end
          end
        end
        if not out:find("^[%*\"%u]") then flag(voice, level, src, out, "does not start capitalised") end
      end
    end
  end
end
print(("checked %d lines, %d problems"):format(total, problems))

if arg and arg[1] == "show" then
  math.randomseed(3)
  for _, c in ipairs(cases) do
    print(("\n=== %s / %s"):format(c[1], c[2]))
    for k = 1, 5 do
      local src = lines[(k * 9 + #c[1]) % #lines + 1]
      print("  > " .. src)
      print("    " .. E.Speak(c[1], c[2], src, 255, { ic = true }))
    end
  end
end
if arg and arg[1] == "all" then
  local limit = tonumber(arg[4]) or #lines
  for i = 1, math.min(limit, #lines) do
    local src = lines[i]
    print("> " .. src)
    print("  " .. E.Speak(arg[2] or "orc", arg[3] or "normal", src, 255, { ic = true }))
  end
end
if problems > 0 then os.exit(1) end
