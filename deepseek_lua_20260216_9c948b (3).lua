-- CARREGAMENTO DA BIBLIOTECA COM FALLBACK
local success, Library = pcall(function()
    return loadstring(game:HttpGet("https://raw.githubusercontent.com/Caio23sv/roxy_ui_library-lua-mlnon5cm/main/ROXY_UI_Library.lua"))()
end)

if not success or not Library then
    -- Criar UI alternativa
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "Roxyx"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.Parent = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
    
    local MainFrame = Instance.new("Frame")
    MainFrame.Size = UDim2.new(0, 350, 0, 500)
    MainFrame.Position = UDim2.new(0.5, -175, 0.5, -250)
    MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
    MainFrame.BorderSizePixel = 0
    MainFrame.Active = true
    MainFrame.Draggable = true
    MainFrame.Parent = ScreenGui
    
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(0, 8)
    UICorner.Parent = MainFrame
    
    local TopBar = Instance.new("Frame")
    TopBar.Size = UDim2.new(1, 0, 0, 40)
    TopBar.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    TopBar.BorderSizePixel = 0
    TopBar.Parent = MainFrame
    
    local TopCorner = Instance.new("UICorner")
    TopCorner.CornerRadius = UDim.new(0, 8)
    TopCorner.Parent = TopBar
    
    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(1, 0, 1, 0)
    Title.Text = "©️ ROXYX"
    Title.TextColor3 = Color3.fromRGB(255, 255, 255)
    Title.BackgroundTransparency = 1
    Title.Font = Enum.Font.GothamBold
    Title.TextSize = 20
    Title.Parent = TopBar
    
    local Container = Instance.new("ScrollingFrame")
    Container.Size = UDim2.new(1, -20, 1, -60)
    Container.Position = UDim2.new(0, 10, 0, 50)
    Container.BackgroundTransparency = 1
    Container.ScrollBarThickness = 4
    Container.ScrollBarImageColor3 = Color3.fromRGB(140, 60, 255)
    Container.CanvasSize = UDim2.new(0, 0, 0, 0)
    Container.AutomaticCanvasSize = Enum.AutomaticSize.Y
    Container.Parent = MainFrame
    
    local UIListLayout = Instance.new("UIListLayout")
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.Padding = UDim.new(0, 8)
    UIListLayout.Parent = Container
    
    local function CreateToggle(parent, text, default, callback)
        local ToggleFrame = Instance.new("Frame")
        ToggleFrame.Size = UDim2.new(1, 0, 0, 35)
        ToggleFrame.BackgroundTransparency = 1
        ToggleFrame.Parent = parent
        
        local Label = Instance.new("TextLabel")
        Label.Size = UDim2.new(0.7, 0, 1, 0)
        Label.Text = text
        Label.TextColor3 = Color3.fromRGB(220, 220, 255)
        Label.BackgroundTransparency = 1
        Label.Font = Enum.Font.Gotham
        Label.TextSize = 16
        Label.TextXAlignment = Enum.TextXAlignment.Left
        Label.Parent = ToggleFrame
        
        local ToggleButton = Instance.new("Frame")
        ToggleButton.Size = UDim2.new(0, 50, 0, 25)
        ToggleButton.Position = UDim2.new(0.7, 0, 0.5, -12.5)
        ToggleButton.BackgroundColor3 = default and Color3.fromRGB(0, 255, 100) or Color3.fromRGB(100, 100, 100)
        ToggleButton.BorderSizePixel = 0
        ToggleButton.Parent = ToggleFrame
        
        local ToggleCorner = Instance.new("UICorner")
        ToggleCorner.CornerRadius = UDim.new(1, 0)
        ToggleCorner.Parent = ToggleButton
        
        local ToggleCircle = Instance.new("Frame")
        ToggleCircle.Size = UDim2.new(0, 21, 0, 21)
        ToggleCircle.Position = default and UDim2.new(1, -23, 0.5, -10.5) or UDim2.new(0, 2, 0.5, -10.5)
        ToggleCircle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        ToggleCircle.BorderSizePixel = 0
        ToggleCircle.Parent = ToggleButton
        
        local CircleCorner = Instance.new("UICorner")
        CircleCorner.CornerRadius = UDim.new(1, 0)
        CircleCorner.Parent = ToggleCircle
        
        local Button = Instance.new("TextButton")
        Button.Size = UDim2.new(1, 0, 1, 0)
        Button.BackgroundTransparency = 1
        Button.Text = ""
        Button.Parent = ToggleFrame
        
        local state = default
        callback(state)
        
        Button.MouseButton1Click:Connect(function()
            state = not state
            ToggleButton.BackgroundColor3 = state and Color3.fromRGB(0, 255, 100) or Color3.fromRGB(100, 100, 100)
            ToggleCircle.Position = state and UDim2.new(1, -23, 0.5, -10.5) or UDim2.new(0, 2, 0.5, -10.5)
            callback(state)
        end)
        
        return ToggleFrame
    end
    
    local function CreateSlider(parent, name, min, max, default, callback)
        local SliderFrame = Instance.new("Frame")
        SliderFrame.Size = UDim2.new(1, 0, 0, 50)
        SliderFrame.BackgroundTransparency = 1
        SliderFrame.Parent = parent
        
        local Label = Instance.new("TextLabel")
        Label.Size = UDim2.new(1, 0, 0, 25)
        Label.Text = name .. ": " .. default
        Label.TextColor3 = Color3.fromRGB(220, 220, 255)
        Label.BackgroundTransparency = 1
        Label.Font = Enum.Font.Gotham
        Label.TextSize = 16
        Label.TextXAlignment = Enum.TextXAlignment.Left
        Label.Parent = SliderFrame
        
        local SliderBg = Instance.new("Frame")
        SliderBg.Size = UDim2.new(1, 0, 0, 10)
        SliderBg.Position = UDim2.new(0, 0, 0, 30)
        SliderBg.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
        SliderBg.BorderSizePixel = 0
        SliderBg.Parent = SliderFrame
        
        local SliderBgCorner = Instance.new("UICorner")
        SliderBgCorner.CornerRadius = UDim.new(1, 0)
        SliderBgCorner.Parent = SliderBg
        
        local SliderFill = Instance.new("Frame")
        SliderFill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
        SliderFill.BackgroundColor3 = Color3.fromRGB(140, 60, 255)
        SliderFill.BorderSizePixel = 0
        SliderFill.Parent = SliderBg
        
        local SliderFillCorner = Instance.new("UICorner")
        SliderFillCorner.CornerRadius = UDim.new(1, 0)
        SliderFillCorner.Parent = SliderFill
        
        local SliderButton = Instance.new("TextButton")
        SliderButton.Size = UDim2.new(1, 0, 1, 0)
        SliderButton.BackgroundTransparency = 1
        SliderButton.Text = ""
        SliderButton.Parent = SliderBg
        
        local value = default
        callback(value)
        
        SliderButton.MouseButton1Down:Connect(function()
            local connection
            connection = game:GetService("RunService").Heartbeat:Connect(function()
                local mousePos = game:GetService("UserInputService"):GetMouseLocation()
                local absPos = SliderBg.AbsolutePosition
                local absSize = SliderBg.AbsoluteSize.X
                local relativePos = math.clamp((mousePos.X - absPos.X) / absSize, 0, 1)
                value = math.floor(min + (max - min) * relativePos)
                SliderFill.Size = UDim2.new(relativePos, 0, 1, 0)
                Label.Text = name .. ": " .. value
                callback(value)
            end)
            
            SliderButton.MouseButton1Up:Connect(function()
                connection:Disconnect()
            end)
            
            SliderButton.MouseLeave:Connect(function()
                connection:Disconnect()
            end)
        end)
    end
    
    local function CreateButton(parent, text, callback)
        local Button = Instance.new("TextButton")
        Button.Size = UDim2.new(1, 0, 0, 40)
        Button.Text = text
        Button.BackgroundColor3 = Color3.fromRGB(140, 60, 255)
        Button.TextColor3 = Color3.fromRGB(255, 255, 255)
        Button.Font = Enum.Font.GothamBold
        Button.TextSize = 16
        Button.BorderSizePixel = 0
        Button.Parent = parent
        
        local ButtonCorner = Instance.new("UICorner")
        ButtonCorner.CornerRadius = UDim.new(0, 6)
        ButtonCorner.Parent = Button
        
        Button.MouseButton1Click:Connect(callback)
        
        Button.MouseEnter:Connect(function()
            Button.BackgroundColor3 = Color3.fromRGB(170, 90, 255)
        end)
        
        Button.MouseLeave:Connect(function()
            Button.BackgroundColor3 = Color3.fromRGB(140, 60, 255)
        end)
    end
    
    local function CreateLabel(parent, text)
        local Label = Instance.new("TextLabel")
        Label.Size = UDim2.new(1, 0, 0, 25)
        Label.Text = text
        Label.TextColor3 = Color3.fromRGB(255, 200, 0)
        Label.BackgroundTransparency = 1
        Label.Font = Enum.Font.GothamBold
        Label.TextSize = 14
        Label.TextStrokeTransparency = 0.8
        Label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        Label.Parent = parent
    end
    
    Library = {
        CreateWindow = function(name)
            Title.Text = "©️ " .. name
            local JanelaFallback = {}
            
            function JanelaFallback:CreateLabel(text)
                CreateLabel(Container, text)
            end
            
            function JanelaFallback:CreateToggle(text, default, callback)
                CreateToggle(Container, text, default, callback)
            end
            
            function JanelaFallback:CreateSlider(name, min, max, default, callback)
                CreateSlider(Container, name, min, max, default, callback)
            end
            
            function JanelaFallback:CreateButton(name, callback)
                CreateButton(Container, name, callback)
            end
            
            return JanelaFallback
        end
    }
end

-- BIBLIOTECA CARREGADA, INICIANDO SCRIPT
local Janela = Library:CreateWindow("ROXYX")

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

-- Movement Variables
local velocidadeAtivo, noclipAtivo = false, false
local flyState, espAtivo, espVidaAtivo = false, false, false
local flingAtivo, antiFlingAtivo = false, false
local xrayAtivo = false
local velocidadeGlobal = 16
local autoInteragirAtivo = false
local flyCarAtivo = false

local infiniteJumpEnabled = false
local jumpPowerValue = 50
local jumpHeightValue = 7.2

local invisivelAOLAtivo = false
local invisivelModule = nil

local FlyTrack, FlyLV, FlyAV, FlyAtt
local flyConnections = {}

local MAX_JUMP_POWER = 150

local originalTransparencies = {}
local conexaoXrayDescendant
local conexaoFling, conexaoAntiFling
local conexaoAutoInteragir
local jumpConnection

-- Variáveis otimizadas para Auto Interact
local promptsInteragidos = {}
local COOLDOWN_INTERACAO = 0.5
local DISTANCIA_MAXIMA = 50
local FORCAR_DISTANCIA = true
local autoInteractTick = 0
local AUTO_INTERACT_INTERVAL = 0.2

-- Touch Fling Variables
local touchFlingAtivo = false
local touchFlingThread = nil

-- ESP Variables
local espConnections = {}
local espPlayersAdded = {}
local espPlayersRemoving = {}

-- AIMBOT + FOVE VARIÁVEIS
local aimbotAtivo = false
local aimbotConnection = nil
local foveAtivo = false
local foveConnection = nil

-- CONFIGURAÇÕES DO AIMBOT (CONTROLADAS PELO SLIDER)
local AIM_STRENGTH = 0.7        -- Será ajustado pelo slider
local MAX_ROTATION = 0.15       -- Será ajustado pelo slider
local HUMAN_ERROR = 0.01        -- Será ajustado pelo slider
local MAX_DISTANCE = 800         -- Distância máxima
local AIM_PART_NAME = "Head"    -- Mira na cabeça

-- CONFIGURAÇÕES DO FOVE
local FOV_MAXIMO = 120
local FOV_MINIMO = 70
local fovOriginal = 70
local fovAtual = 70

-- SLIDER DE PRECISÃO (20 a 200) - CONTROLA A FORÇA DO AIMBOT
local precisaoGlobal = 200 -- Começa no máximo para precisão cirúrgica

-- Função para atualizar a força do aimbot baseado na precisão
local function AtualizarForcaAimbot(valorPrecisao)
    -- Mapeia precisão (20-200) para:
    -- AIM_STRENGTH (0.7 - 1.0) - Força do lock
    -- MAX_ROTATION (0.12 - 0.35) - Velocidade de rotação
    -- HUMAN_ERROR (0.02 - 0.0001) - Erro humano (quanto maior precisão, menor erro)
    
    local progresso = (valorPrecisao - 20) / (200 - 20)
    
    -- Quanto maior precisão, mais forte o aimbot
    AIM_STRENGTH = 0.7 + (progresso * 0.3)  -- 0.7 a 1.0
    
    -- Quanto maior precisão, mais rápido a mira se move
    MAX_ROTATION = 0.12 + (progresso * 0.23) -- 0.12 a 0.35
    
    -- Quanto maior precisão, menor erro humano
    HUMAN_ERROR = 0.02 - (progresso * 0.0199) -- 0.02 a 0.0001
    
    -- Se o aimbot estiver ativo, não precisa fazer mais nada
end

-- Função de aimbot ultra precisa
local function AimAtTarget(targetPosition)
    local camCF = Camera.CFrame
    local camPos = camCF.Position
    local camLook = camCF.LookVector
    
    -- Pequena variação para bypass (baseada na precisão)
    local variation = (math.random() - 0.5) * HUMAN_ERROR
    
    -- Direção desejada com variação mínima
    local desiredDir = ((targetPosition + Vector3.new(variation, variation, variation)) - camPos).Unit
    
    -- Cálculo do ângulo
    local angle = math.acos(math.clamp(camLook:Dot(desiredDir), -1, 1))
    
    -- Força proporcional à distância (mais forte para alvos distantes)
    local distance = (targetPosition - camPos).Magnitude
    local distanceFactor = math.min(1, distance / 300)
    
    -- Força combinada (baseada na precisão + distância)
    local finalStrength = AIM_STRENGTH * (0.9 + distanceFactor * 0.1)
    
    -- Limite de rotação adaptativo
    local adaptiveRotation = math.min(MAX_ROTATION * (1 + distanceFactor * 0.5), 0.45)
    local t = math.clamp(adaptiveRotation / math.max(angle, 0.0001), 0, 1)
    
    -- Aplica o lock
    local newDir = camLook:Lerp(desiredDir, t * finalStrength)
    Camera.CFrame = CFrame.new(camPos, camPos + newDir)
end

local function StartAimbot()
    aimbotConnection = RunService.RenderStepped:Connect(function()
        if not aimbotAtivo then return end
        
        -- Local character
        local character = LocalPlayer.Character
        if not character then return end

        local myHRP = character:FindFirstChild("HumanoidRootPart")
        if not myHRP then return end

        local myPos = myHRP.Position
        local bestTarget = nil
        local bestScore = math.huge

        -- Busca pelo melhor alvo (prioridade: distância + ângulo)
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer and plr.Character then
                local char = plr.Character
                local hrp = char:FindFirstChild("HumanoidRootPart")
                local head = char:FindFirstChild("Head")
                local humanoid = char:FindFirstChildOfClass("Humanoid")

                if hrp and head and humanoid and humanoid.Health > 0 then
                    -- Calcula distância 3D
                    local distance = (head.Position - myPos).Magnitude
                    
                    -- Calcula ângulo para a câmera
                    local camPos = Camera.CFrame.Position
                    local directionToTarget = (head.Position - camPos).Unit
                    local camLook = Camera.CFrame.LookVector
                    local dot = camLook:Dot(directionToTarget)
                    local angleWeight = (1 - dot) * 80
                    
                    -- Pontuação combinada (distância + ângulo)
                    local score = distance + angleWeight
                    
                    if distance <= MAX_DISTANCE and score < bestScore then
                        bestScore = score
                        bestTarget = head
                    end
                end
            end
        end

        -- Se encontrou alvo, mira com precisão cirúrgica
        if bestTarget then
            AimAtTarget(bestTarget.Position)
        end
    end)
end

local function StopAimbot()
    if aimbotConnection then
        aimbotConnection:Disconnect()
        aimbotConnection = nil
    end
end

-- Função para atualizar o FOV (separada do aimbot)
local function AtualizarFOV(valorPrecisao)
    -- Mapeia precisão (20-200) para FOV (70-120)
    local progresso = (valorPrecisao - 20) / (200 - 20)
    fovAtual = math.floor(FOV_MINIMO + (progresso * (FOV_MAXIMO - FOV_MINIMO)))
end

local function StartFove()
    if Camera then
        fovOriginal = Camera.FieldOfView
        -- Aplica o FOV baseado na precisão atual
        AtualizarFOV(precisaoGlobal)
        Camera.FieldOfView = fovAtual
    end
    
    foveConnection = RunService.RenderStepped:Connect(function()
        if foveAtivo and Camera then
            -- Mantém o FOV ajustado
            Camera.FieldOfView = fovAtual
        end
    end)
end

local function StopFove()
    if foveConnection then
        foveConnection:Disconnect()
        foveConnection = nil
    end
    
    -- Restaura o FOV original
    if Camera then
        Camera.FieldOfView = fovOriginal
    end
end

-- Função principal para atualizar os sistemas
local function AtualizarSistemas(valorPrecisao)
    precisaoGlobal = valorPrecisao
    AtualizarForcaAimbot(valorPrecisao)
    AtualizarFOV(valorPrecisao)
    
    -- Se o fove estiver ativo, aplica o novo FOV imediatamente
    if foveAtivo and Camera then
        Camera.FieldOfView = fovAtual
    end
    
    -- Se o aimbot estiver ativo, a força já foi atualizada pela função AtualizarForcaAimbot
end

local function ApplyESPToPlayer(player)
    if player == LocalPlayer then return end
    
    local function ApplyToCharacter(char)
        if not char then return end
        
        local oldHighlight = char:FindFirstChild("ESPHighlight")
        if oldHighlight then
            oldHighlight:Destroy()
        end
        
        local oldHead = char:FindFirstChild("Head")
        if oldHead then
            local oldBBG = oldHead:FindFirstChild("VidaBBG")
            if oldBBG then
                oldBBG:Destroy()
            end
        end
        
        if espAtivo then
            local highlight = Instance.new("Highlight")
            highlight.Name = "ESPHighlight"
            highlight.FillColor = Color3.fromRGB(140, 60, 255)
            highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
            highlight.FillTransparency = 0.5
            highlight.OutlineTransparency = 0
            highlight.Parent = char
        end
        
        if espVidaAtivo then
            local head = char:FindFirstChild("Head")
            if head then
                local bbg = Instance.new("BillboardGui")
                bbg.Name = "VidaBBG"
                bbg.AlwaysOnTop = true
                bbg.Size = UDim2.new(0, 60, 0, 25)
                bbg.StudsOffset = Vector3.new(0, 3, 0)
                bbg.Parent = head
                
                local background = Instance.new("Frame")
                background.Name = "Background"
                background.Size = UDim2.new(1, 0, 1, 0)
                background.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
                background.BackgroundTransparency = 0.3
                background.BorderSizePixel = 0
                background.Parent = bbg
                
                local bgCorner = Instance.new("UICorner")
                bgCorner.CornerRadius = UDim.new(0, 4)
                bgCorner.Parent = background
                
                local label = Instance.new("TextLabel")
                label.Name = "Label"
                label.Size = UDim2.new(1, 0, 1, 0)
                label.BackgroundTransparency = 1
                label.TextSize = 14
                label.Font = Enum.Font.GothamBold
                label.TextColor3 = Color3.fromRGB(255, 255, 255)
                label.TextStrokeTransparency = 0.5
                label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                label.Parent = bbg
            end
        end
    end
    
    local function MonitorPlayer()
        local char = player.Character
        if char then
            ApplyToCharacter(char)
            
            local humanoid = char:FindFirstChildOfClass("Humanoid")
            if humanoid then
                humanoid.Died:Connect(function()
                    local newCharConn
                    newCharConn = player.CharacterAdded:Connect(function(newChar)
                        newCharConn:Disconnect()
                        task.wait(0.5)
                        ApplyToCharacter(newChar)
                        MonitorPlayer()
                    end)
                end)
            end
        else
            local charConn
            charConn = player.CharacterAdded:Connect(function(newChar)
                charConn:Disconnect()
                task.wait(0.5)
                ApplyToCharacter(newChar)
                MonitorPlayer()
            end)
        end
    end
    
    MonitorPlayer()
end

local function RemoveESPFromPlayer(player)
    if player == LocalPlayer then return end
    
    local character = player.Character
    if character then
        local highlight = character:FindFirstChild("ESPHighlight")
        if highlight then
            highlight:Destroy()
        end
        
        local head = character:FindFirstChild("Head")
        if head then
            local bbg = head:FindFirstChild("VidaBBG")
            if bbg then
                bbg:Destroy()
            end
        end
    end
end

local function StartESP()
    for _, conn in ipairs(espConnections) do
        pcall(function() conn:Disconnect() end)
    end
    espConnections = {}
    
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            ApplyESPToPlayer(player)
        end
    end
    
    local playerAddedConn = Players.PlayerAdded:Connect(function(player)
        ApplyESPToPlayer(player)
    end)
    table.insert(espConnections, playerAddedConn)
    
    local playerRemovingConn = Players.PlayerRemoving:Connect(function(player)
        RemoveESPFromPlayer(player)
    end)
    table.insert(espConnections, playerRemovingConn)
    
    local heartbeatConn = RunService.Heartbeat:Connect(function()
        if espVidaAtivo then
            for _, player in ipairs(Players:GetPlayers()) do
                if player ~= LocalPlayer and player.Character then
                    local head = player.Character:FindFirstChild("Head")
                    local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
                    
                    if head and humanoid then
                        local bbg = head:FindFirstChild("VidaBBG")
                        if bbg and bbg:FindFirstChild("Label") then
                            local healthPercent = math.floor((humanoid.Health / humanoid.MaxHealth) * 100)
                            bbg.Label.Text = healthPercent .. "%"
                            
                            if healthPercent > 70 then
                                bbg.Label.TextColor3 = Color3.fromRGB(0, 255, 0)
                            elseif healthPercent > 30 then
                                bbg.Label.TextColor3 = Color3.fromRGB(255, 255, 0)
                            else
                                bbg.Label.TextColor3 = Color3.fromRGB(255, 0, 0)
                            end
                        end
                    end
                end
            end
        end
    end)
    table.insert(espConnections, heartbeatConn)
end

local function StopESP()
    for _, conn in ipairs(espConnections) do
        pcall(function() conn:Disconnect() end)
    end
    espConnections = {}
    
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local highlight = player.Character:FindFirstChild("ESPHighlight")
            if highlight then
                highlight:Destroy()
            end
            
            local head = player.Character:FindFirstChild("Head")
            if head then
                local bbg = head:FindFirstChild("VidaBBG")
                if bbg then
                    bbg:Destroy()
                end
            end
        end
    end
end

local function InitializeInvisibility()
    local player = LocalPlayer
    local char = player.Character or player.CharacterAdded:Wait()
    local invisOn = false
    local charAddedConnection
    local currentSeat = nil
    local invis_transparency = 0.75
    local voidLevelYThreshold = -50
    
    local function setCharacterTransparency(transparency)
        pcall(function()
            local character = player.Character
            if character then
                for _, part in pairs(character:GetDescendants()) do
                    if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                        part.Transparency = transparency
                    end
                end
            end
        end)
    end
    
    local function ForceCleanup()
        pcall(function()
            if currentSeat and currentSeat.Parent then
                currentSeat:Destroy()
            end
            currentSeat = nil
            
            for _, obj in pairs(workspace:GetChildren()) do
                if obj.Name == "CAI_InvisChair" then
                    obj:Destroy()
                end
            end
            
            setCharacterTransparency(0)
            
            local character = player.Character
            if character then
                local humanoid = character:FindFirstChildOfClass("Humanoid")
                if humanoid then
                    humanoid.Sit = false
                    humanoid:ChangeState(Enum.HumanoidStateType.Running)
                end
            end
        end)
    end
    
    local function EnableInvis()
        if invisOn then return end
        invisOn = true
        
        ForceCleanup()
        
        local character = player.Character
        if not character then return end
        
        local hrp = character:FindFirstChild("HumanoidRootPart")
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if not hrp or not humanoid then return end
        
        local savedPos = hrp.CFrame
        setCharacterTransparency(invis_transparency)
        task.wait(0.05)
        
        local camera = workspace.CurrentCamera
        local oldCameraType = camera.CameraType
        local oldCameraCFrame = camera.CFrame
        
        camera.CameraType = Enum.CameraType.Scriptable
        camera.CFrame = oldCameraCFrame
        
        local underMapPos = Vector3.new(hrp.Position.X, -30, hrp.Position.Z)
        character:MoveTo(underMapPos)
        task.wait(0.12)
        
        if hrp.Position.Y < voidLevelYThreshold then
            hrp.CFrame = savedPos
            invisOn = false
            setCharacterTransparency(0)
            camera.CameraType = oldCameraType
            return
        end
        
        local Seat = Instance.new("Seat")
        Seat.Name = "CAI_InvisChair"
        Seat.Size = Vector3.new(2, 0.2, 2)
        Seat.Transparency = 1
        Seat.CanCollide = false
        Seat.Anchored = false
        Seat.Parent = workspace
        Seat.CFrame = hrp.CFrame
        currentSeat = Seat
        
        local torso = character:FindFirstChild("Torso") or character:FindFirstChild("UpperTorso")
        if not torso then
            ForceCleanup()
            invisOn = false
            camera.CameraType = oldCameraType
            return
        end
        
        local Weld = Instance.new("Weld")
        Weld.Part0 = Seat
        Weld.Part1 = torso
        Weld.Parent = Seat
        
        task.wait(0.05)
        Seat.CFrame = savedPos
        task.wait(0.03)
        
        humanoid:ChangeState(Enum.HumanoidStateType.Seated)
        camera.CameraType = oldCameraType
    end
    
    local function DisableInvis()
        if not invisOn then return end
        invisOn = false
        ForceCleanup()
    end
    
    charAddedConnection = player.CharacterAdded:Connect(function(newChar)
        char = newChar
        invisOn = false
        ForceCleanup()
    end)
    
    local function FullDisable()
        if charAddedConnection then
            charAddedConnection:Disconnect()
            charAddedConnection = nil
        end
        
        ForceCleanup()
        invisOn = false
    end
    
    return {
        Enable = EnableInvis,
        Disable = DisableInvis,
        FullDisable = FullDisable,
        IsActive = function() return invisOn end
    }
end

local function GetVehicle()
    local char = LocalPlayer.Character
    if not char then return nil end
    
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum then return nil end
    
    local seat = hum.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        return seat.Parent
    end
    
    return nil
end

local function applyXRay(part)
    if not part:IsA("BasePart") or part:IsA("Terrain") then return end
    if part.Name == "Baseplate" or part.Name == "Base" then return end
    
    for _, player in pairs(Players:GetPlayers()) do
        if player.Character and part:IsDescendantOf(player.Character) then return end
    end

    if not originalTransparencies[part] then
        originalTransparencies[part] = part.Transparency
    end
    part.Transparency = 0.7
end

local function UpdateJumpPower()
    local calculatedPower = 50
    
    if velocidadeGlobal > 16 and velocidadeGlobal <= 100 then
        local progresso = (velocidadeGlobal - 16) / (100 - 16)
        calculatedPower = 50 + (progresso * 50)
    elseif velocidadeGlobal > 100 then
        local extra = (velocidadeGlobal - 100) * 0.1
        calculatedPower = 100 + extra
        if calculatedPower > MAX_JUMP_POWER then
            calculatedPower = MAX_JUMP_POWER
        end
    end
    
    jumpPowerValue = calculatedPower
    jumpHeightValue = calculatedPower / 7.142857
    
    if infiniteJumpEnabled and LocalPlayer.Character then
        local char = LocalPlayer.Character
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then
            if hum:FindFirstChild("JumpPower") then
                hum.JumpPower = jumpPowerValue
            elseif hum:FindFirstChild("JumpHeight") then
                hum.JumpHeight = jumpHeightValue
            end
        end
    end
    
    return jumpPowerValue
end

local function StartInfiniteJump()
    if jumpConnection then
        jumpConnection:Disconnect()
    end
    
    jumpConnection = UIS.JumpRequest:Connect(function()
        if infiniteJumpEnabled and LocalPlayer.Character then
            local char = LocalPlayer.Character
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then
                hum:ChangeState(Enum.HumanoidStateType.Jumping)
            end
        end
    end)
    
    UpdateJumpPower()
end

local function StopInfiniteJump()
    if jumpConnection then
        jumpConnection:Disconnect()
        jumpConnection = nil
    end
    
    if LocalPlayer.Character then
        local char = LocalPlayer.Character
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then
            if hum:FindFirstChild("JumpPower") then
                hum.JumpPower = 50
            elseif hum:FindFirstChild("JumpHeight") then
                hum.JumpHeight = 7.2
            end
        end
    end
end

local function StartFly()
    for _, conn in pairs(flyConnections) do
        if conn then conn:Disconnect() end
    end
    flyConnections = {}
    
    flyConnections.main = RunService.Stepped:Connect(function()
        local char = LocalPlayer.Character
        if not char then return end
        
        local hrp = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        
        if not hrp or not hum then return end
        
        if flyState then
            hum.PlatformStand = true
            
            if not hrp:FindFirstChild("FlyLV") then
                FlyAtt = Instance.new("Attachment", hrp)
                FlyAtt.Name = "FlyAtt"
                
                FlyLV = Instance.new("LinearVelocity", hrp)
                FlyLV.Name = "FlyLV"
                FlyLV.Attachment0 = FlyAtt
                FlyLV.MaxForce = math.huge
                
                FlyAV = Instance.new("AngularVelocity", hrp)
                FlyAV.Name = "FlyAV"
                FlyAV.Attachment0 = FlyAtt
                FlyAV.MaxTorque = math.huge
            end
            
            local move = hum.MoveDirection
            local cam = workspace.CurrentCamera
            
            if move.Magnitude > 0 then
                local moveVec = move
                if math.abs(cam.CFrame.LookVector.Y) > 0.1 then
                    moveVec = (move + Vector3.new(0, cam.CFrame.LookVector.Y * 1.5, 0)).Unit
                end
                FlyLV.VectorVelocity = moveVec * velocidadeGlobal
            else
                FlyLV.VectorVelocity = Vector3.zero
            end
            
            FlyAV.AngularVelocity = Vector3.zero
            
            hrp.CFrame = CFrame.new(hrp.Position, hrp.Position + cam.CFrame.LookVector)
        else
            hum.PlatformStand = false
            if hrp:FindFirstChild("FlyLV") then
                hrp.FlyLV:Destroy()
                hrp.FlyAV:Destroy()
                hrp.FlyAtt:Destroy()
                FlyLV, FlyAV, FlyAtt = nil, nil, nil
            end
        end
    end)
end

local function StopFly()
    for _, conn in pairs(flyConnections) do
        if conn then conn:Disconnect() end
    end
    flyConnections = {}
    
    local char = LocalPlayer.Character
    if char then
        local hrp = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        
        if hrp and hrp:FindFirstChild("FlyLV") then
            hrp.FlyLV:Destroy()
            hrp.FlyAV:Destroy()
            hrp.FlyAtt:Destroy()
        end
        
        if hum then
            hum.PlatformStand = false
        end
    end
    
    FlyTrack = nil
    FlyLV, FlyAV, FlyAtt = nil, nil, nil
end

local function StartTouchFling()
    if touchFlingThread then
        touchFlingAtivo = false
        task.wait(0.1)
    end
    
    touchFlingAtivo = true
    touchFlingThread = coroutine.create(function()
        local lp = LocalPlayer
        local c, hrp, vel, movel = nil, nil, nil, 0.1
        
        while touchFlingAtivo do
            RunService.Heartbeat:Wait()
            c = lp.Character
            hrp = c and c:FindFirstChild("HumanoidRootPart")
            
            if hrp then
                local jogadorProximo = false
                for _, player in pairs(Players:GetPlayers()) do
                    if player ~= lp and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                        local distancia = (hrp.Position - player.Character.HumanoidRootPart.Position).Magnitude
                        if distancia <= 10 then
                            jogadorProximo = true
                            break
                        end
                    end
                end
                
                if jogadorProximo then
                    vel = hrp.Velocity
                    hrp.Velocity = vel * 10000 + Vector3.new(0, 10000, 0)
                    RunService.RenderStepped:Wait()
                    hrp.Velocity = vel
                    RunService.Stepped:Wait()
                    hrp.Velocity = vel + Vector3.new(0, movel, 0)
                    movel = -movel
                end
            end
        end
    end)
    
    coroutine.resume(touchFlingThread)
end

local function StopTouchFling()
    touchFlingAtivo = false
    touchFlingThread = nil
    
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        LocalPlayer.Character.HumanoidRootPart.Velocity = Vector3.zero
    end
end

local function IsSafePosition(position)
    if not position then return false end
    
    local parts = Workspace:FindPartsInRegion3WithIgnoreList(
        Region3.new(position - Vector3.new(2, 2, 2), position + Vector3.new(2, 2, 2)),
        {LocalPlayer.Character},
        10
    )
    
    return #parts < 3
end

local function FindSafePosition(currentPos)
    if IsSafePosition(currentPos) then
        return currentPos
    end
    
    for i = 1, 10 do
        local testPos = currentPos + Vector3.new(
            math.random(-5, 5),
            math.random(-2, 2),
            math.random(-5, 5)
        )
        
        if IsSafePosition(testPos) then
            return testPos
        end
    end
    
    return currentPos + Vector3.new(0, 5, 0)
end

local function DisableNoclipSafely()
    local char = LocalPlayer.Character
    if not char then return end
    
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    
    if not IsSafePosition(hrp.Position) then
        local safePos = FindSafePosition(hrp.Position)
        hrp.CFrame = CFrame.new(safePos)
        task.wait(0.1)
    end
    
    for _, part in pairs(char:GetDescendants()) do
        if part:IsA("BasePart") then
            part.CanCollide = true
        end
    end
end

-- Movement
Janela:CreateLabel("Movement")

Janela:CreateSlider("Master Speed Control", 16, 1000, 16, function(v)
    velocidadeGlobal = v
    if infiniteJumpEnabled then
        UpdateJumpPower()
    end
end)

Janela:CreateToggle("Speed Hack", false, function(state)
    velocidadeAtivo = state
end)

Janela:CreateToggle("Infinite Jump", false, function(state)
    infiniteJumpEnabled = state
    if state then
        StartInfiniteJump()
    else
        StopInfiniteJump()
    end
end)

Janela:CreateToggle("Flight Mode", false, function(state)
    flyState = state
    if state then
        if FlyTrack then 
            FlyTrack:Stop()
            FlyTrack = nil
        end
        
        local char = LocalPlayer.Character
        if char then
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then
                pcall(function()
                    local anim = Instance.new("Animation")
                    anim.AnimationId = "rbxassetid://" .. (hum.RigType == Enum.HumanoidRigType.R6 and 130025294780390 or 121812367375506)
                    FlyTrack = hum:LoadAnimation(anim)
                    FlyTrack.Priority = Enum.AnimationPriority.Action4
                    FlyTrack:Play()
                end)
            end
        end
        
        StartFly()
    else
        StopFly()
    end
end)

Janela:CreateToggle("Vehicle Fly", false, function(state)
    flyCarAtivo = state
    if not state then
        local char = LocalPlayer.Character
        if char then
            local root = char:FindFirstChild("HumanoidRootPart")
            if root then
                if root:FindFirstChild("StableBV") then root.StableBV:Destroy() end
                if root:FindFirstChild("StableBG") then root.StableBG:Destroy() end
            end
            
            local vehicle = GetVehicle()
            if vehicle then
                for _, part in pairs(vehicle:GetDescendants()) do
                    if part:IsA("BasePart") then
                        if part:FindFirstChild("StableBV") then part.StableBV:Destroy() end
                        if part:FindFirstChild("StableBG") then part.StableBG:Destroy() end
                    end
                end
            end
        end
    end
end)

Janela:CreateToggle("Wall Pass (Noclip)", false, function(state)
    local oldState = noclipAtivo
    noclipAtivo = state
    
    if not state and oldState then
        DisableNoclipSafely()
    end
end)

-- Combat
Janela:CreateLabel("Combat")

-- Slider controla a PRECISÃO DO AIMBOT (20 = suave, 200 = cirúrgico)
Janela:CreateSlider("Aimbot Precision", 20, 200, 200, function(valor)
    precisaoGlobal = valor
    AtualizarForcaAimbot(valor)
    AtualizarFOV(valor)
    
    -- Se o fove estiver ativo, aplica o novo FOV
    if foveAtivo and Camera then
        Camera.FieldOfView = fovAtual
    end
    
    -- A força do aimbot já foi atualizada por AtualizarForcaAimbot
end)

-- AIMBOT CONTROLADO PELO SLIDER
Janela:CreateToggle("Silent Aim", false, function(state)
    aimbotAtivo = state
    if state then
        -- Atualiza a força com a precisão atual antes de iniciar
        AtualizarForcaAimbot(precisaoGlobal)
        StartAimbot()
    else
        StopAimbot()
    end
end)

-- FOVE - Controla apenas o FOV (independente)
Janela:CreateToggle("Fove (Field of View)", false, function(state)
    foveAtivo = state
    if state then
        StartFove()
    else
        StopFove()
    end
end)

Janela:CreateToggle("Ghost Mode / Invisible", false, function(state)
    invisivelAOLAtivo = state
    if state then
        if invisivelModule then
            invisivelModule.Disable()
        end
        invisivelModule = InitializeInvisibility()
        invisivelModule.Enable()
    else
        if invisivelModule then
            invisivelModule.Disable()
        end
    end
end)

Janela:CreateToggle("Aggressive Fling", false, function(state)
    flingAtivo = state
    if state then
        StartTouchFling()
    else
        StopTouchFling()
    end
end)

Janela:CreateToggle("Anti-Fling Security", false, function(state)
    antiFlingAtivo = state
    if state then
        conexaoAntiFling = RunService.Stepped:Connect(function()
            if not antiFlingAtivo or not LocalPlayer.Character then return end
            for _, p in pairs(LocalPlayer.Character:GetChildren()) do
                if p:IsA("BasePart") and (p.Velocity.Magnitude > 70 or p.RotVelocity.Magnitude > 70) then
                    p.Velocity, p.RotVelocity = Vector3.zero, Vector3.zero
                end
            end
        end)
    elseif conexaoAntiFling then
        conexaoAntiFling:Disconnect()
    end
end)

-- Visuals
Janela:CreateLabel("Visuals")

Janela:CreateToggle("Player Boxes (ESP)", false, function(state)
    espAtivo = state
    if state or espVidaAtivo then
        StartESP()
    else
        StopESP()
    end
end)

Janela:CreateToggle("Health Bar Overlays", false, function(state)
    espVidaAtivo = state
    if state or espAtivo then
        StartESP()
    else
        StopESP()
    end
end)

Janela:CreateToggle("X-Ray Vision", false, function(state)
    xrayAtivo = state
    if state then
        for _, obj in pairs(Workspace:GetDescendants()) do
            applyXRay(obj)
        end
        
        conexaoXrayDescendant = Workspace.DescendantAdded:Connect(function(desc)
            task.wait(0.1)
            if xrayAtivo then applyXRay(desc) end
        end)
    else
        if conexaoXrayDescendant then
            conexaoXrayDescendant:Disconnect()
        end
        for part, originalValue in pairs(originalTransparencies) do
            pcall(function()
                if part and part.Parent then
                    part.Transparency = originalValue
                end
            end)
        end
        originalTransparencies = {}
    end
end)

-- Utility / Farm
Janela:CreateLabel("Utility / Farm")

Janela:CreateToggle("Auto Interact", false, function(state)
    autoInteragirAtivo = state
    if state then
        if conexaoAutoInteragir then conexaoAutoInteragir:Disconnect() end
        promptsInteragidos = {}
        
        local function encontrarProximityPrompts()
            local char = LocalPlayer.Character
            if not char then return {} end
            
            local hrp = char:FindFirstChild("HumanoidRootPart")
            if not hrp then return {} end
            
            local charPos = hrp.Position
            local promptsProximos = {}
            local count = 0
            
            for _, obj in pairs(Workspace:GetDescendants()) do
                if count > 50 then break end
                
                if obj:IsA("ProximityPrompt") and obj.Enabled then
                    local parent = obj.Parent
                    if parent and parent:IsA("BasePart") then
                        local distancia = (charPos - parent.Position).Magnitude
                        if distancia <= DISTANCIA_MAXIMA then
                            table.insert(promptsProximos, {
                                prompt = obj,
                                distancia = distancia
                            })
                            count = count + 1
                        end
                    end
                end
            end
            
            table.sort(promptsProximos, function(a, b)
                return a.distancia < b.distancia
            end)
            
            return promptsProximos
        end
        
        conexaoAutoInteragir = RunService.Heartbeat:Connect(function()
            if not autoInteragirAtivo then return end
            
            local tempoAtual = tick()
            
            if tempoAtual - autoInteractTick < AUTO_INTERACT_INTERVAL then
                return
            end
            autoInteractTick = tempoAtual
            
            local promptsProximos = encontrarProximityPrompts()
            
            for _, info in ipairs(promptsProximos) do
                local prompt = info.prompt
                local ultimaVez = promptsInteragidos[prompt] or 0
                
                if tempoAtual - ultimaVez >= COOLDOWN_INTERACAO then
                    local success = pcall(function()
                        if FORCAR_DISTANCIA then
                            local distOriginal = prompt.MaxActivationDistance
                            prompt.MaxActivationDistance = DISTANCIA_MAXIMA
                            fireproximityprompt(prompt)
                            prompt.MaxActivationDistance = distOriginal
                        else
                            fireproximityprompt(prompt)
                        end
                    end)
                    
                    if success then
                        promptsInteragidos[prompt] = tempoAtual
                    end
                    
                    task.wait(0.05)
                end
            end
        end)
    else
        if conexaoAutoInteragir then
            conexaoAutoInteragir:Disconnect()
            conexaoAutoInteragir = nil
        end
        promptsInteragidos = {}
    end
end)

Janela:CreateButton("Limpar Lag", function()
    for _, v in pairs(game:GetDescendants()) do
        if v:IsA("BasePart") then v.Material = Enum.Material.SmoothPlastic end
        if v:IsA("Decal") then v:Destroy() end
    end
end)

RunService.RenderStepped:Connect(function()
    if flyCarAtivo then
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local vehicle = GetVehicle()

        if vehicle and hum and hum.SeatPart then
            local seat = hum.SeatPart
            local target = vehicle.PrimaryPart or seat
            
            if not target or not target:IsA("BasePart") then
                target = seat
            end
            
            local cam = workspace.CurrentCamera

            local bv = target:FindFirstChild("StableBV") or Instance.new("BodyVelocity")
            if not bv.Parent then
                bv.Name = "StableBV"
                bv.Parent = target
            end
            bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)

            local bg = target:FindFirstChild("StableBG") or Instance.new("BodyGyro")
            if not bg.Parent then
                bg.Name = "StableBG"
                bg.Parent = target
            end
            bg.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
            bg.P = 9e4
            bg.D = 500

            local look = cam.CFrame.LookVector
            bg.CFrame = CFrame.new(target.Position, target.Position + Vector3.new(look.X, 0, look.Z))

            if hum.MoveDirection.Magnitude > 0 then
                bv.Velocity = cam.CFrame.LookVector * velocidadeGlobal
            else
                bv.Velocity = Vector3.new(0, 0, 0)
            end

            for _, part in pairs(vehicle:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = true
                    part.CustomPhysicalProperties = PhysicalProperties.new(0.7, 0.3, 0.5)
                end
            end
            
            hum.Sit = true
            
        elseif not vehicle and flyCarAtivo then
            local root = char and char:FindFirstChild("HumanoidRootPart")
            if root and hum then
                local cam = workspace.CurrentCamera
                
                local bv = root:FindFirstChild("StableBV") or Instance.new("BodyVelocity")
                if not bv.Parent then
                    bv.Name = "StableBV"
                    bv.Parent = root
                end
                bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                
                local bg = root:FindFirstChild("StableBG") or Instance.new("BodyGyro")
                if not bg.Parent then
                    bg.Name = "StableBG"
                    bg.Parent = root
                end
                bg.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
                bg.P = 9e4
                
                local look = cam.CFrame.LookVector
                bg.CFrame = CFrame.new(root.Position, root.Position + Vector3.new(look.X, 0, look.Z))
                
                if hum.MoveDirection.Magnitude > 0 then
                    bv.Velocity = cam.CFrame.LookVector * velocidadeGlobal
                else
                    bv.Velocity = Vector3.new(0, 0, 0)
                end
                
                root.CanCollide = true
            end
        end
    end
end)

RunService.Heartbeat:Connect(function()
    if velocidadeAtivo and LocalPlayer.Character then
        local hrp = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        
        if hrp and hum then
            local moveDir = hum.MoveDirection
            if moveDir.Magnitude > 0 then
                hrp.Velocity = Vector3.new(
                    moveDir.X * velocidadeGlobal,
                    hrp.Velocity.Y,
                    moveDir.Z * velocidadeGlobal
                )
                
                hrp.CFrame = hrp.CFrame + (moveDir * (velocidadeGlobal / 100))
            end
        end
    end
end)

RunService.Stepped:Connect(function()
    if noclipAtivo and LocalPlayer.Character then
        for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
            if part:IsA("BasePart") then 
                part.CanCollide = false 
            end
        end
    end
end)

LocalPlayer.CharacterAdded:Connect(function(char)
    task.wait(0.5)
    
    local hum = char:WaitForChild("Humanoid")
    
    if infiniteJumpEnabled then
        if hum:FindFirstChild("JumpPower") then
            hum.JumpPower = jumpPowerValue
        elseif hum:FindFirstChild("JumpHeight") then
            hum.JumpHeight = jumpHeightValue
        end
    end
    
    if infiniteJumpEnabled then
        if hum:FindFirstChild("JumpPower") then
            hum:GetPropertyChangedSignal("JumpPower"):Connect(function()
                if infiniteJumpEnabled then
                    task.wait()
                    hum.JumpPower = jumpPowerValue
                end
            end)
        end
        
        if hum:FindFirstChild("JumpHeight") then
            hum:GetPropertyChangedSignal("JumpHeight"):Connect(function()
                if infiniteJumpEnabled then
                    task.wait()
                    hum.JumpHeight = jumpHeightValue
                end
            end)
        end
    end
    
    if flingAtivo and touchFlingAtivo == false then
        task.wait(1)
        StartTouchFling()
    end
    
    if foveAtivo then
        task.wait(1)
        Camera.FieldOfView = fovAtual
    end
    
    if espAtivo or espVidaAtivo then
        task.wait(1)
        StartESP()
    end
end)

Janela:CreateLabel("©️ ROXYX")