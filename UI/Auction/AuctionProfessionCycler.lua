local _, ns = ...

ns.UI.AuctionProfessionCycler = {}

local UI = ns.UI
local PREVIOUS = "Interface\\Buttons\\UI-SpellbookIcon-PrevPage-"
local NEXT = "Interface\\Buttons\\UI-SpellbookIcon-NextPage-"

local function CraftSkillLines()
    local skillLines = {}
    for _, skillLine in ipairs(ns.ProfessionOrder) do
        if ns.Professions[skillLine].kind == "craft" then
            table.insert(skillLines, skillLine)
        end
    end
    return skillLines
end

local function IndexOf(list, value)
    for index, item in ipairs(list) do
        if item == value then
            return index
        end
    end
    return 1
end

function ns.UI.AuctionProfessionCycler.Selected()
    local ui = ns.Database.Get().ui
    if ui.auctionSkillLine then
        return ui.auctionSkillLine
    end
    local isCraft = ns.Professions[ui.selectedSkillLine].kind == "craft"
    return isCraft and ui.selectedSkillLine or ns.SkillLines.BLACKSMITHING
end

local function Cycle(delta, onChange)
    local skillLines = CraftSkillLines()
    local index = IndexOf(skillLines, ns.UI.AuctionProfessionCycler.Selected())
    local nextIndex = (index - 1 + delta) % #skillLines + 1
    ns.Database.Get().ui.auctionSkillLine = skillLines[nextIndex]
    onChange()
end

local function ArrowButton(parent, texturePrefix, onClick)
    local button = CreateFrame("Button", nil, parent)
    button:SetSize(26, 26)
    button:SetNormalTexture(texturePrefix .. "Up")
    button:SetPushedTexture(texturePrefix .. "Down")
    button:SetHighlightTexture("Interface\\Buttons\\UI-Common-MouseHilight", "ADD")
    button:SetScript("OnClick", onClick)
    return button
end

function ns.UI.AuctionProfessionCycler.Create(parent, onChange)
    local cycler = CreateFrame("Frame", nil, parent)
    cycler:SetSize(290, 26)
    cycler.previous = ArrowButton(cycler, PREVIOUS, function()
        Cycle(-1, onChange)
    end)
    cycler.previous:SetPoint("LEFT")
    cycler.next = ArrowButton(cycler, NEXT, function()
        Cycle(1, onChange)
    end)
    cycler.next:SetPoint("RIGHT")
    cycler.label = UI.Text(cycler, "GameFontNormalLarge", "CENTER")
    cycler.label:SetPoint("LEFT", cycler.previous, "RIGHT", 4, 0)
    cycler.label:SetPoint("RIGHT", cycler.next, "LEFT", -4, 0)
    return cycler
end

function ns.UI.AuctionProfessionCycler.Update(cycler, model)
    cycler.label:SetText(model.name)
end
