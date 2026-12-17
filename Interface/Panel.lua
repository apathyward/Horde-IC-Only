-- Settings window: /hic or the minimap bear.
local _, ns = ...
local E = ns.Loom

local panel
local checks, raceBtn, levelBtn, previewOut, numChecks

-- Each row is one chat channel: an on/off box and the voice used there.
-- Guild also covers officer chat.
local channelList = {
  { "SAY", "Say" }, { "YELL", "Yell" }, { "PARTY", "Party" }, { "RAID", "Raid" },
  { "GUILD", "Guild" }, { "WHISPER", "Whisper" }, { "INSTANCE_CHAT", "Instance" }, { "EMOTE", "Emote" },
}
local rows = {}

local function raceChoices()
  local list = { "auto" }
  for _, k in ipairs(ns.voiceOrder) do list[#list + 1] = k end
  return list
end

local function voiceChoices()
  local list = { "auto", "race" }
  for _, k in ipairs(ns.voiceOrder) do list[#list + 1] = k end
  return list
end

local function cycle(list, cur)
  for i, v in ipairs(list) do
    if v == cur then return list[i % #list + 1] end
  end
  return list[1]
end

local function voiceText(mode)
  if mode == "auto" then return "Auto (druid form, else race)" end
  if mode == "race" then return "Always my race" end
  return "Always " .. ns.voices[mode].label
end

local function setChannel(key, on)
  local d = ns.GetDB()
  d.channels[key] = on
  if key == "GUILD" then d.channels.OFFICER = on end
end

local function setChannelVoice(key, mode)
  local d = ns.GetDB()
  local value = mode ~= "auto" and mode or nil
  d.channelVoice[key] = value
  if key == "GUILD" then d.channelVoice.OFFICER = value end
end

local function updatePreview(text)
  if not previewOut then return end
  local d = ns.GetDB()
  local voice = ns.ActiveVoice()
  if not voice or not text or text == "" then previewOut:SetText(""); return end
  previewOut:SetText(E.Speak(voice, ns.ActiveLevel(voice), text, nil, { ic = d.ic }) or "")
end

function ns.RefreshPanel()
  if not panel then return end
  local d = ns.GetDB()
  local voice = ns.ActiveVoice()
  checks.enabled:SetChecked(d.enabled)
  checks.ic:SetChecked(d.ic)
  if checks.forms then checks.forms:SetChecked(d.forms) end
  checks.feedback:SetChecked(d.feedback.enabled)
  for _, row in ipairs(rows) do
    row.check:SetChecked(d.channels[row.key])
    row.button:SetText(voiceText(d.channelVoice[row.key] or "auto"))
  end
  for n = 1, 10 do numChecks[n]:SetChecked(d.channels["CHANNEL" .. n]) end
  local label = d.race == "auto" and ("Auto (" .. (ns.RaceVoice() and ns.voices[ns.RaceVoice()].label or "none") .. ")")
    or ns.voices[d.race].label
  raceBtn:SetText("Race: " .. label)
  local lvl = ns.ActiveLevel(voice)
  local note = voice and ns.voices[voice].levelNotes and ns.voices[voice].levelNotes[lvl]
  -- A shapeshifted druid form takes priority over the race choice (see ActiveVoice), and some
  -- forms (Bear) only have one level, so clicking would otherwise look like it does nothing.
  local suffix = not voice and " (no voice detected)" or (#ns.voices[voice].levels <= 1 and " (only option)" or "")
  levelBtn:SetText("Level: " .. lvl .. (note and (" - " .. note) or "") .. suffix)
  levelBtn:SetEnabled(voice ~= nil and #ns.voices[voice].levels > 1)
  updatePreview(panel.input:GetText())
end

local function checkbox(parent, label, x, y, onClick)
  local cb = CreateFrame("CheckButton", nil, parent, "UICheckButtonTemplate")
  cb:SetPoint("TOPLEFT", x, y)
  cb:SetSize(24, 24)
  local fs = cb.text or cb.Text or cb:CreateFontString(nil, "ARTWORK", "GameFontNormal")
  if not (cb.text or cb.Text) then fs:SetPoint("LEFT", cb, "RIGHT", 2, 0) end
  fs:SetText(label)
  cb:SetScript("OnClick", function(self) onClick(self:GetChecked() and true or false) end)
  return cb
end

local function build()
  local hasForms = ns.HasFormVoices()
  local class = ns.PlayerClass()
  -- Only druids and shamans ever have a form voice; closing that checkbox's row when the
  -- current class has none keeps the window from showing a dead, unusable option.
  local offset = hasForms and 0 or 26
  local function yy(v) return v + offset end
  local formsLabelByClass = {
    DRUID = "Speak as bear, cat, walrus or chicken in druid forms",
    SHAMAN = "Speak as a spirit-touched wolf in Ghost Wolf form",
  }

  local f = CreateFrame("Frame", "HordeICOnlyPanel", UIParent, BackdropTemplateMixin and "BackdropTemplate" or nil)
  f:SetSize(380, 690 - offset)
  f:SetPoint("CENTER")
  f:SetFrameStrata("DIALOG")
  f:SetMovable(true)
  f:EnableMouse(true)
  f:RegisterForDrag("LeftButton")
  f:SetScript("OnDragStart", f.StartMoving)
  f:SetScript("OnDragStop", f.StopMovingOrSizing)
  f:SetBackdrop({
    bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background",
    edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Border",
    tile = true, tileSize = 32, edgeSize = 32, insets = { left = 11, right = 12, top = 12, bottom = 11 },
  })
  f:Hide()
  tinsert(UISpecialFrames, "HordeICOnlyPanel")

  local title = f:CreateFontString(nil, "ARTWORK", "GameFontNormalLarge")
  title:SetPoint("TOP", 0, -18)
  title:SetText("Horde IC Only")
  local close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
  close:SetPoint("TOPRIGHT", -6, -6)

  checks = {}
  local d = ns.GetDB()
  checks.enabled = checkbox(f, "Speak in character", 24, -46, function(v) d.enabled = v end)
  checks.ic = checkbox(f, "Turn modern words into Azeroth terms", 24, -72, function(v)
    d.ic = v; ns.RefreshPanel()
  end)
  if hasForms then
    checks.forms = checkbox(f, formsLabelByClass[class], 24, -98, function(v)
      d.forms = v; ns.RefreshPanel()
    end)
  end

  raceBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
  raceBtn:SetSize(330, 24)
  raceBtn:SetPoint("TOPLEFT", 24, yy(-134))
  raceBtn:SetScript("OnClick", function()
    d.race = cycle(raceChoices(), d.race)
    ns.RefreshPanel()
  end)

  levelBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
  levelBtn:SetSize(330, 24)
  levelBtn:SetPoint("TOPLEFT", 24, yy(-164))
  levelBtn:SetScript("OnClick", function()
    local voice = ns.ActiveVoice()
    if not voice then return end
    d.level = cycle(ns.voices[voice].levels, ns.ActiveLevel(voice))
    ns.RefreshPanel()
  end)

  local chLabel = f:CreateFontString(nil, "ARTWORK", "GameFontNormal")
  chLabel:SetPoint("TOPLEFT", 26, yy(-204))
  chLabel:SetText("Channels: tick to use an accent, click the voice to change it")
  for i, c in ipairs(channelList) do
    local y = yy(-222 - (i - 1) * 28)
    local key = c[1]
    local row = { key = key }
    row.check = checkbox(f, c[2], 24, y, function(v) setChannel(key, v) end)
    row.button = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    row.button:SetSize(220, 22)
    row.button:SetPoint("TOPLEFT", 134, y - 1)
    row.button:SetScript("OnClick", function()
      setChannelVoice(key, cycle(voiceChoices(), d.channelVoice[key] or "auto"))
      ns.RefreshPanel()
    end)
    rows[#rows + 1] = row
  end

  local numLabel = f:CreateFontString(nil, "ARTWORK", "GameFontNormal")
  numLabel:SetPoint("TOPLEFT", 26, yy(-450))
  numLabel:SetText("Numbered channels (/1 to /10): tick to use an accent")
  numChecks = {}
  for n = 1, 10 do
    local key = "CHANNEL" .. n
    numChecks[n] = checkbox(f, tostring(n), 24 + (n - 1) * 34, yy(-466), function(v) setChannel(key, v) end)
  end

  local pv = f:CreateFontString(nil, "ARTWORK", "GameFontNormal")
  pv:SetPoint("TOPLEFT", 26, yy(-506))
  pv:SetText("Preview")
  local input = CreateFrame("EditBox", nil, f, "InputBoxTemplate")
  input:SetSize(320, 22)
  input:SetPoint("TOPLEFT", 30, yy(-524))
  input:SetAutoFocus(false)
  input:SetMaxLetters(200)
  input:SetScript("OnTextChanged", function(self) updatePreview(self:GetText()) end)
  input:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
  input:SetScript("OnEnterPressed", function(self) self:ClearFocus() end)
  f.input = input

  previewOut = f:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
  previewOut:SetPoint("TOPLEFT", 28, yy(-554))
  previewOut:SetWidth(324)
  previewOut:SetJustifyH("LEFT")
  previewOut:SetJustifyV("TOP")
  previewOut:SetHeight(50)

  checks.feedback = checkbox(f, "Help improve the addon (saves word counts locally)", 24, yy(-612), function(v)
    d.feedback.enabled = v
  end)
  local exp = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
  exp:SetSize(110, 22)
  exp:SetPoint("TOPLEFT", 26, yy(-640))
  exp:SetText("Export")
  exp:SetScript("OnClick", function() ns.ShowExport() end)
  local clr = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
  clr:SetSize(110, 22)
  clr:SetPoint("LEFT", exp, "RIGHT", 8, 0)
  clr:SetText("Clear")
  clr:SetScript("OnClick", function() ns.ClearFeedback() end)

  f:SetScript("OnShow", function() ns.RefreshPanel() end)
  return f
end

function ns.TogglePanel()
  if not panel then panel = build() end
  if panel:IsShown() then panel:Hide() else panel:Show() end
end
