-- Saved settings and the currently selected voice.
local _, ns = ...
local E = ns.Loom

local defaults = {
  enabled = true, ic = true, race = "auto", level = "normal",
  channels = { SAY = true, YELL = true, PARTY = true, RAID = true, GUILD = true, OFFICER = true,
    WHISPER = true, INSTANCE_CHAT = true, EMOTE = false, CHANNEL = false },
  minimap = { hide = false, angle = 215 },
}

local function fill(dst, src)
  for k, v in pairs(src) do
    if type(v) == "table" then
      if type(dst[k]) ~= "table" then dst[k] = {} end
      fill(dst[k], v)
    elseif dst[k] == nil then dst[k] = v end
  end
end

function ns.GetDB()
  if not ns.db then
    HordeICOnlyDB = HordeICOnlyDB or {}
    fill(HordeICOnlyDB, defaults)
    ns.db = HordeICOnlyDB
  end
  return ns.db
end

function ns.Say(msg) print("|cffc41f3bHorde IC Only|r: " .. msg) end

-- Voice key for the selected race ("auto" follows the character).
function ns.ActiveVoice()
  local d = ns.GetDB()
  if d.race ~= "auto" then return d.race end
  local _, token = UnitRace("player")
  for key, v in pairs(ns.voices) do
    for _, t in ipairs(v.raceTokens) do if t == token then return key end end
  end
  return nil
end

function ns.ActiveLevel(voice)
  local lvl = ns.GetDB().level
  if voice and E.LevelValid(voice, lvl) then return lvl end
  return "normal"
end
