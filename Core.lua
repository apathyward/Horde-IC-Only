-- Settings, slash commands and the chat-box hook.
local ADDON, ns = ...
local E = ns.Engine

local defaults = {
  enabled = true, ic = true, race = "auto", level = "normal",
  channels = { SAY = true, YELL = true, PARTY = true, RAID = true, GUILD = true, OFFICER = true,
    WHISPER = true, INSTANCE_CHAT = true, EMOTE = false, CHANNEL = false },
}

local function copyDefaults(dst, src)
  for k, v in pairs(src) do
    if type(v) == "table" then
      if type(dst[k]) ~= "table" then dst[k] = {} end
      copyDefaults(dst[k], v)
    elseif dst[k] == nil then dst[k] = v end
  end
end

local function db()
  if not ns.db then
    HordeICOnlyDB = HordeICOnlyDB or {}
    copyDefaults(HordeICOnlyDB, defaults)
    ns.db = HordeICOnlyDB
  end
  return ns.db
end
ns.GetDB = db

local function print_(msg) print("|cffc41f3bHorde IC Only|r: " .. msg) end

function ns.CurrentRace()
  local d = db()
  if d.race ~= "auto" then return d.race end
  local _, token = UnitRace("player")
  for key, r in pairs(ns.races) do
    for _, t in ipairs(r.raceTokens) do if t == token then return key end end
  end
  return nil
end

function ns.CurrentLevel(race)
  local lvl = db().level
  if race and E.LevelValid(race, lvl) then return lvl end
  return "normal"
end

-- Slash command -> chat type, and whether a target name follows.
local prefixes = {
  s = "SAY", say = "SAY", y = "YELL", yell = "YELL", p = "PARTY", party = "PARTY",
  ra = "RAID", raid = "RAID", g = "GUILD", guild = "GUILD", o = "OFFICER", officer = "OFFICER",
  i = "INSTANCE_CHAT", instance = "INSTANCE_CHAT",
  w = "WHISPER", whisper = "WHISPER", t = "WHISPER", tell = "WHISPER", r = "WHISPER", reply = "WHISPER",
  e = "EMOTE", em = "EMOTE", emote = "EMOTE", me = "EMOTE",
}
local needsTarget = { w = true, whisper = true, t = true, tell = true }

-- Returns the text to actually send (unchanged when nothing applies).
function ns.ProcessInput(raw, chatType)
  local d = db()
  if not d.enabled or type(raw) ~= "string" or raw == "" then return raw end
  local race = ns.CurrentRace()
  if not race then return raw end

  local prefix, body, ctype = "", raw, chatType
  if raw:sub(1, 1) == "/" then
    local cmd, rest = raw:match("^/(%S+)%s*(.*)$")
    local key = cmd and cmd:lower()
    if not key or not prefixes[key] then return raw end
    ctype = prefixes[key]
    if needsTarget[key] then
      local target, msg = rest:match("^(%S+)%s+(.*)$")
      if not target then return raw end
      prefix, body = "/" .. cmd .. " " .. target .. " ", msg
    else
      prefix, body = "/" .. cmd .. " ", rest
    end
  end
  if not ctype or not d.channels[ctype] then return raw end
  if body == "" or body:sub(1, 1) == "(" or body:sub(1, 2) == "//" then return raw end

  local out = E.Speak(race, ns.CurrentLevel(race), body, 255 - #prefix, { ic = d.ic })
  return prefix .. (out or body)
end

---------------------------------------------------------------------------
-- Edit-box hook
---------------------------------------------------------------------------
local function translateBox(box)
  if not box or box.hoicBusy then return end
  local ok, err = pcall(function()
    local text = box:GetText()
    local out = ns.ProcessInput(text, box:GetAttribute("chatType"))
    if out and out ~= text then box:SetText(out) end
  end)
  if not ok then geterrorhandler()(err) end
end

local function hookBox(box)
  if not box or box.hoicHooked then return end
  box.hoicHooked = true
  local orig = box:GetScript("OnEnterPressed")
  box:SetScript("OnEnterPressed", function(self, ...)
    translateBox(self)
    self.hoicBusy = true
    local ok, err = pcall(function(...) if orig then orig(self, ...) end end, ...)
    self.hoicBusy = nil
    if not ok then geterrorhandler()(err) end
  end)
end

local function hookAll()
  for i = 1, (NUM_CHAT_WINDOWS or 10) do hookBox(_G["ChatFrame" .. i .. "EditBox"]) end
end

---------------------------------------------------------------------------
-- Slash commands
---------------------------------------------------------------------------
local function status()
  local d = db()
  local race = ns.CurrentRace()
  print_(("%s | race: %s (%s) | level: %s | IC terms: %s"):format(
    d.enabled and "ON" or "OFF", d.race, race or "none", ns.CurrentLevel(race), d.ic and "on" or "off"))
end

local function onoff(arg, cur)
  if arg == "on" then return true elseif arg == "off" then return false end
  return not cur
end

local function slash(msg)
  local d = db()
  local cmd, arg = (msg or ""):match("^(%S*)%s*(.-)%s*$")
  cmd = cmd:lower()
  if cmd == "" or cmd == "status" then
    status()
    print_("/hic on|off, race <auto|orc|troll|tauren|undead|skyborne>, level <normal|thick|apothecary>, channel <say|yell|party|raid|guild|officer|whisper|instance|emote> [on|off], ic [on|off], test <text>")
  elseif cmd == "on" or cmd == "off" then
    d.enabled = cmd == "on"; status()
  elseif cmd == "ic" then
    d.ic = onoff(arg:lower(), d.ic); status()
  elseif cmd == "race" then
    arg = arg:lower()
    if arg == "auto" or ns.races[arg] then d.race = arg; status()
    else print_("Races: auto, " .. table.concat(ns.raceOrder, ", ")) end
  elseif cmd == "level" then
    arg = arg:lower()
    local race = ns.CurrentRace()
    if race and E.LevelValid(race, arg) then d.level = arg; status()
    else print_("Levels for " .. tostring(race) .. ": " .. (race and table.concat(ns.races[race].levels, ", ") or "n/a")) end
  elseif cmd == "channel" then
    local name, state = arg:match("^(%S+)%s*(%S*)$")
    local map = { say = "SAY", yell = "YELL", party = "PARTY", raid = "RAID", guild = "GUILD", officer = "OFFICER",
      whisper = "WHISPER", instance = "INSTANCE_CHAT", emote = "EMOTE", channel = "CHANNEL" }
    local key = name and map[name:lower()]
    if key then d.channels[key] = onoff(state:lower(), d.channels[key]); print_(key .. ": " .. (d.channels[key] and "on" or "off"))
    else print_("Channels: say yell party raid guild officer whisper instance emote channel") end
  elseif cmd == "test" then
    local race = ns.CurrentRace()
    if not race then print_("No race selected.") return end
    print_(E.Speak(race, ns.CurrentLevel(race), arg, 255, { ic = d.ic }) or arg)
  else
    print_("Unknown command. Type /hic")
  end
end

local f = CreateFrame("Frame")
f:RegisterEvent("PLAYER_LOGIN")
f:RegisterEvent("PLAYER_ENTERING_WORLD")
f:SetScript("OnEvent", function(_, event)
  db()
  if event == "PLAYER_LOGIN" then
    SLASH_HORDEICONLY1 = "/hic"
    SLASH_HORDEICONLY2 = "/hordeic"
    SlashCmdList["HORDEICONLY"] = slash
  end
  hookAll()
end)
