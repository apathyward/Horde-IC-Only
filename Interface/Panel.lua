-- Settings window: /hic or the minimap bear.
local _, ns = ...
local E = ns.Loom

local panel
local checks, raceBtn, levelBtn, previewOut

local channelList = {
  { "SAY", "Say" }, { "YELL", "Yell" }, { "PARTY", "Party" }, { "RAID", "Raid" },
  { "WHISPER", "Whisper" }, { "INSTANCE_CHAT", "Instance" },
  { "EMOTE", "Emote" },
}

local function raceChoices()
  local list = { "auto" }
  for _, k in ipairs(ns.voiceOrder) do list[#list + 1] = k end
  return list
end

local function cycle(list, cur)
  for i, v in ipairs(list) do
    if v == cur then return list[i % #list + 1] end
  end
  return list[1]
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
  checks.forms:SetChecked(d.forms)
  checks.guild:SetChecked(d.channels.GUILD)
  for key, cb in pairs(checks.channels) do cb:SetChecked(d.channels[key]) end
  local label = d.race == "auto" and ("Auto (" .. (voice and ns.voices[voice].label or "none") .. ")")
    or ns.voices[d.race].label
  raceBtn:SetText("Race: " .. label)
  local lvl = ns.ActiveLevel(voice)
  local note = voice and ns.voices[voice].levelNotes and ns.voices[voice].levelNotes[lvl]
  levelBtn:SetText("Level: " .. lvl .. (note and (" - " .. note) or ""))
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
  local f = CreateFrame("Frame", "HordeICOnlyPanel", UIParent, BackdropTemplateMixin and "BackdropTemplate" or nil)
  f:SetSize(340, 450)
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

  checks = { channels = {} }
  local d = ns.GetDB()
  checks.enabled = checkbox(f, "Speak in character", 24, -46, function(v) d.enabled = v end)
  checks.ic = checkbox(f, "Turn modern words into Azeroth terms", 24, -72, function(v)
    d.ic = v; ns.RefreshPanel()
  end)
  checks.forms = checkbox(f, "Speak as bear or cat in druid forms", 24, -98, function(v)
    d.forms = v; ns.RefreshPanel()
  end)
  checks.guild = checkbox(f, "Accent in guild and officer chat", 24, -124, function(v)
    d.channels.GUILD, d.channels.OFFICER = v, v
  end)

  raceBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
  raceBtn:SetSize(290, 24)
  raceBtn:SetPoint("TOPLEFT", 24, -158)
  raceBtn:SetScript("OnClick", function()
    d.race = cycle(raceChoices(), d.race)
    ns.RefreshPanel()
  end)

  levelBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
  levelBtn:SetSize(290, 24)
  levelBtn:SetPoint("TOPLEFT", 24, -188)
  levelBtn:SetScript("OnClick", function()
    local voice = ns.ActiveVoice()
    if not voice then return end
    d.level = cycle(ns.voices[voice].levels, ns.ActiveLevel(voice))
    ns.RefreshPanel()
  end)

  local chLabel = f:CreateFontString(nil, "ARTWORK", "GameFontNormal")
  chLabel:SetPoint("TOPLEFT", 26, -226)
  chLabel:SetText("Channels")
  for i, c in ipairs(channelList) do
    local col, row = (i - 1) % 3, math.floor((i - 1) / 3)
    checks.channels[c[1]] = checkbox(f, c[2], 24 + col * 98, -244 - row * 24, function(v)
      d.channels[c[1]] = v
    end)
  end

  local pv = f:CreateFontString(nil, "ARTWORK", "GameFontNormal")
  pv:SetPoint("TOPLEFT", 26, -322)
  pv:SetText("Preview")
  local input = CreateFrame("EditBox", nil, f, "InputBoxTemplate")
  input:SetSize(280, 22)
  input:SetPoint("TOPLEFT", 30, -340)
  input:SetAutoFocus(false)
  input:SetMaxLetters(200)
  input:SetScript("OnTextChanged", function(self) updatePreview(self:GetText()) end)
  input:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
  input:SetScript("OnEnterPressed", function(self) self:ClearFocus() end)
  f.input = input

  previewOut = f:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
  previewOut:SetPoint("TOPLEFT", 28, -370)
  previewOut:SetWidth(284)
  previewOut:SetJustifyH("LEFT")
  previewOut:SetJustifyV("TOP")
  previewOut:SetHeight(60)

  f:SetScript("OnShow", function() ns.RefreshPanel() end)
  return f
end

function ns.TogglePanel()
  if not panel then panel = build() end
  if panel:IsShown() then panel:Hide() else panel:Show() end
end
