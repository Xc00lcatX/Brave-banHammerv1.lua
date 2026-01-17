-- Ban Hammer VISUAL - Brave Hub

local plr = game.Players.LocalPlayer
local char = plr.Character or plr.CharacterAdded:Wait()
local hum = char:WaitForChild("Humanoid")
local torso = char:FindFirstChild("UpperTorso") or char:WaitForChild("Torso")

-- ================= GUI =================
local gui = Instance.new("ScreenGui", plr.PlayerGui)
gui.Name = "BanHammerGUI"

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0,220,0,60)
frame.Position = UDim2.new(0,20,0,200)
frame.BackgroundColor3 = Color3.fromRGB(0,0,0)
frame.BorderColor3 = Color3.fromRGB(255,0,0)
frame.BorderSizePixel = 2
frame.Active = true
frame.Draggable = true

local button = Instance.new("TextButton", frame)
button.Size = UDim2.new(1,0,1,0)
button.Text = "BAN HAMMER : OFF"
button.Font = Enum.Font.SourceSansBold
button.TextSize = 18
button.TextColor3 = Color3.new(1,1,1)
button.BackgroundTransparency = 1

-- ================= STATE =================
local enabled = false
local tool
local weld

-- ================= FUNCTIONS =================
local function createHammer()
    tool = Instance.new("Tool")
    tool.Name = "BanHammer"
    tool.RequiresHandle = true
    tool.CanBeDropped = false

    local handle = Instance.new("Part")
    handle.Name = "Handle"
    handle.Size = Vector3.new(1,1,1)
    handle.CanCollide = false
    handle.Parent = tool

    -- Mesh del martillo (REEMPLAZA EL ID)
    local mesh = Instance.new("SpecialMesh", handle)
    mesh.MeshType = Enum.MeshType.FileMesh
    mesh.MeshId = "rbxassetid://"15548317357" -- pon aquí tu MeshId
    mesh.Scale = Vector3.new(2,2,2)

    -- Partículas rojas
    local particles = Instance.new("ParticleEmitter", handle)
    particles.Color = ColorSequence.new(Color3.fromRGB(255,0,0))
    particles.Rate = 30
    particles.Lifetime = NumberRange.new(0.3)
    particles.Speed = NumberRange.new(1,3)

    -- Sonido troll
    local sound = Instance.new("Sound", handle)
    sound.SoundId = "rbxassetid://9125586434" -- sonido troll ejemplo
    sound.Volume = 1

    -- Equipar en la espalda
    tool.Parent = char
    weld = Instance.new("WeldConstraint", handle)
    weld.Part0 = handle
    weld.Part1 = torso
    handle.CFrame = torso.CFrame * CFrame.new(0,0,1)

    -- Animación visual al click
    tool.Activated:Connect(function()
        sound:Play()
        handle.CFrame = handle.CFrame * CFrame.Angles(math.rad(60),0,0)
        task.wait(0.1)
        handle.CFrame = handle.CFrame * CFrame.Angles(math.rad(-60),0,0)
    end)
end

local function removeHammer()
    if tool then
        tool:Destroy()
        tool = nil
    end
end

-- ================= BUTTON =================
button.MouseButton1Click:Connect(function()
    enabled = not enabled
    if enabled then
        button.Text = "BAN HAMMER : ON"
        createHammer()
    else
        button.Text = "BAN HAMMER : OFF"
        removeHammer()
    end
end)
