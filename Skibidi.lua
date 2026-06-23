-- ==========================================================
-- 💎 NAGI-HUB SUPREME V12: PREMIUM UI EDITION 💎
-- ==========================================================
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local VIM = game:GetService("VirtualInputManager")
local CoreGui = game:GetService("CoreGui")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer

if getgenv().NagiHubExecuted then return end
getgenv().NagiHubExecuted = true

getgenv().Nagi = {
    ESP = false,
    Recording = false,
    Playing = false,
    Actions = {} 
}

-- ==========================================================
-- 🎨 PREMIUM UI ДВИЖОК (АНИМАЦИИ И ДИЗАЙН)
-- ==========================================================
local UI = Instance.new("ScreenGui")
UI.Name = "NagiHubSupreme"
UI.Parent = CoreGui
UI.ResetOnSpawn = false

-- Функция плавной анимации (Tween)
local function Tween(obj, props, time)
    local tween = TweenService:Create(obj, TweenInfo.new(time or 0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), props)
    tween:Play()
    return tween
end

-- Всплывающие уведомления (Slide-in)
local function ShowToast(text)
    local toast = Instance.new("Frame", UI)
    toast.Size = UDim2.new(0, 220, 0, 45)
    toast.Position = UDim2.new(0.5, -110, 1.2, 0) -- За экраном
    toast.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
    toast.BackgroundTransparency = 0.1
    
    Instance.new("UICorner", toast).CornerRadius = UDim.new(0, 10)
    local stroke = Instance.new("UIStroke", toast)
    stroke.Color = Color3.fromRGB(150, 50, 255)
    stroke.Thickness = 1.5

    local label = Instance.new("TextLabel", toast)
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.new(1, 1, 1)
    label.Font = Enum.Font.GothamBold
    label.TextSize = 13

    -- Анимация появления
    Tween(toast, {Position = UDim2.new(0.5, -110, 0.85, 0)}, 0.5)
    
    task.spawn(function()
        task.wait(2)
        Tween(toast, {Position = UDim2.new(0.5, -110, 1.2, 0)}, 0.5).Completed:Connect(function()
            toast:Destroy()
        end)
    end)
end

-- Основная панель
local MainFrame = Instance.new("Frame", UI)
MainFrame.Size = UDim2.new(0, 260, 0, 400)
MainFrame.Position = UDim2.new(0.6, 0, 0.2, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
MainFrame.Active = true
MainFrame.Draggable = true
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 12)

local MainStroke = Instance.new("UIStroke", MainFrame)
MainStroke.Color = Color3.fromRGB(115, 0, 230)
MainStroke.Thickness = 2
MainStroke.Transparency = 0.5

-- Заголовок
local TitleFrame = Instance.new("Frame", MainFrame)
TitleFrame.Size = UDim2.new(1, 0, 0, 50)
TitleFrame.BackgroundTransparency = 1

local Title = Instance.new("TextLabel", TitleFrame)
Title.Size = UDim2.new(1, -50, 1, 0)
Title.Position = UDim2.new(0, 15, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "NAGI SUPREME"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.Font = Enum.Font.GothamBlack
Title.TextSize = 18
Title.TextXAlignment = Enum.TextXAlignment.Left

-- Кнопка сворачивания
local MinBtn = Instance.new("TextButton", TitleFrame)
MinBtn.Size = UDim2.new(0, 30, 0, 30)
MinBtn.Position = UDim2.new(1, -40, 0, 10)
MinBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
MinBtn.Text = "—"
MinBtn.TextColor3 = Color3.new(1, 1, 1)
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0, 8)

local minimized = false
MinBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    Tween(MainFrame, {Size = minimized and UDim2.new(0, 260, 0, 50) or UDim2.new(0, 260, 0, 400)})
end)

-- Зона контента
local Scroll = Instance.new("ScrollingFrame", MainFrame)
Scroll.Size = UDim2.new(1, 0, 1, -60)
Scroll.Position = UDim2.new(0, 0, 0, 50)
Scroll.BackgroundTransparency = 1
Scroll.ScrollBarThickness = 0 -- Скрываем скроллбар для красоты
local Layout = Instance.new("UIListLayout", Scroll)
Layout.Padding = UDim.new(0, 10)
Layout.HorizontalAlignment = Enum.HorizontalAlignment.Center

-- ==========================================================
-- 🔘 КОНСТРУКТОР ЭЛЕМЕНТОВ (SWITCH & BUTTONS)
-- ==========================================================

-- Создание крутого свитчера (как на iOS)
local function CreateToggle(name, stateKey, callback)
    local ToggleBg = Instance.new("TextButton", Scroll)
    ToggleBg.Size = UDim2.new(0.9, 0, 0, 45)
    ToggleBg.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
    ToggleBg.Text = ""
    ToggleBg.AutoButtonColor = false
    Instance.new("UICorner", ToggleBg).CornerRadius = UDim.new(0, 10)

    local Label = Instance.new("TextLabel", ToggleBg)
    Label.Size = UDim2.new(0.7, 0, 1, 0)
    Label.Position = UDim2.new(0, 15, 0, 0)
    Label.BackgroundTransparency = 1
    Label.Text = name
    Label.TextColor3 = Color3.fromRGB(200, 200, 200)
    Label.Font = Enum.Font.GothamSemibold
    Label.TextSize = 14
    Label.TextXAlignment = Enum.TextXAlignment.Left

    local SwitchBg = Instance.new("Frame", ToggleBg)
    SwitchBg.Size = UDim2.new(0, 40, 0, 20)
    SwitchBg.Position = UDim2.new(1, -55, 0.5, -10)
    SwitchBg.BackgroundColor3 = getgenv().Nagi[stateKey] and Color3.fromRGB(115, 0, 230) or Color3.fromRGB(50, 50, 60)
    Instance.new("UICorner", SwitchBg).CornerRadius = UDim.new(1, 0)

    local Circle = Instance.new("Frame", SwitchBg)
    Circle.Size = UDim2.new(0, 16, 0, 16)
    Circle.Position = getgenv().Nagi[stateKey] and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)
    Circle.BackgroundColor3 = Color3.new(1, 1, 1)
    Instance.new("UICorner", Circle).CornerRadius = UDim.new(1, 0)

    ToggleBg.MouseButton1Click:Connect(function()
        getgenv().Nagi[stateKey] = not getgenv().Nagi[stateKey]
        local state = getgenv().Nagi[stateKey]
        
        -- Анимация свитчера
        Tween(SwitchBg, {BackgroundColor3 = state and Color3.fromRGB(115, 0, 230) or Color3.fromRGB(50, 50, 60)}, 0.3)
        Tween(Circle, {Position = state and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)}, 0.3)
        Tween(Label, {TextColor3 = state and Color3.new(1, 1, 1) or Color3.fromRGB(200, 200, 200)}, 0.3)
        
        -- Эффект нажатия на саму кнопку
        Tween(ToggleBg, {Size = UDim2.new(0.85, 0, 0, 42)}, 0.1).Completed:Connect(function()
            Tween(ToggleBg, {Size = UDim2.new(0.9, 0, 0, 45)}, 0.1)
        end)

        if callback then callback(state) end
    end)
end

-- Создание обычной кнопки с эффектом вдавливания
local function CreateButton(name, color, callback)
    local Btn = Instance.new("TextButton", Scroll)
    Btn.Size = UDim2.new(0.9, 0, 0, 45)
    Btn.BackgroundColor3 = color or Color3.fromRGB(40, 40, 50)
    Btn.Text = name
    Btn.TextColor3 = Color3.new(1, 1, 1)
    Btn.Font = Enum.Font.GothamBold
    Btn.TextSize = 14
    Btn.AutoButtonColor = false
    Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 10)

    Btn.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            Tween(Btn, {Size = UDim2.new(0.85, 0, 0, 42), BackgroundTransparency = 0.2}, 0.1)
        end
    end)
    
    Btn.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            Tween(Btn, {Size = UDim2.new(0.9, 0, 0, 45), BackgroundTransparency = 0}, 0.1)
            callback()
        end
    end)
end

-- ==========================================================
-- ⚙️ ЛОГИКА МАКРОСА И ИГРЫ
-- ==========================================================

-- Имитация касания
local function TouchTap(x, y)
    VIM:SendMouseButtonEvent(x, y, 0, true, game, 1)
    task.wait(0.05)
    VIM:SendMouseButtonEvent(x, y, 0, false, game, 1)
end

-- Запись
UIS.InputBegan:Connect(function(input, gpe)
    if getgenv().Nagi.Recording and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
        local pos = input.Position
        table.insert(getgenv().Nagi.Actions, {X = pos.X, Y = pos.Y})
        ShowToast("🎯 Записано: " .. math.floor(pos.X) .. "x" .. math.floor(pos.Y))
    end
end)

-- Воспроизведение
task.spawn(function()
    while true do
        task.wait(0.5)
        if getgenv().Nagi.Playing and #getgenv().Nagi.Actions > 0 then
            for _, action in ipairs(getgenv().Nagi.Actions) do
                if not getgenv().Nagi.Playing then break end
                TouchTap(action.X, action.Y)
                task.wait(0.8)
            end
        end
    end
end)

-- Оптимизированный ESP
task.spawn(function()
    while true do
        task.wait(1.5)
        if getgenv().Nagi.ESP then
            for _, v in pairs(workspace:GetDescendants()) do
                if v:IsA("Model") and (v.Name:lower():find("skibi") or v.Name:lower():find("toilet")) then
                    if not v:FindFirstChild("NagiHighlight") then
                        local h = Instance.new("Highlight", v)
                        h.Name = "NagiHighlight"; h.FillColor = Color3.fromRGB(150, 0, 255) -- Неоновый цвет
                        h.OutlineColor = Color3.fromRGB(255, 255, 255); h.AlwaysOnTop = true
                    end
                end
            end
        else
            for _, v in pairs(workspace:GetDescendants()) do
                if v.Name == "NagiHighlight" then v:Destroy() end
            end
        end
    end
end)

-- ==========================================================
-- 🎛 СБОРКА ИНТЕРФЕЙСА
-- ==========================================================

CreateToggle("Режим записи (REC)", "Recording", function(state)
    if state then
        getgenv().Nagi.Actions = {}
        getgenv().Nagi.Playing = false
        ShowToast("⏺ Ожидание ваших кликов...")
    else
        ShowToast("✅ Сохранено " .. #getgenv().Nagi.Actions .. " действий")
    end
end)

CreateToggle("Цикл макроса (PLAY)", "Playing", function(state)
    if state then 
        getgenv().Nagi.Recording = false 
        ShowToast("▶ Воспроизведение запущено!")
    else
        ShowToast("⏸ Макрос остановлен")
    end
end)

CreateToggle("ESP Подсветка (Skibi)", "ESP")

CreateButton("🚀 FPS BOOSTER", Color3.fromRGB(180, 60, 20), function()
    game.Lighting.GlobalShadows = false
    for _, v in pairs(workspace:GetDescendants()) do
        if v:IsA("BasePart") then v.Material = Enum.Material.SmoothPlastic end
        if v:IsA("Decal") or v:IsA("Texture") or v:IsA("ParticleEmitter") then v:Destroy() end
    end
    ShowToast("⚡ Графика оптимизирована!")
end)

-- Пустой отступ внизу для красоты скролла
local Spacer = Instance.new("Frame", Scroll)
Spacer.Size = UDim2.new(1, 0, 0, 10)
Spacer.BackgroundTransparency = 1
