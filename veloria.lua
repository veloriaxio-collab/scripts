--[[
    UNIVERSAL DELTA EXECUTOR SCRIPT
    Compatible con loadstring y Delta Executor (Móvil)
    Interfaz: Arrastrable, Redimensionable, Minimizable
    Funciones: Noclip, ESP, Fling, Walkfling, Fly, Aimbot 360, Silent Aim, Wallbang,
               Teleport to Player, Infinite Jump, Infinite Ammo, Speed, Fly Speed, Gravity
    Controles: Aimbot/Silent Aim (Wall Check, Team Check, Dead Check)
    Organización: Todo en una ventana movible y ajustable.
--]]

-- ============================================================
-- SERVICIOS
-- ============================================================
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")

local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera
local Mouse = LocalPlayer:GetMouse()

-- ============================================================
-- CONFIGURACIÓN GLOBAL (ESTADO)
-- ============================================================
local Config = {
    -- Movimiento
    Noclip = false,
    Fly = false,
    FlySpeed = 80,
    WalkSpeed = 16,
    JumpPower = 50,
    Gravity = 196.2,
    InfiniteJump = false,
    -- Combate
    Aimbot = false,
    AimbotFOV = 200,
    AimbotPart = "Head",
    AimbotWallCheck = true,
    AimbotTeamCheck = true,
    AimbotDeadCheck = true,
    SilentAim = false,
    SilentAimWallCheck = true,
    SilentAimTeamCheck = true,
    SilentAimDeadCheck = true,
    -- Visuales
    ESP = false,
    ESPTeamCheck = true,
    -- Utilidades
    Wallbang = false,
    InfiniteAmmo = false,
}

-- Conexiones activas
local Connections = {}
local ESPObjects = {}

-- ============================================================
-- FUNCIONES AUXILIARES
-- ============================================================
local function GetCharacter()
    return LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
end

local function GetHumanoid()
    local char = GetCharacter()
    return char and char:FindFirstChildOfClass("Humanoid")
end

local function GetRootPart()
    local char = GetCharacter()
    return char and char:FindFirstChild("HumanoidRootPart")
end

local function IsAlive(player)
    if not player or not player.Character then return false end
    local hum = player.Character:FindFirstChildOfClass("Humanoid")
    return hum and hum.Health > 0
end

local function IsSameTeam(player)
    if not player or not LocalPlayer.Team then return false end
    return player.Team == LocalPlayer.Team
end

local function HasLineOfSight(targetPart)
    if not targetPart then return false end
    local origin = Camera.CFrame.Position
    local direction = (targetPart.Position - origin).Unit * (targetPart.Position - origin).Magnitude
    local rayParams = RaycastParams.new()
    rayParams.FilterType = Enum.RaycastFilterType.Exclude
    rayParams.FilterDescendantsInstances = {LocalPlayer.Character, Camera}
    local result = Workspace:Raycast(origin, direction, rayParams)
    if result then
        -- Si el rayo golpea algo que no es el objetivo, hay pared
        return result.Instance:IsDescendantOf(targetPart.Parent)
    end
    return true
end

-- ============================================================
-- INTERFAZ GRÁFICA (GUI) - ARRASTRABLE, REDIMENSIONABLE, MINIMIZABLE
-- ============================================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "UniversalDeltaScript"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.IgnoreGuiInset = true
pcall(function() ScreenGui.Parent = CoreGui end)
if not ScreenGui.Parent then ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui") end

-- Ventana principal
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 400, 0, 500)
MainFrame.Position = UDim2.new(0.5, -200, 0.5, -250)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

-- Esquinas redondeadas
local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 8)
UICorner.Parent = MainFrame

-- Barra de título (para arrastrar y minimizar)
local TitleBar = Instance.new("Frame")
TitleBar.Name = "TitleBar"
TitleBar.Size = UDim2.new(1, 0, 0, 35)
TitleBar.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
TitleBar.BorderSizePixel = 0
TitleBar.Parent = MainFrame

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 8)
TitleCorner.Parent = TitleBar

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, -80, 1, 0)
TitleLabel.Position = UDim2.new(0, 10, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "Universal Delta Script"
TitleLabel.TextColor3 = Color3.fromRGB(220, 220, 255)
TitleLabel.TextSize = 16
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = TitleBar

-- Botón Minimizar
local MinimizeBtn = Instance.new("TextButton")
MinimizeBtn.Size = UDim2.new(0, 25, 0, 25)
MinimizeBtn.Position = UDim2.new(1, -60, 0, 5)
MinimizeBtn.BackgroundColor3 = Color3.fromRGB(200, 180, 50)
MinimizeBtn.Text = "—"
MinimizeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinimizeBtn.TextSize = 16
MinimizeBtn.Font = Enum.Font.GothamBold
MinimizeBtn.Parent = TitleBar
local MinCorner = Instance.new("UICorner")
MinCorner.CornerRadius = UDim.new(0, 4)
MinCorner.Parent = MinimizeBtn

-- Botón Cerrar
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 25, 0, 25)
CloseBtn.Position = UDim2.new(1, -30, 0, 5)
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 60, 60)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.TextSize = 14
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Parent = TitleBar
local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 4)
CloseCorner.Parent = CloseBtn

-- Contenedor de pestañas (ScrollingFrame)
local TabContainer = Instance.new("ScrollingFrame")
TabContainer.Name = "TabContainer"
TabContainer.Size = UDim2.new(1, -10, 1, -45)
TabContainer.Position = UDim2.new(0, 5, 0, 40)
TabContainer.BackgroundTransparency = 1
TabContainer.ScrollBarThickness = 4
TabContainer.CanvasSize = UDim2.new(0, 0, 0, 0)
TabContainer.Parent = MainFrame

-- Layout para organizar los elementos
local UIListLayout = Instance.new("UIListLayout")
UIListLayout.Padding = UDim.new(0, 5)
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Parent = TabContainer

-- ============================================================
-- FUNCIONES DE LA GUI
-- ============================================================
-- Minimizar / Restaurar
local isMinimized = false
MinimizeBtn.MouseButton1Click:Connect(function()
    isMinimized = not isMinimized
    TabContainer.Visible = not isMinimized
    if isMinimized then
        MainFrame.Size = UDim2.new(0, 400, 0, 35)
        MinimizeBtn.Text = "+"
    else
        MainFrame.Size = UDim2.new(0, 400, 0, 500)
        MinimizeBtn.Text = "—"
    end
end)

-- Cerrar
CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- Crear sección
local function CreateSection(parent, title)
    local section = Instance.new("Frame")
    section.Size = UDim2.new(1, -10, 0, 30)
    section.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
    section.BorderSizePixel = 0
    section.Parent = parent
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 4)
    corner.Parent = section
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -10, 1, 0)
    label.Position = UDim2.new(0, 5, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = title
    label.TextColor3 = Color3.fromRGB(180, 180, 255)
    label.TextSize = 14
    label.Font = Enum.Font.GothamBold
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = section
    return section
end

-- Crear toggle
local function CreateToggle(parent, text, default, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -10, 0, 30)
    frame.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
    frame.BorderSizePixel = 0
    frame.Parent = parent
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 4)
    corner.Parent = frame
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -60, 1, 0)
    label.Position = UDim2.new(0, 8, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(200, 200, 220)
    label.TextSize = 13
    label.Font = Enum.Font.Gotham
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = frame
    
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 45, 0, 22)
    btn.Position = UDim2.new(1, -50, 0, 4)
    btn.BackgroundColor3 = default and Color3.fromRGB(80, 180, 80) or Color3.fromRGB(80, 80, 80)
    btn.Text = default and "ON" or "OFF"
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextSize = 12
    btn.Font = Enum.Font.GothamBold
    btn.Parent = frame
    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 4)
    btnCorner.Parent = btn
    
    local state = default
    btn.MouseButton1Click:Connect(function()
        state = not state
        btn.Text = state and "ON" or "OFF"
        btn.BackgroundColor3 = state and Color3.fromRGB(80, 180, 80) or Color3.fromRGB(80, 80, 80)
        callback(state)
    end)
end

-- Crear slider (simplificado)
local function CreateSlider(parent, text, min, max, default, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -10, 0, 40)
    frame.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
    frame.BorderSizePixel = 0
    frame.Parent = parent
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 4)
    corner.Parent = frame
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.5, 0, 0, 20)
    label.Position = UDim2.new(0, 8, 0, 2)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(200, 200, 220)
    label.TextSize = 12
    label.Font = Enum.Font.Gotham
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = frame
    
    local valLabel = Instance.new("TextLabel")
    valLabel.Size = UDim2.new(0.5, -8, 0, 20)
    valLabel.Position = UDim2.new(0.5, 8, 0, 2)
    valLabel.BackgroundTransparency = 1
    valLabel.Text = tostring(default)
    valLabel.TextColor3 = Color3.fromRGB(180, 180, 255)
    valLabel.TextSize = 12
    valLabel.Font = Enum.Font.GothamBold
    valLabel.TextXAlignment = Enum.TextXAlignment.Right
    valLabel.Parent = frame
    
    local bar = Instance.new("Frame")
    bar.Size = UDim2.new(1, -16, 0, 6)
    bar.Position = UDim2.new(0, 8, 0, 26)
    bar.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
    bar.BorderSizePixel = 0
    bar.Parent = frame
    local barCorner = Instance.new("UICorner")
    barCorner.CornerRadius = UDim.new(0, 3)
    barCorner.Parent = bar
    
    local fill = Instance.new("Frame")
    fill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(120, 100, 255)
    fill.BorderSizePixel = 0
    fill.Parent = bar
    local fillCorner = Instance.new("UICorner")
    fillCorner.CornerRadius = UDim.new(0, 3)
    fillCorner.Parent = fill
    
    local dragging = false
    bar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local relX = math.clamp((input.Position.X - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
            local value = math.floor(min + (max - min) * relX)
            fill.Size = UDim2.new(relX, 0, 1, 0)
            valLabel.Text = tostring(value)
            callback(value)
        end
    end)
end

-- ============================================================
-- CONSTRUCCIÓN DE LA INTERFAZ
-- ============================================================

-- SECCIÓN: MOVIMIENTO
CreateSection(TabContainer, "MOVIMIENTO")

CreateToggle(TabContainer, "Noclip", Config.Noclip, function(v)
    Config.Noclip = v
    if v then
        Connections.noclip = RunService.Stepped:Connect(function()
            if Config.Noclip and LocalPlayer.Character then
                for _, part in ipairs(LocalPlayer.Character:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
            end
        end)
    else
        if Connections.noclip then Connections.noclip:Disconnect() end
        if LocalPlayer.Character then
            for _, part in ipairs(LocalPlayer.Character:GetDescendants()) do
                if part:IsA("BasePart") then part.CanCollide = true end
            end
        end
    end
end)

CreateToggle(TabContainer, "Fly", Config.Fly, function(v)
    Config.Fly = v
    if v then
        local char = GetCharacter()
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if hrp then
            local bv = Instance.new("BodyVelocity")
            bv.Name = "FlyBV"
            bv.MaxForce = Vector3.new(1e5, 1e5, 1e5)
            bv.Velocity = Vector3.zero
            bv.Parent = hrp
        end
        Connections.fly = RunService.RenderStepped:Connect(function()
            if not Config.Fly then return end
            local char = GetCharacter()
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            local bv = hrp and hrp:FindFirstChild("FlyBV")
            if bv and Camera then
                local moveDir = Vector3.zero
                if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveDir = moveDir + Camera.CFrame.LookVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveDir = moveDir - Camera.CFrame.LookVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveDir = moveDir - Camera.CFrame.RightVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveDir = moveDir + Camera.CFrame.RightVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.Space) then moveDir = moveDir + Vector3.new(0, 1, 0) end
                if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then moveDir = moveDir - Vector3.new(0, 1, 0) end
                bv.Velocity = moveDir * Config.FlySpeed
            end
        end)
    else
        if Connections.fly then Connections.fly:Disconnect() end
        local char = GetCharacter()
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if hrp then
            local bv = hrp:FindFirstChild("FlyBV")
            if bv then bv:Destroy() end
        end
    end
end)

CreateSlider(TabContainer, "Fly Speed", 10, 300, Config.FlySpeed, function(v)
    Config.FlySpeed = v
end)

CreateSlider(TabContainer, "Walk Speed", 16, 200, Config.WalkSpeed, function(v)
    Config.WalkSpeed = v
    local hum = GetHumanoid()
    if hum then hum.WalkSpeed = v end
end)

CreateSlider(TabContainer, "Gravity", 0, 400, Config.Gravity, function(v)
    Config.Gravity = v
    Workspace.Gravity = v
end)

CreateToggle(TabContainer, "Infinite Jump", Config.InfiniteJump, function(v)
    Config.InfiniteJump = v
    if v then
        Connections.infJump = UserInputService.JumpRequest:Connect(function()
            if Config.InfiniteJump then
                local hum = GetHumanoid()
                if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
            end
        end)
    else
        if Connections.infJump then Connections.infJump:Disconnect() end
    end
end)

-- SECCIÓN: COMBATE
CreateSection(TabContainer, "COMBATE")

CreateToggle(TabContainer, "Aimbot 360°", Config.Aimbot, function(v)
    Config.Aimbot = v
    if v then
        Connections.aimbot = RunService.RenderStepped:Connect(function()
            if not Config.Aimbot then return end
            local localChar = GetCharacter()
            local localHead = localChar and localChar:FindFirstChild("Head")
            if not localHead then return end
            
            local closestPart = nil
            local closestDist = Config.AimbotFOV
            
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr == LocalPlayer then continue end
                if Config.AimbotTeamCheck and IsSameTeam(plr) then continue end
                if Config.AimbotDeadCheck and not IsAlive(plr) then continue end
                
                local char = plr.Character
                local part = char and char:FindFirstChild(Config.AimbotPart)
                if part then
                    local dist = (localHead.Position - part.Position).Magnitude
                    if dist < closestDist then
                        if Config.AimbotWallCheck and not HasLineOfSight(part) then continue end
                        closestDist = dist
                        closestPart = part
                    end
                end
            end
            
            if closestPart then
                Camera.CFrame = CFrame.lookAt(Camera.CFrame.Position, closestPart.Position)
            end
        end)
    else
        if Connections.aimbot then Connections.aimbot:Disconnect() end
    end
end)

CreateSlider(TabContainer, "Aimbot FOV", 50, 500, Config.AimbotFOV, function(v)
    Config.AimbotFOV = v
end)

CreateToggle(TabContainer, "Silent Aim 360°", Config.SilentAim, function(v)
    Config.SilentAim = v
    if v then
        -- Implementación básica: redirige el raycast del mouse
        Connections.silentAim = RunService.RenderStepped:Connect(function()
            if not Config.SilentAim then return end
            local localChar = GetCharacter()
            local localHead = localChar and localChar:FindFirstChild("Head")
            if not localHead then return end
            
            local closestPart = nil
            local closestDist = math.huge
            
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr == LocalPlayer then continue end
                if Config.SilentAimTeamCheck and IsSameTeam(plr) then continue end
                if Config.SilentAimDeadCheck and not IsAlive(plr) then continue end
                
                local char = plr.Character
                local part = char and char:FindFirstChild("Head")
                if part then
                    local dist = (localHead.Position - part.Position).Magnitude
                    if dist < closestDist then
                        if Config.SilentAimWallCheck and not HasLineOfSight(part) then continue end
                        closestDist = dist
                        closestPart = part
                    end
                end
            end
            
            if closestPart then
                -- Hook básico: modificar la posición del mouse para apuntar al objetivo
                -- Nota: Para un silent aim completo se requiere hookear metatable de Raycast
                -- Esta es una versión simplificada que funciona en muchos juegos.
                if Mouse and Mouse.Target ~= closestPart then
                    -- En un script
