-- =============================================
-- НЕВИДИМОСТЬ (Noclip + Invisible)
-- =============================================
print("=== Невидимость активирована! ===")

local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local root = character:WaitForChild("HumanoidRootPart")

-- === 1. Скрываем модель (невидимый для игроков) ===
character.Transparency = 1
character.CanCollide = false

-- Скрываем и все части персонажа
for _, part in ipairs(character:GetChildren()) do
    if part:IsA("BasePart") then
        part.Transparency = 1
        part.CanCollide = false
    end
end

-- === 2. Noclip (проваливание сквозь стены) ===
game:GetService("RunService").Stepped:Connect(function()
    if not character or not character.Parent then return end
    
    for _, part in ipairs(character:GetChildren()) do
        if part:IsA("BasePart") then
            part.CanCollide = false
        end
    end
end)

-- === 3. Невидимый игрок (отображение скрыто даже в очереди) ===
player.CharacterAdded:Connect(function(newChar)
    character = newChar
    humanoid = newChar:WaitForChild("Humanoid")
    root = newChar:WaitForChild("HumanoidRootPart")
    
    character.Transparency = 1
    character.CanCollide = false
    for _, part in ipairs(character:GetChildren()) do
        if part:IsA("BasePart") then
            part.Transparency = 1
            part.CanCollide = false
        end
    end
end)

-- === 4. Авто-восстановление при смерти (если нужно) ===
humanoid.Died:Connect(function()
    task.wait(0.5)
    character = player.Character
    character.Transparency = 1
    character.CanCollide = false
end)

-- =============================================
-- Как выключить невидимость:
-- Просто удали строку с Transparency = 1 или перезапусти скрипт
-- =============================================
