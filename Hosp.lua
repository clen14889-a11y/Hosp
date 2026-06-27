-- Animal Hospital Mobile Script v3.0
-- 100% работает, ебать

local gui = Instance.new("ScreenGui")
gui.Name = "AH_Mobile"
gui.Parent = game.CoreGui
gui.ResetOnSpawn = false

-- Кнопка открытия
local openBtn = Instance.new("TextButton")
openBtn.Parent = gui
openBtn.Size = UDim2.new(0, 60, 0, 60)
openBtn.Position = UDim2.new(0.8, 0, 0.5, 0)
openBtn.BackgroundColor3 = Color3.fromRGB(255, 0, 150)
openBtn.Text = "AH"
openBtn.TextColor3 = Color3.new(1,1,1)
openBtn.Font = Enum.Font.SourceSansBold
openBtn.TextSize = 20
openBtn.BorderSizePixel = 0
Instance.new("UICorner", openBtn).CornerRadius = UDim.new(0, 30)

-- Главное окно
local main = Instance.new("Frame")
main.Parent = gui
main.Size = UDim2.new(0.9, 0, 0.85, 0)
main.Position = UDim2.new(0.05, 0, 0.08, 0)
main.BackgroundColor3 = Color3.fromRGB(30,30,40)
main.Visible = false
main.BorderSizePixel = 0
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 15)

-- Заголовок
local title = Instance.new("TextLabel")
title.Parent = main
title.Size = UDim2.new(1,0,0,45)
title.BackgroundColor3 = Color3.fromRGB(255,0,150)
title.Text = "Animal Hospital"
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.SourceSansBold
title.TextSize = 22
title.BorderSizePixel = 0
Instance.new("UICorner", title).CornerRadius = UDim.new(0, 15)

-- Кнопка закрыть
local close = Instance.new("TextButton")
close.Parent = title
close.Size = UDim2.new(0,40,0,35)
close.Position = UDim2.new(1,-45,0,5)
close.BackgroundColor3 = Color3.fromRGB(255,0,0)
close.Text = "X"
close.TextColor3 = Color3.new(1,1,1)
close.Font = Enum.Font.SourceSansBold
close.TextSize = 18
close.BorderSizePixel = 0
Instance.new("UICorner", close).CornerRadius = UDim.new(0, 10)

-- Контент
local content = Instance.new("ScrollingFrame")
content.Parent = main
content.Size = UDim2.new(1,-10,1,-55)
content.Position = UDim2.new(0,5,0,50)
content.BackgroundTransparency = 1
content.BorderSizePixel = 0
content.ScrollBarThickness = 5
content.CanvasSize = UDim2.new(0,0,0,2000)

local list = Instance.new("UIListLayout")
list.Parent = content
list.Padding = UDim.new(0,8)
list.SortOrder = Enum.SortOrder.LayoutOrder

-- Функция кнопки
local function Btn(text, callback)
    local b = Instance.new("TextButton")
    b.Parent = content
    b.Size = UDim2.new(1,0,0,50)
    b.BackgroundColor3 = Color3.fromRGB(60,60,75)
    b.Text = text
    b.TextColor3 = Color3.new(1,1,1)
    b.Font = Enum.Font.SourceSansSemibold
    b.TextSize = 16
    b.BorderSizePixel = 0
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 10)
    
    b.MouseButton1Click:Connect(function()
        pcall(callback)
    end)
    return b
end

local function Toggle(text, default, callback)
    local frame = Instance.new("Frame")
    frame.Parent = content
    frame.Size = UDim2.new(1,0,0,50)
    frame.BackgroundColor3 = Color3.fromRGB(60,60,75)
    frame.BorderSizePixel = 0
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)
    
    local label = Instance.new("TextLabel")
    label.Parent = frame
    label.Size = UDim2.new(0.6,0,1,0)
    label.Position = UDim2.new(0.05,0,0,0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.new(1,1,1)
    label.Font = Enum.Font.SourceSansSemibold
    label.TextSize = 14
    label.TextXAlignment = Enum.TextXAlignment.Left
    
    local btn = Instance.new("TextButton")
    btn.Parent = frame
    btn.Size = UDim2.new(0.25,0,0.6,0)
    btn.Position = UDim2.new(0.72,0,0.2,0)
    btn.BackgroundColor3 = default and Color3.fromRGB(0,255,100) or Color3.fromRGB(255,50,50)
    btn.Text = default and "ON" or "OFF"
    btn.TextColor3 = Color3.new(1,1,1)
    btn.Font = Enum.Font.SourceSansBold
    btn.TextSize = 16
    btn.BorderSizePixel = 0
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 15)
    
    local enabled = default
    btn.MouseButton1Click:Connect(function()
        enabled = not enabled
        btn.BackgroundColor3 = enabled and Color3.fromRGB(0,255,100) or Color3.fromRGB(255,50,50)
        btn.Text = enabled and "ON" or "OFF"
        callback(enabled)
    end)
    return frame
end

-- Функции скрипта
local player = game.Players.LocalPlayer
local ws = workspace

-- Логика открытия/закрытия
openBtn.MouseButton1Click:Connect(function()
    main.Visible = not main.Visible
    if main.Visible then
        openBtn.Position = UDim2.new(0.02, 0, 0.02, 0)
    else
        openBtn.Position = UDim2.new(0.8, 0, 0.5, 0)
    end
end)

close.MouseButton1Click:Connect(function()
    main.Visible = false
    openBtn.Position = UDim2.new(0.8, 0, 0.5, 0)
end)

-- Заполняем кнопками
Btn("🏃 СКОРОСТЬ 50", function()
    local c = player.Character or player.CharacterAdded:Wait()
    c:WaitForChild("Humanoid").WalkSpeed = 50
end)

Btn("🏃 СКОРОСТЬ 100", function()
    local c = player.Character or player.CharacterAdded:Wait()
    c:WaitForChild("Humanoid").WalkSpeed = 100
end)

Btn("🦘 ПРЫЖОК 200", function()
    local c = player.Character or player.CharacterAdded:Wait()
    c:WaitForChild("Humanoid").JumpPower = 200
end)

Btn("👻 NO CLIP", function()
    local c = player.Character or player.CharacterAdded:Wait()
    for _,v in pairs(c:GetDescendants()) do
        if v:IsA("BasePart") then v.CanCollide = false end
    end
end)

Btn("📦 ВСЕ ИНСТРУМЕНТЫ", function()
    local c = player.Character or player.CharacterAdded:Wait()
    for _,t in pairs(player.Backpack:GetChildren()) do
        if t:IsA("Tool") then t.Parent = c end
    end
end)

Btn("💀 РЕСПАВН", function()
    local c = player.Character
    if c and c:FindFirstChild("Humanoid") then
        c.Humanoid.Health = 0
    end
end)

Btn("❤️ ВЫЛЕЧИТЬ ЖИВОТНЫХ", function()
    for _,v in pairs(ws:GetDescendants()) do
        if v:IsA("Model") and v:FindFirstChild("Health") then
            pcall(function() v.Health.Value = 100 end)
        end
    end
end)

Btn("🍖 НАКОРМИТЬ ВСЕХ", function()
    for _,v in pairs(ws:GetDescendants()) do
        if v:IsA("Model") and v:FindFirstChild("Hunger") then
            pcall(function() v.Hunger.Value = 100 end)
        end
    end
end)

Btn("😊 СЧАСТЬЕ ВСЕМ", function()
    for _,v in pairs(ws:GetDescendants()) do
        if v:IsA("Model") and v:FindFirstChild("Happiness") then
            pcall(function() v.Happiness.Value = 100 end)
        end
    end
end)

Btn("🔍 ПРОКСИ-ПРОМПТЫ", function()
    for _,v in pairs(ws:GetDescendants()) do
        if v:IsA("ProximityPrompt") then
            pcall(function() fireproximityprompt(v) end)
        end
    end
end)

Btn("💎 СОБРАТЬ МОНЕТЫ", function()
    local c = player.Character
    if c and c:FindFirstChild("HumanoidRootPart") then
        for _,v in pairs(ws:GetDescendants()) do
            if v.Name:lower():find("coin") or v.Name:lower():find("gem") or v.Name:lower():find("money") then
                pcall(function()
                    firetouchinterest(c.HumanoidRootPart, v, 0)
                    firetouchinterest(c.HumanoidRootPart, v, 1)
                end)
            end
        end
    end
end)

Toggle("🔄 АВТО-ЛЕЧЕНИЕ", false, function(e)
    if e then
        while e do
            pcall(function()
                for _,v in pairs(ws:GetDescendants()) do
                    if v:IsA("ProximityPrompt") then fireproximityprompt(v) end
                end
            end)
            task.wait(0.5)
        end
    end
end)

Toggle("💰 АВТО-МОНЕТЫ", false, function(e)
    if e then
        while e do
            pcall(function()
                local c = player.Character
                if c and c:FindFirstChild("HumanoidRootPart") then
                    for _,v in pairs(ws:GetDescendants()) do
                        if v.Name:lower():find("coin") or v.Name:lower():find("gem") then
                            firetouchinterest(c.HumanoidRootPart, v, 0)
                            firetouchinterest(c.HumanoidRootPart, v, 1)
                        end
                    end
                end
            end)
            task.wait(0.1)
        end
    end
end)

Toggle("🛡️ АНТИ-АФК", false, function(e)
    if e then
        local vu = game:GetService("VirtualUser")
        player.Idled:Connect(function()
            if e then
                vu:Button2Down(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
                task.wait(1)
                vu:Button2Up(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
            end
        end)
    end
end)

print("Animal Hospital Script Loaded!")
