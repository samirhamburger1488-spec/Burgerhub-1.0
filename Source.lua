-- BFBurgerHub 1.0v
local plr = game.Players.LocalPlayer
local chr = plr.Character or plr.CharacterAdded:Wait()
local hum = chr:WaitForChild("Humanoid")
local hrp = chr:WaitForChild("HumanoidRootPart")

local rs = game:GetService("ReplicatedStorage")
local ts = game:GetService("TeleportService")
local tws = game:GetService("TweenService")
local uis = game:GetService("UserInputService")

-- Language
local language = "Russian"
local translations = {
    Russian = {
        welcome = "BFBurgerHub 1.0v загружен!",
        selectDevice = "Выберите устройство",
        autoFarm = "Авто фарм",
        autoMastery = "Авто мастерство",
        autoQuest = "Авто квесты",
        autoStats = "Авто статы",
        swordShop = "Магазин мечей",
        styleShop = "Стили боя",
        saber = "Квест Saber",
        pole = "Pole V1",
        banana = "Banana Sword",
        walkWater = "Хождение по воде",
        teleport = "Телепорт",
        firstSea = "Первое море",
        secondSea = "Второе море",
        thirdSea = "Третье море",
        close = "Закрыть"
    },
    English = {
        welcome = "BFBurgerHub 1.0v loaded!",
        selectDevice = "Select Device",
        autoFarm = "Auto Farm",
        autoMastery = "Auto Mastery",
        autoQuest = "Auto Quest",
        autoStats = "Auto Stats",
        swordShop = "Sword Shop",
        styleShop = "Fighting Styles",
        saber = "Saber Quest",
        pole = "Pole V1",
        banana = "Banana Sword",
        walkWater = "Walk on Water",
        teleport = "Teleport",
        firstSea = "First Sea",
        secondSea = "Second Sea",
        thirdSea = "Third Sea",
        close = "Close"
    }
}

function t(key)
    return translations[language][key] or key
end

-- Device
local deviceType = "PC"
if uis.TouchEnabled and not uis.KeyboardEnabled then
    deviceType = "Phone"
elseif uis.TouchEnabled and uis.KeyboardEnabled then
    deviceType = "Tablet"
end

local sizes = {
    PC = {w = 300, h = 370, s = 1},
    Phone = {w = 260, h = 310, s = 0.85},
    Tablet = {w = 280, h = 340, s = 0.9}
}
local sz = sizes[deviceType]

-- Variables
local autoFarm, autoMastery, autoQuest, autoStats, walkWater = false, false, false, false, false
local currentSea = "First"

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "BFBurgerHub"
gui.Parent = game.CoreGui
gui.ResetOnSpawn = false

-- Device selection
local dm = Instance.new("Frame")
dm.Size = UDim2.new(0, 220, 0, 180)
dm.Position = UDim2.new(0.5, -110, 0.5, -90)
dm.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
dm.BorderSizePixel = 0
dm.Parent = gui

local dc = Instance.new("UICorner", dm)
dc.CornerRadius = UDim.new(0, 6)

local dt = Instance.new("TextLabel")
dt.Size = UDim2.new(1, 0, 0, 40)
dt.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
dt.Text = t("selectDevice")
dt.TextColor3 = Color3.fromRGB(255, 255, 255)
dt.Font = Enum.Font.GothamBold
dt.TextSize = 15
dt.Parent = dm

local by = 50
for _, d in ipairs({"Phone", "Tablet", "PC"}) do
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -30, 0, 30)
    b.Position = UDim2.new(0, 15, 0, by)
    b.Text = d
    b.TextColor3 = Color3.fromRGB(255, 255, 255)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 13
    b.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    b.BorderSizePixel = 0
    b.Parent = dm
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 4)
    b.MouseButton1Click:Connect(function()
        sz = sizes[d]
        dm:Destroy()
        createMain()
    end)
    by = by + 38
end

-- Notification
function notify(title, text)
    local f = Instance.new("Frame")
    f.Size = UDim2.new(0, sz.w - 20, 0, 40)
    f.Position = UDim2.new(1, 0, 0, 10)
    f.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    f.BorderSizePixel = 0
    f.Parent = gui
    Instance.new("UICorner", f).CornerRadius = UDim.new(0, 4)
    
    local tl = Instance.new("TextLabel")
    tl.Size = UDim2.new(1, -10, 0, 20)
    tl.Position = UDim2.new(0, 5, 0, 2)
    tl.Text = title
    tl.TextColor3 = Color3.fromRGB(255, 255, 255)
    tl.Font = Enum.Font.GothamBold
    tl.TextSize = 12
    tl.BackgroundTransparency = 1
    tl.TextXAlignment = Enum.TextXAlignment.Left
    tl.Parent = f
    
    local txt = Instance.new("TextLabel")
    txt.Size = UDim2.new(1, -10, 0, 18)
    txt.Position = UDim2.new(0, 5, 0, 20)
    txt.Text = text
    txt.TextColor3 = Color3.fromRGB(180, 180, 180)
    txt.Font = Enum.Font.Gotham
    txt.TextSize = 11
    txt.BackgroundTransparency = 1
    txt.TextXAlignment = Enum.TextXAlignment.Left
    txt.Parent = f
    
    tws:Create(f, TweenInfo.new(0.3), {Position = UDim2.new(1, -(sz.w - 10), 0, 10)}):Play()
    task.delay(2, function()
        tws:Create(f, TweenInfo.new(0.3), {Position = UDim2.new(1, 0, 0, 10)}):Play()
        task.wait(0.3)
        f:Destroy()
    end)
end

-- Main GUI
function createMain()
    local mf = Instance.new("Frame")
    mf.Size = UDim2.new(0, sz.w, 0, sz.h)
    mf.Position = UDim2.new(0.5, -sz.w/2, 0.5, -sz.h/2)
    mf.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    mf.BorderSizePixel = 0
    mf.Parent = gui
    Instance.new("UICorner", mf).CornerRadius = UDim.new(0, 6)
    
    local tb = Instance.new("Frame")
    tb.Size = UDim2.new(1, 0, 0, 32)
    tb.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    tb.BorderSizePixel = 0
    tb.Parent = mf
    
    local tit = Instance.new("TextLabel")
    tit.Size = UDim2.new(1, -30, 1, 0)
    tit.Position = UDim2.new(0, 10, 0, 0)
    tit.Text = "BFBurgerHub 1.0v"
    tit.TextColor3 = Color3.fromRGB(255, 255, 255)
    tit.Font = Enum.Font.GothamBold
    tit.TextSize = 14
    tit.BackgroundTransparency = 1
    tit.TextXAlignment = Enum.TextXAlignment.Left
    tit.Parent = tb
    
    local cb = Instance.new("TextButton")
    cb.Size = UDim2.new(0, 22, 0, 22)
    cb.Position = UDim2.new(1, -26, 0.5, -11)
    cb.Text = "X"
    cb.TextColor3 = Color3.fromRGB(255, 255, 255)
    cb.Font = Enum.Font.GothamBold
    cb.TextSize = 12
    cb.BackgroundColor3 = Color3.fromRGB(200, 40, 40)
    cb.BorderSizePixel = 0
    cb.Parent = tb
    Instance.new("UICorner", cb).CornerRadius = UDim.new(0, 3)
    cb.MouseButton1Click:Connect(function() gui:Destroy() end)
    
    local cf = Instance.new("ScrollingFrame")
    cf.Size = UDim2.new(1, -6, 1, -38)
    cf.Position = UDim2.new(0, 3, 0, 36)
    cf.BackgroundTransparency = 1
    cf.BorderSizePixel = 0
    cf.ScrollBarThickness = 2
    cf.CanvasSize = UDim2.new(0, 0, 0, 600)
    cf.Parent = mf
    
    local cl = Instance.new("UIListLayout")
    cl.Padding = UDim.new(0, 2)
    cl.Parent = cf
    
    -- UI Functions
    function label(text)
        local l = Instance.new("TextLabel")
        l.Size = UDim2.new(1, -4, 0, 16)
        l.BackgroundTransparency = 1
        l.Text = text
        l.TextColor3 = Color3.fromRGB(160, 160, 160)
        l.Font = Enum.Font.Gotham
        l.TextSize = 11
        l.TextXAlignment = Enum.TextXAlignment.Left
        l.Parent = cf
    end
    
    function toggle(name, callback)
        local f = Instance.new("Frame")
        f.Size = UDim2.new(1, -4, 0, 30)
        f.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
        f.BorderSizePixel = 0
        f.Parent = cf
        Instance.new("UICorner", f).CornerRadius = UDim.new(0, 3)
        
        local l = Instance.new("TextLabel")
        l.Size = UDim2.new(0, 150, 1, 0)
        l.Position = UDim2.new(0, 6, 0, 0)
        l.Text = name
        l.TextColor3 = Color3.fromRGB(255, 255, 255)
        l.Font = Enum.Font.Gotham
        l.TextSize = 12
        l.BackgroundTransparency = 1
        l.TextXAlignment = Enum.TextXAlignment.Left
        l.Parent = f
        
        local tb = Instance.new("TextButton")
        tb.Size = UDim2.new(0, 34, 0, 16)
        tb.Position = UDim2.new(1, -38, 0.5, -8)
        tb.Text = ""
        tb.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
        tb.BorderSizePixel = 0
        tb.Parent = f
        Instance.new("UICorner", tb).CornerRadius = UDim.new(1, 0)
        
        local ba = Instance.new("Frame")
        ba.Size = UDim2.new(0, 12, 0, 12)
        ba.Position = UDim2.new(0, 2, 0.5, -6)
        ba.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
        ba.BorderSizePixel = 0
        ba.Parent = tb
        Instance.new("UICorner", ba).CornerRadius = UDim.new(1, 0)
        
        local en = false
        tb.MouseButton1Click:Connect(function()
            en = not en
            if en then
                tb.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
                ba:TweenPosition(UDim2.new(1, -14, 0.5, -6), "Out", "Quad", 0.15)
            else
                tb.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
                ba:TweenPosition(UDim2.new(0, 2, 0.5, -6), "Out", "Quad", 0.15)
            end
            callback(en)
        end)
    end
    
    function button(name, callback)
        local b = Instance.new("TextButton")
        b.Size = UDim2.new(1, -4, 0, 28)
        b.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        b.Text = name
        b.TextColor3 = Color3.fromRGB(255, 255, 255)
        b.Font = Enum.Font.GothamBold
        b.TextSize = 12
        b.BorderSizePixel = 0
        b.Parent = cf
        Instance.new("UICorner", b).CornerRadius = UDim.new(0, 3)
        b.MouseButton1Click:Connect(callback)
    end
    
    -- Features
    function getQuest()
        local lv = plr.Data.Level.Value
        local quests = {
            First = {{1,"Bandit"},{10,"Monkey"},{20,"Pirate"},{30,"Brute"},{50,"Desert Bandit"},{75,"Desert Officer"},{90,"Snow Bandit"},{110,"Snowman"},{130,"Chief Petty Officer"},{150,"Sky Bandit"},{175,"Dark Master"},{200,"Prisoner"},{225,"Dangerous Prisoner"},{250,"Magma Ninja"},{275,"Lava Pirate"},{300,"Fishman Warrior"},{330,"Fishman Commando"},{360,"Fishman Lord"},{400,"God's Guard"}},
            Second = {{700,"Raider"},{750,"Mercenary"},{800,"Swan Pirate"},{850,"Factory Staff"},{900,"Marine Lieutenant"},{950,"Marine Captain"},{1000,"Jungle Pirate"},{1050,"Musketeer"},{1100,"Reborn"},{1150,"Living Zombie"},{1200,"Demonic Soul"},{1250,"Posessed Mummy"},{1300,"Billionaire Pirate"},{1350,"Tombstone"},{1400,"Head Reaper"},{1450,"Reaper"},{1500,"Vampire"}},
            Third = {{1500,"Pirate Millionaire"},{1550,"Pistol Billionaire"},{1600,"Elite Pirate"},{1650,"Urban Pirate"},{1700,"Haunted Pirate"},{1750,"Coconut Pirate"},{1800,"Marine Commodore"},{1850,"Marine Rear Admiral"},{1900,"Fishman Raider"},{1950,"Fishman Captain"},{2000,"Water Fighter"},{2050,"Water Warrior"},{2100,"Tiki Warrior"},{2150,"Tiki Elder"},{2200,"Island Boy"},{2250,"Island Girl"},{2300,"Leviathan"}}
        }
        local q = nil
        for _, v in ipairs(quests[currentSea]) do
            if lv >= v[1] then q = v[2] end
        end
        return q
    end
    
    function kill(mob)
        if mob and mob:FindFirstChild("Humanoid") then
            mob.Humanoid.Health = 0
        end
    end
    
    -- Auto Farm
    task.spawn(function()
        while task.wait(0.5) do
            if autoFarm then
                pcall(function()
                    local q = getQuest()
                    if q then
                        for _, e in pairs(workspace.Enemies:GetChildren()) do
                            if e.Name == q and e:FindFirstChild("Humanoid") and e.Humanoid.Health > 0 then
                                hrp.CFrame = e.HumanoidRootPart.CFrame * CFrame.new(0, 0, 5)
                                kill(e)
                                break
                            end
                        end
                    end
                end)
            end
        end
    end)
    
    -- Auto Mastery
    task.spawn(function()
        while task.wait(0.3) do
            if autoMastery then
                pcall(function()
                    local w = chr:FindFirstChildOfClass("Tool")
                    if w then
                        for _, e in pairs(workspace.Enemies:GetChildren()) do
                            if e:FindFirstChild("Humanoid") and e.Humanoid.Health > 0 then
                                hrp.CFrame = e.HumanoidRootPart.CFrame * CFrame.new(0, 0, 4)
                                kill(e)
                                break
                            end
                        end
                    end
                end)
            end
        end
    end)
    
    -- Auto Quest
    task.spawn(function()
        while task.wait(1) do
            if autoQuest then
                pcall(function()
                    local q = getQuest()
                    if q then
                        rs.Remotes.CommF_:InvokeServer("StartQuest", q .. " Quest", 1)
                        if rs.Remotes.CommF_:InvokeServer("CheckQuestCompleted", q .. " Quest") then
                            rs.Remotes.CommF_:InvokeServer("CompleteQuest", q .. " Quest")
                        end
                    end
                end)
            end
        end
    end)
    
    -- Auto Stats
    task.spawn(function()
        while task.wait(3) do
            if autoStats then
                pcall(function()
                    local pts = plr.Data.Points.Value
                    if pts > 0 then
                        rs.Remotes.CommF_:InvokeServer("AddPoint", "Melee", pts)
                    end
                end)
            end
        end
    end)
    
    -- Walk on Water
    task.spawn(function()
        while task.wait(1) do
            if walkWater then
                pcall(function()
                    for _, v in pairs(workspace:GetDescendants()) do
                        if v.Name == "Water" or v.Material == Enum.Material.Water then
                            v.CanCollide = true
                        end
                    end
                end)
            end
        end
    end)
    
    -- Shop Menu
    function shop(title, items)
        local sf = Instance.new("Frame")
        sf.Size = UDim2.new(0, sz.w - 10, 0, sz.h - 20)
        sf.Position = UDim2.new(0.5, -(sz.w - 10)/2, 0.5, -(sz.h - 20)/2)
        sf.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
        sf.BorderSizePixel = 0
        sf.Parent = gui
        sf.ZIndex = 10
        Instance.new("UICorner", sf).CornerRadius = UDim.new(0, 6)
        
        local st = Instance.new("Frame")
        st.Size = UDim2.new(1, 0, 0, 32)
        st.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
        st.Parent = sf
        
        local stl = Instance.new("TextLabel")
        stl.Size = UDim2.new(1, -30, 1, 0)
        stl.Position = UDim2.new(0, 10, 0, 0)
        stl.Text = title
        stl.TextColor3 = Color3.fromRGB(255, 255, 255)
        stl.Font = Enum.Font.GothamBold
        stl.TextSize = 13
        stl.BackgroundTransparency = 1
        stl.TextXAlignment = Enum.TextXAlignment.Left
        stl.Parent = st
        
        local sc = Instance.new("TextButton")
        sc.Size = UDim2.new(0, 22, 0, 22)
        sc.Position = UDim2.new(1, -26, 0.5, -11)
        sc.Text = "X"
        sc.TextColor3 = Color3.fromRGB(255, 255, 255)
        sc.Font = Enum.Font.GothamBold
        sc.TextSize = 12
        sc.BackgroundColor3 = Color3.fromRGB(200, 40, 40)
        sc.BorderSizePixel = 0
        sc.Parent = st
        Instance.new("UICorner", sc).CornerRadius = UDim.new(0, 3)
        sc.MouseButton1Click:Connect(function() sf:Destroy() end)
        
        local scf = Instance.new("ScrollingFrame")
        scf.Size = UDim2.new(1, -6, 1, -38)
        scf.Position = UDim2.new(0, 3, 0, 36)
        scf.BackgroundTransparency = 1
        scf.ScrollBarThickness = 2
        scf.CanvasSize = UDim2.new(0, 0, 0, #items * 32)
        scf.Parent = sf
        
        local scl = Instance.new("UIListLayout")
        scl.Padding = UDim.new(0, 2)
        scl.Parent = scf
        
        for _, item in ipairs(items) do
            local ifr = Instance.new("Frame")
            ifr.Size = UDim2.new(1, 0, 0, 28)
            ifr.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
            ifr.BorderSizePixel = 0
            ifr.Parent = scf
            Instance.new("UICorner", ifr).CornerRadius = UDim.new(0, 3)
            
            local inm = Instance.new("TextLabel")
            inm.Size = UDim2.new(0, 100, 1, 0)
            inm.Position = UDim2.new(0, 6, 0, 0)
            inm.Text = item.name
            inm.TextColor3 = Color3.fromRGB(255, 255, 255)
            inm.Font = Enum.Font.Gotham
            inm.TextSize = 11
            inm.BackgroundTransparency = 1
            inm.TextXAlignment = Enum.TextXAlignment.Left
            inm.Parent = ifr
            
            local ipr = Instance.new("TextLabel")
            ipr.Size = UDim2.new(0, 60, 1, 0)
            ipr.Position = UDim2.new(0, 106, 0, 0)
            ipr.Text = "$" .. item.price
            ipr.TextColor3 = Color3.fromRGB(180, 180, 180)
            ipr.Font = Enum.Font.Gotham
            ipr.TextSize = 10
            ipr.BackgroundTransparency = 1
            ipr.Parent = ifr
            
            local ib = Instance.new("TextButton")
            ib.Size = UDim2.new(0, 45, 0, 22)
            ib.Position = UDim2.new(1, -50, 0.5, -11)
            ib.Text = "Buy"
            ib.TextColor3 = Color3.fromRGB(255, 255, 255)
            ib.Font = Enum.Font.GothamBold
            ib.TextSize = 10
            ib.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
            ib.BorderSizePixel = 0
            ib.Parent = ifr
            Instance.new("UICorner", ib).CornerRadius = UDim.new(0, 3)
            
            ib.MouseButton1Click:Connect(function()
                rs.Remotes.CommF_:InvokeServer("BuyItem", item.command)
                notify("Shop", item.name .. " bought!")
            end)
        end
    end
    
    -- Build UI
    label(t("welcome"))
    label("--------------------")
    
    toggle(t("autoFarm"), function(e) autoFarm = e end)
    toggle(t("autoMastery"), function(e) autoMastery = e end)
    toggle(t("autoQuest"), function(e) autoQuest = e end)
    toggle(t("autoStats"), function(e) autoStats = e end)
    toggle(t("walkWater"), function(e) walkWater = e end)
    
    label("--------------------")
    
    button(t("swordShop"), function()
        shop(t("swordShop"), {
            {name = "Katana", price = 1000, command = "Katana"},
            {name = "Cutlass", price = 5000, command = "Cutlass"},
            {name = "Dual Katana", price = 12000, command = "Dual Katana"},
            {name = "Iron Mace", price = 25000, command = "Iron Mace"},
            {name = "Shark Saw", price = 50000, command = "Shark Saw"},
            {name = "Twin Hooks", price = 75000, command = "Twin Hooks"},
            {name = "Pole V1", price = 100000, command = "Pole"},
            {name = "Saber", price = 1000000, command = "Saber"},
            {name = "Rengoku", price = 1500000, command = "Rengoku"},
            {name = "Shisui", price = 2000000, command = "Shisui"},
            {name = "Wando", price = 2000000, command = "Wando"},
            {name = "Saddi", price = 2000000, command = "Saddi"}
        })
    end)
    
    button(t("styleShop"), function()
        shop(t("styleShop"), {
            {name = "Black Leg", price = 15000, command = "BlackLeg"},
            {name = "Electro", price = 500000, command = "Electro"},
            {name = "Fishman Karate", price = 750000, command = "FishmanKarate"},
            {name = "Dragon Breath", price = 1000000, command = "DragonBreath"},
            {name = "Superhuman", price = 3000000, command = "Superhuman"},
            {name = "Death Step", price = 5000000, command = "DeathStep"},
            {name = "Sharkman Karate", price = 7500000, command = "SharkmanKarate"},
            {name = "Electric Claw", price = 10000000, command = "ElectricClaw"},
            {name = "Dragon Talon", price = 15000000, command = "DragonTalon"},
            {name = "Godhuman", price = 25000000, command = "Godhuman"}
        })
    end)
    
    label("--------------------")
    
    button(t("saber"), function()
        rs.Remotes.CommF_:Invoke
