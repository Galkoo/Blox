loadstring(game:HttpGet("https://raw.githubusercontent.com/scriptpastebin/Blox-Fruits/refs/heads/main/core.luau"))()

local Window = loadstring(game:HttpGet("https://raw.githubusercontent.com/bloxfruitsnokey/Arcylic/refs/heads/main/Lunar/ui.luau"))().new("Lunar Hub", "by @Lunar")

Window:SetToggleKey(Enum.KeyCode.RightControl)

local MainSection = Window:CreateSection("Main")
local Tabs = {Info = MainSection:CreateTab("Info And Status", "rbxassetid://10723415903"), Main = MainSection:CreateTab("Farming", "rbxassetid://7733960981"), Settings = MainSection:CreateTab("Setting", "rbxassetid://7734053495"), Fish = MainSection:CreateTab("Fishing", "rbxassetid://127664059821666"), Quests = MainSection:CreateTab("Quest And Item", "rbxassetid://13075622619"), SeaEvent = MainSection:CreateTab("Sea Event", "rbxassetid://10747376931"), Prehistoric = MainSection:CreateTab("Volcano Event", "rbxassetid://10734981750"), Race = MainSection:CreateTab("Mirage And Race", "rbxassetid://11162889532"), Esp = MainSection:CreateTab("Stats And Esp", "rbxassetid://7040410130"), Raids = MainSection:CreateTab("Fruit And Raid", "rbxassetid://11155986081"), Combat = MainSection:CreateTab("Local Player", "rbxassetid://13075651575"), Travel = MainSection:CreateTab("Teleport", "rbxassetid://10723434557"), Shop = MainSection:CreateTab("Shopping", "rbxassetid://6031265976"), Misc = MainSection:CreateTab("Miscellaneous", "rbxassetid://10709783577")}

Window:CreateSection("Settings"):CreateTab("Config", "rbxassetid://10734898355"):CreateConfigSection()
Tabs.Info:CreateSection("Status Server")
Tabs.Info:CreateButton({Name = "Discord Community", Description = "Copy link discord community", Callback = function()
    setclipboard("https://discord.gg/SE3Fg6nfWD")
    game:GetService("StarterGui"):SetCore("SendNotification", {Title = "Discord Community", Text = "Link discord copied successfully!", Duration = 5})
end})

local GameTimeParagraph = Tabs.Info:CreateParagraph({Title = "Game Time", Content = ""})

function UpdateGameTime()
    local v5 = math.floor(workspace.DistributedGameTime + 0.5)
    GameTimeParagraph:SetContent(math.floor(v5 / 3600) % 24 .. " Hour (h) " .. math.floor(v5 / 60) % 60 .. " Minute (m) " .. math.floor(v5 / 1) % 60 .. " Second (s)")
end

spawn(function()
    while true do
        UpdateGameTime()
        wait(1)
    end
end)

local MirageIslandParagraph = Tabs.Info:CreateParagraph({Title = "Mirage Island", Content = "Status: "})
local lastStatus = ""

spawn(function()
    pcall(function()
        while true do
            wait(1)
            local status = game.Workspace._WorldOrigin.Locations:FindFirstChild("Mirage Island") ~= nil

            if status then
                status = "✅"
            else
                status = "❌"
            end

            if status == lastStatus then
                continue
            end

            MirageIslandParagraph:SetContent("Status: " .. status)
            lastStatus = status
        end
    end)
end)

local KitsuneIslandParagraph = Tabs.Info:CreateParagraph({Title = "Kitsune Island", Content = "Status: "})
local lastStatus2 = ""

spawn(function()
    while true do
        if not task.wait(1) then
            break
        end

        pcall(function()
            local status2 = game:GetService("Workspace").Map:FindFirstChild("KitsuneIsland")

            if status2 then
                status2 = "✅"
            else
                status2 = "❌"
            end

            if status2 ~= lastStatus2 then
                KitsuneIslandParagraph:SetContent("Status: " .. status2)
                lastStatus2 = status2
            end
        end)
    end
end)

local PrehistoricIslandParagraph = Tabs.Info:CreateParagraph({Title = "Prehistoric Island", Content = "Status: "})
local lastStatus3 = ""

task.spawn(function()
    if task.wait(1) then
        while true do
            pcall(function()
                local status3 = game.Workspace._WorldOrigin.Locations:FindFirstChild("Prehistoric Island")

                if status3 then
                    status3 = "✅"
                else
                    status3 = "❌"
                end

                if status3 ~= lastStatus3 then
                    PrehistoricIslandParagraph:SetContent("Status: " .. status3)
                    lastStatus3 = status3
                end
            end)

            if task.wait(1) then
                continue
            end

            return 
        end
    end
end)

local FrozenDimensionParagraph = Tabs.Info:CreateParagraph({Title = "Frozen Dimension", Content = "Status: "})
local lastStatus4 = ""

spawn(function()
    if wait(1) then
        while true do
            pcall(function()
                local status4 = game.Workspace._WorldOrigin.Locations:FindFirstChild("Frozen Dimension")

                if status4 then
                    status4 = "✅"
                else
                    status4 = "❌"
                end

                if status4 ~= lastStatus4 then
                    FrozenDimensionParagraph:SetContent("Status: " .. status4)
                    lastStatus4 = status4
                end
            end)

            if wait(1) then
                continue
            end

            return 
        end
    end
end)

local RipIndraParagraph = Tabs.Info:CreateParagraph({Title = "Rip Indra", Content = "Status: "})
local lastStatus5 = ""

spawn(function()
    while true do
        if not wait(1) then
            break
        end

        pcall(function()
            local status5 = game:GetService("ReplicatedStorage"):FindFirstChild("rip_indra True Form") or game:GetService("Workspace").Enemies:FindFirstChild("rip_indra")

            if status5 then
                status5 = "✅"
            else
                status5 = "❌"
            end

            if status5 ~= lastStatus5 then
                RipIndraParagraph:SetContent("Status: " .. status5)
                lastStatus5 = status5
            end
        end)
    end
end)

local DoughKingParagraph = Tabs.Info:CreateParagraph({Title = "Dough King", Content = "Status: "})
local lastStatus6 = ""

spawn(function()
    if wait(1) then
        repeat
            pcall(function()
                local status6 = game:GetService("ReplicatedStorage")

                if not (status6:FindFirstChild("Dough King") or game:GetService("Workspace").Enemies:FindFirstChild("Dough King")) then
                    status6 = "❌"
                else
                    status6 = "✅"
                end

                if status6 ~= lastStatus6 then
                    DoughKingParagraph:SetContent("Status: " .. status6)
                    lastStatus6 = status6
                end
            end)
            local v24 = false

            while true do
                if not wait(1) then
                    break
                end

                v24 = true
                break
            end
        until not v24

        return 
    end
end)

local FullMoonParagraph = Tabs.Info:CreateParagraph({Title = "Full Moon", Content = ""})

task.spawn(function()
    while true do
        if not task.wait(1) then
            break
        end

        pcall(function()
            local MoonTextureId = game:GetService("Lighting").Sky.MoonTextureId
            local v27 = "Moon: 0/5"

            if MoonTextureId ~= "http://www.roblox.com/asset/?id=9709149431" then
                if MoonTextureId ~= "http://www.roblox.com/asset/?id=9709149052" then
                    if MoonTextureId ~= "http://www.roblox.com/asset/?id=9709143733" then
                        if MoonTextureId ~= "http://www.roblox.com/asset/?id=9709150401" then
                            if MoonTextureId == "http://www.roblox.com/asset/?id=9709149680" then
                                v27 = "Moon: 1/5"
                            end
                        else
                            v27 = "Moon: 2/5"
                        end
                    else
                        v27 = "Moon: 3/5"
                    end
                else
                    v27 = "Moon: 4/5"
                end
            else
                v27 = "Moon: 5/5 (Full Moon) ✅"
            end

            FullMoonParagraph:SetContent(v27)
        end)
    end
end)

local LegendarySwordParagraph = Tabs.Info:CreateParagraph({Title = "Legendary Sword", Content = "Status: "})

spawn(function()
    while true do
        if not wait(5) then
            break
        end

        pcall(function()
            local v29 = {}

            for index, value in ipairs({"Shizu", "Saishi", "Oroshi"}) do
                if GetWP(value) then
                    table.insert(v29, value .. " ✅")
                end
            end

            LegendarySwordParagraph:SetContent(# v29 > 0 and table.concat(v29, ", ") or "Not Found")
        end)
    end
end)

local CakePrinceParagraph = Tabs.Info:CreateParagraph({Title = "Cake Prince", Content = ""})

spawn(function()
    while true do
        if not wait(1) then
            break
        end

        local ok, result = pcall(function()
            return game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CakePrinceSpawner")
        end)
        local v35 = "Cake Prince: ✅"

        if ok and type(result) == "string" and 86 <= string.len(result) then
            v35 = "Killed: " .. string.sub(result, 39, 41)
        end

        CakePrinceParagraph:SetContent(v35)
    end
end)

local BoneParagraph = Tabs.Info:CreateParagraph({Title = "Bone", Content = ""})

spawn(function()
    while true do
        if not wait(1) then
            break
        end

        pcall(function()
            BoneParagraph:SetContent("You Have: " .. tostring((game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Bones", "Check"))) .. " Bones")
        end)
    end
end)

WeaponDropdown = Tabs.Main:CreateDropdown({Name = "Select Weapon", Options = {"Melee", "Sword", "Blox Fruit", "Gun"}, Default = "Melee", Callback = function(selected)
    _G.ChooseWP = selected
end})

Tabs.Main:CreateSection("Farming")

FarmLevel = Tabs.Main:CreateToggle({Name = "Auto Farm Level", Description = "", Default = false, Callback = function(enabled)
    _G.Level = enabled

    if not enabled then
        alreadyTeleported = false
        teleporting = false
    end
end})
ClosetMons = Tabs.Main:CreateToggle({Name = "Auto Farm Nearest", Description = "", Default = false, Callback = function(enabled2)
    _G.AutoFarmNear = enabled2
end})
FactoryRaids = Tabs.Main:CreateToggle({Name = "Auto Factory Raid", Description = "", Default = false, Callback = function(enabled3)
    _G.AutoFactory = enabled3
end})
CastleRaids = Tabs.Main:CreateToggle({Name = "Auto Pirate Raid", Description = "", Default = false, Callback = function(enabled4)
    _G.AutoRaidCastle = enabled4
end})
Ecto = Tabs.Main:CreateToggle({Name = "Auto Farm Ectoplasm", Description = "", Default = false, Callback = function(enabled5)
    _G.AutoEctoplasm = enabled5
end})

Tabs.Main:CreateSection("Chest")

ChestTW = Tabs.Main:CreateToggle({Name = "Auto Farm Chest", Description = "", Default = false, Callback = function(enabled6)
    _G.AutoFarmChest = enabled6
end})
ChestBP = Tabs.Main:CreateToggle({Name = "Auto Chest Bypass", Description = "", Default = false, Callback = function(enabled7)
    _G.AutoChestBP = enabled7

    if enabled7 then
        local LocalPlayer = game:GetService("Players").LocalPlayer
        local v46 = false
        local v47 = {}
        local v48 = true

        local function getCharacter()
            if not LocalPlayer.Character then
                LocalPlayer.CharacterAdded:Wait()
            end

            LocalPlayer.Character:WaitForChild("HumanoidRootPart")
            return LocalPlayer.Character
        end

        local function v50()
            if v48 then
                v48 = false

                for v51, descendant in pairs(game:GetDescendants()) do
                    if descendant.Name:find("Chest") and descendant.ClassName == "Part" then
                        table.insert(v47, descendant)
                    end
                end
            end

            local v53 = {}

            for key, value2 in pairs(v47) do
                if value2:FindFirstChild("TouchInterest") then
                    table.insert(v53, value2)
                end
            end

            local LowerTorso = getCharacter().LowerTorso
            table.sort(v53, function(a, b)
                return (LowerTorso.Position - a.Position).Magnitude < (LowerTorso.Position - b.Position).Magnitude
            end)
            return v53
        end

        local function v59()
            if v46 then
                return 
            end

            v46 = true
            task.spawn(function()
                while true do
                    if not (_G.AutoChestBP and LocalPlayer.Character and LocalPlayer.Character.Parent) then
                        break
                    end

                    local v60 = v50()

                    if 0 < # v60 then
                        getCharacter().HumanoidRootPart.CFrame = v60[1].CFrame
                    end

                    task.wait(0.1)
                end

                v46 = false
            end)
        end

        LocalPlayer.CharacterAdded:Connect(function()
            getCharacter()
            task.wait(0.5)

            if _G.AutoChestBP then
                v59()
            end
        end)
        v59()
        return 
    end
end})
StopI = Tabs.Main:CreateToggle({Name = "Stop Farm for FOD & Chalice", Description = "", Default = true, Callback = function(enabled8)
    _G.StopWhenChalice = enabled8
end})

Tabs.Main:CreateSection("Berry")

Berry = Tabs.Main:CreateToggle({Name = "Auto Farm Berry", Description = "", Default = false, Callback = function(enabled9)
    _G.AutoBerry = enabled9
end})
BerryH = Tabs.Main:CreateToggle({Name = "Auto Farm Berry + Hop", Description = "", Default = false, Callback = function(enabled10)
    _G.AutoBerryH = enabled10
end})

Tabs.Main:CreateSection("Farm Mob")

if World1 then
    Tabs.Main:CreateDropdown({Name = "Select Mob", Default = Bandit, Options = {"Bandit", "Monkey", "Gorilla", "Pirate", "Brute", "Desert Bandit", "Desert Officer", "Snow Bandit", "Snowman", "Chief Petty Officer", "Sky Bandit", "Dark Master", "Toga Warrior", "Gladiator", "Military Soldier", "Military Spy", "Fishman Warrior", "Fishman Commando", "God's Guard", "Shanda", "Royal Squad", "Royal Soldier", "Galley Pirate", "Galley Captain"}, Callback = function(selected2)
        getgenv().SelectMob = selected2
    end})
end

if World2 then
    Tabs.Main:CreateDropdown({Name = "Select Mob", Default = Raider, Options = {"Raider", "Mercenary", "Swan Pirate", "Factory Staff", "Marine Lieutenant", "Marine Captain", "Zombie", "Vampire", "Snow Trooper", "Winter Warrior", "Lab Subordinate", "Horned Warrior", "Magma Ninja", "Lava Pirate", "Ship Deckhand", "Ship Engineer", "Ship Steward", "Ship Officer", "ARCtic Warrior", "Snow Lurker", "Sea Soldier", "Water Fighter"}, Callback = function(selected3)
        getgenv().SelectMob = selected3
    end})
end

if World3 then
    Tabs.Main:CreateDropdown({Name = "Select Mob", Options = {"Pirate Millionaire", "Dragon Crew Warrior", "Dragon Crew ARCher", "Female Islander", "Giant Islander", "Marine Commodore", "Marine Rear Admiral", "Fishman Raider", "Fishman Captain", "Forest Pirate", "Mythological Pirate", "Jungle Pirate", "Musketeer Pirate", "Reborn Skeleton", "Living Zombie", "Demonic Soul", "Posessed Mummy", "Peanut Scout", "Peanut President", "Ice Cream Chef", "Ice Cream Commander", "Cookie Crafter", "Cake Guard", "Baking Staff", "Head Baker", "Cocoa Warrior", "Chocolate Bar Battler", "Sweet Thief", "Candy Rebel", "Candy Pirate", "Snow Demon", "Isle Outlaw", "Island Boy", "Sun-kissed Warrior", "Isle Champion"}, Callback = function(selected4)
        getgenv().SelectMob = selected4
    end})
end

Tabs.Main:CreateToggle({Name = "Auto Farm Mob", Default = false, Callback = function(enabled11)
    _G.AutoKillMob = enabled11
end})
Tabs.Main:CreateSection("Farm Island")
Tabs.Main:CreateDropdown({Name = "Select Island", Options = (function()
    local v68 = {}

    for key2, value3 in pairs(Core.Island or {}) do
        table.insert(v68, key2)
    end

    table.sort(v68)
    return v68
end)(), Callback = function(selected5)
    _G.SelectIsland = selected5
end})
Tabs.Main:CreateToggle({Name = "Auto Farm Island", Default = false, Callback = function(enabled12)
    _G.AutoFarmIsland = enabled12
end})
Tabs.Main:CreateSection("Elite Hunter")
Tabs.Main:CreateParagraph({Title = "Elite Spawn", Content = "Status: "})
spawn(function()

end)

EliteQ = Tabs.Main:CreateToggle({Name = "Auto Farm Elite Hunter", Description = "", Default = false, Callback = function(enabled13)
    _G.FarmEliteHunt = enabled13
end})
EliteH = Tabs.Main:CreateToggle({Name = "Auto Farm Elite Hunter + Hop", Description = "", Default = false, Callback = function(enabled14)
    _G.FarmEliteH = enabled14
end})

Tabs.Main:CreateSection("Rip Indra")
Tabs.Main:CreateToggle({Name = "Auto Farm Rip Indra", Description = "", Default = false, Callback = function(enabled15)
    _G.AutoRipIngay = enabled15
end})
Tabs.Main:CreateToggle({Name = "Auto Unlocked Haki", Description = "", Default = false, Callback = function(enabled16)
    _G.AutoUnHaki = enabled16
end})
Tabs.Main:CreateSection("Cake Prince")

local CakePrincesParagraph = Tabs.Main:CreateParagraph({Title = "Cake Princes", Content = ""})

spawn(function()
    while true do
        if not wait(0.2) then
            break
        end

        pcall(function()
            local v78 = string.match(replicated.Remotes.CommF_:InvokeServer("CakePrinceSpawner"), "%d+")

            if v78 then
                CakePrincesParagraph:SetContent("Killed : " .. (500 - tonumber(v78) or 0))
            end
        end)
    end
end)

Cake = Tabs.Main:CreateToggle({Name = "Auto Farm Cake Prince", Description = "", Default = false, Callback = function(enabled17)
    _G.Auto_Cake_Prince = enabled17
end})
CakeQ = Tabs.Main:CreateToggle({Name = "Accept Quests", Description = "", Default = false, Callback = function(enabled18)
    _G.AcceptQuestC = enabled18
end})
CakeSM = Tabs.Main:CreateToggle({Name = "Auto Summon Cake Prince", Description = "", Default = false, Callback = function(enabled19)
    _G.AutoSpawnCP = enabled19
end})

Tabs.Main:CreateToggle({Name = "Auto Farm Dough King", Default = false, Callback = function(enabled20)
    _G.AutoAttackDoughKing = enabled20
end})
Tabs.Main:CreateToggle({Name = "Auto Dough King Fully", Default = false, Callback = function(enabled21)
    _G.AutoDoughKing = enabled21
end})
Tabs.Main:CreateToggle({Name = "Auto Farm Dough King + Hop", Default = false, Callback = function(enabled22)
    _G.AutoHop_Dough = enabled22
end})
Tabs.Main:CreateSection("Bone")

local BonesParagraph = Tabs.Main:CreateParagraph({Title = "Bones", Content = ""})

spawn(function()
    while true do
        if not wait(1) then
            break
        end

        pcall(function()
            do
                BonesParagraph:SetContent("Bones : " .. tostring((game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Bones", "Check"))))
            end
        end)
    end
end)
Tabs.Main:CreateToggle({Name = "Auto Farm Bone", Description = "", Default = false, Callback = function(enabled23)
    _G.AutoFarm_Bone = enabled23
end})

BoneQ = Tabs.Main:CreateToggle({Name = "Accept Quests", Description = "", Default = false, Callback = function(enabled24)
    _G.AcceptQuestB = enabled24
end})
RanBone = Tabs.Main:CreateToggle({Name = "Auto Random Bones", Description = "", Default = false, Callback = function(enabled25)
    _G.Auto_Random_Bone = enabled25
end})

Tabs.Main:CreateToggle({Name = "Auto Soul Reaper", Description = "", Default = false, Callback = function(enabled26)
    _G.AutoHytHallow = enabled26
end})

Lucky = Tabs.Main:CreateToggle({Name = "Auto Try Luck Gravestone", Description = "", Default = false, Callback = function(enabled27)
    _G.TryLucky = enabled27
end})
Pray = Tabs.Main:CreateToggle({Name = "Auto Pray Gravestone", Description = "", Default = false, Callback = function(enabled28)
    _G.Praying = enabled28
end})

Tabs.Main:CreateSection("Tyrant of the Skies")

local BossSpawnParagraph = Tabs.Main:CreateParagraph({Title = "Boss Spawn", Content = ""})

spawn(function()
    pcall(function()
        while true do
            if not wait(1) then
                break
            end

            local SetContent
            local status7

            if workspace.Enemies:FindFirstChild("Tyrant of the Skies") then
                SetContent = BossSpawnParagraph.SetContent
                status7 = "✅"
            else
                SetContent = BossSpawnParagraph.SetContent
                status7 = "❌"
            end

            SetContent(BossSpawnParagraph, status7)
        end
    end)
end)

local CheckStatusEyesParagraph = Tabs.Main:CreateParagraph({Title = "Check Status Eyes", Content = ""})

task.spawn(function()
    while true do
        if not task.wait(1) then
            break
        end

        local v96, v97, v98 = pcall(Check_Eye)

        if not v96 then
            continue
        end

        CheckStatusEyesParagraph:SetContent("Eyes: " .. v97 .. "/4")

        if not v98 then
            continue
        end

        local v99 = false

        while true do
            if not task.wait(1) then
                v99 = true
                break
            end

            local v100, v101, v102 = pcall(Check_Eye)

            if not v100 then
                continue
            end

            CheckStatusEyesParagraph:SetContent("Eyes: " .. v101 .. "/4")

            if v102 then
                continue
            end

            break
        end

        if not v99 then
            continue
        end

        break
    end
end)

FarmTyrant = Tabs.Main:CreateToggle({Name = "Auto Farm Tyrant of the Skies", Description = "", Default = false, Callback = function(enabled29)
    _G.FarmTyrant = enabled29
end})
FarmPhaBinh = Tabs.Main:CreateToggle({Name = "Auto Summon Tyrant of the Skies", Description = "", Default = false, Callback = function(enabled30)
    _G.FarmPhaBinh = enabled30
end})

Tabs.Main:CreateSection("Material")

Test = Tabs.Main:CreateDropdown({Name = "Select Material", Description = "", Options = MaterialList, Callback = function(selected6)
    getgenv().SelectMaterial = selected6
end})
Toggle = Tabs.Main:CreateToggle({Name = "Auto Farm Material", Description = "", Default = false, Callback = function(enabled31)
    getgenv().AutoMaterial = enabled31
end})

Tabs.Main:CreateSection("Boss")

BossDropdown = Tabs.Main:CreateDropdown({Name = "Select Boss", Description = "", Options = BossList, Callback = function(selected7)
    _G.FindBoss = selected7
end})
FarmBoss = Tabs.Main:CreateToggle({Name = "Auto Farm Boss", Description = "", Default = false, Callback = function(enabled32)
    _G.FarmBoss = enabled32
end})
BossQ = Tabs.Main:CreateToggle({Name = "Accept Quests", Description = "", Default = true, Callback = function(enabled33)
    _G.AcceptQuestBoss = enabled33
end})
FarmAllBoss = Tabs.Main:CreateToggle({Name = "Auto Farm All Boss", Default = false, Callback = function(enabled34)
    _G.AutoFarmAllBoss = enabled34
end})

Tabs.Main:CreateSection("Mastery")
Tabs.Main:CreateDropdown({Name = "Choose Island", Description = "", Options = {"Cake", "Bone"}, Default = Bone, Callback = function(selected8)
    SelectIsland = selected8
end})
Tabs.Main:CreateSlider({Title = "NPC Health % Switch to Weapon", Description = "Switches to mastery weapon moves when NPC HP drops below this percent", Min = 10, Max = 95, Default = 70, Callback = function(value4)
    _G.MasteryHealthPct = value4
end})

local Main = Tabs.Main
local CreateDropdown = Main.CreateDropdown
local v115 = {Name = "Select Skills", Description = "Select which skills to spam (locked skills are auto-skipped)", Options = {"Z", "X", "C", "V", "F", "Y"}}
local v116 = table.create(5)
v116[1] = "Z"
v116[2] = "X"
v116[3] = "C"
v116[4] = "V"
v116[5] = "F"
v115.Default = v116
v115.MultiSelect = true

v115.Callback = function(v117)
    _G.SelectedMasterySkills = v117
end

CreateDropdown(Main, v115)
Tabs.Main:CreateToggle({Name = "Auto Mastery Fruits", Description = "", Default = false, Callback = function(enabled35)
    _G.FarmMastery_Dev = enabled35
end})
Tabs.Main:CreateToggle({Name = "Auto Mastery Gun", Description = "", Default = false, Callback = function(enabled36)
    _G.FarmMastery_G = enabled36
end})
Tabs.Main:CreateToggle({Name = "Auto Mastery All Sword", Description = "", Default = false, Callback = function(enabled37)
    _G.FarmMastery_S = enabled37
end})
Tabs.Settings:CreateSection("Setting")

Initialize = Tabs.Settings:CreateToggle({Name = "Fast Attack", Description = "", Default = true, Callback = function(enabled38)
    _G.Seriality = enabled38
end})
Bringmob = Tabs.Settings:CreateToggle({Name = "Bring Mobs", Description = "", Default = true, Callback = function(enabled39)
    _B = enabled39
end})

Tabs.Settings:CreateToggle({Name = "Auto Hop Server with time", Default = false, Callback = function(enabled40)
    _G.AutoHopServer = enabled40

    if not enabled40 then
        _G.HopTimer = nil
    end
end})
Tabs.Settings:CreateSlider({Name = "Hop Delay (Minutes)", Min = 5, Max = 120, Default = 30, Increment = 1, Callback = function(value5)
    _G.HopDelay = value5 * 60
end})
Tabs.Settings:CreateToggle({Name = "Auto Set Spawn Point", Default = false, Callback = function(enabled41)
    getgenv().Set = enabled41

    if enabled41 then
        pcall(function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("SetSpawnPoint")
        end)
        return 
    end
end})

BusuAura = Tabs.Settings:CreateToggle({Name = "Auto Turn on Buso", Description = "", Default = true, Callback = function(enabled42)
    Boud = enabled42
end})

Tabs.Settings:CreateToggle({Name = "Auto Haki Observation", Default = false, Callback = function(enabled43)
    getgenv().Observation = enabled43
end})

RaceV3Aura = Tabs.Settings:CreateToggle({Name = "Auto Turn on Race V3", Description = "", Default = false, Flag = "AutoTurnonRaceV3", Callback = function(enabled44)
    _G.RaceClickAutov3 = enabled44
end})
RaceV4Aura = Tabs.Settings:CreateToggle({Name = "Auto Turn on Race V4", Description = "", Default = false, Callback = function(enabled45)
    _G.RaceClickAutov4 = enabled45
end})
RandomAround = Tabs.Settings:CreateToggle({Name = "Auto Turn on Spin  xyz", Description = "", Default = false, Callback = function(enabled46)
    RandomCFrame = enabled46
end})
SafeModes = Tabs.Settings:CreateToggle({Name = "Safe Mode", Description = "", Default = false, Callback = function(enabled47)
    _G.Safemode = enabled47
end})
DisableHitVFX = Tabs.Settings:CreateToggle({Name = "Remove Hit VFX", Description = "Removes slash and sword visual effects for better visibility", Default = false, Callback = function(enabled48)
    _G.DestroyHit = enabled48
end})
RmvVFX = Tabs.Settings:CreateToggle({Name = "Remove Death & Respawned VFX", Description = "", Default = false, Callback = function(enabled49)
    RDeath = enabled49
end})
DisblesNotify = Tabs.Settings:CreateToggle({Name = "Disable Notify", Description = "", Default = false, Callback = function(enabled50)
    RemoveDamage = enabled50
end})

Tabs.Settings:CreateToggle({Name = "Anti AFK", Default = true, Callback = function(enabled51)
    if enabled51 then
        local VirtualUser = game:GetService("VirtualUser")
        wait()
        local v137 = game

        while true do
            if v137:IsLoaded() then
                break
            end

            wait()
            v137 = game
        end

        game:GetService("Players").LocalPlayer.Idled:Connect(function()
            VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
            wait(1)
            VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
        end)
        return 
    end
end})
Tabs.Settings:CreateToggle({Name = "Auto Anti - Admin Join Server", Description = "", Default = true, Callback = function(enabled52)
    getgenv().HopServerAdmin = enabled52
end})
Tabs.Settings:CreateToggle({Name = "No Clip", Default = false, Callback = function(enabled53)
    getgenv().NoClip = enabled53
end})
Tabs.Fish:CreateSection("Fishing")
Tabs.Fish:CreateDropdown({Name = "Select Fishing Rod", Description = "", Options = {"Fishing Rod", "Gold Rod", "Shark Rod", "Shell Rod", "Treasure Rod"}, Default = "Fishing Rod", Callback = function(selected9)
    _G.SelectedRod = selected9
end})

BaitDropdown = Tabs.Fish:CreateDropdown({Name = "Select Bait", Description = "", Options = {"Basic Bait", "Kelp Bait", "Good Bait", "Abyssal Bait", "Frozen Bait", "Epic Bait", "Carnivore Bait"}, Default = "Basic Bait", Callback = function(selected10)
    _G.SelectedBait = selected10

    if _G.AutoBuyBait then
        pcall(function()
            Remotes.RFCraft:InvokeServer("Craft", _G.SelectedBait, {})
        end)
    end
end})
BuyBaitToggle = Tabs.Fish:CreateToggle({Name = "Auto Buy Bait", Description = "", Default = false, Callback = function(enabled54)
    _G.AutoBuyBait = enabled54

    if enabled54 then
        pcall(function()
            Remotes.RFCraft:InvokeServer("Craft", _G.SelectedBait, {})
        end)
    end
end})
FishingToggle = Tabs.Fish:CreateToggle({Name = "Auto Fishing", Description = "", Default = false, Callback = function(enabled55)
    _G.AutoFishing = enabled55
end})
SellFishToggle = Tabs.Fish:CreateToggle({Name = "Auto Sell Fish", Description = "", Default = false, Callback = function(enabled56)
    _G.AutoSellFish = enabled56

    if enabled56 then
        pcall(function()
            Remotes.RFJobsRemoteFunction:InvokeServer("FishingNPC", "SellFish")
        end)
        return 
    end
end})
FishingQ = Tabs.Fish:CreateToggle({Name = "Auto Quest Fishing", Description = "", Default = false, Callback = function(enabled57)
    _G.AutoFishingQuest = enabled57
end})
QuestToggle = Tabs.Fish:CreateToggle({Name = "Auto Complete Quest", Description = "", Default = false, Callback = function(enabled58)
    _G.AutoQuestComplete = enabled58

    if enabled58 then
        pcall(function()
            Remotes.RFJobsRemoteFunction:InvokeServer("FishingNPC", "FinishQuest")
        end)
    end
end})
SpamSkillZ = Tabs.Fish:CreateToggle({Name = "Auto Spam Skill Z", Description = "", Default = false, Callback = function(enabled59)
    _G.AutoSkillZ = enabled59
end})
TravelDress = Tabs.Quests:CreateToggle({Name = "Auto Quest Sea 2", Description = "", Default = false, Callback = function(enabled60)
    _G.TravelDres = enabled60
end})
Zou = Tabs.Quests:CreateToggle({Name = "Auto Quest Sea 3", Description = "", Default = false, Callback = function(enabled61)
    _G.AutoZou = enabled61
end})

Tabs.Quests:CreateSection("Tushita + Yama")

Q = Tabs.Quests:CreateToggle({Name = "Auto Tushita Sword", Description = "", Default = false, Callback = function(enabled62)
    _G.Auto_Tushita = enabled62
end})
Q = Tabs.Quests:CreateToggle({Name = "Auto Yama Sword", Description = "", Default = false, Callback = function(enabled63)
    _G.Auto_Yama = enabled63
end})

Tabs.Quests:CreateSection("Skull Guitar")

local SkullGuitarQuestsParagraph = Tabs.Quests:CreateParagraph({Title = "Skull Guitar Quests", Content = ""})

spawn(function()
    while true do
        if not wait(0.2) then
            break
        end

        pcall(function()
            local SetContent2
            local v154

            while true do
                if not (Quest1 ~= true) then
                    SetContent2 = SkullGuitarQuestsParagraph.SetContent
                    v154 = "Quest Number : Quest1"
                    break
                end

                if not (Quest2 ~= true) then
                    SetContent2 = SkullGuitarQuestsParagraph.SetContent
                    v154 = "Quest Number : Quest2"
                    break
                end

                if not (Quest3 ~= true) then
                    SetContent2 = SkullGuitarQuestsParagraph.SetContent
                    v154 = "Quest Number : Quest3"
                    break
                end

                if not (Quest4 ~= true) then
                    SetContent2 = SkullGuitarQuestsParagraph.SetContent
                    v154 = "Quest Number : Quest4"
                    break
                end

                if GetWP("Skull Guitar") then
                    SetContent2 = SkullGuitarQuestsParagraph.SetContent
                    v154 = "Quest Number : Collect!!"
                    break
                end

                SetContent2 = SkullGuitarQuestsParagraph.SetContent
                v154 = "Quest Number : No Quest!!"
                break
            end

            SetContent2(SkullGuitarQuestsParagraph, v154)
        end)
    end
end)
Tabs.Quests:CreateToggle({Name = "Auto Skull Guitar", Description = "", Default = false, Callback = function(enabled64)
    _G.Auto_Soul_Guitar = enabled64
end})
Tabs.Quests:CreateToggle({Name = "Auto Farm Material Skull Guitar", Description = "", Default = false, Callback = function(enabled65)
    _G.AutoMatSoul = enabled65
end})
Tabs.Quests:CreateSection("Cursed Dual Katana")

local NumberCursedDualKatanaQuestsParagraph = Tabs.Quests:CreateParagraph({Title = "Number Cursed dual katana quests", Content = "Quest Numbers :"})

spawn(function()
    while true do
        if not wait(0.2) then
            break
        end

        local SetContent3
        local v159

        if QuestYama_1 ~= true then
            if QuestYama_2 ~= true then
                if QuestYama_3 ~= true then
                    if QuestTushita_1 ~= true then
                        if QuestTushita_2 ~= true then
                            if not GetWP("Cursed Dual Katana") then
                                continue
                            end

                            SetContent3 = NumberCursedDualKatanaQuestsParagraph.SetContent
                            v159 = "Quest Numbers : CDK done!!"
                        else
                            SetContent3 = NumberCursedDualKatanaQuestsParagraph.SetContent
                            v159 = "Quest Numbers : tushita quest 2"
                        end
                    else
                        SetContent3 = NumberCursedDualKatanaQuestsParagraph.SetContent
                        v159 = "Quest Numbers : tushita quest 1"
                    end
                else
                    SetContent3 = NumberCursedDualKatanaQuestsParagraph.SetContent
                    v159 = "Quest Numbers : yama quest 3"
                end
            else
                SetContent3 = NumberCursedDualKatanaQuestsParagraph.SetContent
                v159 = "Quest Numbers : yama quest 2"
            end
        else
            SetContent3 = NumberCursedDualKatanaQuestsParagraph.SetContent
            v159 = "Quest Numbers : yama quest 1"
        end

        SetContent3(NumberCursedDualKatanaQuestsParagraph, v159)
    end
end)

Q = Tabs.Quests:CreateToggle({Name = "Auto Get CDK Last Quest", Description = "", Default = false, Callback = function(enabled66)
    _G.CDK = enabled66
end})
Q = Tabs.Quests:CreateToggle({Name = "Auto Yama CDK", Description = "", Default = false, Callback = function(enabled67)
    _G.CDK_YM = enabled67
end})
Q = Tabs.Quests:CreateToggle({Name = "Auto Tushita CDK", Description = "", Default = false, Callback = function(enabled68)
    _G.CDK_TS = enabled68
end})

Tabs.Quests:CreateSection("True Triple Katana")

local Quests = Tabs.Quests
local CreateButton = Quests.CreateButton
local v165 = {}

do
    v165.Name = "Buy Legendary Sword"
    v165.Description = ""

    v165.Callback = function()
        replicated.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "1")
        replicated.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "2")
        replicated.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "3")
    end

    CreateButton(Quests, v165)
    Tabs.Quests:CreateButton({Name = "Buy True Triple Katana Sword", Description = "", Callback = function()
        replicated.Remotes.CommF_:InvokeServer("MysteriousMan", "2")
    end})
    Q = Tabs.Quests:CreateToggle({Name = "Tween to Legendary Sword Dealer", Description = "", Default = false, Callback = function(enabled69)
        _G.Tp_LgS = enabled69
    end})
    Tabs.Quests:CreateSection("Rengoku")
    Q = Tabs.Quests:CreateToggle({Name = "Auto Rengoku Sword", Description = "", Default = false, Callback = function(enabled70)
        _G.IceBossRen = enabled70
    end})
    Q = Tabs.Quests:CreateToggle({Name = "Auto Key Rengoku", Description = "", Default = false, Callback = function(enabled71)
        _G.KeysRen = enabled71
    end})
    Tabs.Quests:CreateSection("Sword")
    Q = Tabs.Quests:CreateToggle({Name = "Auto Pole V1", Description = "", Default = false, Callback = function(enabled72)
        _G.AutoPole = enabled72
    end})
    Q = Tabs.Quests:CreateToggle({Name = "Auto Pole V2", Description = "", Default = false, Callback = function(enabled73)
        _G.AutoPoleV2 = enabled73
    end})
    Tabs.Quests:CreateToggle({Name = "Auto Saw Sword", Description = "", Default = false, Callback = function(enabled74)
        _G.AutoSaw = enabled74
    end})
    Q = Tabs.Quests:CreateToggle({Name = "Auto Saber Sword", Description = "", Default = false, Callback = function(enabled75)
        _G.AutoSaber = enabled75
    end})
    Q = Tabs.Quests:CreateToggle({Name = "Auto Warden Sword", Description = "", Default = false, Callback = function(enabled76)
        _G.WardenBoss = enabled76
    end})
    Q = Tabs.Quests:CreateToggle({Name = "Auto Long Sword", Description = "", Default = false, Callback = function(enabled77)
        _G.LongsWord = enabled77
    end})
    Q = Tabs.Quests:CreateToggle({Name = "Auto Canvendish Sword", Description = "", Default = false, Callback = function(enabled78)
        _G.Auto_Cavender = enabled78
    end})
    Q = Tabs.Quests:CreateToggle({Name = "Auto Twin Hooks", Description = "", Default = false, Callback = function(enabled79)
        _G.TwinHook = enabled79
    end})
    Q = Tabs.Quests:CreateToggle({Name = "Auto Bigmom", Description = "", Default = false, Callback = function(enabled80)
        _G.AutoBigmom = enabled80
    end})
    Q = Tabs.Quests:CreateToggle({Name = "Auto Midnight Blade", Description = "", Default = false, Callback = function(enabled81)
        _G.AutoEcBoss = enabled81
    end})
    Q = Tabs.Quests:CreateToggle({Name = "Auto Black Spikey", Description = "", Default = false, Callback = function(enabled82)
        _G.BlackSpikey = enabled82
    end})
    Q = Tabs.Quests:CreateToggle({Name = "Auto Dragon Trident", Description = "", Default = false, Callback = function(enabled83)
        _G.AutoTridentW2 = enabled83
    end})
    Q = Tabs.Quests:CreateToggle({Name = "Auto Bisento V2", Description = "", Default = false, Callback = function(enabled84)
        _G.Greybeard = enabled84
    end})
    Q = Tabs.Quests:CreateToggle({Name = "Auto Dark Blade V3", Description = "", Default = false, Callback = function(enabled85)
        _G.DarkBladev3 = enabled85
    end})
    Tabs.Quests:CreateSection("Accessories")
    Q = Tabs.Quests:CreateToggle({Name = "Auto Usoap's Hat", Description = "", Default = false, Callback = function(enabled86)
        _G.AutoGetUsoap = enabled86
    end})
    Q = Tabs.Quests:CreateToggle({Name = "Auto Marine Coat", Description = "", Default = false, Callback = function(enabled87)
        _G.MarinesCoat = enabled87
    end})
    Q = Tabs.Quests:CreateToggle({Name = "Auto Swan Coat", Description = "", Default = false, Callback = function(enabled88)
        _G.SwanCoat = enabled88
    end})
    Q = Tabs.Quests:CreateToggle({Name = "Auto Swan Glasses", Description = "", Default = false, Callback = function(enabled89)
        _G.Auto_SwanGG = enabled89
    end})
    Q = Tabs.Quests:CreateToggle({Name = "Auto Lei Accessory", Description = "", Default = false, Callback = function(enabled90)
        _G.AutoKilo = enabled90
    end})
    Tabs.Quests:CreateSection("Gun")
    Q = Tabs.Quests:CreateToggle({Name = "Auto Serpent Bow", Description = "", Default = false, Callback = function(enabled91)
        _G.AutoSerpentBow = enabled91
    end})
    Tabs.Quests:CreateSection("Other")
    Q = Tabs.Quests:CreateToggle({Name = "Auto Cybrog", Description = "", Default = false, Callback = function(enabled92)
        _G.AutoColShad = enabled92
    end})
    Q = Tabs.Quests:CreateToggle({Name = "Auto Darkbeard", Description = "", Default = false, Callback = function(enabled93)
        _G.Auto_Def_DarkCoat = enabled93
    end})
    Q = Tabs.Quests:CreateToggle({Name = "Auto Unlocked DonSwan", Description = "", Default = false, Callback = function(enabled94)
        _G.Auto_DonAcces = enabled94
    end})
    Bartilo = Tabs.Quests:CreateToggle({Name = "Auto Done Bartilo Quest", Description = "", Default = false, Callback = function(enabled95)
        _G.Bartilo_Quest = enabled95
    end})
    CitizenQ = Tabs.Quests:CreateToggle({Name = "Auto Done Citizen Quest", Description = "", Default = false, Callback = function(enabled96)
        _G.CitizenQuest = enabled96
    end})
    Q = Tabs.Quests:CreateToggle({Name = "Auto Training Dummy", Description = "", Default = false, Callback = function(enabled97)
        _G.DummyMan = enabled97
    end})
    Tabs.Quests:CreateSection("Haki Color")
    local v195 = {Name = "Buy Buso Colors", Description = "", Callback = function()
        replicated.Remotes.CommF_:InvokeServer("ColorsDealer", "2")
    end}
    Tabs.Quests:CreateButton(v195)
    local Quests2 = Tabs.Quests
    local CreateToggle = Quests2.CreateToggle
    local v198 = {Name = "Auto Rainbow Haki", Description = "", Default = false}

    local function v199(v200)
        _G.Auto_Rainbow_Haki = v200
    end

    v198.Callback = v199
    Q = CreateToggle(Quests2, v198)
    Q = Tabs.Quests:CreateToggle({Name = "Accept Rainbow Haki Quest", Description = "", Default = false, Callback = function(enabled98)
        _G.GetQFast = enabled98
    end})
    Q = Tabs.Quests:CreateToggle({Name = "Auto Teleport Barista Cousin", Description = "", Default = false, Callback = function(enabled99)
        _G.Tp_MasterA = enabled99
    end})
    Tabs.Quests:CreateSection("Observation")
    local Quests3 = Tabs.Quests
    v195 = Quests3.CreateToggle
    v199 = {Name = "Auto Farm Observation", Description = "", Default = false}

    local function v204(v205)
        _G.obsFarm = v205
    end

    v199.Callback = v204
    Q = v195(Quests3, v199)
    Q = Tabs.Quests:CreateToggle({Name = "Auto Observation V2", Description = "", Default = false, Callback = function(enabled100)
        _G.AutoKenVTWO = enabled100
    end})
    Tabs.Quests:CreateSection("Fighting Style")
    SuperHuman = Tabs.Quests:CreateToggle({Name = "Auto Superhuman", Description = "", Default = false, Callback = function(enabled101)
        _G.Auto_SuperHuman = enabled101
    end})
    DeathStep = Tabs.Quests:CreateToggle({Name = "Auto DeathStep", Description = "", Default = false, Callback = function(enabled102)
        _G.AutoDeathStep = enabled102
    end})
    SharkManV2 = Tabs.Quests:CreateToggle({Name = "Auto Sharkman Karate", Description = "", Default = false, Callback = function(enabled103)
        _G.Auto_SharkMan_Karate = enabled103
    end})
    ElectricClaw = Tabs.Quests:CreateToggle({Name = "Auto ElectricClaw", Description = "", Default = false, Callback = function(enabled104)
        _G.Auto_Electric_Claw = enabled104
    end})
    DragonTalon = Tabs.Quests:CreateToggle({Name = "Auto DragonTalon", Description = "", Default = false, Callback = function(enabled105)
        _G.AutoDragonTalon = enabled105
    end})
    Godhuman = Tabs.Quests:CreateToggle({Name = "Auto Godhuman", Description = "", Default = false, Callback = function(enabled106)
        _G.Auto_God_Human = enabled106
    end})
    local Quests4 = Tabs.Quests
    local CreateToggle2 = Quests4.CreateToggle
    local v215 = {Name = "Auto SanguineArt", Description = "", Default = false}

    v215.Callback = function(v216)
        _G.Snaguine = v216
    end

    SanguineArt = CreateToggle2(Quests4, v215)
    Tabs.Race:CreateSection("Mirage Island")
    v199 = Tabs.Race:CreateParagraph({Title = "FullMoon Status", Content = ""})
    v204 = Tabs.Race:CreateParagraph({Title = "Mirage Island Status", Content = ""})
    spawn(function()
        while true do
            if not wait(0.2) then
                break
            end

            local SetContent4
            local v218

            if not workspace.Map:FindFirstChild("MysticIsland") and not workspace._WorldOrigin.Locations.FindFirstChild(workspace._WorldOrigin.Locations, "Mirage Island") then
                SetContent4 = v204.SetContent
                v218 = "Mirage Island : False"
            else
                SetContent4 = v204.SetContent
                v218 = "Mirage Island : True"
            end

            SetContent4(v204, v218)
        end
    end)
    spawn(function()
        if wait(0.2) then
            repeat
                pcall(function()
                    local v219 = Getmoon()
                    local v220 = false
                    local SetContent5
                    local v222

                    repeat
                        if not (v219 ~= "http://www.roblox.com/asset/?id=9709135895") then
                            SetContent5 = v199.SetContent
                            v222 = "Moon : 0 / 8"
                            v220 = true
                            break
                        end

                        if not (v219 ~= "http://www.roblox.com/asset/?id=9709139597") then
                            SetContent5 = v199.SetContent
                            v222 = "Moon : 1 / 8"
                            v220 = true
                            break
                        end

                        if not (v219 ~= "http://www.roblox.com/asset/?id=9709143733") then
                            SetContent5 = v199.SetContent
                            v222 = "Moon : 2 / 8"
                            v220 = true
                            break
                        end

                        if not (v219 ~= "http://www.roblox.com/asset/?id=9709149052") then
                            SetContent5 = v199.SetContent
                            v222 = "Moon : 3 / 8 [ Next Night ]"
                            v220 = true
                            break
                        end

                        if not (v219 ~= "http://www.roblox.com/asset/?id=9709149431") then
                            SetContent5 = v199.SetContent
                            v222 = "Moon : 4 / 8 [ Full Moon ]"
                            v220 = true
                            break
                        end

                        if not (v219 ~= "http://www.roblox.com/asset/?id=9709149680") then
                            SetContent5 = v199.SetContent
                            v222 = "Moon : 5 / 8 [ Last Night ]"
                            v220 = true
                            break
                        end

                        if not (v219 ~= "http://www.roblox.com/asset/?id=9709150086") then
                            SetContent5 = v199.SetContent
                            v222 = "Moon : 6 / 8"
                            v220 = true
                            break
                        end

                        if v219 == "http://www.roblox.com/asset/?id=9709150401" then
                            SetContent5 = v199.SetContent
                            v222 = "Moon : 7 / 8"
                            v220 = true
                        end
                    until true

                    if v220 then
                        SetContent5(v199, v222)
                    end
                end)
            until not wait(0.2)

            return 
        end
    end)
    local Race = Tabs.Race
    local CreateToggle3 = Race.CreateToggle
    local v225 = {Name = "Auto Find Mirage Island", Description = "", Default = false}

    v225.Callback = function(v226)
        _G.FindMirage = v226
    end

    CreateToggle3(Race, v225)
    Tabs.Race:CreateToggle({Name = "Esp Mirage Island", Description = "", Value = false, Callback = function(enabled107)
        MirageIslandESP = enabled107

        if MirageIslandESP then
            task.spawn(function()
                while true do
                    if not MirageIslandESP then
                        break
                    end

                    if UpdateIslandMirageESP then
                        UpdateIslandMirageESP()
                    end

                    task.wait(1)
                end
            end)
            return 
        elseif UpdateIslandMirageESP then
            UpdateIslandMirageESP()
        end
    end})
    Tabs.Race:CreateToggle({Name = "Auto Tween To Mirage Island", Description = "", Default = false, Callback = function(enabled108)
        _G.AutoMysticIsland = enabled108
    end})
    Tabs.Race:CreateToggle({Name = "Auto Tween To Highest Point", Description = "", Default = false, Callback = function(enabled109)
        _G.HighestMirage = enabled109
    end})
    Tabs.Race:CreateToggle({Name = "Auto Collect Gear", Description = "", Default = false, Callback = function(enabled110)
        _G.TPGEAR = enabled110
    end})
    Tabs.Race:CreateToggle({Name = "Change Transparency can see", Description = "", Default = false, Callback = function(enabled111)
        _G.can = enabled111
    end})
    Tabs.Race:CreateToggle({Name = "Auto Tween Advanced Fruit Dealer", Description = "", Default = false, Callback = function(enabled112)
        _G.Addealer = enabled112
    end})
    Tabs.Race:CreateToggle({Name = "Auto Collect Mirage Chest", Description = "", Default = false, Callback = function(enabled113)
        _G.FarmChestM = enabled113
    end})
    Tabs.Race:CreateToggle({Name = "Auto Look At Moon", Description = "", Default = false, Callback = function(enabled114)
        LookM = enabled114
    end})
    local Race2 = Tabs.Race
    local CreateToggle4 = Race2.CreateToggle
    local v237 = {Name = "Look Moon + Auto V3", Description = "", Default = false}

    local function v238(v239)
        LookMV3 = v239
    end

    v237.Callback = v238
    CreateToggle4(Race2, v237)
    Tabs.Race:CreateButton({Name = "Talk With Stone", Description = "", Callback = function()
        replicated:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "Begin")
        replicated:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "Check")
        replicated:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "Teleport")
        replicated:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "Continue")
    end})
    Tabs.Race:CreateSection("Races V2 And V3")
    local Race3 = Tabs.Race
    local CreateToggle5 = Race3.CreateToggle
    local v242 = {Name = "Auto Upgrade Mink", Description = "", Default = false}

    v242.Callback = function(v243)
        _G.Auto_Mink = v243
    end

    RaceMink = CreateToggle5(Race3, v242)
    RaceHuman = Tabs.Race:CreateToggle({Name = "Auto Upgrade Human", Description = "", Default = false, Callback = function(enabled115)
        _G.Auto_Human = enabled115
    end})
    RaceSky = Tabs.Race:CreateToggle({Name = "Auto Upgrade Angel", Description = "", Default = false, Callback = function(enabled116)
        _G.Auto_Skypiea = enabled116
    end})
    RaceFish = Tabs.Race:CreateToggle({Name = "Auto Upgrade FishMan", Description = "", Default = false, Callback = function(enabled117)
        _G.Auto_Fish = enabled117
    end})
    Tabs.Race:CreateSection("Trial Race V4")
    v238 = Tabs.Race:CreateParagraph({Title = "Tiers V4 Status", Content = ""})
    spawn(function()
        pcall(function()
            while true do
                if not wait(0.2) then
                    break
                end

                v238:SetContent("Tiers - V4 : " .. " " .. plr.Data.Race.C.Value)
            end
        end)
    end)
    local Race4 = Tabs.Race
    local CreateToggle6 = Race4.CreateToggle
    local v249 = {Name = "Auto Pull Lever", Description = "", Default = false}

    v249.Callback = function(v250)
        _G.Lver = v250
    end

    PullLv = CreateToggle6(Race4, v249)
    Train = Tabs.Race:CreateToggle({Name = "Auto Train V4", Description = "", Default = false, Callback = function(enabled118)
        _G.AcientOne = enabled118
    end})
    Tabs.Race:CreateButton({Name = "Teleport to Temple of Time", Description = "", Callback = function()
        local LocalPlayer2 = game:GetService("Players").LocalPlayer
        local v253 = LocalPlayer2.Character and LocalPlayer2.Character:FindFirstChild("HumanoidRootPart")

        if v253 then
            v253.CFrame = CFrame.new(28286.35546875, 14895.3017578125, 102.62469482421875)
        end

        if not game:GetService("Workspace").Map:FindFirstChild("Temple of Time") and World3 then
            local MapStash = game:GetService("ReplicatedStorage"):FindFirstChild("MapStash")

            if MapStash and MapStash:FindFirstChild("Temple of Time") then
                MapStash["Temple of Time"].Parent = workspace.Map
            end
        end
    end})
    Tabs.Race:CreateButton({Name = "Teleport to Ancient One", Description = "", Callback = function()
        local LocalPlayer3 = game:GetService("Players").LocalPlayer
        local v256 = LocalPlayer3.Character and LocalPlayer3.Character:FindFirstChild("HumanoidRootPart")

        if v256 then
            v256.CFrame = CFrame.new(28286.35546875, 14895.3017578125, 102.62469482421875)
        end

        if not game:GetService("Workspace").Map:FindFirstChild("Temple of Time") and World3 then
            local MapStash2 = game:GetService("ReplicatedStorage"):FindFirstChild("MapStash")

            if MapStash2 and MapStash2:FindFirstChild("Temple of Time") then
                MapStash2["Temple of Time"].Parent = workspace.Map
            end
        end

        task.wait(2)
        tween(CFrame.new(28981.552734375, 14888.4267578125, -120.245849609375))
    end})
    Tabs.Race:CreateButton({Name = "Teleport to Ancient Clock", Description = "", Callback = function()
        local LocalPlayer4 = game:GetService("Players").LocalPlayer
        local v259 = LocalPlayer4.Character and LocalPlayer4.Character:FindFirstChild("HumanoidRootPart")
        local v260 = CFrame.new(28286.35546875, 14895.3017578125, 102.62469482421875)
        local v261 = CFrame.new(29549, 15069, -88)
        local v262 = false
        local v263 = false
        local v264

        repeat
            if not v259 then
                v264 = true
                break
            end

            v259.CFrame = v260
            v264 = true
            break
        until true

        if v264 then
            task.delay(2, function()
                _tp(v261)
            end)

            if not workspace.Map:FindFirstChild("Temple of Time") and World3 then
                v262 = true
            end
        end

        local MapStash3

        if v262 then
            MapStash3 = game:GetService("ReplicatedStorage"):FindFirstChild("MapStash")

            if MapStash3 and MapStash3:FindFirstChild("Temple of Time") then
                v263 = true
            end
        end

        if v263 then
            MapStash3["Temple of Time"].Parent = workspace.Map
        end
    end})
    Doors = Tabs.Race:CreateToggle({Name = "Auto Teleport to Race Doors", Description = "", Default = false, Callback = function(enabled119)
        _G.TPDoor = enabled119
    end})
    Trials = Tabs.Race:CreateToggle({Name = "Auto Complete Trial Race", Description = "", Default = false, Callback = function(enabled120)
        _G.Complete_Trials = enabled120
    end})
    AutoKill = Tabs.Race:CreateToggle({Name = "Auto Kill Player After Trial", Description = "", Default = false, Callback = function(enabled121)
        _G.Defeating = enabled121
    end})
    Tabs.Prehistoric:CreateSection("Dojo")
    Tabs.Prehistoric:CreateButton({Name = "Teleport To Dragon Dojo", Description = "", Callback = function()
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(5661.5322265625, 1013.0907592773438, -334.9649963378906))
        _tp(CFrame.new(5814.42724609375, 1208.3267822265625, 884.5785522460938))
    end})
    DojoQ = Tabs.Prehistoric:CreateToggle({Name = "Auto Dojo Trainer", Description = "", Default = false, Callback = function(enabled122)
        _G.Dojoo = enabled122
    end})
    BlazeEM = Tabs.Prehistoric:CreateToggle({Name = "Auto Dragon Hunter", Description = "", Default = false, Callback = function(enabled123)
        _G.FarmBlazeEM = enabled123
    end})
    Tabs.Prehistoric:CreateSection("Droco Trial")
    Toggle = Tabs.Prehistoric:CreateToggle({Name = "Tween To Upgrade Droco Trial", Description = "", Default = false, Callback = function(enabled124)
        _G.UPGDrago = enabled124
    end})
    Toggle = Tabs.Prehistoric:CreateToggle({Name = "Auto Draco V1", Description = "", Default = false, Callback = function(enabled125)
        _G.DragoV1 = enabled125
    end})
    fireflower = Tabs.Prehistoric:CreateToggle({Name = "Auto Draco V2", Description = "", Default = false, Callback = function(enabled126)
        _G.AutoFireFlowers = enabled126
    end})
    Toggle = Tabs.Prehistoric:CreateToggle({Name = "Auto Draco V3", Description = "", Default = false, Callback = function(enabled127)
        _G.DragoV3 = enabled127
    end})
    Toggle = Tabs.Prehistoric:CreateToggle({Name = "Auto Relic Draco Trial", Description = "", Default = false, Callback = function(enabled128)
        _G.Relic123 = enabled128
    end})
    local Prehistoric = Tabs.Prehistoric
    local CreateToggle7 = Prehistoric.CreateToggle
    local v278 = {Name = "Auto Train Droco v4", Description = "", Default = false}

    v278.Callback = function(v279)
        _G.TrainDrago = v279
    end

    Toggle = CreateToggle7(Prehistoric, v278)
    dragoTpVolcano = Tabs.Prehistoric:CreateToggle({Name = "Tween to Droco Trials", Description = "", Default = false, Callback = function(enabled129)
        _G.TpDrago_Prehis = enabled129
    end})
    bdrago = Tabs.Prehistoric:CreateToggle({Name = "Swap Drago Race", Description = "", Default = false, Callback = function(enabled130)
        _G.BuyDrago = enabled130
    end})
    local v283 = {Name = "Upgrade Dragon Talon With Uzoth", Description = "", Default = false, Callback = function(v282)
        _G.DT_Uzoth = v282
    end}
    UpTalon = Tabs.Prehistoric:CreateToggle(v283)
    Tabs.Prehistoric:CreateSection("Volcano Crafting")
    v283 = {Name = "Craft Dragonheart", Description = "", Callback = function()
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CraftItem", "Craft", "Dragonheart")
    end}
    Tabs.Prehistoric:CreateButton(v283)
    Tabs.Prehistoric:CreateButton({Name = "Craft Dragonstorm", Description = "", Callback = function()
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CraftItem", "Craft", "Dragonstorm")
    end})
    Tabs.Prehistoric:CreateButton({Name = "Craft Dino Hood", Description = "", Callback = function()
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CraftItem", "Craft", "DinoHood")
    end})
    Tabs.Prehistoric:CreateButton({Name = "Craft T-Rex Skull", Description = "", Callback = function()
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CraftItem", "Craft", "TRexSkull")
    end})
    Tabs.Prehistoric:CreateSection("Prehistoric Island")
    v283 = Tabs.Prehistoric:CreateParagraph({Title = "Prehistoric Island Status", Content = ""})
    spawn(function()
        while true do
            if not wait(0.2) then
                break
            end

            local SetContent6
            local v285

            if not workspace.Map:FindFirstChild("PrehistoricIsland") and not workspace._WorldOrigin.Locations.FindFirstChild(workspace._WorldOrigin.Locations, "Prehistoric Island") then
                SetContent6 = v283.SetContent
                v285 = "Prehistoric Island : False"
            else
                SetContent6 = v283.SetContent
                v285 = "Prehistoric Island : True"
            end

            SetContent6(v283, v285)
        end
    end)
    Tabs.Prehistoric:CreateButton({Name = "Craft Volcanic Magnet", Description = "", Callback = function()
        game:GetService("ReplicatedStorage").Modules.Net["RF/Craft"]:InvokeServer("PossibleHardcode", "Volcanic Magnet")
    end})
    Tabs.Prehistoric:CreateToggle({Name = "Craft Volcanic Magnet", Default = false, Callback = function(enabled131)
        getgenv().AutoCraftVolcanic = enabled131
    end})
    Tabs.Prehistoric:CreateToggle({Name = "Auto Find Prehistoric Island", Description = "", Default = false, Callback = function(enabled132)
        _G.Prehis_Find = enabled132
        PrehisUser.Find = enabled132
    end})
    Tabs.Prehistoric:CreateToggle({Name = "Auto Start Volcano Event", Default = false, Callback = function(enabled133)
        _G.AutoStartPrehistoric = enabled133
    end})
    Tabs.Prehistoric:CreateToggle({Name = "Auto Patch Volcano Event", Description = "", Default = false, Callback = function(enabled134)
        _G.Prehis_Skills = enabled134
        PrehisUser.Skills = enabled134
    end})
    Kaura = Tabs.Prehistoric:CreateToggle({Name = "Kill Aura", Description = "", Default = false, Callback = function(enabled135)
        _G.KillAuraFull = enabled135
    end})
    Vocan = Tabs.Prehistoric:CreateToggle({Name = "Auto Collect Dino Bones", Description = "", Default = false, Callback = function(enabled136)
        _G.Prehis_DB = enabled136
    end})
    Vocan = Tabs.Prehistoric:CreateToggle({Name = "Auto Collect Dragon Eggs", Description = "", Default = false, Callback = function(enabled137)
        _G.Prehis_DE = enabled137
        PrehisUser.DE = enabled137
    end})
    Toggle = Tabs.Prehistoric:CreateToggle({Name = "Auto Reset When Complete Volcano", Description = "", Default = false, Callback = function(enabled138)
        _G.ResetPH = enabled138
    end})
    Tabs.SeaEvent:CreateButton({Name = "Remove Lighting Effect", Description = "", Callback = function()
        game:GetService("Lighting").BaseAtmosphere:Destroy()
    end})
    Tabs.SeaEvent:CreateToggle({Name = "Ship Speed Modifier", Default = false, Callback = function(enabled139)
        getgenv().SpeedBoat = enabled139
    end})
    game:GetService("RunService").RenderStepped:Connect(function()
        if getgenv().SpeedBoat then
            while true do
                local LocalPlayer5 = game:GetService("Players").LocalPlayer

                if not (LocalPlayer5.Character and LocalPlayer5.Character.FindFirstChild(LocalPlayer5.Character, "Humanoid")) then
                    break
                end

                if not LocalPlayer5.Character.Humanoid.Sit then
                    break
                end

                for v296, child in pairs(game:GetService("Workspace").Boats:GetChildren()) do
                    local VehicleSeat = child:FindFirstChildWhichIsA("VehicleSeat")

                    if VehicleSeat then
                        VehicleSeat.MaxSpeed = SetSpeedBoat
                    end
                end

                break
            end
        end
    end)
    Tabs.SeaEvent:CreateSlider({Name = "Ship Speed", Min = 0, Max = 1000, Increment = 1, Default = 300, Callback = function(value6)
        SetSpeedBoat = value6
    end})
    Tabs.SeaEvent:CreateToggle({Name = "Auto Press W", Default = false, Callback = function(enabled140)
        getgenv().AutoPressW = enabled140
    end})
    Tabs.SeaEvent:CreateToggle({Name = "No Clip Ship", Default = false, Callback = function(enabled141)
        getgenv().NoClipShip = enabled141
    end})
    Tabs.SeaEvent:CreateSection("Sea Event")
    Q = Tabs.SeaEvent:CreateDropdown({Name = "Select Boats", Options = ListSeaBoat, Callback = function(selected11)
        _G.SelectedBoat = selected11
    end})
    Tabs.SeaEvent:CreateButton({Name = "Buy Boats", Description = "", Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyBoat", _G.SelectedBoat)
    end})
    Q = Tabs.SeaEvent:CreateDropdown({Name = "Select Sea Level", Options = ListSeaZone, Callback = function(selected12)
        _G.DangerSc = selected12
    end})
    Q = Tabs.SeaEvent:CreateToggle({Name = "Auto Sail Boat", Description = "", Default = false, Callback = function(enabled142)
        _G.SailBoats = enabled142
    end})
    Tabs.SeaEvent:CreateSection("Sea Event Entity")
    Tabs.SeaEvent:CreateToggle({Name = "Auto Shark", Description = "", Default = false, Callback = function(enabled143)
        _G.Shark = enabled143
    end})
    Tabs.SeaEvent:CreateToggle({Name = "Auto Piranha", Description = "", Default = false, Callback = function(enabled144)
        _G.Piranha = enabled144
    end})
    Tabs.SeaEvent:CreateToggle({Name = "Auto Terror Shark", Description = "", Default = false, Callback = function(enabled145)
        _G.TerrorShark = enabled145
    end})
    Tabs.SeaEvent:CreateToggle({Name = "Auto Fish Crew Member", Description = "", Default = false, Callback = function(enabled146)
        _G.MobCrew = enabled146
    end})
    Tabs.SeaEvent:CreateToggle({Name = "Auto Haunted Crew Member", Description = "", Default = false, Callback = function(enabled147)
        _G.HCM = enabled147
    end})
    Tabs.SeaEvent:CreateToggle({Name = "Auto Attack PirateGrandBrigade", Description = "", Default = false, Callback = function(enabled148)
        _G.PGB = enabled148
    end})
    Tabs.SeaEvent:CreateToggle({Name = "Auto Attack Fish Boat", Description = "", Default = false, Callback = function(enabled149)
        _G.FishBoat = enabled149
    end})
    Tabs.SeaEvent:CreateToggle({Name = "Auto Attack Sea Beast", Description = "", Default = false, Callback = function(enabled150)
        _G.SeaBeast1 = enabled150
    end})
    Tabs.SeaEvent:CreateSection("Sea Event Crafting")
    local SeaEvent = Tabs.SeaEvent
    local CreateButton2 = SeaEvent.CreateButton
    local v315 = {Name = "Craft SharkTooth", Description = ""}

    local function v316()
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CraftItem", "Craft", "SharkTooth")
    end

    v315.Callback = v316
    CreateButton2(SeaEvent, v315)
    Tabs.SeaEvent:CreateButton({Name = "Craft TerrorJaw", Description = "", Callback = function()
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CraftItem", "Craft", "TerrorJaw")
    end})
    Tabs.SeaEvent:CreateButton({Name = "Craft SharkAnchor", Description = "", Callback = function()
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CraftItem", "Craft", "SharkAnchor")
    end})
    Tabs.SeaEvent:CreateButton({Name = "Craft LeviathanCrown", Description = "", Callback = function()
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CraftItem", "Craft", "LeviathanCrown")
    end})
    Tabs.SeaEvent:CreateButton({Name = "Craft LeviathanShield", Description = "", Callback = function()
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CraftItem", "Craft", "LeviathanShield")
    end})
    Tabs.SeaEvent:CreateButton({Name = "Craft LeviathanBoat", Description = "", Callback = function()
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CraftItem", "Craft", "LeviathanBoat")
    end})
    local SeaEvent2 = Tabs.SeaEvent
    v316 = SeaEvent2.CreateButton
    v316(SeaEvent2, {Name = "Craft LegendaryScroll", Description = "", Callback = function()
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CraftItem", "Craft", "LegendaryScroll")
    end})
    Tabs.SeaEvent:CreateButton({Name = "Craft MythicalScroll", Description = "", Callback = function()
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CraftItem", "Craft", "MythicalScroll")
    end})
    Tabs.SeaEvent:CreateSection("Kitsune Event")
    v316 = Tabs.SeaEvent:CreateParagraph({Title = "Kitsune Island Status", Content = ""})
    spawn(function()
        while true do
            if not wait(0.2) then
                break
            end

            local SetContent7
            local v319

            if not workspace.Map:FindFirstChild("KitsuneIsland") and not workspace._WorldOrigin.Locations.FindFirstChild(workspace._WorldOrigin.Locations, "Kitsune Island") then
                SetContent7 = v316.SetContent
                v319 = "Kitsune Island : False"
            else
                SetContent7 = v316.SetContent
                v319 = "Kitsune Island : True"
            end

            SetContent7(v316, v319)
        end
    end)
    local SeaEvent3 = Tabs.SeaEvent
    local CreateToggle8 = SeaEvent3.CreateToggle
    local v322 = {Name = "Auto Find Kitsune Island", Description = "", Default = false}

    local function v323(v324)
        _G.AutofindKitIs = v324
    end

    v322.Callback = v323
    CreateToggle8(SeaEvent3, v322)
    Tabs.SeaEvent:CreateToggle({Name = "Auto Teleport to Shrine Actived", Description = "", Default = false, Callback = function(enabled151)
        _G.tweenShrine = enabled151
    end})
    Tabs.SeaEvent:CreateToggle({Name = "Auto Collect Azure Ember", Description = "", Default = false, Callback = function(enabled152)
        _G.Collect_Ember = enabled152
    end})
    Tabs.SeaEvent:CreateToggle({Name = "Auto Trade Azure Ember", Description = "", Default = false, Callback = function(enabled153)
        _G.Trade_Ember = enabled153
    end})
    Tabs.SeaEvent:CreateButton({Name = "Trade Items Azure", Description = "", Callback = function()
        replicated.Modules.Net:FindFirstChild("RF/KitsuneStatuePray"):InvokeServer()
    end})
    local SeaEvent4 = Tabs.SeaEvent
    local CreateButton3 = SeaEvent4.CreateButton
    local v330 = {Name = "Talk with kitsune statue", Description = ""}

    local function v331()
        replicated.Modules.Net:FindFirstChild("RE/TouchKitsuneStatue"):FireServer()
    end

    v330.Callback = v331
    CreateButton3(SeaEvent4, v330)
    Tabs.SeaEvent:CreateSection("Frozen Dimension")
    v323 = Tabs.SeaEvent:CreateParagraph({Title = "FrozenDimension Status", Content = ""})
    v331 = spawn
    spawn(function()
        pcall(function()
            while true do
                if not wait(0.2) then
                    break
                end

                local SetContent8
                local v333

                if workspace._WorldOrigin.Locations:FindFirstChild("Frozen Dimension") then
                    SetContent8 = v323.SetContent
                    v333 = "Frozen Dimension : True"
                else
                    SetContent8 = v323.SetContent
                    v333 = "Frozen Dimension : False"
                end

                SetContent8(v323, v333)
            end
        end)
    end)
    v331 = Tabs.SeaEvent:CreateParagraph({Title = "Spy Status", Content = ""})
    spawn(function()
        while true do
            if not wait(0.2) then
                break
            end

            pcall(function()
                local v334 = string.match(replicated.Remotes.CommF_:InvokeServer("InfoLeviathan", "1"), "%d+")

                if v334 then
                    v331:SetContent("Spy Leviathan : " .. tostring(v334))

                    if tonumber(v334) == 5 then
                        v331:SetContent("Spy Leviathan : Already Done!!")
                    end
                end
            end)
        end
    end)
    Tabs.SeaEvent:CreateButton({Name = "Buy Spy", Description = "", Callback = function()
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("InfoLeviathan", "2")
    end})
    Tabs.SeaEvent:CreateToggle({Name = "Auto Teleport Frozen Dimension", Description = "", Default = false, Callback = function(enabled154)
        _G.FrozenTP = enabled154
    end})
    Tabs.SeaEvent:CreateToggle({Name = "Auto Drive To Hydra Island", Description = "", Default = false, Callback = function(enabled155)
        _G.SailBoat_Hydra = enabled155
    end})
    Tabs.SeaEvent:CreateToggle({Name = "Auto Attack Leviathan", Description = "", Default = false, Callback = function(enabled156)
        _G.Leviathan1 = enabled156
    end})
    Tabs.Esp:CreateSection("Stats")
    StatusSelect = Tabs.Esp:CreateSlider({Name = "Stats Value", Description = "", Default = 10, Min = 0, Max = 1000, Rounding = 1, Callback = function(value7)
        pSats = value7
    end})
    StatsUpg = Tabs.Esp:CreateToggle({Name = "Auto Melee", Description = "", Default = false, Callback = function(enabled157)
        _G.Auto_Melee = enabled157
    end})
    local Esp = Tabs.Esp
    local CreateToggle9 = Esp.CreateToggle
    local v342 = {Name = "Auto Swords", Description = "", Default = false}

    v342.Callback = function(v343)
        _G.Auto_Sword = v343
    end

    StatsUpg = CreateToggle9(Esp, v342)
    StatsUpg = Tabs.Esp:CreateToggle({Name = "Auto Gun", Description = "", Default = false, Callback = function(enabled158)
        _G.Auto_Gun = enabled158
    end})
    local Esp2 = Tabs.Esp
    local CreateToggle10 = Esp2.CreateToggle
    local v347 = {Name = "Auto Blox Fruit", Description = "", Default = false}

    local function v348(v349)
        _G.Auto_DevilFruit = v349
    end

    v347.Callback = v348
    StatsUpg = CreateToggle10(Esp2, v347)
    StatsUpg = Tabs.Esp:CreateToggle({Name = "Auto Defense", Description = "", Default = false, Callback = function(enabled159)
        _G.Auto_Defense = enabled159
    end})
    Tabs.Esp:CreateSection("Esp")
    Tabs.Esp:CreateToggle({Name = "Esp Berry", Description = "", Default = false, Callback = function(enabled160)
        BerryEsp = enabled160

        if not enabled160 then
            for index2, value8 in ipairs(workspace:GetChildren()) do
                if value8:IsA("Part") and value8.Name.match(value8.Name, "BerryEspPart_.*") then
                    value8:Destroy()
                end
            end
        else
            task.spawn(function()
                while true do
                    if not BerryEsp then
                        break
                    end

                    berriesEsp()
                    task.wait()
                end
            end)
            return 
        end
    end})
    Tabs.Esp:CreateToggle({Name = "Esp Player", Description = "", Default = false, Callback = function(enabled161)
        PlayerEsp = enabled161

        if not enabled161 then
            local v355, v356 = game.Players:GetChildren()

            for v357, v358 in next, v355, v356 do
                pcall(function()
                    if not isnil(v358.Character) and not isnil(v358.Character.Head) and v358.Character.Head.FindFirstChild(v358.Character.Head, "NameEsp" .. Number) then
                        v358.Character.Head:FindFirstChild("NameEsp" .. Number):Destroy()
                    end
                end)
            end

            return 
        end

        task.spawn(function()
            while true do
                if not PlayerEsp then
                    break
                end

                EspPly()
                task.wait()
            end
        end)
    end})
    Tabs.Esp:CreateToggle({Name = "Esp Chest", Description = "", Default = false, Callback = function(enabled162)
        ChestESP = enabled162

        if not enabled162 then
            for index3, value9 in ipairs(game:GetService("CollectionService"):GetTagged("_ChestTagged")) do
                local ChestEspAttachment = value9:FindFirstChild("ChestEspAttachment")

                if ChestEspAttachment then
                    ChestEspAttachment:Destroy()
                end
            end

            return 
        end

        task.spawn(function()
            while true do
                if not ChestESP then
                    break
                end

                ChestEsp()
                task.wait()
            end
        end)
    end})
    Tabs.Esp:CreateToggle({Name = "Esp Fruit", Description = "", Default = false, Callback = function(enabled163)
        DevilFruitESP = enabled163

        if not enabled163 then
            local v364, v365 = workspace:GetChildren()

            for v366, v367 in next, v364, v365 do
                pcall(function()
                    if v367:FindFirstChild("Handle") and v367.Handle.FindFirstChild(v367.Handle, "NameEsp" .. Number) then
                        v367.Handle:FindFirstChild("NameEsp" .. Number):Destroy()
                    end
                end)
            end

            return 
        end

        task.spawn(function()
            while true do
                if not DevilFruitESP then
                    break
                end

                DevEsp()
                task.wait()
            end
        end)
    end})
    Tabs.Esp:CreateToggle({Name = "Esp Island", Description = "", Default = false, Callback = function(enabled164)
        IslandESP = enabled164

        if not enabled164 then
            local v369, v370 = workspace._WorldOrigin.Locations:GetChildren()

            for v371, v372 in next, v369, v370 do
                pcall(function()
                    if v372:FindFirstChild("NameEsp") then
                        v372:FindFirstChild("NameEsp"):Destroy()
                    end
                end)
            end
        else
            task.spawn(function()
                while true do
                    if not IslandESP then
                        break
                    end

                    LocationEsp()
                    task.wait()
                end
            end)
        end
    end})
    v348 = {Name = "Esp Flower", Description = "", Default = false, Callback = function(v373)
        FlowerESP = v373

        if v373 then
            task.spawn(function()
                while true do
                    if not FlowerESP then
                        break
                    end

                    flowerEsp()
                    task.wait()
                end
            end)
            return 
        end

        for v374, child2 in pairs(workspace:GetChildren()) do
            pcall(function()
                if not (child2.Name ~= "Flower2" and child2.Name ~= "Flower1" or not child2:FindFirstChild("NameEsp" .. Number)) then
                    child2:FindFirstChild("NameEsp" .. Number):Destroy()
                end
            end)
        end
    end}
    Tabs.Esp:CreateToggle(v348)
    v348 = {Name = "Esp Legendary Sword", Description = "", Default = false, Callback = function(v376)
        LegenS = v376
        local v377 = false
        local v378
        local Destroy

        repeat
            if not v376 then
                if workspace:FindFirstChild("Lgd") then
                    local Lgd = workspace:FindFirstChild("Lgd")
                    v378 = Lgd
                    Destroy = Lgd.Destroy
                    Destroy(Lgd)
                end
            else
                Destroy = task.spawn

                function v378()
                    while true do
                        if not LegenS then
                            break
                        end

                        LegenSword()
                        task.wait()
                    end
                end

                v377 = true
                break
            end
        until true

        if v377 then
            Destroy(v378)
        end
    end}
    Tabs.Esp:CreateToggle(v348)
    v348 = {Name = "Esp Haki Color", Description = "", Default = false, Callback = function(v381)
        ColorEsp = v381

        if not v381 then
            if workspace:FindFirstChild("Gay") then
                workspace:FindFirstChild("Gay"):Destroy()
            end

            return 
        end

        task.spawn(function()
            while true do
                if not ColorEsp then
                    break
                end

                HakiClorEsp()
                task.wait()
            end
        end)
    end}
    Tabs.Esp:CreateToggle(v348)
    v348 = {Name = "Esp Gear", Description = "", Default = false, Callback = function(v382)
        ESPGear = v382

        if not v382 then
            local MysticIsland = workspace.Map:FindFirstChild("MysticIsland")

            for key3, value10 in pairs(MysticIsland and MysticIsland:GetDescendants() or {}) do
                pcall(function()
                    if value10:FindFirstChild("NameEsp") then
                        value10:FindFirstChild("NameEsp"):Destroy()
                    end
                end)
            end
        else
            task.spawn(function()
                while true do
                    if not ESPGear then
                        break
                    end

                    gearEsp()
                    task.wait()
                end
            end)
        end
    end}
    Tabs.Esp:CreateToggle(v348)
    v348 = {Name = "Esp SeaEvent Island", Description = "", Default = false, Callback = function(v386)
        EspEventIsland = v386

        if not v386 then
            for v387, child3 in pairs(workspace._WorldOrigin.Locations:GetChildren()) do
                pcall(function()
                    if child3:FindFirstChild("NameEsp") then
                        child3:FindFirstChild("NameEsp"):Destroy()
                    end
                end)
            end
        else
            task.spawn(function()
                while true do
                    if not EspEventIsland then
                        break
                    end

                    EventIslandEsp()
                    task.wait()
                end
            end)
        end
    end}
    Tabs.Esp:CreateToggle(v348)
    local Esp3 = Tabs.Esp
    v348 = Esp3.CreateToggle
    v348(Esp3, {Name = "Esp Advanced Dealer", Description = "", Default = false, Callback = function(v390)
        advanEsp = v390

        if v390 then
            task.spawn(function()
                while true do
                    if not advanEsp then
                        break
                    end

                    AdvanFruitEsp()
                    task.wait()
                end
            end)
            return 
        end

        if workspace:FindFirstChild("Adv") then
            workspace:FindFirstChild("Adv"):Destroy()
        end
    end})
    Tabs.Raids:CreateSection("Fruit")
    v348 = Tabs.Raids:CreateParagraph({Title = "Select Fruit Shop", Content = "Loading..."})
    task.spawn(function()
        while true do
            if not task.wait(60) then
                break
            end

            pcall(function()
                v348:SetContent(getFruitStock())
            end)
        end
    end)
    pcall(function()
        v348:SetContent(getFruitStock())
    end)
    RandomFF = Tabs.Raids:CreateToggle({Name = "Auto Random Fruit", Description = "", Default = false, Callback = function(enabled165)
        _G.Random_Auto = enabled165
        _G.RandomFruitCooldown = nil
    end})
    DropF = Tabs.Raids:CreateToggle({Name = "Auto Drop Fruit", Description = "", Default = false, Callback = function(enabled166)
        _G.DropFruit = enabled166
    end})
    StoredF = Tabs.Raids:CreateToggle({Name = "Auto Store Fruit", Description = "", Default = false, Callback = function(enabled167)
        _G.StoreF = enabled167
    end})
    TwF = Tabs.Raids:CreateToggle({Name = "Auto Tween to Fruit", Description = "", Default = false, Callback = function(enabled168)
        _G.TwFruits = enabled168
    end})
    BringF = Tabs.Raids:CreateToggle({Name = "Auto Collect Fruit", Description = "", Default = false, Callback = function(enabled169)
        _G.InstanceF = enabled169
    end})
    Tabs.Raids:CreateDropdown({Name = "Select Fruit Shop", Options = {"Rocket-Rocket", "Spin-Spin", "Blade-Blade", "Spring-Spring", "Bomb-Bomb", "Smoke-Smoke", "Spike-Spike", "Flame-Flame", "Ice-Ice", "Sand-Sand", "Dark-Dark", "Eagle-Eagle", "Diamond-Diamond", "Light-Light", "Rubber-Rubber", "Ghost-Ghost", "Magma-Magma", "Quake-Quake", "Buddha-Buddha", "Love-Love", "Creation-Creation", "Spider-Spider", "Sound-Sound", "Phoenix-Phoenix", "Portal-Portal", "Lightning-Lightning", "Pain-Pain", "Blizzard-Blizzard", "Gravity-Gravity", "T-Rex-T-Rex", "Mammoth-Mammoth", "Dough-Dough", "Shadow-Shadow", "Venom-Venom", "Gas-Gas", "Control-Control", "Spirit-Spirit", "Leopard-Leopard", "Yeti-Yeti", "Kitsune-Kitsune", "Dragon-Dragon"}, Callback = function(selected13)
        getgenv().SelectFruit = selected13
    end})
    Tabs.Raids:CreateToggle({Name = "Auto Buy Fruit Shop", Default = false, Callback = function(enabled170)
        getgenv().AutoBuyFruitSniper = enabled170
    end})
    Tabs.Raids:CreateSection("Raid")
    DungeonTables = {"Flame", "Ice", "Quake", "Light", "Dark", "String", "Rumble", "Magma", "Human: Buddha", "Sand", "Bird: Phoenix", "Dough"}
    Q = Tabs.Raids:CreateDropdown({Name = "Select Chip", Description = "", Options = DungeonTables, Callback = function(selected14)
        _G.SelectChip = selected14
    end})
end

Q = Tabs.Raids:CreateToggle({Name = "Auto Select Raid Chip", Description = "", Default = false, Callback = function(enabled171)
    _G.AutoSelectDungeon = enabled171
end})

Tabs.Raids:CreateToggle({Name = "Get Fruit In Inventory Below 1M", Default = false, Callback = function(enabled172)
    getgenv().AutoGetFruit = enabled172
end})
Tabs.Raids:CreateButton({Name = "Auto Buy Chip", Description = "", Callback = function()
    if not GetBP("Special Microchip") then
        replicated.Remotes.CommF_:InvokeServer("RaidsNpc", "Select", _G.SelectChip)
    end
end})
Tabs.Raids:CreateButton({Name = "Auto Buy Chip Fruit", Description = "", Callback = function()
    if not GetBP("Special Microchip") then
        local v401 = {}
        local v402, v403 = replicated:WaitForChild("Remotes").CommF_:InvokeServer("GetFruits")

        for v404, v405 in next, v402, v403 do
            if v405.Price <= 490000 then
                table.insert(v401, v405.Name)
            end
        end

        for key4, value11 in pairs(v401) do
            for key5, value12 in pairs(DungeonTables) do
                if not GetBP("Special Microchip") then
                    replicated.Remotes.CommF_:InvokeServer("LoadFruit", tostring(value11))
                    replicated.Remotes.CommF_:InvokeServer("RaidsNpc", "Select", _G.SelectChip)
                end
            end
        end
    end
end})

AutoChipBeli = Tabs.Raids:CreateToggle({Name = "Auto Buy Chip", Description = "", Default = false, Callback = function(enabled173)
    _G.AutoChipBeli = enabled173
end})
AutoChipFruit = Tabs.Raids:CreateToggle({Name = "Auto Buy Chip Fruit", Description = "", Default = false, Callback = function(enabled174)
    _G.AutoChipFruit = enabled174
end})
StartR = Tabs.Raids:CreateToggle({Name = "Auto Start Raid", Description = "", Default = false, Callback = function(enabled175)
    _G.Auto_StartRaid = enabled175
end})
Raiding = Tabs.Raids:CreateToggle({Name = "Auto Raid + Next Island", Description = "", Default = false, Callback = function(enabled176)
    _G.Raiding = enabled176
end})
KillAuraRaid = Tabs.Raids:CreateToggle({Name = "Kill Aura (Island 4 & 5)", Description = "", Default = false, Callback = function(enabled177)
    _G.KillAuraRaid = enabled177
end})

Tabs.Raids:CreateToggle({Name = "Auto Awakening", Description = "", Default = false, Callback = function(enabled178)
    _G.Auto_Awakener = enabled178
end})
Tabs.Raids:CreateToggle({Name = "Teleport To Lab", Default = false, Callback = function(enabled179)
    _G.TpLab = enabled179

    while true do
        if not _G.TpLab then
            break
        end

        wait()

        if not _G.TpLab then
            continue
        end

        local v417
        local v418
        local v419
        local v420
        local v421

        if World2 and _G.TpLab then
            v417 = _tp
            v418 = CFrame.new
            v419 = -6438.73535
            v420 = 250.645355
            v421 = -4501.50684
        else
            if not (World3 and _G.TpLab) then
                continue
            end

            v417 = _tp
            v418 = CFrame.new
            v419 = -5046
            v420 = 314
            v421 = -2960
        end

        v417(v418(v419, v420, v421))
    end
end})
Tabs.Raids:CreateSection("Law")
Tabs.Raids:CreateButton({Name = "Buy Chip Law", Description = "", Callback = function()
    replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "Microchip", "2")
end})
Tabs.Raids:CreateButton({Name = "Start Law", Description = "", Callback = function()
    fireclickdetector(workspace.Map.CircleIsland.RaidSummon.Button.Main.ClickDetector)
end})
Tabs.Raids:CreateToggle({Name = "Auto Buy Microchip Law", Description = "", Default = false, Callback = function(enabled180)
    getgenv().AutoBuyMicrochipLaw = enabled180
end})
Tabs.Raids:CreateToggle({Name = "Auto Start Law", Description = "", Default = false, Callback = function(enabled181)
    getgenv().AutoStartLawRaids = enabled181
end})
Tabs.Raids:CreateToggle({Name = "Auto Kill Law", Description = "", Default = false, Callback = function(enabled182)
    _G.AutoLawKak = enabled182
end})
Tabs.Raids:CreateSection("Dungeon")
Tabs.Raids:CreateToggle({Name = "Auto Dungeon", Description = "", Default = false, Callback = function(enabled183)
    _G.AutoFarmDungeon = enabled183
end})
Tabs.Raids:CreateToggle({Name = "TP Exit (1)", Default = false, Callback = function(enabled184)
    _G.TPFloor1 = enabled184
end})
Tabs.Raids:CreateToggle({Name = "TP Exit (2)", Default = false, Callback = function(enabled185)
    _G.TPFloor2 = enabled185
end})
Tabs.Raids:CreateToggle({Name = "TP Exit (3)", Default = false, Callback = function(enabled186)
    _G.TPFloor3 = enabled186
end})
Tabs.Raids:CreateToggle({Name = "TP Exit (4)", Default = false, Callback = function(enabled187)
    _G.TPFloor4 = enabled187
end})
Tabs.Combat:CreateSection("Combat")

local SelectPlayersParagraph = Tabs.Combat:CreateParagraph({Title = "Select Players", Content = ""})

spawn(function()
    if wait(Sec) then
        while true do
            pcall(function()
                local v431 = # game:GetService("Players"):GetPlayers()
                local SetContent9
                local v433

                if v431 ~= 12 then
                    SetContent9 = SelectPlayersParagraph.SetContent
                    v433 = v431 .. " / 12"
                else
                    SetContent9 = SelectPlayersParagraph.SetContent
                    v433 = v431 .. " / 12 [Max]"
                end

                SetContent9(SelectPlayersParagraph, "All Players : " .. v433)
            end)

            if wait(Sec) then
                continue
            end

            return 
        end
    end
end)

local AimbotStatusParagraph = Tabs.Combat:CreateParagraph({Title = "Aimbot Status", Content = ""})

function Checking_AimStatus()
    local v435

    if _G.AimCam then
        v435 = "Aimbot Camera"
    elseif _G.AimbotGun then
        v435 = "Aimbot Guns"
    else
        v435 = ""
    end

    return v435
end

spawn(function()
    while true do
        if not wait(0.2) then
            break
        end

        pcall(function()
            local SetContent10
            local v437

            if _G.AimMethod then
                if not _G.AimCam and not _G.AimbotGun then
                    SetContent10 = AimbotStatusParagraph.SetContent
                    v437 = "Aimbot - Skills : True"
                else
                    SetContent10 = AimbotStatusParagraph.SetContent
                    v437 = "Aimbot - " .. Checking_AimStatus() .. " : True"
                end
            else
                SetContent10 = AimbotStatusParagraph.SetContent
                v437 = "Aimbot - Skills : False"
            end

            SetContent10(AimbotStatusParagraph, v437)
        end)
    end
end)
Tabs.Combat:CreateDropdown({Name = "Select Players", Description = "", Options = PlrList, Callback = function(selected15)
    _G.PlayersList = selected15
end})
Tabs.Combat:CreateToggle({Name = "Teleport To Select Players", Description = "", Default = false, Callback = function(enabled188)
    _G.TpPly = enabled188
end})
Tabs.Combat:CreateToggle({Name = "Spectate Select Players", Description = "", Default = false, Callback = function(enabled189)
    SpectatePlys = enabled189
end})
Tabs.Combat:CreateDropdown({Name = "Select Aim Method", Description = "", Options = {"Aim Player", "Nearest Aim"}, Callback = function(selected16)
    ABmethod = selected16
end})
Tabs.Combat:CreateToggle({Name = "Aimbot Method Skills", Description = "", Default = false, Callback = function(enabled190)
    _G.AimMethod = enabled190
end})
Tabs.Combat:CreateToggle({Name = "Aimbot Camera Closet Players", Description = "", Default = false, Callback = function(enabled191)
    _G.AimCam = enabled191
end})
Tabs.Combat:CreateSection("Quest Player")
Tabs.Combat:CreateButton({Name = "Get player quest", Description = "", Callback = function()
    pcall(function()
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("PlayerHunter")
    end)
end})
Tabs.Combat:CreateToggle({Name = "Auto Get Player Quest", Description = "", Default = false, Callback = function(enabled192)
    _G.AutoReceivePlayerQuest = enabled192
end})
Tabs.Combat:CreateToggle({Name = "Auto Kill Player Quest", Description = "", Default = false, Callback = function(enabled193)
    _G.AutoPlayerHunter = enabled193

    if not enabled193 then
        Useskill = false
    end
end})
Tabs.Combat:CreateToggle({Name = "Auto Enable PvP", Description = "", Default = false, Callback = function(enabled194)
    _G.AutoPvP = enabled194
end})
Tabs.Combat:CreateToggle({Name = "Auto Safe Mode", Default = false, Callback = function(enabled195)
    _G.SafeMode = enabled195
end})
Tabs.Combat:CreateSection("Local Player Setting")
Tabs.Combat:CreateToggle({Name = "Enable Fly", Default = false, Callback = function(enabled196)
    toggleFly(enabled196)
end})
Tabs.Combat:CreateSlider({Name = "Speed Fly Mode", Min = 10, Max = 200, Default = 50, Callback = function(value13)
    updateFlySpeed(value13)
end})
Tabs.Combat:CreateToggle({Name = "Dash No Cooldown", Default = false, Callback = function(enabled197)
    getgenv().DodgeNoCD = enabled197
end})
Tabs.Combat:CreateToggle({Name = "Instance Mink V3 [ INF ]", Description = "", Default = false, Callback = function(enabled198)
    InfAblities = enabled198
end})
Tabs.Combat:CreateToggle({Name = "Instance Energy [ INF ]", Description = "", Default = false, Callback = function(enabled199)
    infEnergy = enabled199

    if enabled199 then
        getInfinity_Ability("Energy", infEnergy)
    end
end})
Tabs.Combat:CreateToggle({Name = "Instance Soru [ INF ]", Description = "", Default = false, Callback = function(enabled200)
    _G.InfSoru = enabled200

    if enabled200 then
        getInfinity_Ability("Soru", _G.InfSoru)
    end
end})
Tabs.Combat:CreateToggle({Name = "Instance Observation Range [ INF ]", Description = "", Default = false, Callback = function(enabled201)
    _G.InfiniteObRange = enabled201

    if enabled201 then
        getInfinity_Ability("Observation", _G.InfiniteObRange)
    end
end})
Tabs.Combat:CreateToggle({Name = "Ignore Same Teams", Description = "", Default = false, Callback = function(enabled202)
    _G.NoAimTeam = enabled202
end})
Tabs.Combat:CreateToggle({Name = "Accept Allies", Description = "", Default = false, Callback = function(enabled203)
    _G.AcceptAlly = enabled203
end})
Tabs.Travel:CreateSection("Sea")
Tabs.Travel:CreateButton({Name = "Travel Sea 1", Description = "", Callback = function()
    replicated.Remotes.CommF_:InvokeServer("TravelMain")
end})
Tabs.Travel:CreateButton({Name = "Travel Sea 2", Description = "", Callback = function()
    replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
end})
Tabs.Travel:CreateButton({Name = "Travel Sea 3", Description = "", Callback = function()
    replicated.Remotes.CommF_:InvokeServer("TravelZou")
end})
Tabs.Travel:CreateSection("Island")

Location = {}

for v457, child4 in pairs(workspace._WorldOrigin.Locations:GetChildren()) do
    table.insert(Location, child4.Name)
end

Travelllll = Tabs.Travel:CreateDropdown({Name = "Select Island", Description = "", Options = Location, Callback = function(selected17)
    _G.Island = selected17
end})
GoIsland = Tabs.Travel:CreateToggle({Name = "Auto Teleport", Description = "", Default = false, Callback = function(enabled204)
    _G.Teleport = enabled204

    if enabled204 then
        for v461, child5 in pairs(workspace._WorldOrigin.Locations:GetChildren()) do
            if child5.Name == _G.Island then
                while true do
                    wait()
                    _tp(child5.CFrame * CFrame.new(0, 30, 0))

                    if not _G.Teleport then
                        break
                    end

                    if not (Root.CFrame == child5.CFrame) then
                        continue
                    end

                    break
                end
            end
        end
    end
end})

Tabs.Travel:CreateSection("Portal")

local v463 = false
local v464 = false
local v465
local v466
local v467

repeat
    if World1 then
        v465 = table.create(2)
        v466 = "Sky"
        v467 = "UnderWater"
        v465[1] = "Sky"
        v465[2] = "UnderWater"
        Location_Portal = v465
    else
        if World2 then
            v465 = table.create(2)
            v466 = "SwanRoom"
            v467 = "Cursed Ship"
            v463 = true
            break
        end

        if World3 then
            v465 = {"Castle On The Sea", "Mansion Cafe", "Hydra Teleport", "Canvendish Room", "Temple of Time"}
            v464 = true
        end
    end
until true

if v463 then
    v465[1] = v466
    v465[2] = v467
end

if v463 or v464 then
    Location_Portal = v465
end

PortalTP = Tabs.Travel:CreateDropdown({Name = "Select Portal", Options = Location_Portal, Callback = function(selected18)
    _G.Island_PT = selected18
end})

Tabs.Travel:CreateButton({Name = "Teleport Portal", Description = "", Callback = function()
    local IslandPT = _G.Island_PT
    local v470 = false
    local v471 = false
    local v472
    local InvokeServer
    local v474
    local v475
    local v476
    local v477
    local v478
    local v479
    local v480
    local v481
    local v482
    local v483
    local v484
    local v485
    local v486
    local v487
    local v488
    local InvokeServer2
    local v490
    local v491
    local v492
    local v493
    local v494

    repeat
        if not (IslandPT ~= "Sky") then
            local CommF = replicated.Remotes.CommF_
            v488 = CommF
            InvokeServer2 = CommF.InvokeServer
            v490 = "requestEntrance"
            v491 = Vector3.new
            v492 = -7894
            v493 = 5547
            v494 = -380
            v470 = true
            break
        end

        if not (_G.Island_PT ~= "UnderWater") then
            local CommF2 = replicated.Remotes.CommF_
            v488 = CommF2
            InvokeServer2 = CommF2.InvokeServer
            v490 = "requestEntrance"
            v491 = Vector3.new
            v492 = 61163
            v493 = 11
            v494 = 1819
            v470 = true
            break
        end

        if not (_G.Island_PT ~= "SwanRoom") then
            local CommF3 = replicated.Remotes.CommF_
            v488 = CommF3
            InvokeServer2 = CommF3.InvokeServer
            v490 = "requestEntrance"
            v491 = Vector3.new
            v492 = 2285
            v493 = 15
            v494 = 905
            v470 = true
            break
        end

        if not (_G.Island_PT ~= "Cursed Ship") then
            local CommF4 = replicated.Remotes.CommF_
            v488 = CommF4
            InvokeServer2 = CommF4.InvokeServer
            v490 = "requestEntrance"
            v491 = Vector3.new
            v492 = 923
            v493 = 126
            v494 = 32852
            v470 = true
            break
        end

        if not (_G.Island_PT ~= "Castle On The Sea") then
            local CommF5 = replicated.Remotes.CommF_
            v472 = CommF5
            InvokeServer = CommF5.InvokeServer
            v474 = "requestEntrance"
            v475 = Vector3.new
            v476 = -5097.93164
            v477 = 316.447021
            v478 = -3142.66602
            v479 = -0.405007899
            v480 = -4.31682743e-08
            v481 = 0.914313197
            v482 = -1.90943332e-08
            v483 = 1
            v484 = 3.8755779e-08
            v485 = -0.914313197
            v486 = -1.76180437e-09
            v487 = -0.405007899
            v471 = true
            break
        end

        if not (_G.Island_PT ~= "Mansion Cafe") then
            local CommF6 = replicated.Remotes.CommF_
            v488 = CommF6
            InvokeServer2 = CommF6.InvokeServer
            v490 = "requestEntrance"
            v491 = Vector3.new
            v492 = -12471.169921875
            v493 = 374.94024658203
            v494 = -7551.677734375
            v470 = true
            break
        end

        if not (_G.Island_PT ~= "Hydra Teleport") then
            local CommF7 = replicated.Remotes.CommF_
            v488 = CommF7
            InvokeServer2 = CommF7.InvokeServer
            v490 = "requestEntrance"
            v491 = Vector3.new
            v492 = 5643.45263671875
            v493 = 1013.0858154296875
            v494 = -340.51025390625
            v470 = true
            break
        end

        if not (_G.Island_PT ~= "Canvendish Room") then
            local CommF8 = replicated.Remotes.CommF_
            v488 = CommF8
            InvokeServer2 = CommF8.InvokeServer
            v490 = "requestEntrance"
            v491 = Vector3.new
            v492 = 5314.54638671875
            v493 = 22.562219619750977
            v494 = -127.06755065917969
            v470 = true
            break
        end

        if _G.Island_PT == "Temple of Time" then
            local CommF9 = replicated.Remotes.CommF_
            v472 = CommF9
            InvokeServer = CommF9.InvokeServer
            v474 = "requestEntrance"
            v475 = Vector3.new
            v476 = 28310.0234
            v477 = 14895.1123
            v478 = 109.456741
            v479 = -0.469690144
            v480 = -2.85620132e-08
            v481 = -0.882831335
            v482 = -3.23509219e-08
            v483 = 1
            v484 = -1.51411736e-08
            v485 = 0.882831335
            v486 = 2.14487486e-08
            v487 = -0.469690144
            InvokeServer(CommF9, "requestEntrance", v475(28310.0234, 14895.1123, 109.456741, v479, v480, v481, v482, 1, v484, 0.882831335, 2.14487486e-08, v487))
        end
    until true

    if v470 then
        InvokeServer2(v488, v490, v491(v492, v493, v494))
    end

    if v471 then
        InvokeServer(v472, v474, v475(v476, v477, v478, v479, v480, v481, v482, v483, v484, v485, v486, v487))
    end
end})
Tabs.Travel:CreateSection("NPC")

for v504, child6 in pairs(replicated.NPCs:GetChildren()) do
    table.insert(NPCList, child6.Name)
end

NPCsPos = Tabs.Travel:CreateDropdown({Name = "Select NPC", Options = NPCList, Callback = function(selected19)
    NPClist = selected19
end})
GoNPCs = Tabs.Travel:CreateToggle({Name = "Tween to NPC", Description = "", Default = false, Callback = function(enabled205)
    _G.TPNpc = enabled205
end})

Tabs.Shop:CreateSection("Shop")
Tabs.Shop:CreateButton({Name = "Buy Buso", Description = "", Callback = function()
    replicated.Remotes.CommF_:InvokeServer("BuyHaki", "Buso")
end})
Tabs.Shop:CreateButton({Name = "Buy Geppo", Description = "", Callback = function()
    replicated.Remotes.CommF_:InvokeServer("BuyHaki", "Geppo")
end})
Tabs.Shop:CreateButton({Name = "Buy Soru", Description = "", Callback = function()
    replicated.Remotes.CommF_:InvokeServer("BuyHaki", "Soru")
end})
Tabs.Shop:CreateButton({Name = "Buy Ken", Description = "", Callback = function()
    replicated.Remotes.CommF_:InvokeServer("KenTalk", "Buy")
end})
Tabs.Shop:CreateSection("Fighting Style")
Tabs.Shop:CreateButton({Name = "Buy Black Leg", Description = "", Callback = function()
    replicated.Remotes.CommF_:InvokeServer("BuyBlackLeg")
end})
Tabs.Shop:CreateButton({Name = "Buy Electro", Description = "", Callback = function()
    replicated.Remotes.CommF_:InvokeServer("BuyElectro")
end})
Tabs.Shop:CreateButton({Name = "Buy Fishman Karate", Description = "", Callback = function()
    replicated.Remotes.CommF_:InvokeServer("BuyFishmanKarate")
end})
Tabs.Shop:CreateButton({Name = "Buy DragonClaw", Description = "", Callback = function()
    replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "DragonClaw", "2")
end})
Tabs.Shop:CreateButton({Name = "Buy Superhuman", Description = "", Callback = function()
    replicated.Remotes.CommF_:InvokeServer("BuySuperhuman")
end})
Tabs.Shop:CreateButton({Name = "Buy Death Step", Description = "", Callback = function()
    replicated.Remotes.CommF_:InvokeServer("BuyDeathStep")
end})
Tabs.Shop:CreateButton({Name = "Buy Sharkman Karate", Description = "", Callback = function()
    replicated.Remotes.CommF_:InvokeServer("BuySharkmanKarate")
end})
Tabs.Shop:CreateButton({Name = "Buy ElectricClaw", Description = "", Callback = function()
    replicated.Remotes.CommF_:InvokeServer("BuyElectricClaw")
end})
Tabs.Shop:CreateButton({Name = "Buy DragonTalon", Description = "", Callback = function()
    replicated.Remotes.CommF_:InvokeServer("BuyDragonTalon")
end})
Tabs.Shop:CreateButton({Name = "Buy Godhuman", Description = "", Callback = function()
    replicated.Remotes.CommF_:InvokeServer("BuyGodhuman")
end})
Tabs.Shop:CreateButton({Name = "Buy SanguineArt", Description = "", Callback = function()
    replicated.Remotes.CommF_:InvokeServer("BuySanguineArt")
end})
Tabs.Shop:CreateSection("Accessories")
Tabs.Shop:CreateButton({Name = "Buy Tomoe Ring", Description = "", Callback = function()
    replicated.Remotes.CommF_:InvokeServer("BuyItem", "Tomoe Ring")
end})
Tabs.Shop:CreateButton({Name = "Buy Black Cape", Description = "", Callback = function()
    replicated.Remotes.CommF_:InvokeServer("BuyItem", "Black Cape")
end})
Tabs.Shop:CreateButton({Name = "Buy Swordsman Hat", Description = "", Callback = function()
    replicated.Remotes.CommF_:InvokeServer("BuyItem", "Swordsman Hat")
end})
Tabs.Shop:CreateButton({Name = "Buy Bizarre Rifle", Description = "", Callback = function()
    replicated.Remotes.CommF_:InvokeServer("Ectoplasm", "Buy", 1)
end})
Tabs.Shop:CreateButton({Name = "Buy Ghoul Mask", Description = "", Callback = function()
    replicated.Remotes.CommF_:InvokeServer("Ectoplasm", "Buy", 2)
end})
Tabs.Shop:CreateSection("Weapon")
Tabs.Shop:CreateButton({Name = "Buy Cutlass", Description = "", Callback = function()
    replicated.Remotes.CommF_:InvokeServer("BuyItem", "Cutlass")
end})
Tabs.Shop:CreateButton({Name = "Buy Katana", Description = "", Callback = function()
    replicated.Remotes.CommF_:InvokeServer("BuyItem", "Katana")
end})
Tabs.Shop:CreateButton({Name = "Buy Iron Mace", Description = "", Callback = function()
    replicated.Remotes.CommF_:InvokeServer("BuyItem", "Iron Mace")
end})
Tabs.Shop:CreateButton({Name = "Buy Duel Katana", Description = "", Callback = function()
    replicated.Remotes.CommF_:InvokeServer("BuyItem", "Duel Katana")
end})
Tabs.Shop:CreateButton({Name = "Buy Triple Katana", Description = "", Callback = function()
    replicated.Remotes.CommF_:InvokeServer("BuyItem", "Triple Katana")
end})
Tabs.Shop:CreateButton({Name = "Buy Pipe", Description = "", Callback = function()
    replicated.Remotes.CommF_:InvokeServer("BuyItem", "Pipe")
end})
Tabs.Shop:CreateButton({Name = "Buy Dual-Headed Blade", Description = "", Callback = function()
    replicated.Remotes.CommF_:InvokeServer("BuyItem", "Dual-Headed Blade")
end})
Tabs.Shop:CreateButton({Name = "Buy Bisento", Description = "", Callback = function()
    replicated.Remotes.CommF_:InvokeServer("BuyItem", "Bisento")
end})
Tabs.Shop:CreateButton({Name = "Buy Soul Cane", Description = "", Callback = function()
    replicated.Remotes.CommF_:InvokeServer("BuyItem", "Soul Cane")
end})
Tabs.Shop:CreateButton({Name = "Buy Slingshot", Description = "", Callback = function()
    replicated.Remotes.CommF_:InvokeServer("BuyItem", "Slingshot")
end})
Tabs.Shop:CreateButton({Name = "Buy Musket", Description = "", Callback = function()
    replicated.Remotes.CommF_:InvokeServer("BuyItem", "Musket")
end})
Tabs.Shop:CreateButton({Name = "Buy Dual Flintlock", Description = "", Callback = function()
    replicated.Remotes.CommF_:InvokeServer("BuyItem", "Dual Flintlock")
end})
Tabs.Shop:CreateButton({Name = "Buy Flintlock", Description = "", Callback = function()
    replicated.Remotes.CommF_:InvokeServer("BuyItem", "Flintlock")
end})
Tabs.Shop:CreateButton({Name = "Buy Refined Flintlock", Description = "", Callback = function()
    replicated.Remotes.CommF_:InvokeServer("BuyItem", "Refined Flintlock")
end})
Tabs.Shop:CreateButton({Name = "Buy Cannon", Description = "", Callback = function()
    replicated.Remotes.CommF_:InvokeServer("BuyItem", "Cannon")
end})
Tabs.Shop:CreateButton({Name = "Buy Kabucha", Description = "", Callback = function()
    replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "Slingshot", "2")
end})
Tabs.Shop:CreateSection("Fragment")
Tabs.Shop:CreateButton({Name = "Buy Refund Stats", Description = "", Callback = function()
    replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "Refund", "2")
end})
Tabs.Shop:CreateButton({Name = "Buy Reroll Race", Description = "", Callback = function()
    replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "Reroll", "2")
end})
Tabs.Shop:CreateButton({Name = "Buy Ghoul Race", Description = "", Callback = function()
    replicated.Remotes.CommF_:InvokeServer("Ectoplasm", " Change", 4)
end})
Tabs.Shop:CreateButton({Name = "Buy Cyborg Race (2.5k)", Description = "", Callback = function()
    replicated.Remotes.CommF_:InvokeServer("CyborgTrainer", " Buy")
end})
Tabs.Shop:CreateButton({Name = "Buy Draco Race", Description = "", Callback = function()
    _tp(CFrame.new(5814.42724609375, 1208.3267822265625, 884.5785522460938))
    local v508 = Vector3.new(5814.42724609375, 1208.3267822265625, 884.5785522460938)
    local v509 = player.Character or player.CharacterAdded:Wait()

    repeat
        wait()
    until (v509.HumanoidRootPart.Position - v508).Magnitude < 1

    game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild("RF/InteractDragonQuest"):InvokeServer({NPC = "Dragon Wizard", Command = "DragonRace"})
end})
Tabs.Misc:CreateSection("Server")
Tabs.Misc:CreateButton({Name = "Redeem All Codes", Description = "", Callback = function()
    local v510 = {"LIGHTNINGABUSE", "1LOSTADMIN", "ADMINFIGHT", "GIFTING_HOURS", "NOMOREHACK", "BANEXPLOIT", "WildDares", "BossBuild", "GetPranked", "EARN_FRUITS", "SUB2GAMERROBOT_RESET1", "KITT_RESET", "Bignews", "CHANDLER", "Fudd10", "fudd10_v2", "Sub2UncleKizaru", "FIGHT4FRUIT", "kittgaming", "TRIPLEABUSE", "Sub2CaptainMaui", "Sub2Fer999", "Enyu_is_Pro", "Magicbus", "JCWK", "StARCodeheo", "Bluxxy", "SUB2GAMERROBOT_EXP1", "Sub2NoobMaster123", "Sub2Daigrock", "Axiore", "TantaiGaming", "StrawHatMaine", "Sub2OfficialNoobie", "TheGreatAce", "JULYUPDATE_RESET", "ADMINHACKED", "SEATROLLING", "24NOADMIN", "ADMIN_TROLL", "NEWTROLL", "SECRET_ADMIN", "staffbattle", "NOEXPLOIT", "NOOB2ADMIN", "CODESLIDE", "fruitconcepts", "krazydares"}
    local Redeem = game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):FindFirstChild("Redeem")

    if Redeem then
        for index4, value14 in ipairs(v510) do
            task.wait(0)
            pcall(function()
                local InvokeServer3

                if Redeem.InvokeServer then
                    InvokeServer3 = Redeem.InvokeServer
                else
                    InvokeServer3 = Redeem.FireServer
                end

                InvokeServer3(Redeem, value14)
            end)
        end
    end
end})
Tabs.Misc:CreateButton({Name = "Rejoin Server", Description = "", Callback = function()
    game:GetService("TeleportService"):Teleport(game.PlaceId, game.Players.LocalPlayer)
end})
Tabs.Misc:CreateButton({Name = "Hop Server", Description = "", Callback = function()
    task.spawn(function()
        local HttpService = game:GetService("HttpService")
        local TeleportService = game:GetService("TeleportService")
        local PlaceId = game.PlaceId
        local Players = game:GetService("Players")
        local ok2, result2 = pcall(function()
            return HttpService:JSONDecode((game:HttpGet("https://games.roblox.com/v1/games/" .. PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"))).data
        end)

        if ok2 and result2 then
            local v521, v522, v523 = pairs(result2)
            local v524 = 0
            local v525

            for v526, v527 in v521, v522, v523 do
                if v524 == 0 then
                    if not (v527.playing < v527.maxPlayers) then
                        continue
                    end
                elseif not (v527.playing < v527.maxPlayers) then
                    v524 = 1
                    continue
                end

                v525 = v527.id
                v524 = 1
            end

            if not (v524 == 0 or not v525) then
                pcall(function()
                    TeleportService:TeleportToPlaceInstance(PlaceId, v525, Players.LocalPlayer)
                end)
            end
        end
    end)
end})
Tabs.Misc:CreateButton({Name = "Hop to Lowest Players", Description = "", Callback = function()
    local HttpService2 = game:GetService("HttpService")
    local TeleportService2 = game:GetService("TeleportService")
    local v530
    local v531

    repeat
        local v532 = ListServers(v530)
        v531 = v532.data[1]
        v530 = v532.nextPageCursor
    until v531

    TeleportService2:TeleportToPlaceInstance(game.PlaceId, v531.id, plr)
end})
Tabs.Misc:CreateButton({Name = "Hop to Lowest Pings Server", Description = "", Callback = function()
    local HttpService3 = game:GetService("HttpService")
    local TeleportService3 = game:GetService("TeleportService")
    local Stats = game:GetService("Stats")
    local PlaceId2 = game.PlaceId
    local v537 = fetchServersData(PlaceId2, 100)
    local v538 = false
    local v539
    local v540
    local v541
    local TeleportToPlaceInstance

    repeat
        if v537 then
            v539 = v537[1]

            for key6, value15 in pairs(v537) do
                if not (not (value15.ping < v539.ping) or not (value15.playing < value15.maxPlayers)) then
                    v539 = value15
                end
            end

            task.wait(0.5)
            local v545 = Stats.Network.ServerStatsItem["Data Ping"]:GetValueString()
            v540 = v545
            v541 = "(%d+)"

            if 100 <= tonumber(v545:match("(%d+)")) then
                v540 = TeleportService3
                TeleportToPlaceInstance = TeleportService3.TeleportToPlaceInstance
                v541 = PlaceId2
                v538 = true
                break
            end
        end
    until true

    if v538 then
        TeleportToPlaceInstance(v540, v541, v539.id)
    end
end})
Tabs.Misc:CreateTextBox({Name = "Input Job Id", Placeholder = "Job ID", ClearOnFocus = true, Callback = function(v546)
    getgenv().Job = v546
end})
Tabs.Misc:CreateButton({Name = "Teleport Job ID", Description = "", Callback = function()
    if getgenv().Job and getgenv().Job ~= "" then
        game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, getgenv().Job, game.Players.LocalPlayer)
    end
end})
Tabs.Misc:CreateButton({Name = "Copy Job ID", Description = "", Callback = function()
    setclipboard(tostring(game.JobId))
end})
Tabs.Misc:CreateSection("GUI")
Tabs.Misc:CreateButton({Name = "Open Awakenings Expert", Description = "", Callback = function()
    plr.PlayerGui.Main.AwakeningToggler.Visible = true
end})
Tabs.Misc:CreateButton({Name = "Open Title Selection", Description = "", Callback = function()
    replicated.Remotes.CommF_:InvokeServer("getTitles", true)
    plr.PlayerGui.Main.Titles.Visible = true
end})

DisbleChat = Tabs.Misc:CreateToggle({Name = "Disable Chat GUI", Description = "", Default = false, Callback = function(enabled206)
    _G.Rechat = enabled206
    local v548 = false
    local v549
    local SetCoreGuiEnabled
    local Chat
    local v552

    repeat
        do
            if not (_G.Rechat ~= true) then
                local StarterGui = game:GetService("StarterGui")
                v549 = StarterGui
                SetCoreGuiEnabled = StarterGui.SetCoreGuiEnabled
                Chat = Enum.CoreGuiType.Chat
                v552 = false
                v548 = true
                break
            end

            if _G.chat == false then
                local StarterGui2 = game:GetService("StarterGui")
                v549 = StarterGui2
                SetCoreGuiEnabled = StarterGui2.SetCoreGuiEnabled
                Chat = Enum.CoreGuiType.Chat
                v552 = true
                SetCoreGuiEnabled(StarterGui2, Chat, true)
            end
        end
    until true

    if v548 then
        SetCoreGuiEnabled(v549, Chat, v552)
    end
end})
DisbleLeaderB = Tabs.Misc:CreateToggle({Name = "Disable Leader Board GUI", Description = "", Default = false, Callback = function(enabled207)
    ReLeader = enabled207
    local v556 = false
    local v557
    local SetCoreGuiEnabled2
    local PlayerList
    local v560

    repeat
        do
            if not (ReLeader ~= true) then
                local StarterGui3 = game:GetService("StarterGui")
                v557 = StarterGui3
                SetCoreGuiEnabled2 = StarterGui3.SetCoreGuiEnabled
                PlayerList = Enum.CoreGuiType.PlayerList
                v560 = false
                v556 = true
                break
            end

            if ReLeader == false then
                local StarterGui4 = game:GetService("StarterGui")
                v557 = StarterGui4
                SetCoreGuiEnabled2 = StarterGui4.SetCoreGuiEnabled
                PlayerList = Enum.CoreGuiType.PlayerList
                v560 = true
                SetCoreGuiEnabled2(StarterGui4, PlayerList, true)
            end
        end
    until true

    if v556 then
        SetCoreGuiEnabled2(v557, PlayerList, v560)
    end
end})

Tabs.Misc:CreateSection("Boost FPS")

rtxM = Tabs.Misc:CreateToggle({Name = "Turn on RTX Mode", Description = "", Default = false, Callback = function(enabled208)
    _G.RTXMode = enabled208
    local Lighting2 = game.Lighting
    local v565 = Instance.new("ColorCorrectionEffect", Lighting2)
    local v566 = Instance.new("ColorCorrectionEffect", Lighting2)
    OldAmbient = Lighting2.Ambient
    OldBrightness = Lighting2.Brightness
    OldColorShift_Top = Lighting2.ColorShift_Top
    OldBrightnessc = v565.Brightness
    OldContrastc = v565.Contrast
    OldTintColorc = v565.TintColor
    OldTintColore = v566.TintColor

    if _G.RTXMode then
        while true do
            local v567 = false

            while true do
                if not _G.RTXMode then
                    v567 = true
                    break
                end

                wait()
                Lighting2.Ambient = Color3.fromRGB(33, 33, 33)
                Lighting2.Brightness = 0.3
                v565.Brightness = 0.176
                v565.Contrast = 0.39
                v565.TintColor = Color3.fromRGB(217, 145, 57)
                game.Lighting.FogEnd = 999
                break
            end

            if v567 then
                break
            end

            if not plr.Character.HumanoidRootPart:FindFirstChild("PointLight") then
                local v568 = Instance.new("PointLight")
                v568.Parent = plr.Character.HumanoidRootPart
                v568.Range = 15
                v568.Color = Color3.fromRGB(217, 145, 57)
            end

            if _G.RTXMode then
                continue
            end

            Lighting2.Ambient = OldAmbient
            Lighting2.Brightness = OldBrightness
            Lighting2.ColorShift_Top = OldColorShift_Top
            v565.Contrast = OldContrastc
            v565.Brightness = OldBrightnessc
            v565.TintColor = OldTintColorc
            v566.TintColor = OldTintColore
            game.Lighting.FogEnd = 2500
            plr.Character.HumanoidRootPart:FindFirstChild("PointLight"):Destroy()
        end
    end
end})

Tabs.Misc:CreateButton({Name = "Turn on Fast Mode", Description = "", Callback = function()
    local v569, v570 = workspace:GetDescendants()

    for v571, v572 in next, v569, v570 do
        if table.find(Past, v572.ClassName) then
            v572.Material = "Plastic"
        end
    end
end})
Tabs.Misc:CreateButton({Name = "Turn on Low CPU", Description = "", Callback = function()
    LowCpu()
end})
Tabs.Misc:CreateButton({Name = "Remove Sky Fog", Description = "", Callback = function()
    if Lighting:FindFirstChild("LightingLayers") then
        Lighting.LightingLayers:Destroy()
    end

    if Lighting:FindFirstChild("SeaTerrorCC") then
        Lighting.SeaTerrorCC:Destroy()
    end

    if Lighting:FindFirstChild("FantasySky") then
        Lighting.FantasySky:Destroy()
    end
end})
Tabs.Misc:CreateSection("Other")
Tabs.Misc:CreateButton({Name = "Rain Fruits (Client)", Description = "", Callback = function()
    local v573, v574, v575 = pairs(game:GetObjects("rbxassetid://14759368201")[1]:GetChildren())
    local v576 = 0

    for v577, v578 in v573, v574, v575 do
        local v579 = false
        local v580 = false

        if v576 == 0 then
            v578.Parent = game.Workspace.Map
            v578:MoveTo(plr.Character.PrimaryPart.Position + Vector3.new(math.random(-50, 50), 100, math.random(-50, 50)))

            if v578.Fruit:FindFirstChild("AnimationController") then
                v578.Fruit:FindFirstChild("AnimationController"):LoadAnimation(v578.Fruit:FindFirstChild("Idle")):Play()
            end
        else
            v578.Parent = game.Workspace.Map
            v578:MoveTo(plr.Character.PrimaryPart.Position + Vector3.new(math.random(-50, 50), 100, math.random(-50, 50)))
            v579 = true
        end

        if v579 and v578.Fruit:FindFirstChild("AnimationController") then
            v580 = true
        end

        if v580 then
            v578.Fruit:FindFirstChild("AnimationController"):LoadAnimation(v578.Fruit:FindFirstChild("Idle")):Play()
        end

        v578.Handle.Touched:Connect(function(v581)
            if v581.Parent == plr.Character then
                v578.Parent = plr.Backpack
                plr.Character.Humanoid:EquipTool(v578)
            end
        end)
        v576 = 1
    end
end})

briggt1 = Tabs.Misc:CreateToggle({Name = "Turn on Full Bright", Description = "", Default = false, Callback = function(enabled209)
    bright = enabled209

    do
        local v583
        local v584
        local v585
        local v586
        local v587

        if enabled209 ~= true then
            Lighting.Ambient = Color3.new(0, 0, 0)
            Lighting.ColorShift_Bottom = Color3.new(0, 0, 0)
            v583 = Lighting
            v584 = Color3.new
            v585 = 0
            v586 = 0
            v587 = 0
        else
            Lighting.Ambient = Color3.new(1, 1, 1)
            Lighting.ColorShift_Bottom = Color3.new(1, 1, 1)
            v583 = Lighting
            v584 = Color3.new
            v585 = 1
            v586 = 1
            v587 = 1
        end

        v583.ColorShift_Top = v584(v585, v586, v587)
    end
end})

Tabs.Misc:CreateButton({Name = "Turn on increase Boats", Description = "", Callback = function()
    for v588, descendant2 in pairs(workspace.Boats:GetDescendants()) do
        if table.find(ListSeaBoat, descendant2.Name) and tostring(descendant2.Owner.Value) == tostring(plr.Name) then
            descendant2.VehicleSeat.MaxSpeed = 350
            descendant2.VehicleSeat.Torque = 0.2
            descendant2.VehicleSeat.TurnSpeed = 5
            descendant2.VehicleSeat.HeadsUpDisplay = true
        end
    end
end})
Tabs.Misc:CreateButton({Name = "Set Pirate Team", Description = "", Callback = function()
    Pirates()
end})
Tabs.Misc:CreateButton({Name = "Set Marine Team", Description = "", Callback = function()
    Marines()
end})

UnPortal = Tabs.Misc:CreateToggle({Name = "Unlock All Portals", Description = "", Default = false, Callback = function(enabled210)
    _G.PortalUnLock = enabled210
end})
HakiSt = {"State 0", "State 1", "State 2", "State 3", "State 4", "State 5"}
HakiStat = Tabs.Misc:CreateDropdown({Name = "Select Haki States", Options = HakiSt, Callback = function(selected20)
    _G.SelectStateHaki = selected20
end})

Tabs.Misc:CreateButton({Name = "ChangeBusoStage", Description = "", Callback = function()
    local SelectStateHaki = _G.SelectStateHaki
    local v593 = false
    local v594
    local InvokeServer4
    local v596
    local v597

    repeat
        if not (SelectStateHaki ~= "State 0") then
            local CommF10 = replicated.Remotes.CommF_
            v594 = CommF10
            InvokeServer4 = CommF10.InvokeServer
            v596 = "ChangeBusoStage"
            v597 = 0
            v593 = true
            break
        end

        if not (_G.SelectStateHaki ~= "State 1") then
            local CommF11 = replicated.Remotes.CommF_
            v594 = CommF11
            InvokeServer4 = CommF11.InvokeServer
            v596 = "ChangeBusoStage"
            v597 = 1
            v593 = true
            break
        end

        if not (_G.SelectStateHaki ~= "State 2") then
            local CommF12 = replicated.Remotes.CommF_
            v594 = CommF12
            InvokeServer4 = CommF12.InvokeServer
            v596 = "ChangeBusoStage"
            v597 = 2
            v593 = true
            break
        end

        if not (_G.SelectStateHaki ~= "State 3") then
            local CommF13 = replicated.Remotes.CommF_
            v594 = CommF13
            InvokeServer4 = CommF13.InvokeServer
            v596 = "ChangeBusoStage"
            v597 = 3
            v593 = true
            break
        end

        if not (_G.SelectStateHaki ~= "State 4") then
            local CommF14 = replicated.Remotes.CommF_
            v594 = CommF14
            InvokeServer4 = CommF14.InvokeServer
            v596 = "ChangeBusoStage"
            v597 = 4
            v593 = true
            break
        end

        if _G.SelectStateHaki == "State 5" then
            local CommF15 = replicated.Remotes.CommF_
            v594 = CommF15
            InvokeServer4 = CommF15.InvokeServer
            v596 = "ChangeBusoStage"
            v597 = 5
            v593 = true
        end
    until true

    if v593 then
        InvokeServer4(v594, v596, v597)
    end
end})

DayN = Tabs.Misc:CreateDropdown({Name = "Select Time", Description = "", Options = {"Day", "Night"}, Default = Day, Callback = function(selected21)
    _G.SelectDN = selected21
end})
dayornight = Tabs.Misc:CreateToggle({Name = "Turn on Time", Description = "", Default = false, Callback = function(enabled211)
    _G.daylightN = enabled211
end})
walkWater = Tabs.Misc:CreateToggle({Name = "Turn on Walk on Water", Description = "", Default = true, Callback = function(enabled212)
    _G.WalkWater_Part = enabled212

    do
        local v607
        local v608
        local v609
        local v610

        if _G.WalkWater_Part then
            v607 = game:GetService("Workspace").Map["WaterBase-Plane"]
            v608 = Vector3.new
            v609 = 1000
            v610 = 112
        else
            v607 = game:GetService("Workspace").Map["WaterBase-Plane"]
            v608 = Vector3.new
            v609 = 1000
            v610 = 80
        end

        v607.Size = v608(v609, v610, 1000)
    end
end})
iceWalk = Tabs.Misc:CreateToggle({Name = "Turn on Ice Walk", Description = "", Default = false, Callback = function(enabled213)
    _G.WalkWater = enabled213
end})

Window:Notify({Title = "Lunar Hub", Description = "Lunar Hub comeback", Icon = "rbxassetid://120842175293595", Duration = 5})
