local _, ns = ...

ns.UI.PlaceColumns = {}

local PADDING = 16
local ACTION_SPACE = 110
local MAX_SHARE = { kind = 0.4, title = 0.35 }

local function TextWidth(measure, fontObject, text)
    measure:SetFontObject(fontObject)
    measure:SetText(text or "")
    if measure.GetUnboundedStringWidth then
        return measure:GetUnboundedStringWidth()
    end
    return measure:GetStringWidth()
end

function ns.UI.PlaceColumns.Measure(measure, items)
    local kind, title = 0, 0
    for _, item in ipairs(items) do
        kind = math.max(kind, TextWidth(measure, "GameFontNormal", item.kindText))
        title = math.max(title, TextWidth(measure, "GameFontHighlight", item.title))
    end
    return { kind = kind + PADDING, title = title + PADDING }
end

function ns.UI.PlaceColumns.Apply(row)
    local columns, width = row.columns, row:GetWidth()
    if not columns or not width or width <= 0 then
        return
    end
    local usable = width - ACTION_SPACE
    row.kindLabel:SetWidth(math.min(columns.kind, usable * MAX_SHARE.kind))
    row.title:SetWidth(math.min(columns.title, usable * MAX_SHARE.title))
end
