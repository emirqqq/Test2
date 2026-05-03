-- // ELECTRON HUB v7.0 | SIRIUS TARZI PROFESYONEL TASARIM \\
-- // Local Lua Uyumlu, Scheduler Hatası Yok \\

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local Settings = {Fly=false, Speed=false, SpeedVal=100, Noclip=false, Invisible=false, Aimbot=false, ESP=false, Fullbright=false}
local CurrentColor = Color3.fromRGB(0, 195, 255)
local isAiming = false
local bVelocity, bGyro

if game.CoreGui:FindFirstChild("ElectronUI") then game.CoreGui:FindFirstChild("ElectronUI"):Destroy() end
local SG = Instance.new("ScreenGui") SG.Name="ElectronUI" SG.ResetOnSpawn=false SG.ZIndexBehavior=Enum.ZIndexBehavior.Sibling SG.Parent=game.CoreGui

-- ANA ARAYÜZ
local Main = Instance.new("Frame") Main.Size=UDim2.new(0, 580, 0, 340) Main.Position=UDim2.new(0.5, -290, 0.5, -170) Main.BackgroundColor3=Color3.fromRGB(10, 10, 12) Main.BorderSizePixel=0 Main.ClipsDescendants=true Main.Parent=SG
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 12)
local MS = Instance.new("UIStroke", Main) MS.Color=CurrentColor MS.Thickness=1 MS.Transparency=0.5

local Header = Instance.new("Frame") Header.Size=UDim2.new(1, 0, 0, 45) Header.BackgroundColor3=Color3.fromRGB(15, 15, 18) Header.BorderSizePixel=0 Header.Parent=Main
Instance.new("UICorner", Header).CornerRadius = UDim.new(0, 12)

local Tit = Instance.new("TextLabel") Tit.Size=UDim2.new(1, -60, 1, 0) Tit.Position=UDim2.new(0, 20, 0, 0) Tit.BackgroundTransparency=1 Tit.Text="ELECTRON" Tit.TextColor3=CurrentColor Tit.Font=Enum.Font.GothamBold Tit.TextSize=18 Tit.TextXAlignment=Enum.TextXAlignment.Left Tit.Parent=Header

local Tgl = Instance.new("TextButton") Tgl.Size=UDim2.new(0, 30, 0, 30) Tgl.Position=UDim2.new(1, -42, 0, 7) Tgl.BackgroundColor3=Color3.fromRGB(30, 30, 35) Tgl.BorderSizePixel=0 Tgl.Text="X" Tgl.TextColor3=Color3.fromRGB(150, 150, 150) Tgl.Font=Enum.Font.GothamBold Tgl.TextSize=14 Tgl.Parent=Header
Instance.new("UICorner", Tgl).CornerRadius = UDim.new(0, 6)
Tgl.MouseButton1Click:Connect(function() SG:Destroy() end)

local drg, dst, dsp
Header.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 then drg=true dst=i.Position dsp=Main.Position end end)
Header.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 then drg=false end end)
UIS.InputChanged:Connect(function(i) if drg and i.UserInputType==Enum.UserInputType.MouseMovement then local d=i.Position-dst Main.Position=UDim2.new(dsp.X.Scale,dsp.X.Offset+d.X,dsp.Y.Scale,dsp.Y.Offset+d.Y) end end)

-- İÇERİK ALANI
local Grid = Instance.new("Frame") Grid.Size=UDim2.new(1, -30, 1, -60) Grid.Position=UDim2.new(0, 15, 0, 55) Grid.BackgroundTransparency=1 Grid.Parent=Main
local GL = Instance.new("UIGridLayout", Grid) GL.CellSize=UDim2.new(0, 130, 0, 55) GL.CellPadding=UDim2.new(0, 15, 0, 15) GL.SortOrder=Enum.SortOrder.LayoutOrder

-- BUTON YAPICI
local function CreateBtn(text, order, color, callback)
    local F = Instance.new("Frame") F.Size=UDim2.new(1,0,1,0) F.BackgroundColor3=Color3.fromRGB(18, 18, 22) F.BorderSizePixel=0 F.Parent=Grid
    Instance.new("UICorner", F).CornerRadius = UDim.new(0, 8)
    local S = Instance.new("UIStroke", F) S.Color=color S.Thickness=1 S.Transparency=0.8
    
    local T = Instance.new("TextLabel") T.Size=UDim2.new(1, -10, 1, 0) T.Position=UDim2.new(0, 15, 0, 0) T.BackgroundTransparency=1 T.Text=text T.TextColor3=Color3.fromRGB(180, 180, 180) T.Font=Enum.Font.GothamSemibold T.TextSize=12 T.TextXAlignment=Enum.TextXAlignment.Left T.Parent=F
    
    local Btn = Instance.new("TextButton") Btn.Size=UDim2.new(1,0,1,0) Btn.BackgroundTransparency=1 Btn.Text="" Btn.Parent=F
    
    Btn.MouseEnter:Connect(function()
        TweenService:Create(F, TweenInfo.new(0.3, Enum.EasingStyle.Quint), {BackgroundColor3=Color3.fromRGB(25, 25, 30)}):Play()
        TweenService:Create(S, TweenInfo.new(0.3, Enum.EasingStyle.Quint), {Transparency=0.4, Color=color}):Play()
        TweenService:Create(T, TweenInfo.new(0.3, Enum.EasingStyle.Quint), {TextColor3=color}):Play()
    end)
    Btn.MouseLeave:Connect(function()
        TweenService:Create(F, TweenInfo.new(0.3, Enum.EasingStyle.Quint), {BackgroundColor3=Color3.fromRGB(18, 18, 22)}):Play()
        TweenService:Create(S, TweenInfo.new(0.3, Enum.EasingStyle.Quint), {Transparency=0.8, Color=color}):Play()
        TweenService:Create(T, TweenInfo.new(0.3, Enum.EasingStyle.Quint), {TextColor3=Color3.fromRGB(180, 180, 180)}):Play()
    end)
    
    Btn.MouseButton1Click:Connect(function()
        callback()
        if T.TextColor3 == Color3.fromRGB(180, 180, 180) then
            TweenService:Create(S, TweenInfo.new(0.4, Enum.EasingStyle.Quint), {Transparency=0, Color=color}):Play()
            TweenService:Create(F, TweenInfo.new(0.4, Enum.EasingStyle.Quint), {BackgroundColor3=Color3.fromRGB(25, 25, 30)}):Play()
            T.TextColor3 = color
        else
            TweenService:Create(S, TweenInfo.new(0.4, Enum.EasingStyle.Quint), {Transparency=0.8, Color=color}):Play()
            TweenService:Create(F, TweenInfo.new(0.4, Enum.EasingStyle.Quint), {BackgroundColor3=Color3.fromRGB(18, 18, 22)}):Play()
            T.TextColor3 = Color3.fromRGB(180, 180, 180)
        end
    end)
end

-- BUTONLARI EKLEME
CreateBtn("UÇMA (Fly)", 1, Color3.fromRGB(255, 80, 80), function() Settings.Fly = not Settings.Fly end)
CreateBtn("HIZLI KOŞU", 2, Color3.fromRGB(255, 170, 0), function() Settings.Speed = not Settings.Speed end)
CreateBtn("DUVARDAN GEÇME", 3, Color3.fromRGB(0, 170, 127), function() Settings.Noclip = not Settings.Noclip end)
CreateBtn("GÖRÜNMEZLİK", 4, Color3.fromRGB(140, 80, 220), function()
    Settings.Invisible = not Settings.Invisible
    for _, p in pairs(LocalPlayer.Character:GetDescendants()) do if p:IsA("BasePart") then p.Transparency=1 end if p:IsA("Decal") then p.Transparency=1 end end
    if LocalPlayer.Character:FindFirstChild("Head") then LocalPlayer.Character.Head.Transparency=0.5 end
end)
CreateBtn("AIMBOT (RMB)", 5, Color3.fromRGB(255, 50, 50), function() Settings.Aimbot = not Settings.Aimbot end)
CreateBtn("3D KUTU ESP", 6, Color3.fromRGB(255, 255, 50), function() Settings.ESP = not Settings.ESP end)
CreateBtn("GECE GÖRÜŞÜ", 7, Color3.fromRGB(100, 100, 255), function() Settings.Fullbright = not Settings.Fullbright end)

CreateBtn("SUNUCU DEĞİŞTİR", 9, Color3.fromRGB(100, 150, 255), function()
    local servers = {}
    for _, v in ipairs(game:GetService("HttpService"):JSONDecode(game:HttpGetAsync("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100")).data) do
        if type(v) == "table" and v.maxPlayers > v.playing and v.id ~= game.JobId then servers[1] = v.id break end
    end
    if servers[1] then game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, servers[1]) end
end)

CreateBtn("YENIDEN BAĞLAN", 10, Color3.fromRGB(80, 200, 120), function()
    game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
end)

CreateBtn("KENDİNİ KICKLE", 11, Color3.fromRGB(255, 50, 50), function() LocalPlayer:Kick("Electron Hub ile çıkış yapıldı.") end)

-- KOD ÇALIŞTIRMA ALANI
local BoxF = Instance.new("Frame") BoxF.Size=UDim2.new(1, -30, 0, 50) BoxF.Position=UDim2.new(0, 15, 1, -60) BoxF.BackgroundTransparency=1 BoxF.Parent=Main
local Box = Instance.new("TextBox") Box.Size=UDim2.new(0.75, -5, 0, 40) Box.BackgroundColor3=Color3.fromRGB(18, 18, 22) Box.BorderSizePixel=0 Box.Text="Kod buraya yazın..." Box.TextColor3=Color3.fromRGB(120, 120, 120) Box.Font=Enum.Font.Code Box.TextSize=12 Box.Parent=BoxF
Instance.new("UICorner", Box).CornerRadius = UDim.new(0, 6)
local RunB = Instance.new("TextButton") RunB.Size=UDim2.new(0.25, 0, 0, 40) RunB.Position=UDim2.new(0.75, 5, 0, 0) RunB.BackgroundColor3=CurrentColor RunB.BorderSizePixel=0 RunB.Text="ÇALIŞTIR" RunB.TextColor3=Color3.fromRGB(0,0,0) RunB.Font=Enum.Font.GothamBold RunB.TextSize=11 RunB.Parent=BoxF
Instance.new("UICorner", RunB).CornerRadius = UDim.new(0, 6)
RunB.MouseButton1Click:Connect(function() if Box.Text ~= "" and Box.Text ~= "Kod buraya yazın..." then loadstring(Box.Text)() end end)
Box.Focused:Connect(function() if Box.Text == "Kod buraya yazın..." then Box.Text = "" end end)
Box.FocusLost:Connect(function() if Box.Text == "" then Box.Text = "Kod buraya yazın..." end end)

-- SİSTEMLER
UIS.InputBegan:Connect(function(i, g) if g then return end if i.UserInputType==Enum.UserInputType.MouseButton2 then isAiming=true end end)
UIS.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton2 then isAiming=false end end)

spawn(function()
    while task.wait(0.1) do
        if not SG or not SG.Parent then break end
        if not LocalPlayer.Character then continue end
        local hrp = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        local hum = LocalPlayer.Character:FindFirstChild("Humanoid")
        if not hrp or not hum then continue end

        if Settings.Fly then
            if not bVelocity or not bVelocity.Parent then
                bVelocity=Instance.new("BodyVelocity",hrp) bVelocity.MaxForce=Vector3.new(math.huge,math.huge,math.huge) bVelocity.Velocity=Vector3.new(0,0,0)
                bGyro=Instance.new("BodyGyro",hrp) bGyro.MaxTorque=Vector3.new(9e9,9e9,9e9) bGyro.P=9e4
            end
            bGyro.CFrame=Camera.CFrame local dir=Vector3.new(0,0,0)
            if UIS:IsKeyDown(Enum.KeyCode.W) then dir=dir+Camera.CFrame.LookVector end
            if UIS:IsKeyDown(Enum.KeyCode.S) then dir=dir-Camera.CFrame.LookVector end
            if UIS:IsKeyDown(Enum.KeyCode.A) then dir=dir-Camera.CFrame.RightVector end
            if UIS:IsKeyDown(Enum.KeyCode.D) then dir=dir+Camera.CFrame.RightVector end
            if UIS:IsKeyDown(Enum.KeyCode.Space) then dir=dir+Vector3.new(0,1,0) end
            if UIS:IsKeyDown(Enum.KeyCode.LeftShift) then dir=dir-Vector3.new(0,1,0) end
            bVelocity.Velocity=dir*80 hum.PlatformStand=true
        else
            if bVelocity then bVelocity:Destroy() bVelocity=nil end
            if bGyro then bGyro:Destroy() bGyro=nil end
            if hum.PlatformStand then hum.PlatformStand=false end
        end

        hum.WalkSpeed = Settings.Speed and Settings.SpeedVal or 16

        if Settings.Noclip then
            for _, p in pairs(LocalPlayer.Character:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide=false end end
        end

        if Settings.Aimbot and isAiming then
            local cl=nil local ds=math.huge
            for _, p in pairs(Players:GetPlayers()) do
                if p~=LocalPlayer and p.Character and p.Character:FindFirstChild("Head") then
                    local ps,v=Camera:WorldToScreenPoint(p.Character.Head.Position)
                    if v then local mg=(Vector2.new(ps.X,ps.Y)-Vector2.new(UIS:GetMouseLocation().X,UIS:GetMouseLocation().Y)).Magnitude if mg<ds then ds=mg cl=p end end
                end
            end
            if cl then Camera.CFrame=CFrame.new(Camera.CFrame.Position,cl.Character.Head.Position) end
        end

        if Settings.Fullbright then
            game:GetService("Lighting").Brightness=2 game:GetService("Lighting").ClockTime=14 game:GetService("Lighting").FogEnd=100000
        else
            game:GetService("Lighting").Brightness=1 game:GetService("Lighting").FogEnd=10000
        end

        for _,player in pairs(Players:GetPlayers()) do
            if player~=LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                local root=player.Character.HumanoidRootPart
                if Settings.ESP then
                    if not root:FindFirstChild("ElectronBox") then
                        local box=Instance.new("BoxHandleAdornment") box.Name="ElectronBox" box.Adornee=root box.Size=Vector3.new(4,5.5,3) box.Color3=CurrentColor box.Transparency=0.6 box.AlwaysOnTop=true box.ZIndex=10 box.Parent=root
                    end
                    root.ElectronBox.Color3=CurrentColor
                else
                    if root:FindFirstChild("ElectronBox") then root.ElectronBox:Destroy() end
                end
            end
        end
    end
end)