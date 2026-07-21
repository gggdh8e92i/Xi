-- Fling by Xi
-- Скрипт для Lua Delta Roblox

local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

-- Переменные
local flingEnabled = false
local flingPower = 5000
local menuVisible = true

-- Создание GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "FlingMenu"
screenGui.Parent = player:WaitForChild("PlayerGui")

-- Фоновое окно
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 200, 0, 130)
frame.Position = UDim2.new(0.5, -100, 0.5, -65)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
frame.BackgroundTransparency = 0.1
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
frame.Parent = screenGui

-- Скругление углов
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = frame

-- Заголовок
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 30)
title.Position = UDim2.new(0, 0, 0, 0)
title.BackgroundTransparency = 1
title.Text = "Fling by Xi"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 18
title.Font = Enum.Font.GothamBold
title.Parent = frame

-- Кнопка включения/выключения Fling
local toggleButton = Instance.new("TextButton")
toggleButton.Size = UDim2.new(0, 150, 0, 35)
toggleButton.Position = UDim2.new(0.5, -75, 0.5, -10)
toggleButton.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
toggleButton.Text = "Включить Fling"
toggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleButton.TextSize = 14
toggleButton.Font = Enum.Font.GothamSemibold
toggleButton.Parent = frame

-- Скругление кнопки
local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(0, 8)
btnCorner.Parent = toggleButton

-- Кнопка скрыть/показать (глаз)
local hideButton = Instance.new("TextButton")
hideButton.Size = UDim2.new(0, 25, 0, 25)
hideButton.Position = UDim2.new(1, -60, 0, 2)
hideButton.BackgroundTransparency = 1
hideButton.Text = "👁"
hideButton.TextColor3 = Color3.fromRGB(255, 255, 255)
hideButton.TextSize = 18
hideButton.Font = Enum.Font.GothamBold
hideButton.Parent = frame

-- Кнопка закрытия (X)
local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.new(0, 25, 0, 25)
closeButton.Position = UDim2.new(1, -30, 0, 2)
closeButton.BackgroundTransparency = 1
closeButton.Text = "✕"
closeButton.TextColor3 = Color3.fromRGB(255, 100, 100)
closeButton.TextSize = 18
closeButton.Font = Enum.Font.GothamBold
closeButton.Parent = frame

-- Текстовая подсказка
local hint = Instance.new("TextLabel")
hint.Size = UDim2.new(1, 0, 0, 20)
hint.Position = UDim2.new(0, 0, 1, -20)
hint.BackgroundTransparency = 1
hint.Text = "Команда: Xi (показать/скрыть)"
hint.TextColor3 = Color3.fromRGB(150, 150, 150)
hint.TextSize = 11
hint.Font = Enum.Font.Gotham
hint.Parent = frame

-- Функция Fling
local function flingPlayer(target)
    if not target or not target:IsA("Model") then return end
    
    local targetHumanoid = target:FindFirstChild("Humanoid")
    local targetRoot = target:FindFirstChild("HumanoidRootPart")
    
    if targetHumanoid and targetRoot and flingEnabled then
        -- Направление от игрока к цели
        local direction = (targetRoot.Position - character.HumanoidRootPart.Position).Unit
        -- Применяем силу
        targetRoot.Velocity = direction * flingPower
        -- Добавляем вертикальную составляющую для эффекта
        targetRoot.Velocity = Vector3.new(
            targetRoot.Velocity.X,
            flingPower * 0.5,
            targetRoot.Velocity.Z
        )
    end
end

-- Обработчик касания
local function onTouched(hit)
    if not flingEnabled then return end
    
    local target = hit.Parent
    if target and target:IsA("Model") then
        local targetHumanoid = target:FindFirstChild("Humanoid")
        if targetHumanoid and target ~= character then
            flingPlayer(target)
        end
    end
end

-- Подключение обработчика
local rootPart = character:WaitForChild("HumanoidRootPart")
rootPart.Touched:Connect(onTouched)

-- Функция скрытия/показа меню
local function toggleMenu()
    menuVisible = not menuVisible
    frame.Visible = menuVisible
    if menuVisible then
        hideButton.Text = "👁"
    else
        hideButton.Text = "👁‍🗨"
    end
end

-- Обработчик кнопки скрытия
hideButton.MouseButton1Click:Connect(toggleMenu)

-- Обработчик кнопки включения
toggleButton.MouseButton1Click:Connect(function()
    flingEnabled = not flingEnabled
    if flingEnabled then
        toggleButton.Text = "Выключить Fling"
        toggleButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
        title.TextColor3 = Color3.fromRGB(0, 255, 0)
    else
        toggleButton.Text = "Включить Fling"
        toggleButton.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
        title.TextColor3 = Color3.fromRGB(255, 255, 255)
    end
end)

-- Закрытие меню навсегда
closeButton.MouseButton1Click:Connect(function()
    screenGui:Destroy()
end)

-- Обработчик чата для команды "Xi"
player.Chatted:Connect(function(msg)
    if msg == "Xi" then
        if screenGui.Parent then
            toggleMenu()
        end
    end
end)

-- Обновление персонажа при респавне
player.CharacterAdded:Connect(function(newChar)
    character = newChar
    humanoid = character:WaitForChild("Humanoid")
    rootPart = character:WaitForChild("HumanoidRootPart")
    rootPart.Touched:Connect(onTouched)
end)

-- Индикация активного Fling в консоли
print("Fling by Xi загружен!")
print("Нажмите на кнопку, чтобы включить/выключить Fling")
print("Напишите 'Xi' в чате чтобы скрыть/показать меню")
print("Касание игроков отправляет их в полет!")
