local game = game
local coreGui = game:GetService("CoreGui")

local aviso = Instance.new("ScreenGui")
aviso.Name = "Aviso"
aviso.ResetOnSpawn = false
aviso.Parent = coreGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 320, 0, 220)
frame.Position = UDim2.new(0.5, -160, 0.5, -110)
frame.BackgroundColor3 = Color3.fromRGB(22, 22, 25)
frame.BorderSizePixel = 0
frame.Parent = aviso

local uiCorner = Instance.new("UICorner")
uiCorner.CornerRadius = UDim.new(0, 10)
uiCorner.Parent = frame

local textLabel = Instance.new("TextLabel")
textLabel.Size = UDim2.new(1, -30, 0, 40)
textLabel.Position = UDim2.new(0, 15, 0, 10)
textLabel.BackgroundTransparency = 1
textLabel.Text = "Pronto Se Activara"
textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
textLabel.TextSize = 22
textLabel.Font = Enum.Font.GothamBold
textLabel.Parent = frame

local textLabel2 = Instance.new("TextLabel")
textLabel2.Size = UDim2.new(1, -30, 0, 70)
textLabel2.Position = UDim2.new(0, 15, 0, 55)
textLabel2.BackgroundTransparency = 1
textLabel2.Text = "Unete al discord para ver las actualizaciones o avisos"
textLabel2.TextColor3 = Color3.fromRGB(190, 190, 195)
textLabel2.TextSize = 14
textLabel2.Font = Enum.Font.Gotham
textLabel2.TextWrapped = true
textLabel2.Parent = frame


local textButton = Instance.new("TextButton")
textButton.Size = UDim2.new(1, -30, 0, 36)
textButton.Position = UDim2.new(0, 15, 0, 130)
textButton.BackgroundColor3 = Color3.fromRGB(55, 55, 60)
textButton.BorderSizePixel = 0
textButton.Text = "Copiar Discord"
textButton.TextColor3 = Color3.fromRGB(255, 255, 255)
textButton.TextSize = 14
textButton.Font = Enum.Font.GothamMedium
textButton.Parent = frame

local uiCorner2 = Instance.new("UICorner")
uiCorner2.CornerRadius = UDim.new(0, 7)
uiCorner2.Parent = textButton

textButton.MouseButton1Click:Connect(function()
  if setclipboard then
    setclipboard("https://discord.gg/qjQp8QE5"
    textButton.Text = "Copiado"
    task.wait(1.5)
    textButton.Text = "Copiar Discord"
  end
end)

local textButton2 = Instance.new("TextButton")
textButton2.Size = UDim2.new(1, -30, 0, 30)
textButton2.Position = UDim2.new(0, 15, 0, 177)
textButton2.BackgroundTransparency = 1
textButton2.Text = "Cerrar"
textButton2.TextColor3 = Color3.fromRGB(150, 150, 155)
textButton2.TextSize = 13
textButton2.Font = Enum.Font.Gotham
textButton2.Parent = frame
textButton2.MouseButton1Click:Connect(function() aviso:Destroy() end)
