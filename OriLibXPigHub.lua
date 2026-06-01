-- 1. ORION UI LIBRARY'Nİ İNTERNETTEN ÇEKİYORUZ
local OrionLib = loadstring(game:HttpGet(('https://raw.githubusercontent.com/shlexware/Orion/main/source')))()

-- 2. ANA PENCEREYİ OLUŞTURUYORUZ
local Window = OrionLib:MakeWindow({
    Name = "Pigeon Hub | V1 Orion Sürümü", 
    HidePremium = true, 
    SaveConfig = false, 
    IntroText = "Pigeon Hub Yükleniyor..."
})

-- --- GEREKLİ SERVİSLER VE DEĞİŞKENLER ---
local P, R, U = game:GetService("Players"), game:GetService("RunService"), game:GetService("UserInputService")
local LP = P.LocalPlayer
local fly, spd, nc, ij, hb = false, 60, false, false, false
local ch, hrp, hum, bv, bg, con

local function sub(c) if not c then return end ch = c hrp = c:WaitForChild("HumanoidRootPart", 5) hum = c:WaitForChild("Humanoid", 5) end
if LP.Character then sub(LP.Character) end
LP.CharacterAdded:Connect(function(c) task.wait(0.3) sub(c) fly = false end)

-- --- FONSİYONLAR (FLY, NOCLIP, INF JUMP) ---
local function sFly()
    if fly or not LP.Character then return end sub(LP.Character) if not hrp or not hum then return end
    fly, hum.PlatformStand = true, true
    bv = Instance.new("BodyVelocity", hrp) bv.MaxForce = Vector3.new(1e5, 1e5, 1e5) bv.Velocity = Vector3.zero
    bg = Instance.new("BodyGyro", hrp) bg.MaxTorque = Vector3.new(1e5, 1e5, 1e5) bg.CFrame = hrp.CFrame
    con = R.RenderStepped:Connect(function()
        if not fly or not hrp or not hum then return end local cam = workspace.CurrentCamera if not cam then return end local mv = Vector3.zero
        if hum.MoveDirection.Magnitude > 0 then local lm = cam.CFrame:VectorToObjectSpace(hum.MoveDirection) mv = (cam.CFrame.RightVector * lm.X) - (cam.CFrame.LookVector * lm.Z) end
        if U:IsKeyDown(Enum.KeyCode.Space) then mv = mv + Vector3.new(0, 1, 0) end
        if U:IsKeyDown(Enum.KeyCode.LeftShift) then mv = mv - Vector3.new(0, 1, 0) end
        bv.Velocity = mv.Magnitude > 0 and mv.Unit * spd or Vector3.zero bg.CFrame = cam.CFrame
    end)
end

local function eFly() if not fly then return end fly = false if con then con:Disconnect() end if bv then bv:Destroy() end if bg then bg:Destroy() end if hum then hum.PlatformStand = false end end

R.Stepped:Connect(function() if nc and LP.Character then for _, p in pairs(LP.Character:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide = false end end end end)
U.JumpRequest:Connect(function() if ij and LP.Character then local h = LP.Character:FindFirstChildOfClass("Humanoid") if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end end end)

task.spawn(function()
    while true do task.wait(1)
        for _, p in pairs(P:GetPlayers()) do
            if p ~= LP and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                local r = p.Character.HumanoidRootPart
                if hb then r.Size = Vector3.new(10, 10, 10) r.Transparency = 0.7 r.BrickColor = BrickColor.new("Really blue") r.Material = Enum.Material.Neon r.CanCollide = false
                else if r.Size ~= Vector3.new(2, 2, 1) then r.Size = Vector3.new(2, 2, 1) r.Transparency = 1 r.CanCollide = true end end
            end
        end
    end
end)

-- --- ORION MENÜ TABLARI VE ÖZELLİKLERİ ---

-- Ana Kategori sekmesi açıyoruz
local MainTab = Window:MakeTab({
    Name = "Karakter",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})

-- Fly Toggle
MainTab:AddToggle({
    Name = "Fly (Uçma)",
    Default = false,
    Callback = function(Value)
        if Value then sFly() else eFly() end
    end
})

-- Noclip Toggle
MainTab:AddToggle({
    Name = "Noclip (Duvarlardan Geçme)",
    Default = false,
    Callback = function(Value)
        nc = Value
    end
})

-- Inf Jump Toggle
MainTab:AddToggle({
    Name = "Infinite Jump (Sonsuz Zıplama)",
    Default = false,
    Callback = function(Value)
        ij = Value
    end
})

-- Hitbox Tabı (Farklı kategoride dursun diye ayrı sekme yaptım)
local CombatTab = Window:MakeTab({
    Name = "Savaş / Hitbox",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})

-- Hitbox Toggle
CombatTab:AddToggle({
    Name = "Hitbox Genişletici (10x10)",
    Default = false,
    Callback = function(Value)
        hb = Value
    end
})

-- ORION BAŞLATICI (Menünün ekrana pürüzsüz gelmesini sağlar)
OrionLib:Init()

