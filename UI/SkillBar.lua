local _, ns = ...

ns.UI.SkillBar = {}

local UI = ns.UI
local L = ns.L
local WIDTH, HEIGHT = 340, 20
local BAR_TEXTURE = "Interface\\TargetingFrame\\UI-StatusBar"
local SPARK_TEXTURE = "Interface\\CastingBar\\UI-CastingBar-Spark"
local BORDER = {
    edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
    edgeSize = 12,
    insets = { left = 3, right = 3, top = 3, bottom = 3 },
}
local PROGRESS_COLORS = { CreateColor(0.05, 0.45, 0.1), CreateColor(0.2, 0.8, 0.25) }
local CAPPED_COLORS = { CreateColor(0.6, 0.35, 0.0), CreateColor(1.0, 0.7, 0.1) }

local function CreateBorder(bar)
    local border = CreateFrame("Frame", nil, bar, "BackdropTemplate")
    border:SetPoint("TOPLEFT", -4, 4)
    border:SetPoint("BOTTOMRIGHT", 4, -4)
    border:SetBackdrop(BORDER)
    border:SetBackdropBorderColor(0.8, 0.65, 0.3)
    border:SetFrameLevel(bar:GetFrameLevel() + 2)
    return border
end

local function CreateSpark(bar)
    local spark = bar:CreateTexture(nil, "OVERLAY")
    spark:SetTexture(SPARK_TEXTURE)
    spark:SetBlendMode("ADD")
    spark:SetSize(16, HEIGHT * 2)
    spark:SetPoint("CENTER", bar:GetStatusBarTexture(), "RIGHT", 0, 0)
    return spark
end

local function CreateBackground(bar)
    local background = bar:CreateTexture(nil, "BACKGROUND")
    background:SetAllPoints()
    background:SetColorTexture(0.03, 0.03, 0.03, 0.85)
    local gloss = bar:CreateTexture(nil, "ARTWORK", nil, 2)
    gloss:SetPoint("TOPLEFT")
    gloss:SetPoint("TOPRIGHT")
    gloss:SetHeight(HEIGHT / 2)
    gloss:SetColorTexture(1, 1, 1, 0.08)
end

function ns.UI.SkillBar.Create(parent)
    local bar = CreateFrame("StatusBar", nil, parent)
    bar:SetSize(WIDTH, HEIGHT)
    bar:SetStatusBarTexture(BAR_TEXTURE)
    CreateBackground(bar)
    bar.spark = CreateSpark(bar)
    bar.border = CreateBorder(bar)
    bar.value = UI.Text(bar.border, "GameFontHighlight", "CENTER")
    bar.value:SetPoint("CENTER", bar, "CENTER", 0, 0)
    bar.value:SetShadowOffset(1, -1)
    return bar
end

local function ApplyColors(bar, colors)
    local texture = bar:GetStatusBarTexture()
    if texture.SetGradient then
        texture:SetGradient("HORIZONTAL", colors[1], colors[2])
    else
        bar:SetStatusBarColor(colors[2]:GetRGB())
    end
end

function ns.UI.SkillBar.Update(bar, skill, maxSkill)
    local cap = math.max(maxSkill, 1)
    local isCapped = maxSkill > 0 and skill >= maxSkill and maxSkill < 300
    bar:SetMinMaxValues(0, cap)
    bar:SetValue(skill)
    ApplyColors(bar, isCapped and CAPPED_COLORS or PROGRESS_COLORS)
    bar.spark:SetShown(skill > 0 and skill < cap)
    bar.value:SetText(string.format(L.SKILL_FORMAT, skill, maxSkill))
end
