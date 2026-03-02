local Player = game:GetService("Players").LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- LIMPAR SE JÁ EXISTIR
if PlayerGui:FindFirstChild("DuperHubGui") then
    PlayerGui.DuperHubGui:Destroy()
end

-- GUI PRINCIPAL
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "DuperHubGui"
ScreenGui.Parent = PlayerGui
ScreenGui.ResetOnSpawn = false

-- BOTÃO DE TOGGLE (≡)
local ToggleButton = Instance.new("TextButton")
ToggleButton.Size = UDim2.new(0, 50, 0, 50)
ToggleButton.Position = UDim2.new(0.05, 0, 0.2, 0)
ToggleButton.BackgroundColor3 = Color3.fromRGB(255, 215, 0)
ToggleButton.Text = "≡"
ToggleButton.TextSize = 30
ToggleButton.Parent = ScreenGui
Instance.new("UICorner", ToggleButton).CornerRadius = UDim.new(1, 0)

-- MENU PRINCIPAL (Começa visível para teste)
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 200, 0, 250)
MainFrame.Position = UDim2.new(0.5, -100, 0.5, -125)
MainFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
MainFrame.Visible = true 
MainFrame.Active = true
MainFrame.Draggable = true -- Ativado para simplicidade
MainFrame.Parent = ScreenGui

Instance.new("UICorner", MainFrame)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 40)
Title.Text = "DUPER HUB"
Title.TextColor3 = Color3.fromRGB(255, 215, 0)
Title.BackgroundTransparency = 1
Title.Parent = MainFrame

-- BOTÃO DUPER (MÉTODO ALTERNATIVO)
local DuperButton = Instance.new("TextButton")
DuperButton.Size = UDim2.new(0.8, 0, 0, 40)
DuperButton.Position = UDim2.new(0.1, 0, 0.3, 0)
DuperButton.Text = "Duper Tool"
DuperButton.Parent = MainFrame

-- LÓGICA DE ABRIR/FECHAR
ToggleButton.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)

-- LÓGICA DE DUPER (MÉTODO DROP)
DuperButton.MouseButton1Click:Connect(function()
    local char = Player.Character
    local tool = char and char:FindFirstChildOfClass("Tool")
    
    if tool then
        tool.Parent = Player.Backpack
        task.wait(0.1)
        local clone = tool:Clone()
        clone.Parent = Player.Backpack
        print("Dupe executado!")
    else
        print("Segure o item!")
    end
end)
