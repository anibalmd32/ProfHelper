local _, ns = ...

ns.UI = ns.UI or {}

local ROW_SPACING = 2
local ScrollListMixin = {}

function ScrollListMixin:SetItems(items)
    self.box:SetDataProvider(CreateDataProvider(items), ScrollBoxConstants.RetainScrollPosition)
end

function ns.UI.CreateScrollList(parent, rowHeight, buildRow, bindRow, extentFor)
    local box = CreateFrame("Frame", nil, parent, "WowScrollBoxList")
    local bar = CreateFrame("EventFrame", nil, parent, "MinimalScrollBar")
    box:SetPoint("TOPLEFT", 4, -4)
    box:SetPoint("BOTTOMRIGHT", -18, 4)
    bar:SetPoint("TOPLEFT", box, "TOPRIGHT", 4, 0)
    bar:SetPoint("BOTTOMLEFT", box, "BOTTOMRIGHT", 4, 0)

    local view = CreateScrollBoxListLinearView(0, 0, 0, 0, ROW_SPACING)
    if extentFor then
        view:SetElementExtentCalculator(function(_, data)
            return extentFor(data) or rowHeight
        end)
    else
        view:SetElementExtent(rowHeight)
    end
    view:SetElementInitializer("Frame", function(row, data)
        if not row.isBuilt then
            buildRow(row)
            row.isBuilt = true
        end
        bindRow(row, data)
    end)
    ScrollUtil.InitScrollBoxListWithScrollBar(box, bar, view)

    local list = Mixin({ box = box, bar = bar }, ScrollListMixin)
    return list
end

function ns.UI.AddRowBackground(row)
    local background = row:CreateTexture(nil, "BACKGROUND")
    background:SetAllPoints()
    background:SetColorTexture(1, 1, 1, 0.04)
    row.background = background

    local marker = row:CreateTexture(nil, "ARTWORK")
    marker:SetPoint("TOPLEFT")
    marker:SetPoint("BOTTOMLEFT")
    marker:SetWidth(3)
    row.marker = marker
end

function ns.UI.SetRowEmphasis(row, color)
    row.marker:SetShown(color ~= nil)
    if color then
        row.marker:SetColorTexture(color.r, color.g, color.b, 1)
        row.background:SetColorTexture(color.r, color.g, color.b, 0.10)
    else
        row.background:SetColorTexture(1, 1, 1, 0.04)
    end
end
