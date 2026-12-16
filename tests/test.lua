-- Run from the addon folder: lua5.1 tests/test.lua
local ns = {}
local function load(f) assert(loadfile(f))("HordeICOnly", ns) end

local frame = { RegisterEvent = function() end, SetScript = function() end }
CreateFrame = function() return frame end
UnitRace = function() return "Undead", "Scourge" end
geterrorhandler = function() return error end
HordeICOnlyDB = nil
SlashCmdList = {}

for _, f in ipairs({ "Engine", "IC", "Races/Orc", "Races/Troll", "Races/Tauren", "Races/Undead", "Races/Skyborne", "Core" }) do
  load(f .. ".lua")
end

local fails = 0
local function check(name, cond, info)
  if not cond then fails = fails + 1; print("FAIL: " .. name .. (info and (" -> " .. tostring(info)) or "")) end
end

local E = ns.Engine
local samples = {
  "Hello there, I think that this is a good idea.",
  "Thank you so much! I'm going to the game tonight.",
  "Check [Thunderfury] |cff1eff00|Hitem:19019|h[Thunderfury]|h|r and {star} %t please",
  "",
  "ok",
}

for _, key in ipairs(ns.raceOrder) do
  for _, lvl in ipairs(ns.races[key].levels) do
    for _, s in ipairs(samples) do
      for _ = 1, 30 do
        local out = E.Speak(key, lvl, s, 255, { ic = true })
        check(key .. "/" .. lvl .. " returns string", type(out) == "string", s)
        check(key .. "/" .. lvl .. " length", out and #out <= 255)
        if s:find("|Hitem") then
          check(key .. "/" .. lvl .. " keeps link", out:find("|Hitem:19019|h[Thunderfury]|h", 1, true), out)
          check(key .. "/" .. lvl .. " keeps marks", out:find("{star}", 1, true) and out:find("%t", 1, true), out)
        end
      end
    end
  end
end

-- fallback to the shortest valid output at the byte limit
local long = string.rep("thank you my friend ", 20)
for _, key in ipairs(ns.raceOrder) do
  for _, lvl in ipairs(ns.races[key].levels) do
    local out = E.Speak(key, lvl, long:sub(1, 240), 255, { ic = true })
    check(key .. "/" .. lvl .. " long input fits", #out <= 255)
  end
end

-- IC terms
local ic = ns.TranslateIC("irl the server is down lol")
check("IC irl", ic:find("irl") == nil, ic)
check("IC server", ic:lower():find("realm"), ic)
check("IC lol", ic:find("lol") == nil, ic)

-- Race-specific spot checks
local function many(key, lvl, s, pat)
  for _ = 1, 50 do
    local out = E.Speak(key, lvl, s, 255, { ic = false })
    if out:find(pat) then return true end
  end
  return false, E.Speak(key, lvl, s, 255, { ic = false })
end
check("troll da", many("troll", "normal", "the thing", "[Dd]a"))
check("troll dropped g", many("troll", "normal", "walking", "[Ww]alkin'"))
check("tauren winters", many("tauren", "normal", "ten years", "winters"))
check("skyborne no contractions", many("skyborne", "normal", "I can't go", "cannot"))
check("undead jaw", many("undead", "normal", "that is right", "[Tt]het"))
check("undead gutter clicks", many("undead", "thick", "the dead rise", "[tk]k"))
check("undead apothecary", many("undead", "apothecary", "yes, I'm sick", "[Yy]esss"))

-- ProcessInput
HordeICOnlyDB = nil
ns.db = nil
local p = ns.ProcessInput
check("plain say", p("hello", "SAY") ~= nil)
check("ooc paren", p("(hello there)", "SAY") == "(hello there)")
check("ooc slashes", p("// hello", "SAY") == "// hello")
check("unknown command", p("/dance now", "SAY") == "/dance now")
check("slash keeps prefix", p("/s the dead walk", "SAY"):find("^/s "))
local w = p("/w Bob the dead walk", "SAY")
check("whisper keeps target", w:find("^/w Bob "), w)
check("emote channel off", p("hello friend", "EMOTE") == "hello friend")
check("channel not toggled", p("hello friend", "CHANNEL") == "hello friend")
ns.GetDB().enabled = false
check("disabled", p("hello friend", "SAY") == "hello friend")

if fails == 0 then print("All tests passed") else os.exit(1) end
