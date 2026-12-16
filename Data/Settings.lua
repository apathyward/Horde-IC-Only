-- Saved settings and the currently selected voice.
local _, ns = ...
local E = ns.Loom

local defaults = {
  enabled = true, ic = true, forms = true, race = "auto", level = "normal",
  channels = { SAY = true, YELL = true, PARTY = true, RAID = true, GUILD = false, OFFICER = false,
    WHISPER = true, INSTANCE_CHAT = true, EMOTE = false,
    -- numbered channels (/1 to /10): General, Trade and so on are on, the rest (such as an OOC channel) are off
    CHANNEL1 = true, CHANNEL2 = true, CHANNEL3 = true, CHANNEL4 = false, CHANNEL5 = false,
    CHANNEL6 = false, CHANNEL7 = false, CHANNEL8 = false, CHANNEL9 = false, CHANNEL10 = false },
  minimap = { hide = false, angle = 215 },
  channelVoice = {},
  feedback = { enabled = false, words = {}, flags = {}, count = 0 },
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

-- Skyborne elves turn into a chicken in travel form; everyone else becomes a cat.
local function isSkyborne()
  local _, token = UnitRace("player")
  return token == "BloodElf" or token == "Skyborne" or ns.GetDB().race == "skyborne"
end

local function travelVoice() return isSkyborne() and "chicken" or "cat" end

-- Voice for the current druid form (bear, cat, walrus or chicken), otherwise nil.
function ns.FormVoice()
  if GetShapeshiftFormID then
    local id = GetShapeshiftFormID()
    if id == 1 then return "cat" elseif id == 5 or id == 8 then return "bear"
    elseif id == 4 then return "walrus" elseif id == 3 then return travelVoice() end
  end
  if GetShapeshiftForm and GetShapeshiftFormInfo then
    local i = GetShapeshiftForm()
    if i and i > 0 then
      local icon = tostring((GetShapeshiftFormInfo(i)) or "")
      if icon:find("BearForm", 1, true) then return "bear" end
      if icon:find("CatForm", 1, true) then return "cat" end
      if icon:find("AquaticForm", 1, true) then return "walrus" end
      if icon:find("TravelForm", 1, true) then return travelVoice() end
    end
  end
end

-- Voice key for what the player is right now: a druid form, else the selected race ("auto" follows the character).
-- The voice of the selected race ("auto" follows the character), ignoring druid forms.
function ns.RaceVoice()
  local d = ns.GetDB()
  if d.race ~= "auto" then return d.race end
  local _, token = UnitRace("player")
  for key, v in pairs(ns.voices) do
    for _, t in ipairs(v.raceTokens) do if t == token then return key end end
  end
  return nil
end

-- Voice for what the player is right now. With a chat type, that channel's override applies:
-- "race" always speaks as the race, a voice key (e.g. "bear") always speaks as that voice.
function ns.ActiveVoice(chatType)
  local d = ns.GetDB()
  local pick = chatType and d.channelVoice[chatType == "OFFICER" and "GUILD" or chatType]
  if pick == "race" then return ns.RaceVoice() end
  if pick and ns.voices[pick] then return pick end
  if d.forms then
    local form = ns.FormVoice()
    if form then return form end
  end
  return ns.RaceVoice()
end

function ns.ActiveLevel(voice)
  local lvl = ns.GetDB().level
  if voice and E.LevelValid(voice, lvl) then return lvl end
  return "normal"
end
