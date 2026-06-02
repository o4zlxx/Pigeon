local P, R, U, C = game:GetService("Players"), game:GetService("RunService"), game:GetService("UserInputService"), game:GetService("CoreGui")
local LP = P.LocalPlayer
if C:FindFirstChild("PigeonBase") then C.PigeonBase:Destroy() end

local SG = Instance.new("ScreenGui", C) SG.Name = "PigeonBase" SG.ResetOnSpawn = false
local T = Instance.new("TextButton", SG) T.Text = "P" T.Size = UDim2.new(0, 40, 0, 40) T.Position = UDim2.new(0.1, 0, 0.1, 0) T.BackgroundColor3 = Color3.fromRGB(30, 30, 40) T.TextColor3 = Color3.fromRGB(255, 255, 255) T.Font = Enum.Font.SourceSansBold T.TextSize = 25 T.Draggable = true T.Active = true
Instance.new("UICorner", T).CornerRadius = UDim.new(0, 36)
local TS = Instance.new("UIStroke", T) TS.Thickness = 2 TS.Color = Color3.fromRGB(50, 255, 50) TS.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

local F = Instance.new("Frame", SG) F.Size = UDim2.new(0, 200, 0, 240) F.Position = UDim2.new(0.5, -100, 0.5, -120) F.BackgroundColor3 = Color3.fromRGB(30, 30, 35) F.Draggable = true F.Active = true
Instance.new("UICorner", F).CornerRadius = UDim.new(0, 8)
local FS = Instance.new("UIStroke", F) FS.Thickness = 2 FS.Color = Color3.fromRGB(50, 255, 50) FS.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

local H = Instance.new("TextLabel", F) H.Text = "    Pigeon Hub V2" H.Size = UDim2.new(1, 0, 0, 30) H.BackgroundColor3 = Color3.fromRGB(20, 20, 25) H.TextColor3 = Color3.fromRGB(50, 255, 50) H.Font = Enum.Font.SourceSansBold H.TextSize = 14 H.TextXAlignment = Enum.TextXAlignment.Left
Instance.new("UICorner", H).CornerRadius = UDim.new(0, 8)

local X = Instance.new("TextButton", F) X.Text = "X" X.Size = UDim2.new(0, 20, 0, 20) X.Position = UDim2.new(1, -25, 0, 5) X.BackgroundColor3 = Color3.fromRGB(180, 40, 40) X.TextColor3 = Color3.fromRGB(255, 255, 255) X.Font = Enum.Font.SourceSansBold
Instance.new("UICorner", X).CornerRadius = UDim.new(0, 4)

local B1 = Instance.new("TextButton", F) B1.Size = UDim2.new(0, 125, 0, 35) B1.Position = UDim2.new(0, 10, 0, 45) B1.BackgroundColor3 = Color3.fromRGB(40, 40, 45) B1.Text = "Fly : OFF" B1.TextColor3 = Color3.fromRGB(200, 200, 200) B1.Font = Enum.Font.SourceSansBold B1.TextSize = 14
Instance.new("UICorner", B1).CornerRadius = UDim.new(0, 6)

local SI = Instance.new("TextBox", F) SI.Size = UDim2.new(0, 45, 0, 35) SI.Position = UDim2.new(0, 145, 0, 45) SI.BackgroundColor3 = Color3.fromRGB(20, 20, 25) SI.Text = "60" SI.TextColor3 = Color3.fromRGB(50, 255, 50) SI.Font = Enum.Font.SourceSansBold SI.TextSize = 14 SI.ClearTextOnFocus = false
Instance.new("UICorner", SI).CornerRadius = UDim.new(0, 6)
local SIS = Instance.new("UIStroke", SI) SIS.Thickness = 1 SIS.Color = Color3.fromRGB(255, 255, 255) SIS.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

local fly, spd, ch, hrp, hum, bv, bg, con = false, 60
local function sub(c) if not c then return end ch = c hrp = c:WaitForChild("HumanoidRootPart", 5) hum = c:WaitForChild("Humanoid", 5) end
if LP.Character then sub(LP.Character) end
LP.CharacterAdded:Connect(function(c) task.wait(0.3) sub(c) fly = false B1.BackgroundColor3, B1.Text, B1.TextColor3 = Color3.fromRGB(40, 40, 45), "Fly : OFF", Color3.fromRGB(200, 200, 200) end)
SI.FocusLost:Connect(function() local n = tonumber(SI.Text) if n then spd = n else SI.Text = tostring(spd) end end)

local function sFly()
    if fly or not LP.Character then return end sub(LP.Character) if not hrp or not hum then return end
    fly, hum.PlatformStand = true, true
    B1.BackgroundColor3, B1.Text, B1.TextColor3 = Color3.fromRGB(50, 180, 50), "Fly : ON", Color3.fromRGB(255, 255, 255)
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

local function eFly() if not fly then return end fly = false B1.BackgroundColor3, B1.Text, B1.TextColor3 = Color3.fromRGB(40, 40, 45), "Fly : OFF", Color3.fromRGB(200, 200, 200) if con then con:Disconnect() end if bv then bv:Destroy() end if bg then bg:Destroy() end if hum then hum.PlatformStand = false end end
B1.MouseButton1Click:Connect(function() if fly then eFly() else sFly() end end)

local function cB(t, p)
    local b = Instance.new("TextButton", F) b.Size = UDim2.new(0, 180, 0, 35) b.Position = p b.BackgroundColor3 = Color3.fromRGB(40, 40, 45) b.Text = t .. " : OFF" b.TextColor3 = Color3.fromRGB(200, 200, 200) b.Font = Enum.Font.SourceSansBold b.TextSize = 14
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6) return b
end

local B2 = cB("Noclip", UDim2.new(0, 10, 0, 90)) local nc = false
B2.MouseButton1Click:Connect(function() nc = not nc B2.BackgroundColor3 = nc and Color3.fromRGB(50, 180, 50) or Color3.fromRGB(40, 40, 45) B2.Text = nc and "Noclip : ON" or "Noclip : OFF" B2.TextColor3 = nc and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(200, 200, 200) end)
R.Stepped:Connect(function() if nc and LP.Character then for _, p in pairs(LP.Character:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide = false end end end end)

local B3 = cB("Inf Jump", UDim2.new(0, 10, 0, 135)) local ij = false
B3.MouseButton1Click:Connect(function() ij = not ij B3.BackgroundColor3 = ij and Color3.fromRGB(50, 180, 50) or Color3.fromRGB(40, 40, 45) B3.Text = ij and "Inf Jump : ON" or "Inf Jump : OFF" B3.TextColor3 = ij and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(200, 200, 200) end)
U.JumpRequest:Connect(function() if ij and LP.Character then local h = LP.Character:FindFirstChildOfClass("Humanoid") if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end end end)

local B4 = cB("Hitbox", UDim2.new(0, 10, 0, 180)) local hb = false
B4.MouseButton1Click:Connect(function() hb = not hb B4.BackgroundColor3 = hb and Color3.fromRGB(50, 180, 50) or Color3.fromRGB(40, 40, 45) B4.Text = hb and "Hitbox : ON" or "Hitbox : OFF" B4.TextColor3 = hb and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(200, 200, 200) end)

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

T.MouseButton1Click:Connect(function() F.Visible = not F.Visible end)
X.MouseButton1Click:Connect(function() F.Visible = false end)

