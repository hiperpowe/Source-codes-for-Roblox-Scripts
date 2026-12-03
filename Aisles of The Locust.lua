local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/cooolchillX/ScriptHubSources/refs/heads/main/CrystallineApi.lua"))()
local window = library:AddWindow("Crystalline Hub [Aisles of The Locust]", ui_options)

local fb = false
local lightingconnects = {}
local NoFogConnect = nil
local LocustESP = false
local LocustESPtable = {}
local LocustESPConnect = nil
local SniperESP = false
local SniperESPtable = {}
local SniperESPConnect = nil
local SovietRiflemanESP = false
local SovietRiflemanESPtable = {}
local SovietRiflemanESPConnect = nil
local ItemESP = false
local ItemESPtable = {}
local ItemESPConnect = nil

local Main = window:AddTab("Main")
Main:AddLabel("GUI Options")

Main:AddButton("Go back to Game selection", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/hiperpowe/Roblox-Hypers-HUB/refs/heads/main/HypersHUB.lua"))()
end)

Main:AddButton("Close Script", function()
    game.CoreGui.imgui:Destroy()
end)

Main:AddKeybind("Toggle UI", function()
    game.CoreGui.imgui.Visible = not game.CoreGui.imgui.Visible
end, {standard = Enum.KeyCode.RightShift})

local Visuals = window:AddTab("Visuals")
Visuals:AddLabel("Better Visuals")

Visuals:AddSwitch("Fullbright", function(state)
    if state then
        fb = true
        local lighting = game:GetService("Lighting")
        local properties = {ClockTime = 14, GlobalShadows = false, Ambient = Color3.fromRGB(255, 255, 255), Brightness = 3.5, OutdoorAmbient = Color3.fromRGB(255, 255, 255)}
        for i, v in pairs(properties) do
            lighting[i] = v
            lightingconnects[i] = lighting:GetPropertyChangedSignal(i):Connect(function()
                if lighting[i] ~= v then
                    lighting[i] = v
                end
            end)
        end
        while task.wait(0.1) do
            if fb then
                if game.workspace:FindFirstChild("Wind") then
                    game.workspace.Wind:Destroy()
                end
            elseif fb == false then
                break
            end
        end
    else
        for _, v in pairs(lightingconnects) do
            v:Disconnect()
        end
        lightingconnects = {}
    end
end)

Visuals:AddSwitch("No Fog", function(state)
    if state then
        local v = game.Lighting["Supermarket haze"]
        NoFogConnect = game.Lighting["Supermarket haze"]:GetPropertyChangedSignal("Density"):Connect(function()
            if v.Density ~= 0 then
                v.Density = 0
            end
        end)
        v.Density = 0
    else
        NoFogConnect:Disconnect()
    end
end)

local ESP = window:AddTab("ESP")
ESP:AddLabel("toggle ESP")

ESP:AddSwitch("Locust ESP", function(state)
    if state then
        LocustESP = true
        for _, v in pairs(game.workspace.Monsters:GetChildren()) do
            table.insert(LocustESPtable, v)
        end
        LocustESPConnect = game.workspace.Monsters.ChildAdded:Connect(function(v)
            table.insert(LocustESPtable, v)
        end)
        while task.wait(0.1) do
            if LocustESP then
                xpcall(function()
                    for i = #LocustESPtable, 1, -1 do
                        local v = LocustESPtable[i]
                        if not v or not v.Parent then
                            table.remove(LocustESPtable, i)
                        else
                            if v:FindFirstChild("HumanoidRootPart") then
                                if not v.HumanoidRootPart:FindFirstChild("ESPBillboard") then
                                    local billboard = Instance.new("BillboardGui")
                                    billboard.Name = "ESPBillboard"
                                    billboard.Size = UDim2.new(0, 50, 0, 50)
                                    billboard.StudsOffset = Vector3.new(0, 1, 0)
                                    billboard.AlwaysOnTop = true
                                    billboard.Parent = v.HumanoidRootPart

                                    local textLabel = Instance.new("TextLabel")
                                    textLabel.Size = UDim2.new(1, 0, 0.5, 0)
                                    textLabel.Position = UDim2.new(0, 0, 0, 0)
                                    textLabel.BackgroundTransparency = 0
                                    textLabel.BackgroundColor3 = Color3.new(0, 0, 0)
                                    textLabel.TextColor3 = Color3.new(0, 1, 0)
                                    textLabel.Text = v.Name
                                    textLabel.Parent = billboard

                                    local highlight = Instance.new("Highlight")
                                    highlight.Name = "ESPHighlight"
                                    highlight.FillColor = Color3.new(0, 1, 0)
                                    highlight.OutlineTransparency = 0
                                    highlight.Parent = v
                                end
                            end
                        end
                    end
                end, function(err)
                    warn("Locust ESP/Highlight Error")
                    warn(debug.traceback(err))
                end)
            elseif LocustESP == false then
                break
            end
        end
    else
        LocustESP = false
        LocustESPConnect:Disconnect()
        LocustESPtable = {}
        for _, v in pairs(game.workspace.Monsters:GetChildren()) do
            if v:FindFirstChild("HumanoidRootPart") then
                if v.HumanoidRootPart:FindFirstChild("ESPBillboard") then
                    v.HumanoidRootPart.ESPBillboard:Destroy()
                    v.ESPHighlight:Destroy()
                end
            end
        end
    end
end)

ESP:AddSwitch("Sniper ESP", function(state)
    if state then
        SniperESP = true
        for _, v in pairs(game.workspace.Snipers:GetChildren()) do
            table.insert(SniperESPtable, v)
        end
        SniperESPConnect = game.workspace.Snipers.ChildAdded:Connect(function(v)
            table.insert(SniperESPtable, v)
        end)
        while task.wait(0.1) do
            if SniperESP then
                xpcall(function()
                    for i = #SniperESPtable, 1, -1 do
                        local v = SniperESPtable[i]
                        if not v or not v.Parent then
                            table.remove(SniperESPtable, i)
                        else
                            if v:FindFirstChild("HumanoidRootPart") then
                                if not v.HumanoidRootPart:FindFirstChild("ESPBillboard") then
                                    local billboard = Instance.new("BillboardGui")
                                    billboard.Name = "ESPBillboard"
                                    billboard.Size = UDim2.new(0, 50, 0, 50)
                                    billboard.StudsOffset = Vector3.new(0, 1, 0)
                                    billboard.AlwaysOnTop = true
                                    billboard.Parent = v.HumanoidRootPart

                                    local textLabel = Instance.new("TextLabel")
                                    textLabel.Size = UDim2.new(1, 0, 0.5, 0)
                                    textLabel.Position = UDim2.new(0, 0, 0, 0)
                                    textLabel.BackgroundTransparency = 0
                                    textLabel.BackgroundColor3 = Color3.new(0, 0, 0)
                                    textLabel.TextColor3 = Color3.new(0, 1, 0)
                                    textLabel.Text = v.Name
                                    textLabel.Parent = billboard

                                    local highlight = Instance.new("Highlight")
                                    highlight.Name = "ESPHighlight"
                                    highlight.FillColor = Color3.new(0, 1, 0)
                                    highlight.OutlineTransparency = 0
                                    highlight.Parent = v
                                end
                            end
                        end
                    end
                end, function(err)
                    warn("Sniper ESP/Highlight Error")
                    warn(debug.traceback(err))
                end)
            elseif SniperESP == false then
                break
            end
        end
    else
        SniperESP = false
        SniperESPConnect:Disconnect()
        SniperESPtable = {}
        for _, v in pairs(game.workspace.Snipers:GetChildren()) do
            if v:FindFirstChild("HumanoidRootPart") then
                if v.HumanoidRootPart:FindFirstChild("ESPBillboard") then
                    v.HumanoidRootPart.ESPBillboard:Destroy()
                    v.ESPHighlight:Destroy()
                end
            end
        end
    end
end)

ESP:AddSwitch("Soviet Rifleman ESP", function(state)
    if state then
        SovietRiflemanESP = true
        for _, v in pairs(game.workspace.Snipers:GetChildren()) do
            table.insert(SovietRiflemanESPtable, v)
        end
        SovietRiflemanESPConnect = game.workspace.Snipers.ChildAdded:Connect(function(v)
            table.insert(SovietRiflemanESPtable, v)
        end)
        while task.wait(0.1) do
            if SovietRiflemanESP then
                xpcall(function()
                    for i = #SovietRiflemanESPtable, 1, -1 do
                        local v = SovietRiflemanESPtable[i]
                        if not v or not v.Parent then
                            table.remove(SovietRiflemanESPtable, i)
                        else
                            if v:FindFirstChild("HumanoidRootPart") then
                                if not v.HumanoidRootPart:FindFirstChild("ESPBillboard") then
                                    local billboard = Instance.new("BillboardGui")
                                    billboard.Name = "ESPBillboard"
                                    billboard.Size = UDim2.new(0, 50, 0, 50)
                                    billboard.StudsOffset = Vector3.new(0, 1, 0)
                                    billboard.AlwaysOnTop = true
                                    billboard.Parent = v.HumanoidRootPart

                                    local textLabel = Instance.new("TextLabel")
                                    textLabel.Size = UDim2.new(1, 0, 0.5, 0)
                                    textLabel.Position = UDim2.new(0, 0, 0, 0)
                                    textLabel.BackgroundTransparency = 0
                                    textLabel.BackgroundColor3 = Color3.new(0, 0, 0)
                                    textLabel.TextColor3 = Color3.new(0, 1, 0)
                                    textLabel.Text = v.Name
                                    textLabel.Parent = billboard

                                    local highlight = Instance.new("Highlight")
                                    highlight.Name = "ESPHighlight"
                                    highlight.FillColor = Color3.new(0, 1, 0)
                                    highlight.OutlineTransparency = 0
                                    highlight.Parent = v
                                end
                            end
                        end
                    end
                end, function(err)
                    warn("Soviet Rifleman ESP/Highlight Error")
                    warn(debug.traceback(err))
                end)
            elseif SovietRiflemanESP == false then
                break
            end
        end
    else
        SovietRiflemanESP = false
        SovietRiflemanESPConnect:Disconnect()
        SovietRiflemanESPtable = {}
        for _, v in pairs(game.workspace.Snipers:GetChildren()) do
            if v:FindFirstChild("HumanoidRootPart") then
                if v.HumanoidRootPart:FindFirstChild("ESPBillboard") then
                    v.HumanoidRootPart.ESPBillboard:Destroy()
                    v.ESPHighlight:Destroy()
                end
            end
        end
    end
end)

ESP:AddSwitch("Red Pepper ESP", function(state)
    if state then
        ItemESP = true
        for _, v in pairs(game.workspace.RedPeppers:GetChildren()) do
            table.insert(ItemESPtable, v)
        end
        ItemESPConnect = game.workspace.RedPeppers.ChildAdded:Connect(function(v)
            table.insert(ItemESPtable, v)
        end)
        while task.wait(0.1) do
            if ItemESP then
                xpcall(function()
                    for i = #ItemESPtable, 1, -1 do
                        local v = ItemESPtable[i]
                        if not v or not v.Parent then
                            table.remove(ItemESPtable, i)
                        else
                            if not v:FindFirstChild("ESPHighlight") then
                                local billboard = Instance.new("BillboardGui")
                                billboard.Name = "ESPBillboard"
                                billboard.Size = UDim2.new(0, 50, 0, 50)
                                billboard.StudsOffset = Vector3.new(0, 1, 0)
                                billboard.AlwaysOnTop = true
                                billboard.Parent = v

                                local textLabel = Instance.new("TextLabel")
                                textLabel.Size = UDim2.new(1, 0, 0.5, 0)
                                textLabel.Position = UDim2.new(0, 0, 0, 0)
                                textLabel.BackgroundTransparency = 0
                                textLabel.BackgroundColor3 = Color3.new(0, 0, 0)
                                textLabel.TextColor3 = Color3.new(1, 0, 0)
                                textLabel.Text = v.Name
                                textLabel.Parent = billboard

                                local highlight = Instance.new("Highlight")
                                highlight.Name = "ESPHighlight"
                                highlight.FillColor = Color3.new(0, 1, 0)
                                highlight.OutlineTransparency = 0
                                highlight.Parent = v
                            end
                        end
                    end
                end, function(err)
                    warn("Item ESP Highlight Error")
                    warn(debug.traceback(err))
                end)
            elseif ItemESP == false then
                break
            end
        end
    else
        ItemESP = false
        ItemESPConnect:Disconnect()
        ItemESPtable = {}
        for _, v in pairs(game.workspace.RedPeppers:GetChildren()) do
            if v:FindFirstChild("ESPHighlight") then
                v.ESPHighlight:Destroy()
                v.ESPBillboard:Destroy()
            end
        end
    end
end)
