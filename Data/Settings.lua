-- Saved settings and the currently selected voice.
local _, ns = ...
local E = ns.Loom

local defaults = {
  enabled = true, ic = true, forms = true, race = "auto", level = "normal",
  channels = { SAY = true, YELL = true, PARTY = true, RAID = true, GUILD = false, OFFICER = false,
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

-- "bear" or "cat" while a druid is shapeshifted, otherwise nil.
function ns.FormVoice()
  if GetShapeshiftFormID then
    local id = GetShapeshiftFormID()
    if id == 1 then return "cat" elseif id == 5 or id == 8 then return "bear" end
  end
  if GetShapeshiftForm and GetShapeshiftFormInfo then
    local i = GetShapeshiftForm()
    if i and i > 0 then
      local icon = tostring((GetShapeshiftFormInfo(i)) or "")
      if icon:find("BearForm", 1, true) then return "bear" end
      if icon:find("CatForm", 1, true) then return "cat" end
    end
  end
end

-- Voice key for what the player is right now: a druid form, else the selected race ("auto" follows the character).
function ns.ActiveVoice()
  local d = ns.GetDB()
  if d.forms then
    local form = ns.FormVoice()
    if form then return form end
  end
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
