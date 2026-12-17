-- Opt-in feedback. Off by default. Stores only word counts and lines you flag, all local.
-- Nothing is sent anywhere: /hkrp export shows text you can copy and paste into a GitHub issue.
local _, ns = ...

local MAX_WORDS, MAX_FLAGS = 400, 40

local function store()
  local d = ns.GetAccountDB()
  d.feedback = d.feedback or {}
  local f = d.feedback
  f.words = f.words or {}
  f.flags = f.flags or {}
  f.count = f.count or 0
  return f
end

-- Counts each distinct word once per line. No sentences, names or links are kept.
function ns.CollectWords(text)
  local f = store()
  if not f.enabled or type(text) ~= "string" then return end
  text = text:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|H.-|h(.-)|h", ""):gsub("|r", "")
  local seen = {}
  for w in text:lower():gmatch("[%a']+") do
    w = w:gsub("^'+", ""):gsub("'+$", "")
    if #w >= 3 and #w <= 16 and not seen[w] then
      seen[w] = true
      if f.words[w] then f.words[w] = f.words[w] + 1
      elseif f.count < MAX_WORDS then f.words[w] = 1; f.count = f.count + 1 end
    end
  end
end

-- Remember the last translation so /hkrp flag can report it.
function ns.RememberLine(src, out, voice)
  ns.lastLine = { src = src, out = out, voice = voice }
end

function ns.FlagLast(note)
  local last = ns.lastLine
  if not last or last.src == last.out then return false end
  local f = store()
  if #f.flags >= MAX_FLAGS then table.remove(f.flags, 1) end
  f.flags[#f.flags + 1] = { src = last.src, out = last.out, voice = last.voice, note = note ~= "" and note or nil }
  return true
end

local function clean(s) return (tostring(s):gsub("[\r\n|]", " ")) end

function ns.BuildExport()
  local f = store()
  local lines = { "HIC1" }
  local words = {}
  for w, n in pairs(f.words) do words[#words + 1] = { w, n } end
  table.sort(words, function(a, b) if a[2] ~= b[2] then return a[2] > b[2] end return a[1] < b[1] end)
  for _, p in ipairs(words) do lines[#lines + 1] = "w " .. p[1] .. " " .. p[2] end
  for _, fl in ipairs(f.flags) do
    lines[#lines + 1] = ("f %s | %s | %s | %s"):format(clean(fl.voice or "?"), clean(fl.src), clean(fl.out), clean(fl.note or ""))
  end
  if ns.ListCustomWords then
    for _, e in ipairs(ns.ListCustomWords()) do
      lines[#lines + 1] = ("c %s | %s | %s"):format(clean(e.category), clean(e.from), clean(e.to))
    end
  end
  return table.concat(lines, "\n")
end

function ns.ClearFeedback()
  local f = store()
  f.words, f.flags, f.count = {}, {}, 0
end

-- WoW can't open a browser or make a line of text clickable, so "submit it" means: copy this
-- URL (a direct link to the pre-filled issue form) into your browser's address bar yourself.
local EXPORT_URL = "https://github.com/apathyward/Highkey-Roleplay/issues/new?template=slang-submission.yml"

local box
function ns.ShowExport()
  if not box then
    box = CreateFrame("Frame", "HighkeyRoleplayExport", UIParent, BackdropTemplateMixin and "BackdropTemplate" or nil)
    box:SetSize(420, 350)
    box:SetPoint("CENTER")
    box:SetFrameStrata("DIALOG")
    box:SetBackdrop({
      bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background",
      edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Border",
      tile = true, tileSize = 32, edgeSize = 32, insets = { left = 11, right = 12, top = 12, bottom = 11 },
    })
    tinsert(UISpecialFrames, "HighkeyRoleplayExport")
    local t = box:CreateFontString(nil, "ARTWORK", "GameFontNormal")
    t:SetPoint("TOP", 0, -16)
    t:SetText("Select all (Ctrl+A), copy (Ctrl+C), paste into the box below")
    local close = CreateFrame("Button", nil, box, "UIPanelCloseButton")
    close:SetPoint("TOPRIGHT", -4, -4)

    -- Submission link: a single-line, click-to-select-all box, since WoW's chat frame is the
    -- only place a real hyperlink can be clicked, and this window isn't one.
    local linkLabel = box:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
    linkLabel:SetPoint("TOPLEFT", 20, -36)
    linkLabel:SetText("Submit here - copy this link into your browser:")
    local linkBox = CreateFrame("EditBox", nil, box, "InputBoxTemplate")
    linkBox:SetSize(380, 20)
    linkBox:SetPoint("TOPLEFT", 24, -52)
    linkBox:SetAutoFocus(false)
    linkBox:SetText(EXPORT_URL)
    linkBox:SetCursorPosition(0)
    linkBox:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
    linkBox:SetScript("OnEditFocusGained", function(self) self:HighlightText() end)
    linkBox:SetScript("OnMouseUp", function(self) self:HighlightText() end)
    linkBox:SetScript("OnTextChanged", function(self)
      -- Read-only in effect: typing in it would only break the link, so put it straight back.
      if self:GetText() ~= EXPORT_URL then self:SetText(EXPORT_URL); self:HighlightText() end
    end)

    local sf = CreateFrame("ScrollFrame", "HighkeyRoleplayExportScroll", box, "UIPanelScrollFrameTemplate")
    sf:SetPoint("TOPLEFT", 20, -84)
    sf:SetPoint("BOTTOMRIGHT", -36, 20)
    local eb = CreateFrame("EditBox", nil, sf)
    eb:SetMultiLine(true)
    eb:SetFontObject("ChatFontNormal")
    eb:SetWidth(360)
    eb:SetAutoFocus(false)
    eb:SetScript("OnEscapePressed", function(self) self:ClearFocus(); box:Hide() end)
    sf:SetScrollChild(eb)
    box.edit = eb
  end
  box.edit:SetText(ns.BuildExport())
  box:Show()
  box.edit:HighlightText()
  box.edit:SetFocus()
end

-- Public chat other players type, only while feedback is on. Whispers and party chat are never read.
local f = CreateFrame("Frame")
for _, ev in ipairs({ "CHAT_MSG_SAY", "CHAT_MSG_YELL", "CHAT_MSG_CHANNEL" }) do f:RegisterEvent(ev) end
f:SetScript("OnEvent", function(_, _, msg) ns.CollectWords(msg) end)
