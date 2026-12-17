_G["id"] = "haz-bounty"

_G["TimeChange_Tool"] = 0.2
_G["lowhealth"] = 1

_G["Tool"] = {
    ["Combat"] = true,
    ["Sword"] = true,
    ["Fruit Power"] = true
}

_G["skillmelee"] = {
    Z = true, X = true,
    C = true, V = true, E = true
}

_G["skillfruit"] = {
    Z = true, X = true,
    C = true, V = true, E = true
}

_G["skillsword"] = {
    Z = true, X = true
}

_G["AutoTP"] = true
_G["AutoCombat"] = true

-- HAZ BOUNTY GUI

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui")

gui.Name = "HazBounty"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(280, 190)
main.Position = UDim2.new(0.5,-140,0.5,-95)
main.BackgroundColor3 = Color3.fromRGB(12,12,12)
main.Parent = gui
main.Active = true
main.Draggable = true

Instance.new("UICorner",main).CornerRadius =
    UDim.new(0,12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,45)
title.BackgroundColor3 = Color3.fromRGB(25,25,25)
title.Text = "HAZ BOUNTY"
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.GothamBold
title.TextSize = 21
title.Parent = main

local function createToggle(name,y)
    local enabled = true

    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1,-20,0,48)
    button.Position = UDim2.fromOffset(10,y)
    button.BackgroundColor3 = Color3.fromRGB(45,75,45)
    button.TextColor3 = Color3.new(1,1,1)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 16
    button.Parent = main

    local function update()
        button.Text = name.." : "..(enabled and "ON" or "OFF")
    end

    button.MouseButton1Click:Connect(function()
        enabled = not enabled
        update()
    end)

    update()
end

createToggle("AUTO COMBAT",55)
createToggle("AUTO TP",112)

print("HAZ BOUNTY GUI LOADED")
