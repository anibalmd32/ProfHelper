local _, ns = ...

ns.UI.MinimapButton = {}

local L = ns.L
local BUTTON_NAME = "ProfHelperMinimapButton"
local ICON = "Interface\\AddOns\\ProfHelper\\Media\\ProfHelper"
local DEFAULT_ANGLE = 200
local EDGE_OFFSET = 10
local SHOPPING_TAB = 2

local function Settings()
    return ns.Database.Get().ui
end

local function PlaceAtAngle(button, angle)
    local radians = math.rad(angle)
    local radius = Minimap:GetWidth() / 2 + EDGE_OFFSET
    button:ClearAllPoints()
    button:SetPoint("CENTER", Minimap, "CENTER", math.cos(radians) * radius, math.sin(radians) * radius)
end

local function CursorAngle()
    local centerX, centerY = Minimap:GetCenter()
    local cursorX, cursorY = GetCursorPosition()
    local scale = Minimap:GetEffectiveScale()
    return math.deg(math.atan2(cursorY / scale - centerY, cursorX / scale - centerX))
end

local function FollowCursor(button)
    Settings().minimapAngle = CursorAngle()
    PlaceAtAngle(button, Settings().minimapAngle)
end

local function AddTextures(button)
    button:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")
    local background = button:CreateTexture(nil, "BACKGROUND")
    background:SetTexture("Interface\\Minimap\\UI-Minimap-Background")
    background:SetSize(24, 24)
    background:SetPoint("CENTER")
    local icon = button:CreateTexture(nil, "ARTWORK")
    icon:SetTexture(ICON)
    icon:SetSize(21, 21)
    icon:SetPoint("CENTER")
    local border = button:CreateTexture(nil, "OVERLAY")
    border:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
    border:SetSize(50, 50)
    border:SetPoint("TOPLEFT")
end

local function ShowTooltip(button)
    GameTooltip:SetOwner(button, "ANCHOR_LEFT")
    GameTooltip:AddLine("ProfHelper")
    for _, skillLine in ipairs(ns.ProfessionOrder) do
        local profession = ns.Player.Profession(skillLine)
        if profession then
            GameTooltip:AddDoubleLine(profession.name, string.format(L.SKILL_FORMAT, profession.rank, profession.maxRank), 1, 1, 1, 1, 1, 1)
        end
    end
    GameTooltip:AddLine(" ")
    GameTooltip:AddLine(L.MINIMAP_HINT, 0.7, 0.7, 0.7, true)
    GameTooltip:Show()
end

local function OnClick(_, mouseButton)
    if mouseButton == "RightButton" then
        ns.UI.MainFrame.Open(SHOPPING_TAB)
        return
    end
    ns.UI.MainFrame.Toggle()
end

local function AddScripts(button)
    button:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    button:RegisterForDrag("LeftButton")
    button:SetScript("OnClick", OnClick)
    button:SetScript("OnEnter", ShowTooltip)
    button:SetScript("OnLeave", GameTooltip_Hide)
    button:SetScript("OnDragStart", function(self)
        self:SetScript("OnUpdate", FollowCursor)
    end)
    button:SetScript("OnDragStop", function(self)
        self:SetScript("OnUpdate", nil)
    end)
end

function ns.UI.MinimapButton.Create()
    local button = CreateFrame("Button", BUTTON_NAME, Minimap)
    button:SetSize(31, 31)
    button:SetFrameStrata("MEDIUM")
    button:SetFrameLevel(8)
    AddTextures(button)
    AddScripts(button)
    PlaceAtAngle(button, Settings().minimapAngle or DEFAULT_ANGLE)
    return button
end

ns.Listen("DATABASE_READY", ns.UI.MinimapButton.Create)
