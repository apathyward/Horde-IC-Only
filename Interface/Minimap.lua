-- Minimap button: a bear, draggable around the minimap rim. Left click opens the settings.
local _, ns = ...

local button

local function place()
  local angle = math.rad(ns.GetAccountDB().minimap.angle or 215)
  local r = (Minimap:GetWidth() / 2) + 5
  button:ClearAllPoints()
  button:SetPoint("CENTER", Minimap, "CENTER", math.cos(angle) * r, math.sin(angle) * r)
end

function ns.RefreshMinimap()
  if not button then return end
  if ns.GetAccountDB().minimap.hide then button:Hide() else button:Show(); place() end
end

function ns.BuildMinimap()
  if button or not Minimap then return end
  button = CreateFrame("Button", "HighkeyRoleplayMinimapButton", Minimap)
  button:SetSize(31, 31)
  button:SetFrameStrata("MEDIUM")
  button:SetFrameLevel(8)
  button:RegisterForClicks("LeftButtonUp", "RightButtonUp")
  button:RegisterForDrag("LeftButton")
  button:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")

  local icon = button:CreateTexture(nil, "ARTWORK")
  icon:SetTexture("Interface\\Icons\\Ability_Racial_BearForm")
  icon:SetSize(20, 20)
  icon:SetPoint("CENTER", 0, 1)
  -- WoW's icon art is always a square 64x64 texture; crop a hair off the edges and apply a
  -- circular alpha mask so it reads as round against the minimap, like other addons' buttons.
  icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
  if icon.SetMask then icon:SetMask("Interface\\CHARACTERFRAME\\TempPortraitAlphaMask") end
  local border = button:CreateTexture(nil, "OVERLAY")
  border:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
  border:SetSize(53, 53)
  border:SetPoint("TOPLEFT")

  button:SetScript("OnClick", function(_, mouse)
    if mouse == "RightButton" then
      local d = ns.GetDB()
      d.enabled = not d.enabled
      ns.Say(d.enabled and "ON" or "OFF")
      if ns.RefreshPanel then ns.RefreshPanel() end
    else
      ns.TogglePanel()
    end
  end)
  button:SetScript("OnDragStart", function(self)
    self:SetScript("OnUpdate", function()
      local mx, my = Minimap:GetCenter()
      local px, py = GetCursorPosition()
      local scale = Minimap:GetEffectiveScale()
      ns.GetAccountDB().minimap.angle = math.deg(math.atan2(py / scale - my, px / scale - mx))
      place()
    end)
  end)
  button:SetScript("OnDragStop", function(self) self:SetScript("OnUpdate", nil) end)
  button:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_LEFT")
    GameTooltip:AddLine("Highkey Roleplay - IC Only")
    GameTooltip:AddLine("Left-click: settings", 1, 1, 1)
    GameTooltip:AddLine("Right-click: on/off", 1, 1, 1)
    GameTooltip:AddLine("Drag: move", 1, 1, 1)
    GameTooltip:Show()
  end)
  button:SetScript("OnLeave", function() GameTooltip:Hide() end)
  ns.RefreshMinimap()
end
