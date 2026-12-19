local addonName, ns = ...

ns.name = addonName

local eventFrame = CreateFrame("Frame")
local eventHandlers = {}
local messageHandlers = {}

local function RegisterGameEvent(event)
    local registered = pcall(eventFrame.RegisterEvent, eventFrame, event)
    return registered
end

function ns.On(event, handler)
    if not eventHandlers[event] then
        if not RegisterGameEvent(event) then
            return
        end
        eventHandlers[event] = {}
    end
    table.insert(eventHandlers[event], handler)
end

function ns.Listen(message, handler)
    messageHandlers[message] = messageHandlers[message] or {}
    table.insert(messageHandlers[message], handler)
end

function ns.Send(message, ...)
    for _, handler in ipairs(messageHandlers[message] or {}) do
        handler(...)
    end
end

function ns.Print(text)
    print("|cff00ff98[ProfHelper]|r " .. text)
end

eventFrame:SetScript("OnEvent", function(_, event, ...)
    for _, handler in ipairs(eventHandlers[event]) do
        handler(...)
    end
end)
