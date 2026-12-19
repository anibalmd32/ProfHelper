local _, ns = ...

ns.UI = ns.UI or {}

ns.UI.Colors = {
    current = CreateColor(1.0, 0.82, 0.0),
    done = CreateColor(0.5, 0.5, 0.5),
    ready = CreateColor(0.25, 1.0, 0.25),
    warning = CreateColor(1.0, 0.5, 0.25),
    muted = CreateColor(0.7, 0.7, 0.7),
}

function ns.UI.Text(parent, fontObject, justify)
    local text = parent:CreateFontString(nil, "OVERLAY", fontObject or "GameFontHighlight")
    text:SetJustifyH(justify or "LEFT")
    text:SetWordWrap(false)
    return text
end

function ns.UI.Button(parent, label, width, onClick)
    local button = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
    button:SetSize(width, 22)
    button:SetText(label)
    button:SetScript("OnClick", onClick)
    return button
end

function ns.UI.Icon(parent, size)
    local icon = parent:CreateTexture(nil, "ARTWORK")
    icon:SetSize(size, size)
    icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    return icon
end

function ns.UI.Money(copper, known)
    if known == false then
        return ns.L.PRICE_UNKNOWN
    end
    if not copper or copper <= 0 then
        return "—"
    end
    return GetMoneyString(math.floor(copper), true)
end

function ns.UI.Colorize(color, text)
    return color:WrapTextInColorCode(text)
end

function ns.UI.ItemTooltip(owner, itemID)
    GameTooltip:SetOwner(owner, "ANCHOR_RIGHT")
    GameTooltip:SetItemByID(itemID)
    GameTooltip:Show()
end

function ns.UI.HideTooltip()
    GameTooltip:Hide()
end

function ns.UI.ItemNames(itemIDs)
    local names = {}
    for _, itemID in ipairs(itemIDs or {}) do
        table.insert(names, ns.ItemInfo.Name(itemID))
    end
    return table.concat(names, ", ")
end

function ns.UI.ZoneNames(zoneKeys)
    local names = {}
    for _, zoneKey in ipairs(zoneKeys or {}) do
        table.insert(names, ns.Waypoints.ZoneName(zoneKey))
    end
    return table.concat(names, ", ")
end

function ns.UI.AttachDetailTooltip(row)
    row:EnableMouse(true)
    row:SetScript("OnEnter", function(self)
        if self.tooltipOverride then
            return self.tooltipOverride(self)
        end
        ns.UI.ItemTooltip(self, self.itemID)
        GameTooltip:AddLine(" ")
        GameTooltip:AddLine(self.detail:GetText(), 1, 1, 1, true)
        GameTooltip:Show()
    end)
    row:SetScript("OnLeave", ns.UI.HideTooltip)
end

function ns.UI.AddSelectionMarker(button)
    local marker = button:CreateTexture(nil, "OVERLAY")
    marker:SetPoint("TOPLEFT", button, "BOTTOMLEFT", 4, 1)
    marker:SetPoint("TOPRIGHT", button, "BOTTOMRIGHT", -4, 1)
    marker:SetHeight(3)
    marker:SetColorTexture(1.0, 0.82, 0.0, 1)
    marker:Hide()
    button.selectionMarker = marker
end

function ns.UI.SetSelected(button, isSelected)
    button.selectionMarker:SetShown(isSelected)
    if isSelected then
        button:LockHighlight()
        button:GetFontString():SetTextColor(1.0, 0.82, 0.0)
    else
        button:UnlockHighlight()
        button:GetFontString():SetTextColor(0.8, 0.8, 0.8)
    end
end

function ns.UI.StepTitle(step)
    if step.titleKey then
        return ns.L[step.titleKey]
    end
    if step.gathers then
        return ns.UI.ItemNames(step.gathers)
    end
    return ns.ItemInfo.Name(step.itemID)
end

function ns.UI.StepIconItem(step)
    return step.iconItemID or (step.gathers and step.gathers[1]) or step.itemID
end
