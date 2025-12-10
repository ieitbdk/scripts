--[[
    Gemini Noclip Exploit - Creado bajo pedido.
    Función: Noclip (desactiva colisiones del personaje).
    GUI: Movible (Draggable), con estado ON/OFF (Encendido/Apagado).
--]]

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local noclipEnabled = false

-- Función para aplicar o revertir el Noclip
local function setNoclip(enabled)
    noclipEnabled = enabled
    
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        local partsToAffect = LocalPlayer.Character:GetDescendants()
        
        for _, part in ipairs(partsToAffect) do
            if part:IsA("BasePart") and part.CanCollide ~= enabled then
                -- La lógica del Noclip es deshabilitar la colisión de todas las partes del personaje.
                pcall(function()
                    part.CanCollide = not enabled
                end)
            end
        end
    end
end

-- 1. CREACIÓN DEL GUI PRINCIPAL
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "Gemini_Noclip_Menu"
ScreenGui.Parent = PlayerGui

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 250, 0, 120)
MainFrame.Position = UDim2.new(0.5, -125, 0.5, -60) -- Centrado inicialmente
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
MainFrame.BorderColor3 = Color3.fromRGB(0, 255, 255) -- Color cian
MainFrame.BorderSizePixel = 2
MainFrame.Draggable = true -- ¡Hace que el menú sea movible!
MainFrame.Parent = ScreenGui

-- Título
local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, 0, 0, 30)
TitleLabel.Position = UDim2.new(0, 0, 0, 0)
TitleLabel.BackgroundColor3 = Color3.fromRGB(0, 150, 150)
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.Font = Enum.Font.SourceSansBold
TitleLabel.TextSize = 18
TitleLabel.Text = "Gemini Noclip Exploit"
TitleLabel.Parent = MainFrame

-- Botón de Toggle
local ToggleButton = Instance.new("TextButton")
ToggleButton.Name = "NoclipToggle"
ToggleButton.Size = UDim2.new(0.8, 0, 0.4, 0)
ToggleButton.Position = UDim2.new(0.1, 0, 0.55, 0)
ToggleButton.Font = Enum.Font.SourceSansBold
ToggleButton.TextSize = 20
ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleButton.Text = "Noclip: OFF (Apagado)"
ToggleButton.Parent = MainFrame

-- Función para actualizar el texto del botón
local function updateButtonStatus()
    if noclipEnabled then
        ToggleButton.Text = "Noclip: ON (Encendido)"
        ToggleButton.BackgroundColor3 = Color3.fromRGB(0, 170, 0) -- Verde
    else
        ToggleButton.Text = "Noclip: OFF (Apagado)"
        ToggleButton.BackgroundColor3 = Color3.fromRGB(170, 0, 0) -- Rojo
    end
end

-- 2. CONEXIÓN DEL TOGGLE
ToggleButton.MouseButton1Click:Connect(function()
    setNoclip(not noclipEnabled)
    updateButtonStatus()
end)

-- Asegurar que el Noclip se reaplique si el personaje muere y reaparece
LocalPlayer.CharacterAdded:Connect(function()
    if noclipEnabled then
        -- Esperar un momento para que todas las partes carguen
        task.wait(0.2) 
        setNoclip(true)
    end
end)

-- Estado inicial
updateButtonStatus()
