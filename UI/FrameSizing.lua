local _, ns = ...

ns.UI.FrameSizing = {}

local L = ns.L
local MIN_WIDTH, MIN_HEIGHT = 760, 480
local SCREEN_MARGIN = 24
local GRABBER = "Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-"

local function SaveLayout(frame, layout)
    if layout.maximized then
        return
    end
    local point, _, relativePoint, x, y = frame:GetPoint(1)
    layout.point, layout.relativePoint, layout.x, layout.y = point, relativePoint, x, y
    layout.width, layout.height = frame:GetSize()
end

local function ApplyNormal(frame, layout)
    frame:ClearAllPoints()
    frame:SetSize(layout.width or frame:GetWidth(), layout.height or frame:GetHeight())
    frame:SetPoint(layout.point or "CENTER", UIParent, layout.relativePoint or "CENTER", layout.x or 0, layout.y or 0)
end

local function ApplyMaximized(frame)
    frame:ClearAllPoints()
    frame:SetPoint("TOPLEFT", UIParent, "TOPLEFT", SCREEN_MARGIN, -SCREEN_MARGIN)
    frame:SetPoint("BOTTOMRIGHT", UIParent, "BOTTOMRIGHT", -SCREEN_MARGIN, SCREEN_MARGIN)
end

local function Apply(frame, layout)
    if layout.maximized then
        ApplyMaximized(frame)
    else
        ApplyNormal(frame, layout)
    end
    frame.grabber:SetShown(not layout.maximized)
    frame.maximize:SetNormalAtlas(layout.maximized and "RedButton-Condense" or "RedButton-Expand")
    frame.maximize:SetPushedAtlas(layout.maximized and "RedButton-Condense-Pressed" or "RedButton-Expand-Pressed")
end

local function CreateGrabber(frame, layout)
    local grabber = CreateFrame("Button", nil, frame)
    grabber:SetSize(16, 16)
    grabber:SetPoint("BOTTOMRIGHT", -2, 2)
    grabber:SetFrameLevel(frame:GetFrameLevel() + 10)
    grabber:SetNormalTexture(GRABBER .. "Up")
    grabber:SetPushedTexture(GRABBER .. "Down")
    grabber:SetHighlightTexture(GRABBER .. "Highlight")
    grabber:SetScript("OnMouseDown", function()
        frame:StartSizing("BOTTOMRIGHT")
    end)
    grabber:SetScript("OnMouseUp", function()
        frame:StopMovingOrSizing()
        SaveLayout(frame, layout)
    end)
    return grabber
end

local function CreateMaximizeButton(frame, layout)
    local button = CreateFrame("Button", nil, frame)
    button:SetSize(24, 24)
    button:SetPoint("RIGHT", frame.CloseButton, "LEFT", 2, 0)
    button:SetHighlightAtlas("RedButton-Highlight", "ADD")
    button:SetScript("OnClick", function()
        SaveLayout(frame, layout)
        layout.maximized = not layout.maximized
        Apply(frame, layout)
    end)
    button:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_TOP")
        GameTooltip:SetText(layout.maximized and L.RESTORE_SIZE or L.MAXIMIZE, 1, 1, 1)
        GameTooltip:Show()
    end)
    button:SetScript("OnLeave", GameTooltip_Hide)
    return button
end

local function AllowDragging(frame, layout)
    frame:SetMovable(true)
    frame:EnableMouse(true)
    frame:RegisterForDrag("LeftButton")
    frame:SetScript("OnDragStart", function()
        if not layout.maximized then
            frame:StartMoving()
        end
    end)
    frame:SetScript("OnDragStop", function()
        frame:StopMovingOrSizing()
        SaveLayout(frame, layout)
    end)
end

function ns.UI.FrameSizing.Attach(frame, layout)
    frame:SetResizable(true)
    frame:SetResizeBounds(MIN_WIDTH, MIN_HEIGHT, UIParent:GetWidth(), UIParent:GetHeight())
    frame:SetClampedToScreen(true)
    AllowDragging(frame, layout)
    frame.grabber = CreateGrabber(frame, layout)
    frame.maximize = CreateMaximizeButton(frame, layout)
    Apply(frame, layout)
end
