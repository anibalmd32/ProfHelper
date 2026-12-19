local _, ns = ...

ns.RouteSelector = {}

local function Variants(skillLine)
    local route = ns.Routes[skillLine]
    return route.variants or { { key = "default", source = route.source, steps = route.steps } }
end

local function SelectedKeys()
    local ui = ns.Database.Get().ui
    ui.routeVariants = ui.routeVariants or {}
    return ui.routeVariants
end

function ns.RouteSelector.Variants(skillLine)
    return Variants(skillLine)
end

function ns.RouteSelector.Selected(skillLine)
    local variants = Variants(skillLine)
    local selectedKey = SelectedKeys()[skillLine]
    for _, variant in ipairs(variants) do
        if variant.key == selectedKey then
            return variant
        end
    end
    return variants[1]
end

function ns.RouteSelector.Select(skillLine, key)
    SelectedKeys()[skillLine] = key
end
