local UserInputService
local v2
local v3
local v4
local v5

do
    UserInputService = game:GetService("UserInputService")
    FARM_RANGE = FARM_RANGE or 300
    Range = Range or 100
    ply = ply or game:GetService("Players")
    local v6 = Core or {}
    Core = v6
    getgenv().Core = v6
    ply = game.Players
    plr = ply.LocalPlayer
    Root = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
    replicated = game:GetService("ReplicatedStorage")
    Lv = game.Players.LocalPlayer.Data.Level.Value
    TeleportService = game:GetService("TeleportService")
    TW = game:GetService("TweenService")
    Lighting = game:GetService("Lighting")
    Enemies = workspace.Enemies
    vim1 = game:GetService("VirtualInputManager")
    vim2 = game:GetService("VirtualUser")
    TeamSelf = plr.Team
    RunSer = game:GetService("RunService")
    Stats = game:GetService("Stats")
    Energy = plr.Character and plr.Character:FindFirstChild("Energy") and plr.Character.Energy.Value or 100
    BringConnections = {}
    BossList = {}
    MaterialList = {}
    NPCList = {}
    PlrList = {}
    shouldTween = false
    getgenv().OnFarm = false
    getgenv().AutoMaterial = false
    NextIs = false
    senth = false
    senth2 = false
    SoulGuitar = false
    KenTest = true
    debug = false
    Brazier1 = false
    Brazier2 = false
    Brazier3 = false

    for v7, player in pairs(game:GetService("Players"):GetPlayers()) do
        table.insert(PlrList, player.Name)
    end

    game:GetService("Players").PlayerAdded:Connect(function(v9)
        table.insert(PlrList, v9.Name)
    end)
    game:GetService("Players").PlayerRemoving:Connect(function(v10)
        local v11 = table.find(PlrList, v10.Name)

        if v11 then
            table.remove(PlrList, v11)
        end
    end)
    PrehisUser = {Find = false, Skills = false, DE = false}
    plr.CharacterAdded:Connect(function(v12)
        local HumanoidRootPart = v12:WaitForChild("HumanoidRootPart", 15)

        if HumanoidRootPart then
            Root = HumanoidRootPart
        end
    end)

    repeat
        local v14 = plr.PlayerGui:WaitForChild("Main"):WaitForChild("Loading") and game:IsLoaded()
        task.wait()
    until v14

    local v15 = game.PlaceId == 2753915549 or game.PlaceId == 85211729168715
    World1 = v15
    local v16 = game.PlaceId == 4442272183 or game.PlaceId == 79091703265657
    World2 = v16
    local v17 = game.PlaceId == 7449423635 or game.PlaceId == 100117331123089
    World3 = v17

    function Marines()
        replicated.Remotes.CommF_:InvokeServer("SetTeam", "Marines")
    end

    function Pirates()
        replicated.Remotes.CommF_:InvokeServer("SetTeam", "Pirates")
    end

    local v18 = false
    local v19

    if v15 then
        v19 = {"The Gorilla King", "Bobby", "The Saw", "Yeti", "Mob Leader", "Vice Admiral", "Saber Expert", "Warden", "Chief Warden", "Swan", "Magma Admiral", "Fishman Lord", "Wysper", "Thunder God", "Cyborg", "Ice Admiral", "Greybeard"}
        v18 = true
    elseif v16 then
        v19 = {"Diamond", "Jeremy", "Orbitus", "Don Swan", "Smoke Admiral", "Awakened Ice Admiral", "Tide Keeper", "Darkbeard", "Cursed Captain", "Order"}
        v18 = true
    elseif v17 then
        v19 = {"Stone", "Hydra Leader", "Kilo Admiral", "Captain Elephant", "Beautiful Pirate", "Cake Queen", "Dough King", "Longma", "Soul Reaper", "rip_indra True Form", "Tyrant of the Skies"}
        v18 = true
    end

    if v18 then
        BossList = v19
    end

    local v20 = false
    local v21

    if v15 then
        v21 = {"Leather + Scrap Metal", "Angel Wings", "Magma Ore", "Fish Tail"}
        v20 = true
    elseif v16 then
        v21 = {"Leather + Scrap Metal", "Radioactive Material", "Ectoplasm", "Mystic Droplet", "Magma Ore", "Vampire Fang"}
        v20 = true
    elseif v17 then
        v21 = {"Scrap Metal", "Demonic Wisp", "Conjured Cocoa", "Dragon Scale", "Gunpowder", "Fish Tail", "Mini Tusk"}
        v20 = true
    end

    if v20 then
        MaterialList = v21
    end

    local v22 = table.create(12)
    v22[1] = "Flame"
    v22[2] = "Ice"
    v22[3] = "Quake"
    v22[4] = "Light"
    v22[5] = "Dark"
    v22[6] = "String"
    v22[7] = "Rumble"
    v22[8] = "Magma"
    v22[9] = "Human: Buddha"
    v22[10] = "Sand"
    v22[11] = "Bird: Phoenix"
    v22[12] = "Dough"
    DungeonTables = v22
    local v23 = table.create(4)
    v23[1] = "Snow Lurker"
    v23[2] = "Arctic Warrior"
    v23[3] = "Hidden Key"
    v23[4] = "Awakened Ice Admiral"
    RenMon = v23
    local v24 = table.create(2)
    v24.Mob = "Mythological Pirate"
    v24.Mob2 = "Cursed Skeleton"
    v24[1] = "Hell's Messenger"
    v24.Mob3 = "Cursed Skeleton"
    v24[2] = "Heaven's Guardian"
    CursedTables = v24
    v2 = table.create(5)
    v3 = "Part"
    v4 = "SpawnLocation"
    v5 = "Terrain"
end

local v25
local v26
local module
local v28

do
    v2[1] = v3
    v2[2] = v4
    v2[3] = v5
    v2[4] = "WedgePart"
    v2[5] = "MeshPart"
    Past = v2
    local v29 = table.create(2)
    v29[1] = "Swan Pirate"
    v29[2] = "Jeremy"
    BartMon = v29
    local v30 = table.create(2)
    v30[1] = "Forest Pirate"
    v30[2] = "Captain Elephant"
    CitizenTable = v30
    local v31 = table.create(3)
    v31[1] = "Fajita"
    v31[2] = "Jeremy"
    v31[3] = "Diamond"
    Human_v3_Mob = v31
    local v32 = table.create(7)
    v32[1] = "Beast Hunter"
    v32[2] = "Lantern"
    v32[3] = "Guardian"
    v32[4] = "Grand Brigade"
    v32[5] = "Dinghy"
    v32[6] = "Sloop"
    v32[7] = "The Sentinel"
    AllBoats = v32
    local v33 = table.create(1)
    v33[1] = "Cookie Crafter"
    mastery1 = v33
    local v34 = table.create(1)
    v34[1] = "Reborn Skeleton"
    mastery2 = v34
    local v35 = {}
    v35["Pirate Millionaire"] = CFrame.new(-712.8272705078125, 98.5770492553711, 5711.9541015625)
    v35["Pistol Billionaire"] = CFrame.new(-723.4331665039062, 147.42906188964844, 5931.9931640625)
    v35["Dragon Crew Warrior"] = CFrame.new(7021.50439453125, 55.76270294189453, -730.1290893554688)
    v35["Dragon Crew Archer"] = CFrame.new(6625, 378, 244)
    v35["Female Islander"] = CFrame.new(4692.7939453125, 797.9766845703125, 858.8480224609375)
    v35["Venomous Assailant"] = CFrame.new(4902, 670, 39)
    v35["Marine Commodore"] = CFrame.new(2401, 123, -7589)
    v35["Marine Rear Admiral"] = CFrame.new(3588, 229, -7085)
    v35["Fishman Raider"] = CFrame.new(-10941, 332, -8760)
    v35["Fishman Captain"] = CFrame.new(-11035, 332, -9087)
    v35["Forest Pirate"] = CFrame.new(-13446, 413, -7760)
    v35["Mythological Pirate"] = CFrame.new(-13510, 584, -6987)
    v35["Jungle Pirate"] = CFrame.new(-11778, 426, -10592)
    v35["Musketeer Pirate"] = CFrame.new(-13282, 496, -9565)
    v35["Reborn Skeleton"] = CFrame.new(-8764, 142, 5963)
    v35["Living Zombie"] = CFrame.new(-10227, 421, 6161)
    v35["Demonic Soul"] = CFrame.new(-9579, 6, 6194)
    v35["Posessed Mummy"] = CFrame.new(-9579, 6, 6194)
    v35["Peanut Scout"] = CFrame.new(-1993, 187, -10103)
    v35["Peanut President"] = CFrame.new(-2215, 159, -10474)
    v35["Ice Cream Chef"] = CFrame.new(-877, 118, -11032)
    v35["Ice Cream Commander"] = CFrame.new(-877, 118, -11032)
    v35["Cookie Crafter"] = CFrame.new(-2021, 38, -12028)
    v35["Cake Guard"] = CFrame.new(-2024, 38, -12026)
    v35["Baking Staff"] = CFrame.new(-1932, 38, -12848)
    v35["Head Baker"] = CFrame.new(-1932, 38, -12848)
    v35["Cocoa Warrior"] = CFrame.new(95, 73, -12309)
    v35["Chocolate Bar Battler"] = CFrame.new(647, 42, -12401)
    v35["Sweet Thief"] = CFrame.new(116, 36, -12478)
    v35["Candy Rebel"] = CFrame.new(47, 61, -12889)
    v35.Ghost = CFrame.new(5251, 5, 1111)
    PosMsList = v35
    Remotes = {RFJobsRemoteFunction = replicated.Modules.Net["RF/JobsRemoteFunction"], RFCraft = replicated:WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RF/Craft")}

    function EquipWeapon(v36)
        if v36 and plr.Backpack:FindFirstChild(v36) then
            plr.Character.Humanoid:EquipTool(plr.Backpack:FindFirstChild(v36))
        end
    end

    function weaponSc(v37)
        for v38, child in pairs(plr.Backpack:GetChildren()) do
            if not (not child:IsA("Tool") or not (child.ToolTip == v37)) then
                EquipWeapon(child.Name)
            end
        end
    end

    Attack = {}
    Attack.__index = Attack

    Attack.Alive = function(v40)
        if not v40 then
            return false
        end

        local Humanoid = v40:FindFirstChild("Humanoid")
        local HumanoidRootPart2 = v40:FindFirstChild("HumanoidRootPart")
        return Humanoid ~= nil and Humanoid.Health > 0 and HumanoidRootPart2 ~= nil
    end

    Attack.Pos = function(v43, v44)
        while true do
            return (Root.Position - v43.Position).Magnitude <= v44
        end
    end

    Attack.Dist = function(v45, v46)
        local v47 = v45 and v45:FindFirstChild("HumanoidRootPart")
        return v47 and (Root.Position - v47.Position).Magnitude <= v46 or false
    end

    Attack.DistH = function(v48, v49)
        local v50 = v48 and v48:FindFirstChild("HumanoidRootPart")
        return v50 and (Root.Position - v50.Position).Magnitude > v49 or false
    end

    Attack.Kill = function(v51, v52)
        if not (not v51 or not v52) then
            local HumanoidRootPart3 = v51:FindFirstChild("HumanoidRootPart")

            if HumanoidRootPart3 then
                if not v51:GetAttribute("Locked") then
                    v51:SetAttribute("Locked", HumanoidRootPart3.CFrame)
                end

                PosMon = v51:GetAttribute("Locked").Position
                BringEnemy()
                EquipWeapon(_G.SelectWeapon)
                local Tool = game.Players.LocalPlayer.Character:FindFirstChildOfClass("Tool")
                local v55 = Tool and Tool:FindFirstChild("ToolTip") and Tool.ToolTip
                local v56
                local v57
                local Angles
                local v59
                local v60

                if not v55 or v55 ~= "Blox Fruit" then
                    v56 = _tp
                    v57 = HumanoidRootPart3.CFrame * CFrame.new(0, 10, 0)
                    Angles = CFrame.Angles
                    v59 = 0
                    v60 = math.rad(180)
                else
                    v56 = _tp
                    v57 = HumanoidRootPart3.CFrame * CFrame.new(0, 30, 0)
                    Angles = CFrame.Angles
                    v59 = 0
                    v60 = math.rad(90)
                end

                v56(v57 * Angles(v59, v60, 0))

                if RandomCFrame then
                    task.wait(0.5)
                    _tp(HumanoidRootPart3.CFrame * CFrame.new(0, 30, 25))
                    task.wait(0.5)
                    _tp(HumanoidRootPart3.CFrame * CFrame.new(25, 30, 0))
                    task.wait(0.5)
                    _tp(HumanoidRootPart3.CFrame * CFrame.new(-25, 30, 0))
                    task.wait(0.5)
                    _tp(HumanoidRootPart3.CFrame * CFrame.new(0, 30, 25))
                    task.wait(0.5)
                    _tp(HumanoidRootPart3.CFrame * CFrame.new(-25, 30, 0))
                end
            end
        end
    end

    Attack.Kill2 = function(v61, v62)
        if not (not v61 or not v62) then
            if not v61:GetAttribute("Locked") then
                v61:SetAttribute("Locked", v61.HumanoidRootPart.CFrame)
            end

            PosMon = v61:GetAttribute("Locked").Position
            BringEnemy()
            EquipWeapon(_G.SelectWeapon)
            local Tool2 = game.Players.LocalPlayer.Character:FindFirstChildOfClass("Tool")
            local v64 = Tool2 and Tool2:FindFirstChild("ToolTip") and Tool2.ToolTip
            local v65
            local v66
            local Angles2
            local v68
            local v69
            local v70

            if not v64 or v64 ~= "Blox Fruit" then
                v65 = _tp
                v66 = v61.HumanoidRootPart.CFrame * CFrame.new(0, 10, 8)
                Angles2 = CFrame.Angles
                v68 = 0
                v69 = math.rad
                v70 = 180
            else
                v65 = _tp
                v66 = v61.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0)
                Angles2 = CFrame.Angles
                v68 = 0
                v69 = math.rad
                v70 = 90
            end

            v65(v66 * Angles2(v68, v69(v70), 0))

            if RandomCFrame then
                task.wait(0.1)
                _tp(v61.HumanoidRootPart.CFrame * CFrame.new(0, 30, 25))
                task.wait(0.1)
                _tp(v61.HumanoidRootPart.CFrame * CFrame.new(25, 30, 0))
                task.wait(0.1)
                _tp(v61.HumanoidRootPart.CFrame * CFrame.new(-25, 30, 0))
                task.wait(0.1)
                _tp(v61.HumanoidRootPart.CFrame * CFrame.new(0, 30, 25))
                task.wait(0.1)
                _tp(v61.HumanoidRootPart.CFrame * CFrame.new(-25, 30, 0))
            end
        end
    end

    Attack.KillSea = function(v71, v72)
        if not (not v71 or not v72) then
            if not v71:GetAttribute("Locked") then
                v71:SetAttribute("Locked", v71.HumanoidRootPart.CFrame)
            end

            PosMon = v71:GetAttribute("Locked").Position
            BringEnemy()
            EquipWeapon(_G.SelectWeapon)
            local Tool3 = game.Players.LocalPlayer.Character:FindFirstChildOfClass("Tool")
            local v74 = Tool3 and Tool3:FindFirstChild("ToolTip") and Tool3.ToolTip
            local v75
            local v76

            if not v74 or v74 ~= "Blox Fruit" then
                notween(v71.HumanoidRootPart.CFrame * CFrame.new(0, 50, 8))
                task.wait(0.85)
                notween(v71.HumanoidRootPart.CFrame * CFrame.new(0, 400, 0))
                v75 = task.wait
                v76 = 1
            else
                v75 = _tp
                v76 = v71.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0) * CFrame.Angles(0, math.rad(90), 0)
            end

            v75(v76)
        end
    end

    Attack.Sword = function(v77, v78)
        if not (not v77 or not v78) then
            if not v77:GetAttribute("Locked") then
                v77:SetAttribute("Locked", v77.HumanoidRootPart.CFrame)
            end

            PosMon = v77:GetAttribute("Locked").Position
            BringEnemy()
            weaponSc("Sword")
            _tp(v77.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))

            if RandomCFrame then
                task.wait(0.1)
                _tp(v77.HumanoidRootPart.CFrame * CFrame.new(0, 30, 25))
                task.wait(0.1)
                _tp(v77.HumanoidRootPart.CFrame * CFrame.new(25, 30, 0))
                task.wait(0.1)
                _tp(v77.HumanoidRootPart.CFrame * CFrame.new(-25, 30, 0))
                task.wait(0.1)
                _tp(v77.HumanoidRootPart.CFrame * CFrame.new(0, 30, 25))
                task.wait(0.1)
                _tp(v77.HumanoidRootPart.CFrame * CFrame.new(-25, 30, 0))
            end
        end
    end

    Attack.Mas = function(v79, v80)
        if not (not v79 or not v80) then
            if not v79:GetAttribute("Locked") then
                v79:SetAttribute("Locked", v79.HumanoidRootPart.CFrame)
            end

            PosMon = v79:GetAttribute("Locked").Position
            BringEnemy()

            if not (v79.Humanoid.Health <= HealthM) then
                weaponSc("Melee")
                _tp(v79.HumanoidRootPart.CFrame * CFrame.new(0, 10, 0))
            else
                weaponSc("Blox Fruit")
                _tp(v79.HumanoidRootPart.CFrame * CFrame.new(0, 20, 0))
                local SelectedMasterySkills = _G.SelectedMasterySkills
                local v82 = false
                local v83

                if type(SelectedMasterySkills) == "string" then
                    v83 = {SelectedMasterySkills}
                    SelectedMasterySkills = v83
                elseif type(SelectedMasterySkills) ~= "table" then
                    v83 = {"Z", "X", "C", "V", "F"}
                    v82 = true
                end

                if v82 then
                    SelectedMasterySkills = v83
                end

                for key, value in pairs(SelectedMasterySkills) do
                    local v86
                    local v87
                    local v88

                    if type(key) == "number" and type(value) == "string" then
                        v86 = Useskills
                        v87 = "Blox Fruit"
                        v88 = value
                    else
                        if not (type(key) == "string" and value == true) then
                            continue
                        end

                        v86 = Useskills
                        v87 = "Blox Fruit"
                        v88 = key
                    end

                    v86(v87, v88)
                end
            end
        end
    end

    Attack.Masgun = function(v89, v90)
        if not (not v89 or not v90) then
            if not v89:GetAttribute("Locked") then
                v89:SetAttribute("Locked", v89.HumanoidRootPart.CFrame)
            end

            PosMon = v89:GetAttribute("Locked").Position
            BringEnemy()

            if not (v89.Humanoid.Health <= HealthM) then
                weaponSc("Melee")
                _tp(v89.HumanoidRootPart.CFrame * CFrame.new(0, 10, 0))
            else
                weaponSc("Gun")
                _tp(v89.HumanoidRootPart.CFrame * CFrame.new(0, 35, 8))
                local SelectedMasterySkills2 = _G.SelectedMasterySkills
                local v92 = type(SelectedMasterySkills2)
                local v93 = false
                local v94

                repeat
                    if v92 == "string" then
                        SelectedMasterySkills2 = {SelectedMasterySkills2}
                        v94 = pairs
                    else
                        if type(SelectedMasterySkills2) == "table" then
                            v93 = true
                            break
                        end

                        SelectedMasterySkills2 = {"Z", "X", "C", "V", "F"}
                        v94 = pairs
                    end
                until true

                if v93 then
                    v94 = pairs
                end

                for v95, v96 in v94(SelectedMasterySkills2) do
                    local v97
                    local v98
                    local v99

                    if type(v95) == "number" and type(v96) == "string" then
                        v97 = Useskills
                        v98 = "Gun"
                        v99 = v96
                    else
                        if not (type(v95) == "string" and v96 == true) then
                            continue
                        end

                        v97 = Useskills
                        v98 = "Gun"
                        v99 = v95
                    end

                    v97(v98, v99)
                end
            end
        end
    end

    function statsSetings(v100, v101)
        local v102 = false
        local v103
        local InvokeServer
        local v105
        local v106

        if v100 == "Melee" then
            if plr.Data.Points.Value ~= 0 then
                local CommF = replicated.Remotes.CommF_
                v103 = CommF
                InvokeServer = CommF.InvokeServer
                v105 = "AddPoint"
                v106 = "Melee"
                v102 = true
            end
        elseif v100 == "Defense" then
            if plr.Data.Points.Value ~= 0 then
                local CommF2 = replicated.Remotes.CommF_
                v103 = CommF2
                InvokeServer = CommF2.InvokeServer
                v105 = "AddPoint"
                v106 = "Defense"
                v102 = true
            end
        elseif v100 == "Sword" then
            if plr.Data.Points.Value ~= 0 then
                local CommF3 = replicated.Remotes.CommF_
                v103 = CommF3
                InvokeServer = CommF3.InvokeServer
                v105 = "AddPoint"
                v106 = "Sword"
                v102 = true
            end
        elseif v100 == "Gun" then
            if plr.Data.Points.Value ~= 0 then
                local CommF4 = replicated.Remotes.CommF_
                v103 = CommF4
                InvokeServer = CommF4.InvokeServer
                v105 = "AddPoint"
                v106 = "Gun"
                v102 = true
            end
        elseif v100 == "Devil" and plr.Data.Points.Value ~= 0 then
            local CommF5 = replicated.Remotes.CommF_
            v103 = CommF5
            InvokeServer = CommF5.InvokeServer
            v105 = "AddPoint"
            v106 = "Demon Fruit"
            v102 = true
        end

        if v102 then
            InvokeServer(v103, v105, v106, v101)
        end
    end

    function BringEnemy(v112)
        local v113 = false
        local v114 = false
        local v115

        repeat
            if _B then
                if v112 then
                    v113 = true
                    break
                end

                local v116 = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")

                if v116 then
                    local v117 = math.huge

                    for index, value2 in ipairs(workspace.Enemies:GetChildren()) do
                        local Humanoid2 = value2:FindFirstChildOfClass("Humanoid")
                        local HumanoidRootPart4 = value2:FindFirstChild("HumanoidRootPart")

                        if not (not Humanoid2 or not HumanoidRootPart4 or not (0 < Humanoid2.Health)) then
                            local Magnitude = (HumanoidRootPart4.Position - v116.Position).Magnitude

                            if Magnitude < v117 then
                                v117 = Magnitude
                                v112 = value2
                            end
                        end
                    end

                    if v112 then
                        v115 = false

                        function Mobs(v123)
                            local Humanoid3 = v123:FindFirstChildOfClass("Humanoid")
                            local HumanoidRootPart5 = v123:FindFirstChild("HumanoidRootPart")
                            return Humanoid3 and HumanoidRootPart5 and Humanoid3.Health > 0, HumanoidRootPart5, Humanoid3
                        end

                        function Network(v126)
                            if not isnetworkowner then
                                return v126.ReceiveAge == 0 and not v126.Anchored and v126.Velocity.Magnitude > 0
                            end

                            return isnetworkowner(v126)
                        end

                        pcall(function()
                            if sethiddenproperty then
                                sethiddenproperty(plr, "SimulationRadius", math.huge)
                            end

                            local Position = v112.HumanoidRootPart.Position

                            for index2, value3 in ipairs(workspace.Enemies:GetChildren()) do
                                if value3 ~= v112 then
                                    local v130, v131, v132 = Mobs(value3)

                                    if not (not v130 or not (value3.Name == v112.Name)) then
                                        local Magnitude2 = (v131.Position - Position).Magnitude

                                        if Magnitude2 <= 3000 then
                                            if not v131:FindFirstChild("BodyVelocity") then
                                                local v134 = Instance.new("BodyVelocity")
                                                v134.Name = "BodyVelocity"
                                                v134.MaxForce = Vector3.new(1000000000, 1000000000, 1000000000)
                                                v134.Velocity = Vector3.zero
                                                v134.Parent = v131
                                            end

                                            if Magnitude2 <= 10 then
                                                v115 = true
                                            end

                                            if not v115 and Network(v131) then
                                                v131.CFrame = CFrame.new(Position)
                                            end

                                            v131.CanCollide = false
                                            v132.WalkSpeed = 0
                                            v132.JumpPower = 0
                                        end
                                    end
                                end
                            end

                            if not (not v112 or not v112:FindFirstChild("HumanoidRootPart")) then
                                v112.HumanoidRootPart.CanCollide = false
                                v112.Humanoid.WalkSpeed = 0
                                v112.Humanoid.JumpPower = 0
                            end
                        end)
                        return 
                    end
                end
            end
        until true

        if v113 then
            v115 = false

            function Mobs(v135)
                local Humanoid4 = v135:FindFirstChildOfClass("Humanoid")
                local HumanoidRootPart6 = v135:FindFirstChild("HumanoidRootPart")
                return Humanoid4 and HumanoidRootPart6 and Humanoid4.Health > 0, HumanoidRootPart6, Humanoid4
            end

            function Network(v138)
                if not isnetworkowner then
                    return v138.ReceiveAge == 0 and not v138.Anchored and v138.Velocity.Magnitude > 0
                end

                return isnetworkowner(v138)
            end

            v114 = true
        end

        if v114 then
            pcall(function()
                if sethiddenproperty then
                    sethiddenproperty(plr, "SimulationRadius", math.huge)
                end

                local Position2 = v112.HumanoidRootPart.Position

                for index3, value4 in ipairs(workspace.Enemies:GetChildren()) do
                    if value4 ~= v112 then
                        local v142, v143, v144 = Mobs(value4)

                        if not (not v142 or not (value4.Name == v112.Name)) then
                            local Magnitude3 = (v143.Position - Position2).Magnitude

                            if Magnitude3 <= 3000 then
                                if not v143:FindFirstChild("BodyVelocity") then
                                    local v146 = Instance.new("BodyVelocity")
                                    v146.Name = "BodyVelocity"
                                    v146.MaxForce = Vector3.new(1000000000, 1000000000, 1000000000)
                                    v146.Velocity = Vector3.zero
                                    v146.Parent = v143
                                end

                                if Magnitude3 <= 10 then
                                    v115 = true
                                end

                                if not v115 and Network(v143) then
                                    v143.CFrame = CFrame.new(Position2)
                                end

                                v143.CanCollide = false
                                v144.WalkSpeed = 0
                                v144.JumpPower = 0
                            end
                        end
                    end
                end

                if not (not v112 or not v112:FindFirstChild("HumanoidRootPart")) then
                    v112.HumanoidRootPart.CanCollide = false
                    v112.Humanoid.WalkSpeed = 0
                    v112.Humanoid.JumpPower = 0
                end
            end)
            return 
        end
    end

    function IsSkillReady(v147, v148)
        local LocalPlayer = game.Players.LocalPlayer
        local v150
        local v151
        local v152
        local v153
        local v154

        while true do
            local Name

            if LocalPlayer.Character then
                for v156, child2 in pairs(LocalPlayer.Character:GetChildren()) do
                    v150 = child2

                    if child2:IsA("Tool") and child2.ToolTip == v147 then
                        Name = child2.Name
                        local v158 = false
                        local v159 = false
                        local v160 = false
                        local v161 = false
                        local v162 = false
                        local v163 = false

                        if not Name and LocalPlayer.Backpack then
                            for v164, child3 in pairs(LocalPlayer.Backpack:GetChildren()) do
                                v150 = child3

                                if child3:IsA("Tool") and child3.ToolTip == v147 then
                                    Name = child3.Name

                                    if not Name or not LocalPlayer.PlayerGui.FindFirstChild(LocalPlayer.PlayerGui, "Main") or not LocalPlayer.PlayerGui.Main.FindFirstChild(LocalPlayer.PlayerGui.Main, "Skills") then
                                        break
                                    end

                                    v151 = LocalPlayer.PlayerGui.Main.Skills:FindFirstChild(Name)

                                    if not v151 then
                                        break
                                    end

                                    v152 = v151:FindFirstChild(v148)

                                    if not v152 then
                                        break
                                    end

                                    v153 = v152:FindFirstChild("Lock") or v152:FindFirstChild("Locked")

                                    if not v153 or not v153.Visible then
                                        local Cooldown = v152:FindFirstChild("Cooldown")
                                        local v167 = false

                                        if not Cooldown or not Cooldown.Visible then
                                            v154 = true
                                        elseif 0.05 < Cooldown.Size.X.Scale or 5 < Cooldown.AbsoluteSize.X then
                                            v154 = false
                                        else
                                            v167 = true
                                        end

                                        if v167 then
                                            v154 = true
                                        end

                                        return v154
                                    end

                                    return false
                                end
                            end
                        else
                            v158 = true
                        end

                        if v158 then
                            local v168 = false
                            local v169 = false

                            if not (not Name or not LocalPlayer.PlayerGui.FindFirstChild(LocalPlayer.PlayerGui, "Main") or not LocalPlayer.PlayerGui.Main.FindFirstChild(LocalPlayer.PlayerGui.Main, "Skills")) then
                                v168 = true
                            end

                            if v168 then
                                v151 = LocalPlayer.PlayerGui.Main.Skills:FindFirstChild(Name)

                                if v151 then
                                    v169 = true
                                end
                            end

                            if v169 then
                                v152 = v151:FindFirstChild(v148)

                                if v152 then
                                    v159 = true
                                end
                            end
                        end

                        if v159 then
                            v153 = v152:FindFirstChild("Lock")
                            local v170 = false

                            if not v153 then
                                v170 = true
                            end

                            if v170 then
                                v153 = v152:FindFirstChild("Locked")
                            end

                            v160 = true
                        end

                        if v160 then
                            if not v153 or not v153.Visible then
                                v161 = true
                            else
                                v162 = true
                            end
                        end

                        if v161 then
                            local Cooldown2 = v152:FindFirstChild("Cooldown")
                            local v172 = false
                            local v173 = false
                            local v174 = false
                            local v175 = false

                            if not Cooldown2 or not Cooldown2.Visible then
                                v172 = true
                            else
                                v173 = true
                            end

                            if v173 then
                                v150 = Cooldown2.Size
                                v174 = true
                            end

                            if v174 then
                                if 0.05 < v150.X.Scale or 5 < Cooldown2.AbsoluteSize.X then
                                    v175 = true
                                else
                                    v172 = true
                                end
                            end

                            if v172 then
                                v154 = true
                            end

                            if v175 then
                                v154 = false
                            end

                            v163 = true
                        end

                        if v162 then
                            return false
                        end

                        if v163 then
                            return v154
                        end

                        return true
                    end
                end
            end

            if LocalPlayer.Backpack then
                for v176, child4 in pairs(LocalPlayer.Backpack:GetChildren()) do
                    v150 = child4

                    if child4:IsA("Tool") and child4.ToolTip == v147 then
                        Name = child4.Name
                        local v178 = false
                        local v179 = false
                        local v180 = false
                        local v181 = false
                        local v182 = false
                        local v183 = false
                        local v184 = false

                        if not (not Name or not LocalPlayer.PlayerGui.FindFirstChild(LocalPlayer.PlayerGui, "Main") or not LocalPlayer.PlayerGui.Main.FindFirstChild(LocalPlayer.PlayerGui.Main, "Skills")) then
                            v178 = true
                        end

                        if v178 then
                            v151 = LocalPlayer.PlayerGui.Main.Skills:FindFirstChild(Name)

                            if v151 then
                                v179 = true
                            end
                        end

                        if v179 then
                            v152 = v151:FindFirstChild(v148)

                            if v152 then
                                v180 = true
                            end
                        end

                        if v180 then
                            v153 = v152:FindFirstChild("Lock")
                            local v185 = false

                            if not v153 then
                                v185 = true
                            end

                            if v185 then
                                v153 = v152:FindFirstChild("Locked")
                            end

                            v181 = true
                        end

                        if v181 then
                            if not v153 or not v153.Visible then
                                v182 = true
                            else
                                v183 = true
                            end
                        end

                        if v182 then
                            local Cooldown3 = v152:FindFirstChild("Cooldown")
                            local v187 = false
                            local v188 = false
                            local v189 = false
                            local v190 = false

                            if not Cooldown3 or not Cooldown3.Visible then
                                v187 = true
                            else
                                v188 = true
                            end

                            if v188 then
                                v150 = Cooldown3.Size
                                v189 = true
                            end

                            if v189 then
                                if 0.05 < v150.X.Scale or 5 < Cooldown3.AbsoluteSize.X then
                                    v190 = true
                                else
                                    v187 = true
                                end
                            end

                            if v187 then
                                v154 = true
                            end

                            if v190 then
                                v154 = false
                            end

                            v184 = true
                        end

                        if v183 then
                            return false
                        end

                        if v184 then
                            return v154
                        end

                        return true
                    end
                end
            end

            return true
        end
    end

    function Useskills(v191, v192)
        local v193 = false
        local v194 = false
        local v195
        local v196

        repeat
            if v191 == "Melee" then
                v195 = weaponSc
                v196 = "Melee"
                v193 = true
                break
            end

            if v191 == "Sword" then
                v195 = weaponSc
                v196 = "Sword"
                v193 = true
                break
            end

            if v191 == "Blox Fruit" then
                v195 = weaponSc
                v196 = "Blox Fruit"
                v193 = true
                break
            end

            if v191 == "Gun" then
                v195 = weaponSc
                v196 = "Gun"
                v193 = true
            end
        until true

        if v193 then
            v195(v196)

            if not IsSkillReady(v191, v192) then
                v194 = true
            else
                vim1:SendKeyEvent(true, v192, false, game)
                task.wait(0.04)
                vim1:SendKeyEvent(false, v192, false, game)
                task.wait(0.04)
            end
        end

        if v194 then
            return 
        end

        if v191 == "nil" and v192 == "Y" then
            vim1:SendKeyEvent(true, "Y", false, game)
            task.wait(0.04)
            vim1:SendKeyEvent(false, "Y", false, game)
            task.wait(0.04)
        end
    end

    local v197 = getrawmetatable(game)
    local v198 = v197.__namecall
    setreadonly(v197, false)
    v197.__namecall = newcclosure(function(...)
        local v199 = getnamecallmethod()
        local v200 = {...}

        if tostring(v199) == "FireServer" and tostring(v200[1]) == "RemoteEvent" and tostring(v200[2]) ~= "true" and tostring(v200[2]) ~= "false" and not ((not _G.FarmMastery_G or SoulGuitar) and not _G.FarmMastery_Dev and (not _G.FarmBlazeEM and not _G.Prehis_Skills and (not _G.SeaBeast1 and (not _G.FishBoat and not _G.PGB))) and not _G.Leviathan1 and (not _G.Complete_Trials and (not _G.AimMethod or not (ABmethod == "Aim Player")) and (not _G.AimMethod or not (ABmethod == "Nearest Aim")))) then
            v200[2] = MousePos
            return v198(unpack(v200))
        end

        return v198(...)
    end)

    function GetNearestEnemy(v201)
        local v202 = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")

        if not v202 then
            return nil
        end

        local v203
        local v204

        for index4, value5 in ipairs(workspace.Enemies:GetChildren()) do
            if not (not value5:IsA("Model") or not (typeof(v201) == "table" and table.find(v201, value5.Name) or value5.Name == v201)) then
                local Humanoid5 = value5:FindFirstChild("Humanoid")
                local HumanoidRootPart7 = value5:FindFirstChild("HumanoidRootPart")

                if not (not Humanoid5 or (not HumanoidRootPart7 or not (0 < Humanoid5.Health))) then
                    local Magnitude4 = (HumanoidRootPart7.Position - v202.Position).Magnitude

                    if not v204 or Magnitude4 < v204 then
                        v203 = value5
                        v204 = Magnitude4
                    end
                end
            end
        end

        return v203, v204
    end

    function GetConnectionEnemies(v210)
        local v211 = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")

        function search(v212)
            local v213
            local v214

            for index5, value6 in ipairs(v212:GetChildren()) do
                if not (not value6:IsA("Model") or not (typeof(v210) == "table" and table.find(v210, value6.Name) or value6.Name == v210)) then
                    local Humanoid6 = value6:FindFirstChild("Humanoid")

                    if not (not Humanoid6 or not (0 < Humanoid6.Health)) then
                        local HumanoidRootPart8 = value6:FindFirstChild("HumanoidRootPart")
                        local v219 = HumanoidRootPart8 and (HumanoidRootPart8.Position - v211.Position).Magnitude or math.huge

                        if not (not v213 or v219 < v214) then
                            continue
                        end

                        v213 = value6
                        v214 = v219
                    end
                end
            end

            return v213
        end

        return search(workspace.Enemies) or search(replicated)
    end

    function LowCpu()
        local Lighting2 = game.Lighting
        local Terrain = game.Workspace.Terrain
        Terrain.WaterWaveSize = 0
        Terrain.WaterWaveSpeed = 0
        Terrain.WaterReflectance = 0
        Terrain.WaterTransparency = 0
        Lighting2.GlobalShadows = false
        Lighting2.FogEnd = 9000000000
        Lighting2.Brightness = 0
        settings().Rendering.QualityLevel = "Level01"

        for v222, descendant in pairs(game:GetDescendants()) do
            if not descendant:IsA("Part") and not descendant:IsA("Union") and not descendant:IsA("CornerWedgePart") and not descendant:IsA("TrussPart") then
                if not descendant:IsA("Decal") and not descendant:IsA("Texture") then
                    if not descendant:IsA("ParticleEmitter") and not descendant:IsA("Trail") then
                        if not descendant:IsA("Explosion") then
                            if not descendant:IsA("Fire") and not descendant:IsA("SpotLight") and not descendant:IsA("Smoke") and not descendant:IsA("Sparkles") then
                                if descendant:IsA("MeshPart") then
                                    descendant.Material = "Plastic"
                                    descendant.Reflectance = 0
                                    descendant.TextureID = 10385902758728956
                                end
                            else
                                descendant.Enabled = false
                            end
                        else
                            descendant.BlastPressure = 1
                            descendant.BlastRadius = 1
                        end
                    else
                        descendant.Lifetime = NumberRange.new(0)
                    end
                else
                    descendant.Transparency = 1
                end
            else
                descendant.Material = "Plastic"
                descendant.Reflectance = 0
            end
        end

        for v224, child5 in pairs(Lighting2:GetChildren()) do
            if not (not child5:IsA("BlurEffect") and not child5:IsA("SunRaysEffect") and not child5:IsA("ColorCorrectionEffect") and (not child5:IsA("BloomEffect") and not child5:IsA("DepthOfFieldEffect"))) then
                child5.Enabled = false
            end
        end
    end

    function CheckF()
        if not GetBP("Dragon-Dragon") and not GetBP("Gas-Gas") and not GetBP("Yeti-Yeti") and (not GetBP("Kitsune-Kitsune") and not GetBP("T-Rex-T-Rex")) then
            return 
        end

        return true
    end

    function CheckBoat()
        for v226, child6 in pairs(workspace.Boats:GetChildren()) do
            if tostring(child6.Owner.Value) == tostring(plr.Name) then
                return child6
            end
        end

        return false
    end

    function CheckEnemiesBoat()
        for v228, child7 in pairs(workspace.Enemies:GetChildren()) do
            if child7.Name == "FishBoat" and 0 < child7:FindFirstChild("Health").Value then
                return true
            end
        end

        return false
    end

    function CheckPirateGrandBrigade()
        for v230, child8 in pairs(workspace.Enemies:GetChildren()) do
            if (child8.Name == "PirateGrandBrigade" or child8.Name == "PirateBrigade") and 0 < child8:FindFirstChild("Health").Value then
                return true
            end
        end

        while true do
            return false
        end
    end

    function CheckShark()
        for v232, child9 in pairs(workspace.Enemies:GetChildren()) do
            if child9.Name == "Shark" and Attack.Alive(child9) then
                return true
            end
        end

        return false
    end

    function CheckTerrorShark()
        for v234, child10 in pairs(workspace.Enemies:GetChildren()) do
            if child10.Name == "Terrorshark" and Attack.Alive(child10) then
                return true
            end
        end

        return false
    end

    function CheckPiranha()
        for v236, child11 in pairs(workspace.Enemies:GetChildren()) do
            if child11.Name == "Piranha" and Attack.Alive(child11) then
                return true
            end
        end

        return false
    end

    function CheckFishCrew()
        for v238, child12 in pairs(workspace.Enemies:GetChildren()) do
            if (child12.Name == "Fish Crew Member" or child12.Name == "Haunted Crew Member") and Attack.Alive(child12) then
                return true
            end
        end

        return false
    end

    function CheckHauntedCrew()
        for v240, child13 in pairs(workspace.Enemies:GetChildren()) do
            if child13.Name == "Haunted Crew Member" and Attack.Alive(child13) then
                return true
            end
        end

        return false
    end

    function CheckSeaBeast()
        return workspace.SeaBeasts:FindFirstChild("SeaBeast1") and true or false
    end

    function CheckLeviathan()
        if not workspace.SeaBeasts:FindFirstChild("Leviathan") then
            return false
        end

        return true
    end

    function UpdStFruit()
        local v242, v243 = plr.Backpack:GetChildren()

        for v244, v245 in next, v242, v243 do
            StoreFruit = v245:FindFirstChild("EatRemote", true)

            if StoreFruit then
                replicated.Remotes.CommF_:InvokeServer("StoreFruit", StoreFruit.Parent:GetAttribute("OriginalName"), plr.Backpack:FindFirstChild(v245.Name))
            end
        end
    end

    function GetNearestFruit()
        local v246 = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")

        if not v246 then
            return nil
        end

        local v247

        for v248, child14 in pairs(workspace:GetChildren()) do
            if string.find(child14.Name, "Fruit") then
                local Handle = child14:FindFirstChild("Handle")

                if not (not Handle or not Handle:IsA("BasePart")) then
                    local Position3 = Handle.Position
                    local Position4 = v246.Position
                    v247 = Handle
                end
            end
        end

        return v247
    end

    function collectFruits(v253)
        while true do
            if v253 then
                local Character = plr.Character
                local v255 = Character and Character:FindFirstChild("HumanoidRootPart")

                if not v255 then
                    break
                end

                for v256, child15 in pairs(workspace:GetChildren()) do
                    if string.find(child15.Name, "Fruit") then
                        local Handle2 = child15:FindFirstChild("Handle")

                        if Handle2 then
                            Handle2.CFrame = v255.CFrame
                        end
                    end
                end
            end

            break
        end
    end

    function Getmoon()
        local Sky

        if not World1 and not World2 then
            if not World3 then
                return 
            end

            Sky = Lighting.Sky
        else
            Sky = Lighting.FantasySky
        end

        return Sky.MoonTextureId
    end

    function DropFruits()
        local v260, v261 = plr.Backpack:GetChildren()

        for v262, v263 in next, v260, v261 do
            if string.find(v263.Name, "Fruit") then
                EquipWeapon(v263.Name)
                task.wait(0.1)

                if plr.PlayerGui.Main.Dialogue.Visible == true then
                    plr.PlayerGui.Main.Dialogue.Visible = false
                end

                EquipWeapon(v263.Name)
                plr.Character:FindFirstChild(v263.Name).EatRemote:InvokeServer("Drop")
            end
        end

        for v264, child16 in pairs(plr.Character:GetChildren()) do
            if string.find(child16.Name, "Fruit") then
                EquipWeapon(child16.Name)
                task.wait(0.1)

                if plr.PlayerGui.Main.Dialogue.Visible == true then
                    plr.PlayerGui.Main.Dialogue.Visible = false
                end

                EquipWeapon(child16.Name)
                plr.Character:FindFirstChild(child16.Name).EatRemote:InvokeServer("Drop")
            end
        end
    end

    function GetBP(v266)
        return plr.Backpack:FindFirstChild(v266) or plr.Character:FindFirstChild(v266)
    end

    local v267 = {t = 0, data = v25}

    function GetInventoryList()
        if not v267.data or not (tick() - v267.t < 2) then
            local ok, result = pcall(function()
                return replicated.Remotes.CommF_:InvokeServer("getInventory")
            end)
            local v270 = false
            local v271
            local v272
            local v273

            repeat
                if ok and type(result) == "table" then
                    v273 = result

                    if result then
                        v270 = true
                        break
                    end

                    v271, v272 = pcall(function()
                        return replicated.Remotes.CommF_:InvokeServer("getInventoryWeapons")
                    end)

                    if not v271 or not (type(v272) == "table") then
                        v270 = true
                        break
                    end

                    v273 = v272
                    v270 = true
                end
            until true

            local v274

            if v270 then
                v274 = v273 or {}
                v267.t = tick()
                v267.data = v274
                return v274
            end

            v271, v272 = pcall(function()
                return replicated.Remotes.CommF_:InvokeServer("getInventoryWeapons")
            end)
            local v275 = false
            local v276 = false

            if not (not v271 or not (type(v272) == "table")) then
                v275 = true
            end

            if v275 then
                v276 = true
            end

            if v276 then
                v273 = v272
            end

            v274 = v273
            local v277 = false

            if not v273 then
                v277 = true
            end

            if v277 then
                v274 = {}
            end

            v267.t = tick()
            v267.data = v274
            return v274
        end

        return v267.data
    end

    function GetIn(v278)
        if not plr.Character:FindFirstChild(v278) and not plr.Backpack.FindFirstChild(plr.Backpack, v278) then
            for key2, value7 in pairs(GetInventoryList()) do
                if type(value7) == "table" and value7.Name == v278 then
                    return true
                end
            end

            return false
        end

        return true
    end

    function GetM(v281)
        if v281 == "Bones" then
            local ok2, result2 = pcall(function()
                return replicated.Remotes.CommF_:InvokeServer("Bones", "Check")
            end)
            local v284 = ok2 and tonumber(result2)

            if v284 then
                return v284
            end
        else
            local ok3, result3 = pcall(function()
                local v285 = require(replicated.IdMap).Material[v281]

                if v285 then
                    return require(replicated.Util.ItemReplication).Quantity.readClient(v285)
                end
            end)

            if not (not ok3 or not tonumber(result3)) then
                return tonumber(result3)
            end

            for key3, value8 in pairs(GetInventoryList()) do
                if type(value8) == "table" and value8.Type == "Material" and value8.Name == v281 then
                    return value8.Count
                end
            end
        end

        return 0
    end

    function GetWP(v290)
        if (not plr.Character or not plr.Character.FindFirstChild(plr.Character, v290)) and (not plr.Backpack or not plr.Backpack.FindFirstChild(plr.Backpack, v290)) then
            for key4, value9 in pairs(GetInventoryList()) do
                if type(value9) == "table" and value9.Type == "Sword" and value9.Name == v290 then
                    return true
                end
            end

            return false
        end

        return true
    end

    local v293 = {t = 0, v = v25}

    function CDKProgress()
        if v293.v and tick() - v293.t < 0.4 then
            return v293.v
        end

        local ok4, result4 = pcall(function()
            return replicated.Remotes.CommF_:InvokeServer("CDKQuest", "Progress")
        end)

        if not (not ok4 or not (type(result4) == "table")) then
            v293.v = result4
            v293.t = tick()
        end

        return v293.v
    end

    getgenv().CDKDoorOpenedAt = v25

    function CDKEnsureDoor()
        local CDKDoorOpenedAt = getgenv().CDKDoorOpenedAt
        local v297 = false
        local v298

        repeat
            if not CDKDoorOpenedAt then
                if not (tick() - (getgenv().CDKDoorTry or 0) < 1) then
                    getgenv().CDKDoorTry = tick()
                    local ok5, result5 = pcall(function()
                        return replicated.Remotes.CommF_:InvokeServer("CDKQuest", "OpenDoor")
                    end)

                    if not ok5 then
                        v297 = true
                        break
                    end

                    if not (tostring(result5) == "opened") then
                        v297 = true
                        break
                    end

                    getgenv().CDKDoorOpenedAt = tick()
                    return true
                end

                v298 = false
            else
                v298 = true
            end
        until true

        if v297 then
            pcall(function()
                replicated.Remotes.CommF_:InvokeServer("CDKQuest", "OpenDoor", true)
            end)
            return false
        end

        return v298
    end

    function getInfinity_Ability(v301, v302)
        if Root then
            if v301 == "Soru" and v302 then
                local v303, v304 = getgc()

                for v305, v306 in next, v303, v304 do
                    if not plr.Character.Soru or typeof(v306) ~= "function" then
                        continue
                    end

                    if getfenv(v306).script == plr.Character.Soru then
                        local v307, v308 = getupvalues(v306)

                        for v309, v310 in next, v307, v308 do
                            if typeof(v310) == "table" then
                                repeat
                                    task.wait(0.1)
                                    v310.LastUse = 0

                                    if not v302 then
                                        break
                                    end
                                until plr.Character.Humanoid.Health <= 0
                            end
                        end
                    end
                end
            else
                if v301 == "Energy" and v302 then
                    plr.Character.Energy.Changed:connect(function()
                        plr.Character.Energy.Value = Energy
                    end)
                    return 
                end

                if v301 == "Observation" and v302 then
                    plr.VisionRadius.Value = math.huge
                end
            end
        end
    end

    function Hop()
        pcall(function()
            for i = math.random(1, math.random(40, 75)), 100, 1 do
                for v312, v313 in next, replicated.__ServerBrowser:InvokeServer(i), nil do
                    if tonumber(v313.Count) < 12 then
                        TeleportService:TeleportToPlaceInstance(game.PlaceId, v312)
                    end
                end
            end
        end)
    end

    local v314 = Instance.new("Part", workspace)
    v314.Size = Vector3.new(1, 1, 1)
    v314.Name = "Rip_Indra"
    v314.Anchored = true
    v314.CanCollide = false
    v314.CanTouch = false
    v314.Transparency = 1

    for index6, value10 in ipairs(workspace:GetChildren()) do
        if value10.Name == v314.Name and value10 ~= v314 then
            value10:Destroy()
        end
    end

    local v317 = {Tween = v25, Target = v25}

    Core.HalloweenStopTween = function()
        if v317.Tween then
            v317.Tween:Cancel()
        end
    end

    getgenv().LastTPCall = 0
    task.spawn(function()
        while true do
            if not task.wait() then
                break
            end

            if v314.Parent == workspace and shouldTween then
                getgenv().OnFarm = true
                continue
            end

            getgenv().OnFarm = false
        end
    end)
    task.spawn(function()
        local LocalPlayer2 = game.Players.LocalPlayer

        while true do
            task.wait()

            if not LocalPlayer2.Character then
                continue
            end

            if LocalPlayer2.Character.PrimaryPart then
                break
            end
        end

        v314.CFrame = LocalPlayer2.Character.PrimaryPart.CFrame

        while true do
            if not task.wait() then
                break
            end

            pcall(function()
                local Parent = v314.Parent

                repeat
                    if Parent == workspace then
                        local v320 = LocalPlayer2.Character and LocalPlayer2.Character.PrimaryPart
                        local OnFarm = getgenv().OnFarm
                        local v322 = false

                        repeat
                            if OnFarm then
                                if not _G.WasOnFarm then
                                    _G.WasOnFarm = true
                                end

                                if not v320 then
                                    v322 = true
                                    break
                                end

                                if not ((v320.Position - v314.Position).Magnitude <= 200) then
                                    if v317.Tween then
                                        v317.Tween:Cancel()
                                    end

                                    v317.Target = nil
                                    v314.CFrame = v320.CFrame
                                else
                                    v320.CFrame = CFrame.new(v314.Position)
                                end

                                v322 = true
                                break
                            end

                            if not (not v317.Tween or not (v317.Tween.PlaybackState == Enum.PlaybackState.Playing)) then
                                v317.Tween:Cancel()
                            end

                            v317.Target = nil

                            if v320 then
                                v314.CFrame = v320.CFrame
                            end

                            if _G.WasOnFarm then
                                _G.WasOnFarm = false
                                local Character2 = LocalPlayer2.Character

                                if Character2 then
                                    for v324, child17 in pairs(Character2:GetChildren()) do
                                        if child17:IsA("BasePart") then
                                            child17.CanCollide = true
                                        end
                                    end
                                end
                            end
                        until true

                        if not v322 then
                            break
                        end

                        local Character3 = LocalPlayer2.Character

                        if not Character3 then
                            break
                        end

                        for v327, child18 in pairs(Character3:GetChildren()) do
                            if child18:IsA("BasePart") then
                                child18.CanCollide = false
                            end
                        end
                    end
                until true
            end)
        end
    end)
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    game:GetService("TweenService")
    local RunService = game:GetService("RunService")
    local LocalPlayer3 = game:GetService("Players").LocalPlayer
    sea1 = game.PlaceId == 2753915549 or game.PlaceId == 85211729168715
    sea2 = game.PlaceId == 4442272183 or game.PlaceId == 79091703265657
    sea3 = game.PlaceId == 7449423635 or game.PlaceId == 100117331123089
    local v332 = {}
    v332["Tween Speed"] = 200
    v332["Bypass Teleport"] = false
    v332["Up Y"] = false
    v332["Up Y When Low Health"] = false
    v332["Same Y"] = false
    local v333 = CFrame.new(10641.0918, -1953.92981, 9825.07031, -0.652825892, -9.2805891e-08, -0.757508039, -2.73638356e-08, 1, -9.89323823e-08, 0.757508039, -4.38572947e-08, -0.652825892)
    v26 = CFrame.new(-16271.126, 25.5847301, 1371.98755, 0.999396622, -5.78875188e-08, -0.0347310975, 5.52972779e-08, 1, -8.7544322e-08, 0.034731105, 8.28877091e-08, 0.999396741)

    function Convert_CFrame(v334)
        if not v334 then
            return 
        end

        if typeof(v334) == "Vector3" then
            return CFrame.new(v334)
        end

        local v335

        if typeof(v334) == "CFrame" then
            v335 = v334
        else
            if typeof(v334) == "Model" then
                return v334:GetPivot()
            end

            if not v334.CFrame then
                return nil
            end

            v335 = v334.CFrame
        end

        return v335
    end

    function GetDistance(v336, v337, v338)
        if v336 == nil then
            return 9000000000
        end

        local Character4 = LocalPlayer3.Character

        if not Character4 then
            return 9000000000
        end

        local Humanoid7 = Character4:FindFirstChild("Humanoid")

        if not Humanoid7 or Humanoid7.Health <= 0 then
            return 9000000000
        end

        local v341 = false

        if v337 == nil then
            v337 = Character4:FindFirstChild("HumanoidRootPart")

            if not v337 then
                v341 = true
            end
        end

        if v341 then
            return 9000000000
        end

        local v342 = Convert_CFrame(v336)
        local v343 = Convert_CFrame(v337)
        local Position5
        local Position6

        if not v338 then
            Position5 = v342.Position
            Position6 = v343.Position
        else
            Position5 = Vector3.new(v342.X, 0, v342.Z)
            Position6 = Vector3.new(v343.X, 0, v343.Z)
        end

        return (Position5 - Position6).Magnitude
    end

    function InArea(v346)
        local WorldOrigin = workspace:FindFirstChild("_WorldOrigin")

        if not WorldOrigin then
            return {Name = ""}
        end

        local v348 = Convert_CFrame(v346)
        local v349, v350 = WorldOrigin.Locations:GetChildren()
        local v351 = -2

        for v352, v353 in next, v349, v350 do
            v350 = v353

            if v353:FindFirstChild("Mesh") and (v348.Position - v353.Position).Magnitude <= v353.Mesh.Scale.X then
                v351 = -1
                break
            end
        end

        if v351 == -1 then
            return v350
        end

        if v351 == -2 then
            return {Name = ""}
        end
    end

    function GetSpawnPoint(v354)
        local v355 = workspace:FindFirstChild("_WorldOrigin") and workspace._WorldOrigin:FindFirstChild("PlayerSpawns") and workspace._WorldOrigin.PlayerSpawns:FindFirstChild("Pirates")

        if v355 then
            local v356, v357 = v355:GetChildren()

            for v358, v359 in next, v356, v357 do
                if not (not v359:FindFirstChild("Part") or not ((v359.Part.Position - v354.Position).Magnitude <= 2500)) then
                    return v359
                end
            end
        end
    end

    function CheckLegendaryItems()
        function CheckItem(v360)
            local v361, v362 = LocalPlayer3.Backpack:GetChildren()

            for v363, v364 in next, v361, v362 do
                if not (not v364:IsA("Tool") or v364.Name ~= v360 and not string.find(v364.Name, v360)) then
                    return v364
                end
            end

            local v365, v366 = LocalPlayer3.Character:GetChildren()

            for v367, v368 in next, v365, v366 do
                if not (not v368:IsA("Tool") or v368.Name ~= v360 and not string.find(v368.Name, v360)) then
                    return v368
                end
            end
        end

        local v369 = false
        local v370 = false
        local v371 = false

        repeat
            do
                if not (not CheckItem("God's Chalice") and not CheckItem("Fist of Darkness") and not CheckItem("Sweet Chalice")) then
                    v371 = true
                    break
                end

                v370 = true
                break
            end
        until true

        if v370 then
            if not (not CheckItem("Hallow Essence") and not CheckItem("Flower1")) then
                v371 = true
            else
                v369 = true
            end
        end

        local v372

        if v369 then
            v372 = false
        end

        if v371 then
            v372 = true
        end

        return v372
    end

    function WaitForHumanoid()
        local Character5 = LocalPlayer3.Character

        if not Character5 then
            return nil
        end

        local Humanoid8 = Character5:FindFirstChild("Humanoid")

        if not Humanoid8 then
            local v375 = tick() + 5

            while true do
                if not (tick() < v375) then
                    break
                end

                local Humanoid9 = Character5:FindFirstChild("Humanoid")

                if not Humanoid9 then
                    task.wait(0.1)
                    continue
                end

                return Humanoid9
            end

            return nil
        end

        return Humanoid8
    end

    function checkinventory(v377)
        if v377 then
            for key5, value11 in pairs(GetInventoryList()) do
                if type(value11) == "table" and value11.Name == v377 then
                    return true
                end
            end
        end

        return false
    end

    function getdis(v380, v381)
        local v382 = v381 or LocalPlayer3.Character.HumanoidRootPart.CFrame
        return (CFrame.new(v380.X, v382.Y, v380.Z).Position - CFrame.new(v382.X, v382.Y, v382.Z).Position).Magnitude
    end

    function CanBypassTeleport(v383)
        local Name2 = InArea(v383).Name

        if Name2 == "" then
            return false
        end

        if not (not v332["Bypass Teleport"] or Name2:find("Dimension") or Name2:find("Submerged") or Name2 == "Sealed Cavern") and (not Name2:lower():find("under") and not CheckLegendaryItems() and (not LocalPlayer3.Data or (not LocalPlayer3.Data.LastSpawnPoint or LocalPlayer3.Data.LastSpawnPoint.Value ~= "SubmergedIsland"))) then
            return not (GetDistance(v383.Position) <= 3500) and true or false
        end

        return false
    end

    function GetBypassCFrame(v385)
        local v386 = math.huge
        local children = workspace._WorldOrigin.PlayerSpawns.Pirates:GetChildren()
        local v388 = LocalPlayer3.Character and LocalPlayer3.Character:FindFirstChild("HumanoidRootPart")

        if not v388 then
            return nil
        end

        local v389

        for v390, v391 in next, children, nil do
            if not (not v391:FindFirstChild("Part") or not (3000 <= (v385.Position - v388.Position).Magnitude) or not (GetSpawnPoint(v391.Part) ~= GetSpawnPoint(v388)) or (not ((v391.Part.Position - v388.Position).Magnitude <= 10000) or not ((v391.Part.Position - v385.Position).Magnitude <= v386))) then
                v386 = (v391.Part.Position - v385.Position).Magnitude
                v389 = v391
            end
        end

        return v389
    end

    function BypassTP(v392)
        local Character6 = LocalPlayer3.Character

        if Character6 then
            local v394 = WaitForHumanoid()

            if not (not v394 or v394.Health <= 0) and not (not CanBypassTeleport(v392) or not GetBypassCFrame(v392)) then
                local v395 = GetBypassCFrame(v392)

                if not (not v395 or not v395:FindFirstChild("Part")) then
                    Character6.LastSpawnPoint.Disabled = true
                    ReplicatedStorage.Remotes.CommF_:InvokeServer("SetLastSpawnPoint", v395.Name)
                    ReplicatedStorage.Remotes.CommF_:InvokeServer("SetSpawnPoint")
                    Character6:PivotTo(v395.Part.CFrame)
                    v394:ChangeState(15)

                    while true do
                        task.wait()

                        if not LocalPlayer3.Character then
                            continue
                        end

                        if not (not WaitForHumanoid() or not (0 < WaitForHumanoid().Health)) then
                            break
                        end
                    end
                end
            end
        end
    end

    function totopofgreattree()
        if 1500 < getdis(CFrame.new(28310.0234, 14895.1123, 109.456741)) then
            ReplicatedStorage.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(28310.0234, 14895.1123, 109.456741))
            task.wait(0.3)
        end

        local v396 = CFrame.new(28607.5352, 14896.5449, 106.011726)
        _tp(v396)

        repeat
            task.wait()
        until getdis(v396) <= 5

        task.wait(0.5)

        for i2 = 1, 4 do
            ReplicatedStorage.Remotes.CommF_:InvokeServer("RaceV4Progress", "TeleportBack")
        end
    end

    function requestentrance(v398)
        local v399 = v398

        if typeof(v398) == "CFrame" then
            v399 = v398.Position
        end

        local v400 = false
        local v401 = false
        local v402
        local v403

        if sea1 then
            v403 = {Sky3 = Vector3.new(-7894, 5547, -380), Sky3Exit = Vector3.new(-4607, 874, -1667), UnderWater = Vector3.new(61163, 11, 1819)}
            v403["Underwater City"] = Vector3.new(61165.19140625, 0.18704631924629211, 1897.379150390625)
            v403["Pirate Village"] = Vector3.new(-1242.4625244140625, 4.787059783935547, 3901.282958984375)
            v403.UnderwaterExit = Vector3.new(4050, -1, -1814)
            v401 = true
        elseif not sea2 then
            local v404 = {}
            v404["Hydra Island"] = Vector3.new(5657.88623046875, 1013.0790405273438, -335.4996337890625)
            v404.Mansion = Vector3.new(-12462, 375, -7552)
            v404.Castle = Vector3.new(-5036, 315, -3179)
            v404["Temple of Time"] = Vector3.new(28286, 14897, 103)
            v404["Greate Tree"] = Vector3.new(3024.1709, 2280.69434, -7325.12793)
            v402 = v404
            v403 = checkinventory("Valkyrie Helm")

            if not v403 then
                v400 = true
            end
        else
            v403 = {}
            v403["Swan Mansion"] = Vector3.new(-390, 332, 673)
            v403["Swan Room"] = Vector3.new(2285, 15, 905)
            v403["Cursed Ship"] = Vector3.new(923, 126, 32852)
            v403["Zombie Island"] = Vector3.new(-6509, 83, -133)
            v402 = v403
        end

        if v400 then
            return 
        end

        if v401 then
            v402 = v403
        end

        local v405 = math.huge
        local v406, v407, v408 = pairs(v402)
        local v409 = 0

        for v410, v411 in v406, v407, v408 do
            if not (v409 == 0) then
                local v412 = typeof(v411) == "Vector3" and (v411 - v399).Magnitude or (v411.Position - v399).Magnitude

                if v412 < v405 then
                    v405 = v412
                    v403 = v411
                end

                v409 = 1
            else
                local v413 = typeof(v411) == "Vector3" and (v411 - v399).Magnitude or (v411.Position - v399).Magnitude

                if v413 < v405 then
                    v405 = v413
                    v403 = v411
                    v409 = 1
                    continue
                end
            end
        end

        local v414 = false
        local v415 = false

        repeat
            do
                if v409 == 0 or (not v403 or not v405 or not (v405 < getdis(v398))) then
                    v414 = true
                    break
                end

                pcall(function()
                    if _G.TweenCache then
                        _G.TweenCache:Cancel()
                    end
                end)

                if not (typeof(v403) == "Vector3" and v403.X == 3024.1709 and (v403.Y == 2280.69434 and (v403.Z == -7325.12793 and 2 <= ReplicatedStorage.Remotes.CommF_.InvokeServer(ReplicatedStorage.Remotes.CommF_, "RaceV4Progress", "Check")))) then
                    if not (v405 < getdis(v398)) then
                        v415 = true
                        break
                    end

                    ReplicatedStorage.Remotes.CommF_:InvokeServer("requestEntrance", typeof(v403) == "Vector3" and v403 or v403.Position)
                    task.wait(1)
                    v415 = true
                    break
                end

                totopofgreattree()
                v406 = task
            end
        until true

        if v414 then
            return 
        end

        if v415 then
            return 
        end

        v406.wait(1)
    end

    function _tp(v416)
        local v417

        if typeof(v416) == "Vector3" then
            v417 = CFrame.new(v416)
        elseif typeof(v416) == "CFrame" then
            v417 = v416
        elseif typeof(v416) == "Instance" then
            local ok6, result6 = pcall(function()
                if not v416:IsA("Model") then
                    return v416.CFrame
                end

                return v416:GetPivot()
            end)
            v417 = ok6 and result6 or nil
        end

        local v420 = false
        local v421 = false

        repeat
            if v417 then
                local Character7 = plr.Character

                if not (not Character7 or not Character7:FindFirstChild("HumanoidRootPart") or v314.Parent ~= workspace) then
                    getgenv().LastTPCall = tick()
                    shouldTween = true
                    getgenv().OnFarm = true

                    if not (v317.Tween and v317.Tween.PlaybackState == Enum.PlaybackState.Playing) or not v317.Target or not ((v317.Target - v417.Position).Magnitude < 1) then
                        if not sea3 then
                            v420 = true
                            break
                        end

                        if not (getdis(v417.Position, v333.Position) < 4000) and not (v417.Position.Y < -1000) then
                            v420 = true
                            break
                        end

                        local HumanoidRootPart9 = plr.Character.HumanoidRootPart

                        if typeof(IsInSubmergedIsland) == "function" and IsInSubmergedIsland() or HumanoidRootPart9.Position.Y < -1000 then
                            v420 = true
                            break
                        end

                        if 15 < getdis(v26) then
                            v420 = true
                            break
                        end

                        local Net = ReplicatedStorage.Modules.Net
                        pcall(function()
                            Net["RF/SubmarineWorkerSpeak"]:InvokeServer("AskKilledTikiBoss")
                            task.wait(0.5)
                            Net["RF/SubmarineWorkerSpeak"]:InvokeServer("TravelToSubmergedIsland")
                        end)
                        task.wait(1)
                        return 
                    end

                    return v317.Tween
                end
            end
        until true

        local Magnitude5
        local v426

        if v420 then
            repeat
                local Character8 = plr.Character
                local v428 = Character8 and Character8:FindFirstChild("HumanoidRootPart")

                if not (not v428 or v314.Parent ~= workspace) then
                    if v317.Tween then
                        v317.Tween:Cancel()
                    end

                    v314.CFrame = v428.CFrame
                    local Humanoid10 = Character8:FindFirstChildOfClass("Humanoid")

                    if not (not Humanoid10 or not (Humanoid10.Sit == true)) then
                        v314.CFrame = CFrame.new(v314.Position.X, v417.Y, v314.Position.Z)
                    end

                    Magnitude5 = (v417.Position - v314.Position).Magnitude
                    v426 = Magnitude5 <= 15

                    if v426 then
                        v426 = getgenv().TweenSpeedNear

                        if not v426 then
                            v426 = 180
                            v421 = true
                            break
                        end
                    end

                    if v421 then
                        break
                    end

                    if v426 then
                        v421 = true
                        break
                    end

                    if getgenv().TweenSpeedFar then
                        v421 = true
                        break
                    end

                    v426 = 150
                    v421 = true
                end
            until true
        end

        if v421 then
            local v430 = TweenInfo.new(Magnitude5 / v426, Enum.EasingStyle.Linear)
            local v431 = game:GetService("TweenService"):Create(v314, v430, {CFrame = CFrame.new(v417.Position)})
            v317.Tween = v431
            v317.Target = v417.Position
            v431:Play()
            return v431
        end
    end

    function old_tp(v432)
        local Character9 = plr.Character

        if not (not Character9 or not Character9:FindFirstChild("HumanoidRootPart")) then
            Character9.HumanoidRootPart.CFrame = v432
        end
    end

    function TeleportToTarget(v434)
        local v435 = _tp(v434)

        if v435 then
            v435.Completed:Wait()
        end

        task.wait(0.1)
    end

    function notween(v436)
        plr.Character.HumanoidRootPart.CFrame = v436
    end

    function BTP(v437)
        local LocalPlayer4 = game.Players.LocalPlayer
        local HumanoidRootPart10 = LocalPlayer4.Character.HumanoidRootPart
        local Humanoid11 = LocalPlayer4.Character.Humanoid
        local Main = LocalPlayer4.PlayerGui.Main
        local Position7 = HumanoidRootPart10.Position

        repeat
            Humanoid11.Health = 0
            HumanoidRootPart10.CFrame = v437
            Main.Quest.Visible = false

            if 1 < (HumanoidRootPart10.Position - Position7).Magnitude then
                Position7 = HumanoidRootPart10.Position
                HumanoidRootPart10.CFrame = v437
            end

            task.wait(0.5)
        until (v437.Position - HumanoidRootPart10.Position).Magnitude <= 2000
    end

    task.spawn(function()
        while true do
            if not task.wait() then
                break
            end

            pcall(function()
                local Halloween = Core.Halloween
                local v444 = false

                repeat
                    if (not Halloween or not Core.Halloween.Moving) and not _G.Auto_StartRaid and (not _G.SailBoat_Hydra and not _G.WardenBoss) and (not _G.AutoFactory and (not _G.HighestMirage and not _G.HCM)) and (not _G.PGB and (not _G.Leviathan1 and not _G.UPGDrago and not _G.Complete_Trials)) and (not _G.TpDrago_Prehis and not _G.BuyDrago and (not _G.AutoFireFlowers and (not _G.DT_Uzoth and not _G.AutoBerry) and not _G.Prefully)) and (not _G.Prehis_Find and not _G.Prehis_Skills and not _G.Prehis_DB and (not _G.Prehis_DE and not _G.FarmBlazeEM and (not _G.Dojoo and (not _G.CollectPresent and not _G.AutoLawKak)) and not _G.TpLab)) and (not _G.AutoPhoenixF and not _G.AutoFarmChest and not _G.AutoHytHallow and (not _G.LongsWord and not _G.BlackSpikey) and (not _G.AutoHolyTorch and (not _G.TrainDrago and not _G.AutoSaber) and (not _G.FarmMastery_Dev and (not _G.Auto_Fruit_Mastery and not _G.CitizenQuest and not _G.AutoEctoplasm)) and (not _G.KeysRen and not _G.Auto_Rainbow_Haki))) and (not _G.obsFarm and (not _G.AutoBigmom and not _G.Doughv2) and not _G.AuraBoss and (not _G.Raiding and not _G.Auto_Cavender and not _G.TpPly) and (not _G.Bartilo_Quest and not _G.Level and (not _G.FarmEliteHunt and (not _G.AutoZou and not _G.AutoFarm_Bone)) and (not getgenv().AutoMaterial and (not _G.CraftVM and not _G.FrozenTP and not _G.TPDoor and (not _G.AcientOne and not _G.AutoFarmNear))) and (not _G.AutoRaidCastle and (not _G.DarkBladev3 and not _G.AutoFarmRaid)))) and (not _G.Auto_Cake_Prince and (not _G.Addealer and _G.TPNpc ~= true and not _G.TwinHook) and (not _G.FindMirage and not _G.FarmChestM) and (not _G.Shark and (not _G.TerrorShark and not _G.Piranha) and not _G.MobCrew) and (not _G.SeaBeast1 and not _G.FishBoat and not _G.AutoPole and (not _G.AutoPoleV2 and not _G.Auto_SuperHuman and (not _G.AutoDeathStep and (not _G.Auto_SharkMan_Karate and not _G.Auto_Electric_Claw))) and (not _G.AutoDragonTalon and (not _G.Auto_Def_DarkCoat and not _G.Auto_God_Human and not _G.Auto_Tushita and (not _G.AutoMatSoul and not _G.AutoKenVTWO) and (not _G.AutoSerpentBow and (not _G.AutoFMon and not _G.Auto_Soul_Guitar)))) and (not _G.TPGEAR and (not _G.AutoSaw and not _G.AutoTridentW2 and not _G.AutoEvoRace)))) and (not _G.AutoGetQuestBounty and not _G.MarinesCoat and (not _G.TravelDres and (not _G.Defeating and not _G.DummyMan) and not _G.Auto_Yama) and (not _G.Auto_SwanGG and not _G.SwanCoat and not _G.AutoEcBoss) and (not _G.Auto_Mink and not _G.Auto_Human and (not _G.Auto_Skypiea and (not _G.Auto_Fish and not _G.CDK_TS)) and not _G.CDK_YM) and (not _G.CDK and not _G.AutoFarmGodChalice and not _G.AutoFistDarkness and (not _G.AutoMiror and not _G.Teleport) and (not _G.AutoKilo and (not _G.AutoGetUsoap and not _G.Praying) and (not _G.TryLucky and (not _G.AutoColShad and not _G.AutoUnHaki and not _G.Auto_DonAcces))) and (not _G.AutoRipIngay and not _G.DragoV3 and (not _G.DragoV1 and (not _G.SailBoats and not NextIs) and not _G.FarmGodChalice and (not _G.IceBossRen and not senth and not senth2) and (not _G.Lvthan and not _G.beasthunter and (not _G.DangerLV and (not _G.Relic123 and not _G.tweenKitsune))))) and (not _G.Collect_Ember and (not _G.AutofindKitIs and not _G.snaguine and not _G.TwFruits and (not _G.tweenKitShrine and not _G.Tp_LgS))))) and (not _G.Tp_MasterA and (not _G.tweenShrine and not _G.FarmMastery_G) and (not _G.Auto_Gun_Mastery and (not _G.FarmMastery_S and not _G.Auto_Mastery_All_Sword and not _G.FarmBoss) and (not _G.AutoFarmAllBoss and not _G.AutoFishSlap)) and (not _G.FarmTyrant and (not _G.FarmPhaBinh and not _G.AutoSpawnCP) and not _G.AutoBerryH) and (not _G.AutoChestBP and not _G.FarmEliteHop and not _G.AutoHop_Dough and (not _G.AutoDoughKing and not _G.AutoAttackDoughKing and (not _G.StartEvent and (not _G.AutoMysticIsland and not _G.AutoPlayerHunter))) and not _G.SafeMode) and (not _G.AutoKillMob and not _G.AutoStartPrehistoric and not _G.AutoUnHaki and (not _G.AutoAttackRipIndra and not _G.AutoFarmIsland) and (not _G.AutoFarmDungeon and (not _G.AutoFarmCandy and not _G.AutoTP_Gift)) and (not _G.AutoTPGift and (not _G.AutoTPAndCollect and not _G.MasterAutoLevel and not _G.MasterAutoCandy) and (not _G.TPFloor1 and not _G.TPFloor2 and (not _G.TPFloor3 and (not _G.TPFloor4 and not _G.AutoMagnetToken)))))) and not (tick() - (getgenv().LastTPCall or 0) < 0.35) then
                        shouldTween = false

                        if plr.Character.HumanoidRootPart:FindFirstChild("BodyClip") then
                            plr.Character.HumanoidRootPart:FindFirstChild("BodyClip"):Destroy()
                        end

                        if not plr.Character:FindFirstChild("highlight") then
                            v444 = true
                            break
                        end

                        plr.Character:FindFirstChild("highlight"):Destroy()
                        v444 = true
                    end
                until true

                if v444 then
                    return 
                end

                shouldTween = true
                local v445 = false
                local v446 = false
                local v447
                local v448
                local GetDescendants

                if not plr.Character.HumanoidRootPart:FindFirstChild("BodyClip") then
                    local v450 = Instance.new("BodyVelocity")
                    v450.Name = "BodyClip"
                    v450.Parent = plr.Character.HumanoidRootPart
                    v450.MaxForce = Vector3.new(100000, 100000, 100000)
                    v450.Velocity = Vector3.new(0, 0, 0)

                    if plr.Character:FindFirstChild("highlight") then
                        v447 = pairs
                        local Character10 = plr.Character
                        v448 = Character10
                        GetDescendants = Character10.GetDescendants
                        GetDescendants(Character10)

                        for key6, value12 in pairs(GetDescendants(Character10)) do
                            if value12:IsA("BasePart") then
                                value12.CanCollide = false
                            end
                        end

                        v445 = true
                    end
                elseif plr.Character:FindFirstChild("highlight") then
                    v447 = pairs
                    local Character11 = plr.Character
                    v448 = Character11
                    GetDescendants = Character11.GetDescendants
                    v446 = true
                end

                if v445 then
                    return 
                end

                if v446 then
                    for v455, v456 in v447(GetDescendants(v448)) do
                        if v456:IsA("BasePart") then
                            v456.CanCollide = false
                        end
                    end
                end

                local v457 = Instance.new("Highlight")
                v457.Name = "highlight"
                v457.Enabled = true
                v457.FillColor = Color3.fromRGB(0, 255, 254)
                v457.OutlineColor = Color3.fromRGB(0, 255, 254)
                v457.FillTransparency = 0.5
                v457.OutlineTransparency = 0.2
                v457.Parent = plr.Character
                local Character12 = plr.Character
                GetDescendants = Character12.GetDescendants
                GetDescendants(Character12)

                for key7, value13 in pairs(GetDescendants(Character12)) do
                    if value13:IsA("BasePart") then
                        value13.CanCollide = false
                    end
                end
            end)
        end
    end)

    function QuestB()
        local v461 = false
        local v462 = false
        local v463 = false
        local v464
        local v465
        local v466
        local v467
        local v468
        local v469
        local v470
        local v471
        local v472
        local v473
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
        local v489
        local v490
        local v491
        local v492
        local v493
        local v494

        repeat
            if World1 then
                if _G.FindBoss == "The Gorilla King" then
                    bMon = "The Gorilla King"
                    Qname = "JungleQuest"
                    Qdata = 3
                    PosQBoss = CFrame.new(-1601.6553955078, 36.85213470459, 153.38809204102)
                    v464 = CFrame.new
                    v465 = -1088.75977
                    v466 = 8.13463783
                    v467 = -488.559906
                    v468 = -0.707134247
                    v469 = 0
                    v470 = 0.707079291
                    v471 = 0
                    v472 = 1
                    v473 = 0
                    v474 = -0.707079291
                    v475 = 0
                    v476 = -0.707134247
                    v477 = v464(v465, 8.13463783, v467, v468, 0, 0.707079291, 0, 1, 0, v474, 0, v476)
                    PosB = v477
                else
                    if _G.FindBoss == "Bobby" then
                        bMon = "Bobby"
                        Qname = "BuggyQuest1"
                        Qdata = 3
                        PosQBoss = CFrame.new(-1140.1761474609, 4.752049446106, 3827.4057617188)
                        v478 = CFrame.new
                        v479 = -1087.3760986328
                        v480 = 46.949409484863
                        v481 = 4040.1462402344
                        v461 = true
                        break
                    end

                    if _G.FindBoss == "The Saw" then
                        bMon = "The Saw"
                        v478 = CFrame.new
                        v479 = -784.89715576172
                        v480 = 72.427383422852
                        v481 = 1603.5822753906
                        v461 = true
                        break
                    end

                    if _G.FindBoss == "Yeti" then
                        bMon = "Yeti"
                        Qname = "SnowQuest"
                        Qdata = 3
                        PosQBoss = CFrame.new(1386.8073730469, 87.272789001465, -1298.3576660156)
                        v478 = CFrame.new
                        v479 = 1218.7956542969
                        v480 = 138.01184082031
                        v481 = -1488.0262451172
                        v461 = true
                        break
                    end

                    if _G.FindBoss == "Mob Leader" then
                        bMon = "Mob Leader"
                        v478 = CFrame.new
                        v479 = -2844.7307128906
                        v480 = 7.4180502891541
                        v481 = 5356.6723632813
                        v461 = true
                        break
                    end

                    if _G.FindBoss == "Vice Admiral" then
                        bMon = "Vice Admiral"
                        Qname = "MarineQuest2"
                        Qdata = 2
                        PosQBoss = CFrame.new(-5036.2465820313, 28.677835464478, 4324.56640625)
                        v478 = CFrame.new
                        v479 = -5006.5454101563
                        v480 = 88.032081604004
                        v481 = 4353.162109375
                        v461 = true
                        break
                    end

                    if _G.FindBoss == "Saber Expert" then
                        bMon = "Saber Expert"
                        v478 = CFrame.new
                        v479 = -1458.89502
                        v480 = 29.8870335
                        v481 = -50.633564
                        v461 = true
                        break
                    end

                    if _G.FindBoss == "Warden" then
                        bMon = "Warden"
                        Qname = "ImpelQuest"
                        Qdata = 1
                        v482 = CFrame.new
                        v483 = 5278.04932
                        v484 = 2.15167475
                        v485 = 944.101929
                        v486 = 0.220546961
                        v487 = -4.49946401e-06
                        v488 = 0.975376427
                        v489 = -1.95412576e-05
                        v490 = 1
                        v491 = 9.03162072e-06
                        v492 = -0.975376427
                        v493 = -2.10519756e-05
                        v494 = 0.220546961
                        v462 = true
                        break
                    end

                    if _G.FindBoss == "Chief Warden" then
                        bMon = "Chief Warden"
                        Qname = "ImpelQuest"
                        Qdata = 2
                        v482 = CFrame.new
                        v483 = 5206.92578
                        v484 = 0.997753382
                        v485 = 814.976746
                        v486 = 0.342041343
                        v487 = -0.00062915677
                        v488 = 0.939684749
                        v489 = 0.00191645394
                        v490 = 0.999998152
                        v491 = -2.80422337e-05
                        v492 = -0.939682961
                        v493 = 0.00181045406
                        v494 = 0.342041939
                        v462 = true
                        break
                    end

                    if _G.FindBoss == "Swan" then
                        bMon = "Swan"
                        Qname = "ImpelQuest"
                        Qdata = 3
                        v482 = CFrame.new
                        v483 = 5325.09619
                        v484 = 7.03906584
                        v485 = 719.570679
                        v486 = -0.309060812
                        v487 = 0
                        v488 = 0.951042235
                        v489 = 0
                        v490 = 1
                        v491 = 0
                        v492 = -0.951042235
                        v493 = 0
                        v494 = -0.309060812
                        v462 = true
                        break
                    end

                    if _G.FindBoss == "Magma Admiral" then
                        bMon = "Magma Admiral"
                        Qname = "MagmaQuest"
                        Qdata = 3
                        PosQBoss = CFrame.new(-5314.6220703125, 12.262420654297, 8517.279296875)
                        v478 = CFrame.new
                        v479 = -5765.8969726563
                        v480 = 82.92064666748
                        v481 = 8718.3046875
                        v461 = true
                        break
                    end

                    if _G.FindBoss == "Fishman Lord" then
                        bMon = "Fishman Lord"
                        Qname = "FishmanQuest"
                        Qdata = 3
                        PosQBoss = CFrame.new(61122.65234375, 18.497442245483, 1569.3997802734)
                        v478 = CFrame.new
                        v479 = 61260.15234375
                        v480 = 30.950881958008
                        v481 = 1193.4329833984
                        v461 = true
                        break
                    end

                    if _G.FindBoss == "Wysper" then
                        bMon = "Wysper"
                        Qname = "SkyExp1Quest"
                        Qdata = 3
                        PosQBoss = CFrame.new(-7861.947265625, 5545.517578125, -379.85974121094)
                        v478 = CFrame.new
                        v479 = -7866.1333007813
                        v480 = 5576.4311523438
                        v481 = -546.74816894531
                        v461 = true
                        break
                    end

                    if _G.FindBoss == "Thunder God" then
                        bMon = "Thunder God"
                        Qname = "SkyExp2Quest"
                        Qdata = 3
                        PosQBoss = CFrame.new(-7903.3828125, 5635.9897460938, -1410.923828125)
                        v478 = CFrame.new
                        v479 = -7994.984375
                        v480 = 5761.025390625
                        v481 = -2088.6479492188
                        v461 = true
                        break
                    end

                    if _G.FindBoss == "Cyborg" then
                        bMon = "Cyborg"
                        Qname = "FountainQuest"
                        Qdata = 3
                        PosQBoss = CFrame.new(5258.2788085938, 38.526931762695, 4050.044921875)
                        v478 = CFrame.new
                        v479 = 6094.0249023438
                        v480 = 73.770050048828
                        v481 = 3825.7348632813
                        v461 = true
                        break
                    end

                    if _G.FindBoss == "Ice Admiral" then
                        bMon = "Ice Admiral"
                        Qdata = nil
                        PosQBoss = CFrame.new(1266.08948, 26.1757946, -1399.57678, -0.573599219, 0, -0.81913656, 0, 1, 0, 0.81913656, 0, -0.573599219)
                        v464 = CFrame.new
                        v465 = 1266.08948
                        v466 = 26.1757946
                        v467 = -1399.57678
                        v468 = -0.573599219
                        v469 = 0
                        v470 = -0.81913656
                        v471 = 0
                        v472 = 1
                        v473 = 0
                        v474 = 0.81913656
                        v475 = 0
                        v476 = -0.573599219
                        v463 = true
                        break
                    end

                    if _G.FindBoss == "Greybeard" then
                        bMon = "Greybeard"
                        Qdata = nil
                        PosQBoss = CFrame.new(-5081.3452148438, 85.221641540527, 4257.3588867188)
                        v478 = CFrame.new
                        v479 = -5081.3452148438
                        v480 = 85.221641540527
                        v481 = 4257.3588867188
                        v461 = true
                    end
                end
            end
        until true

        if v461 then
            v477 = v478(v479, v480, v481)
        end

        if v463 then
            v477 = v464(v465, v466, v467, v468, v469, v470, v471, v472, v473, v474, v475, v476)
        end

        if v461 or v463 then
            PosB = v477
        end

        if v462 then
            PosB = v482(v483, v484, v485, v486, v487, v488, v489, v490, v491, v492, v493, v494)
            PosQBoss = CFrame.new(5191.86133, 2.84020686, 686.438721, -0.731384635, 0, 0.681965172, 0, 1, 0, -0.681965172, 0, -0.731384635)
        end

        local v495 = false
        local v496
        local v497
        local v498
        local v499

        repeat
            if World2 then
                if _G.FindBoss == "Diamond" then
                    bMon = "Diamond"
                    Qname = "Area1Quest"
                    Qdata = 3
                    PosQBoss = CFrame.new(-427.5666809082, 73.313781738281, 1835.4208984375)
                    v496 = CFrame.new
                    v497 = -1576.7166748047
                    v498 = 198.59265136719
                    v499 = 13.724286079407
                    v495 = true
                    break
                end

                if _G.FindBoss == "Jeremy" then
                    bMon = "Jeremy"
                    Qname = "Area2Quest"
                    Qdata = 3
                    PosQBoss = CFrame.new(636.79943847656, 73.413787841797, 918.00415039063)
                    v496 = CFrame.new
                    v497 = 2006.9261474609
                    v498 = 448.95666503906
                    v499 = 853.98284912109
                    v495 = true
                    break
                end

                if _G.FindBoss == "Orbitus" then
                    bMon = "Orbitus"
                    Qname = "MarineQuest3"
                    Qdata = 3
                    PosQBoss = CFrame.new(-2441.986328125, 73.359344482422, -3217.5324707031)
                    v496 = CFrame.new
                    v497 = -2172.7399902344
                    v498 = 103.32216644287
                    v499 = -4015.025390625
                    v495 = true
                    break
                end

                if _G.FindBoss == "Don Swan" then
                    bMon = "Don Swan"
                    v496 = CFrame.new
                    v497 = 2286.2004394531
                    v498 = 15.177839279175
                    v499 = 863.8388671875
                    v495 = true
                    break
                end

                if _G.FindBoss == "Smoke Admiral" then
                    bMon = "Smoke Admiral"
                    Qname = "IceSideQuest"
                    Qdata = 3
                    PosQBoss = CFrame.new(-5429.0473632813, 15.977565765381, -5297.9614257813)
                    v496 = CFrame.new
                    v497 = -5275.1987304688
                    v498 = 20.757257461548
                    v499 = -5260.6669921875
                    v495 = true
                    break
                end

                if _G.FindBoss == "Awakened Ice Admiral" then
                    bMon = "Awakened Ice Admiral"
                    Qname = "FrostQuest"
                    Qdata = 3
                    PosQBoss = CFrame.new(5668.9780273438, 28.519989013672, -6483.3520507813)
                    v496 = CFrame.new
                    v497 = 6403.5439453125
                    v498 = 340.29766845703
                    v499 = -6894.5595703125
                    v495 = true
                    break
                end

                if _G.FindBoss == "Tide Keeper" then
                    bMon = "Tide Keeper"
                    Qname = "ForgottenQuest"
                    Qdata = 3
                    PosQBoss = CFrame.new(-3053.9814453125, 237.18954467773, -10145.0390625)
                    v496 = CFrame.new
                    v497 = -3795.6423339844
                    v498 = 105.88877105713
                    v499 = -11421.307617188
                    v495 = true
                    break
                end

                if _G.FindBoss == "Darkbeard" then
                    bMon = "Darkbeard"
                    Qdata = nil
                    PosQBoss = CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531)
                    v496 = CFrame.new
                    v497 = 3677.08203125
                    v498 = 62.751937866211
                    v499 = -3144.8332519531
                    v495 = true
                    break
                end

                if _G.FindBoss == "Cursed Captain" then
                    bMon = "Cursed Captain"
                    Qdata = nil
                    PosQBoss = CFrame.new(916.928589, 181.092773, 33422)
                    v496 = CFrame.new
                    v497 = 916.928589
                    v498 = 181.092773
                    v499 = 33422
                    v495 = true
                    break
                end

                if _G.FindBoss == "Order" then
                    bMon = "Order"
                    Qdata = nil
                    PosQBoss = CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875)
                    v496 = CFrame.new
                    v497 = -6217.2021484375
                    v498 = 28.047645568848
                    v499 = -5053.1357421875
                    v495 = true
                end
            end
        until true

        if v495 then
            PosB = v496(v497, v498, v499)
        end

        local v500 = false
        local v501
        local v502
        local v503
        local v504
        local v505

        repeat
            if World3 then
                if _G.FindBoss == "Stone" then
                    bMon = "Stone"
                    Qname = "PiratePortQuest"
                    Qdata = 3
                    PosQBoss = CFrame.new(-289.76705932617, 43.819011688232, 5579.9384765625)
                    v501 = CFrame.new
                    v502 = -1027.6512451172
                    v503 = 92.404174804688
                    v504 = 6578.8530273438
                    v500 = true
                    break
                end

                if _G.FindBoss == "Hydra Leader" then
                    bMon = "Hydra Leader"
                    Qname = "VenomCrewQuest"
                    Qdata = 3
                    PosQBoss = CFrame.new(5211.021484375, 1004.35778859375, 758.1847534179688)
                    v501 = CFrame.new
                    v502 = 5821.89794921875
                    v503 = 1019.0950927734375
                    v504 = -73.71923065185547
                    v500 = true
                    break
                end

                if _G.FindBoss == "Kilo Admiral" then
                    bMon = "Kilo Admiral"
                    Qname = "MarineTreeIsland"
                    Qdata = 3
                    PosQBoss = CFrame.new(2179.3010253906, 28.731239318848, -6739.9741210938)
                    v501 = CFrame.new
                    v502 = 2764.2233886719
                    v503 = 432.46154785156
                    v504 = -7144.4580078125
                    v500 = true
                    break
                end

                if _G.FindBoss == "Captain Elephant" then
                    bMon = "Captain Elephant"
                    Qname = "DeepForestIsland"
                    Qdata = 3
                    PosQBoss = CFrame.new(-13232.682617188, 332.40396118164, -7626.01171875)
                    v501 = CFrame.new
                    v502 = -13376.7578125
                    v503 = 433.28689575195
                    v504 = -8071.392578125
                    v500 = true
                    break
                end

                if _G.FindBoss == "Beautiful Pirate" then
                    bMon = "Beautiful Pirate"
                    Qname = "DeepForestIsland2"
                    Qdata = 3
                    PosQBoss = CFrame.new(-12682.096679688, 390.88653564453, -9902.1240234375)
                    v501 = CFrame.new
                    v502 = 5283.609375
                    v503 = 22.56223487854
                    v504 = -110.78285217285
                    v500 = true
                    break
                end

                if _G.FindBoss == "Cake Queen" then
                    bMon = "Cake Queen"
                    Qname = "IceCreamIslandQuest"
                    Qdata = 3
                    PosQBoss = CFrame.new(-819.376709, 64.9259796, -10967.2832, -0.766061664, 0, 0.642767608, 0, 1, 0, -0.642767608, 0, -0.766061664)
                    v505 = CFrame.new(-678.648804, 381.353943, -11114.2012, -0.908641815, 0.00149294338, 0.41757378, 0.00837114919, 0.999857843, 0.0146408929, -0.417492568, 0.0167988986, -0.90852499)
                    PosB = v505
                else
                    if _G.FindBoss == "Longma" then
                        bMon = "Longma"
                        Qdata = nil
                        PosQBoss = CFrame.new(-10238.875976563, 389.7912902832, -9549.7939453125)
                        v501 = CFrame.new
                        v502 = -10238.875976563
                        v503 = 389.7912902832
                        v504 = -9549.7939453125
                        v500 = true
                        break
                    end

                    if _G.FindBoss == "Soul Reaper" then
                        bMon = "Soul Reaper"
                        Qdata = nil
                        PosQBoss = CFrame.new(-9524.7890625, 315.80429077148, 6655.7192382813)
                        v501 = CFrame.new
                        v502 = -9524.7890625
                        v503 = 315.80429077148
                        v504 = 6655.7192382813
                        v500 = true
                    end
                end
            end
        until true

        if v500 then
            v505 = v501(v502, v503, v504)
        end

        if v500 then
            PosB = v505
        end
    end

    function QuestBeta()
        QuestB()
        local v506 = {}
        v506[0] = _G.FindBoss
        v506[1] = bMon
        v506[2] = Qdata
        v506[3] = Qname
        v506[4] = PosB
        v506[5] = PosQBoss
        return v506
    end

    module = require(game:GetService("ReplicatedStorage"):WaitForChild("Quests"))
    v28 = game
end

local v507
local v508

do
    local module2 = require(v28:GetService("ReplicatedStorage"):WaitForChild("GuideModule"))
    local v510 = {"MarineQuest", "BartiloQuest", "CitizenQuest", "Trainees"}

    function CheckSea(v511)
        if not ((game.PlaceId == 2753915549 or game.PlaceId == 85211729168715) and v511 == 1) then
            while true do
                if (game.PlaceId == 4442272183 or game.PlaceId == 79091703265657) and v511 == 2 or (game.PlaceId == 7449423635 or game.PlaceId == 100117331123089) and v511 == 3 then
                    break
                end

                return false
            end
        end

        return true
    end

    function GetQuestPointFromNPC(v512)
        for v513, child19 in pairs(workspace.NPCs:GetChildren()) do
            if child19.Name == v512 and child19:FindFirstChild("HumanoidRootPart") then
                return child19.HumanoidRootPart.CFrame
            end
        end

        for v515, child20 in pairs(replicated.NPCs:GetChildren()) do
            if child20.Name == v512 and child20:FindFirstChild("HumanoidRootPart") then
                return child20.HumanoidRootPart.CFrame
            end
        end

        return nil
    end

    function GetQuests()
        local Value = plr.Data.Level.Value
        local v518 = {}
        local v519 = false
        local v520
        local v521

        repeat
            if 700 <= Value and CheckSea(1) then
                v518.Mob = "Galley Captain"
                v518.NameQuest = "FountainQuest"
                v518.ID = 2
                v518.LevelReq = 700
            else
                if not (1500 <= Value and CheckSea(2)) then
                    v520 = 0
                    v521 = 699

                    if not CheckSea(2) then
                        if CheckSea(3) then
                            v521 = math.huge
                            v520 = 1500
                        end
                    else
                        v520 = 700
                        v521 = 1499
                    end

                    v519 = true
                    break
                end

                v518.Mob = "Water Fighter"
                v518.NameQuest = "ForgottenQuest"
                v518.ID = 2
                v518.LevelReq = 1450
            end
        until true

        if v519 then
            local v522 = -1

            for key8, value14 in pairs(module) do
                if not table.find(v510, key8) then
                    for key9, value15 in pairs(value14) do
                        local LevelReq = value15.LevelReq

                        if not (not (LevelReq <= Value) or not (v522 <= LevelReq) or not (v520 <= LevelReq) or (not (LevelReq <= v521) or table.find(v510, value15.Name)) or (value15.Name == "Swan's Raid" or value15.Name == "Town Raid")) then
                            for key10, value16 in pairs(value15.Task) do
                                if 1 < value16 and key10 ~= "Factory Staff" and (v522 < LevelReq or v518.NameQuest <= key8) then
                                    v522 = LevelReq
                                    v518.Mob = key10
                                    v518.NameQuest = key8
                                    v518.ID = key9
                                    v518.LevelReq = LevelReq
                                end
                            end
                        end
                    end
                end
            end
        end

        return v518
    end

    function GetQuestPoint(v530)
        local v531 = module2.Data and module2.Data.NPCList

        if not v530 or type(v531) ~= "table" then
            return nil
        end

        for key11, value17 in pairs(v531) do
            if value17.InternalQuestName == v530 and typeof(value17.Position) == "Vector3" then
                return CFrame.new(value17.Position)
            end
        end

        return nil
    end

    function MaterialMon()
        local LocalPlayer5 = game.Players.LocalPlayer
        local v535 = LocalPlayer5.Character and LocalPlayer5.Character:FindFirstChild("HumanoidRootPart")

        if not v535 then
            return 
        end

        function shouldRequestEntrance(v536, v537)
            if v537 <= (v535.Position - v536).Magnitude then
                replicated.Remotes.CommF_:InvokeServer("requestEntrance", v536)
            end
        end

        local v538 = false
        local v539 = false
        local v540 = false
        local v541
        local v542
        local v543
        local v544
        local v545
        local v546
        local v547

        repeat
            if not World1 then
                while true do
                    if World2 then
                        break
                    end

                    if not World3 then
                        return 
                    end

                    if SelectMaterial == "Scrap Metal" then
                        MMon = {"Jungle Pirate", "Forest Pirate"}
                        MPos = CFrame.new(-11975.78515625, 331.7734069824219, -10620.0302734375)
                        SP = "Default"
                        return 
                    end

                    if SelectMaterial == "Fish Tail" then
                        MMon = {"Fishman Raider", "Fishman Captain"}
                        MPos = CFrame.new(-10993, 332, -8940)
                        SP = "Default"
                        return 
                    end

                    if SelectMaterial == "Conjured Cocoa" then
                        MMon = {"Chocolate Bar Battler", "Cocoa Warrior"}
                        MPos = CFrame.new(620.6344604492188, 78.93644714355469, -12581.369140625)
                        SP = "Default"
                        return 
                    end

                    if SelectMaterial == "Dragon Scale" then
                        MMon = {"Dragon Crew Archer", "Dragon Crew Warrior"}
                        MPos = CFrame.new(6594, 383, 139)
                        SP = "Default"
                        return 
                    end

                    if SelectMaterial == "Gunpowder" then
                        MMon = {"Pistol Billionaire"}
                        MPos = CFrame.new(-84.8556900024414, 85.62061309814453, 6132.0087890625)
                        SP = "Default"
                        return 
                    end

                    if SelectMaterial == "Mini Tusk" then
                        MMon = {"Mythological Pirate"}
                        MPos = CFrame.new(-13545, 470, -6917)
                        SP = "Default"
                        return 
                    end

                    if SelectMaterial == "Demonic Wisp" then
                        MMon = {"Demonic Soul"}
                        MPos = CFrame.new(-9495.6806640625, 453.58624267578125, 5977.3486328125)
                        SP = "Default"
                        return 
                    end

                    return 
                end

                if SelectMaterial == "Leather + Scrap Metal" then
                    MMon = {"Marine Captain"}
                    v541 = CFrame.new
                    v542 = -2010.5059814453125
                    v543 = 73.00115966796875
                    v544 = -3326.620849609375
                    v538 = true
                    break
                end

                if SelectMaterial == "Magma Ore" then
                    MMon = {"Magma Ninja", "Lava Pirate"}
                    v541 = CFrame.new
                    v542 = -5428
                    v543 = 78
                    v544 = -5959
                    v538 = true
                    break
                end

                if not (SelectMaterial == "Ectoplasm") then
                    local v548 = false

                    if SelectMaterial == "Mystic Droplet" then
                        MMon = {"Water Fighter"}
                        v541 = CFrame.new
                        v542 = -3385
                        v543 = 239
                        v544 = -10542
                        v548 = true
                    elseif SelectMaterial == "Radioactive Material" then
                        MMon = {"Factory Staff"}
                        v541 = CFrame.new
                        v542 = 295
                        v543 = 73
                        v544 = -56
                        v548 = true
                    elseif SelectMaterial == "Vampire Fang" then
                        MMon = {"Vampire"}
                        v541 = CFrame.new
                        v542 = -6033
                        v543 = 7
                        v544 = -1317
                        v548 = true
                    end

                    if v548 then
                        MPos = v541(v542, v543, v544)
                    end

                    if not v548 then
                        v539 = true
                        break
                    end

                    SP = "Default"
                    v539 = true
                    break
                end

                MMon = {"Ship Deckhand", "Ship Engineer", "Ship Steward", "Ship Officer"}
                MPos = CFrame.new(911.35827636719, 125.95812988281, 33159.5390625)
                SP = "Default"
                local v549 = Vector3.new(61163.8515625, 5.342342376708984, 1819.7841796875)
                v545 = shouldRequestEntrance
                v546 = v549
                v547 = 18000
            elseif SelectMaterial == "Angel Wings" then
                MMon = {"Shanda", "Royal Squad", "Royal Soldier", "Wysper", "Thunder God"}
                MPos = CFrame.new(-4698, 845, -1912)
                SP = "Default"
                local v550 = Vector3.new(-4607.82275, 872.54248, -1667.55688)
                v545 = shouldRequestEntrance
                v546 = v550
                v547 = 10000
            else
                if SelectMaterial == "Leather + Scrap Metal" then
                    MMon = {"Brute", "Pirate"}
                    v541 = CFrame.new
                    v542 = -1145
                    v543 = 15
                    v544 = 4350
                    v538 = true
                    break
                end

                if SelectMaterial == "Magma Ore" then
                    MMon = {"Military Soldier", "Military Spy", "Magma Admiral"}
                    v541 = CFrame.new
                    v542 = -5815
                    v543 = 84
                    v544 = 8820
                    v538 = true
                    break
                end

                if not (SelectMaterial == "Fish Tail") then
                    v539 = true
                    break
                end

                MMon = {"Fishman Warrior", "Fishman Commando", "Fishman Lord"}
                MPos = CFrame.new(61123, 19, 1569)
                SP = "Default"
                local v551 = Vector3.new(61163.8515625, 5.342342376708984, 1819.7841796875)
                v545 = shouldRequestEntrance
                v546 = v551
                v547 = 17000
            end
        until true

        if v538 then
            MPos = v541(v542, v543, v544)
            v540 = true
        end

        if v539 then
            return 
        end

        if v540 then
            SP = "Default"
        end

        v545(v546, v547)
    end

    function QuestNeta()
        local v552 = GetQuests()
        return {v552.Mob, v552.ID, v552.NameQuest, v552.LevelReq, v552.Mob, (GetQuestPoint(v552.NameQuest))}
    end

    alreadyTeleported = false
    teleporting = false

    function QuestWindow(v553)
        local v554 = v553 or game.Players.LocalPlayer
        local QuestWindow2
        pcall(function()
            QuestWindow2 = v554.PlayerGui.HUDRoot.Root.HUD.CoreSafeArea:FindFirstChild("QuestWindow")
        end)

        if QuestWindow2 and QuestWindow2.Visible then
            local Title1 = QuestWindow2:FindFirstChild("Title_1")
            return true, Title1 and tostring(Title1.Text) or ""
        end

        return false, ""
    end

    _G.CheckQuestVisible = function(v557)
        local v558 = v557 or game.Players.LocalPlayer
        local v559 = v558.PlayerGui:FindFirstChild("Main") and v558.PlayerGui.Main:FindFirstChild("Quest")
        local TrackedQuestFrame = v558.PlayerGui:FindFirstChild("TrackedQuestFrame")
        local v561, v562 = QuestWindow(v558)
        local v563 = false
        local v564
        local v565

        repeat
            do
                if v561 then
                    return true, v562
                end

                if v559 and v559.Visible then
                    v564 = ""
                    pcall(function()
                        v564 = v559.Container.QuestTitle.Title.Text
                    end)
                    return true, v564
                end

                if TrackedQuestFrame and TrackedQuestFrame.Enabled then
                    v564 = ""
                    pcall(function()
                        v564 = TrackedQuestFrame.Frame.header.textLabel.Text
                    end)
                    local v566 = false

                    if v564 == "" then
                        function v565()
                            v564 = TrackedQuestFrame.Frame.header.textLabel.textLabel.Text
                        end

                        v566 = true
                    end

                    if not v566 then
                        v563 = true
                        break
                    end

                    pcall(v565)
                    v563 = true
                end
            end
        until true

        if v563 then
            return true, v564
        end

        return false, ""
    end

    function IsInSubmergedIsland()
        local Character13 = plr.Character

        if not Character13 then
            return false
        end

        local HumanoidRootPart11 = Character13:FindFirstChild("HumanoidRootPart")
        local v569

        if not HumanoidRootPart11 then
            v569 = false
        else
            v569 = HumanoidRootPart11.Position.Y < -1000
        end

        return v569
    end

    function GuiNode(...)
        local Main2 = game.Players.LocalPlayer.PlayerGui:FindFirstChild("Main")

        if not Main2 then
            return nil
        end

        local v571 = Main2

        for index7, value18 in ipairs({...}) do
            if not v571 then
                return nil
            end

            v571 = v571:FindFirstChild(value18)
        end

        return v571
    end

    function GuiShown(...)
        local v574 = select("#", ...)
        local v575 = false
        local Visible

        repeat
            if v574 == 1 and select(1, ...) == "Quest" then
                if QuestWindow() then
                    return true
                end

                local TrackedQuestFrame2 = game.Players.LocalPlayer.PlayerGui:FindFirstChild("TrackedQuestFrame")

                if TrackedQuestFrame2 then
                    local Frame = TrackedQuestFrame2:FindFirstChild("Frame")

                    if Frame then
                        if not TrackedQuestFrame2.Enabled then
                            v575 = true
                            break
                        end

                        Visible = Frame.Visible
                        v575 = true
                    end
                end
            end
        until true

        if v575 then
            return Visible
        end

        local v579 = GuiNode(...)
        return v579 ~= nil and v579.Visible == true
    end

    function QuestText()
        local v580, v581 = QuestWindow()

        if not v580 then
            local TrackedQuestFrame3 = game.Players.LocalPlayer.PlayerGui:FindFirstChild("TrackedQuestFrame")

            if TrackedQuestFrame3 then
                local Frame2 = TrackedQuestFrame3:FindFirstChild("Frame")

                if not (not Frame2 or not Frame2.Visible) then
                    local Header = Frame2:FindFirstChild("header")
                    local v585 = Header and Header:FindFirstChild("textLabel")

                    if not (not v585 or not v585:IsA("TextLabel")) then
                        return tostring(v585.Text)
                    end
                end
            end

            local v586 = GuiNode("Quest", "Container", "QuestTitle", "Title")

            if not v586 then
                return ""
            end

            return tostring(v586.Text)
        end

        return v581
    end

    function CheckHasQuest(v587)
        if not v587 or not GuiShown("Quest") then
            return false
        end

        local v588 = string.lower(QuestText())

        if v588 == "" then
            return false
        end

        local v589 = string.lower(v587)
        local v590 = 1

        while true do
            local v591, v592 = string.find(v588, v589, v590, true)

            if not v591 then
                break
            end

            if not string.find(string.sub(v588, 1, v591 - 1), "%d%s*$") then
                v590 = v592 + 1
                continue
            end

            return true
        end

        return false
    end

    function MatchesMobName(v593, v594)
        return string.find(v593, v594, 1, true) == 1
    end

    function IsFarmableMob(v595)
        return v595:GetAttribute("EscapeKey") == nil and Attack.Alive(v595)
    end

    function BFAcceptQuest(v596, v597, v598)
        if not CheckHasQuest(v598) then
            local v599 = game:GetService("ReplicatedStorage"):FindFirstChild("Remotes") and game:GetService("ReplicatedStorage").Remotes:FindFirstChild("CommF_")

            if not v599 then
                return false
            end

            local ok7, result7 = pcall(function()
                return v599:InvokeServer("StartQuest", v596, v597)
            end)

            if not ok7 then
                return false
            end

            local v602 = os.clock() + 3

            while true do
                if not CheckHasQuest(v598) then
                    task.wait(0.25)

                    if not (v602 <= os.clock()) then
                        continue
                    end

                    return CheckHasQuest(v598)
                end

                break
            end

            return true
        end

        return true
    end

    task.spawn(function()
        while true do
            if not task.wait(0.5) then
                break
            end

            pcall(function()
                local v603 = _G.ChooseWP or "Melee"
                local Character14 = plr.Character
                local Backpack = plr.Backpack
                local Name3

                if Character14 then
                    for v607, child21 in pairs(Character14:GetChildren()) do
                        if not (not child21:IsA("Tool") or not (child21.ToolTip == v603)) then
                            Name3 = child21.Name
                            break
                        end
                    end
                end

                if not Name3 and Backpack then
                    for v609, child22 in pairs(Backpack:GetChildren()) do
                        if not (not child22:IsA("Tool") or not (child22.ToolTip == v603)) then
                            Name3 = child22.Name
                            break
                        end
                    end
                end

                if Name3 then
                    _G.SelectWeapon = Name3
                end
            end)
        end
    end)
    task.spawn(function()
        while true do
            if not task.wait() then
                break
            end

            pcall(function()
                if _G.AutoFarmNear then
                    for v611, child23 in pairs(workspace.Enemies:GetChildren()) do
                        if not (not child23:FindFirstChild("Humanoid") and not child23:FindFirstChild("HumanoidRootPart") or not (0 < child23.Humanoid.Health)) then
                            repeat
                                task.wait()
                                Attack.Kill(child23, _G.AutoFarmNear)

                                if not _G.AutoFarmNear or not child23.Parent then
                                    break
                                end
                            until child23.Humanoid.Health <= 0
                        end
                    end
                end
            end)
        end
    end)
    task.spawn(function()
        while true do
            if not task.wait(0.1) then
                break
            end

            pcall(function()
                if _G.AutoFactory then
                    local v613 = GetConnectionEnemies("Core")

                    if not v613 then
                        _tp(CFrame.new(448.46756, 199.356781, -441.389252))
                    else
                        while true do
                            task.wait()
                            EquipWeapon(_G.SelectWeapon)
                            _tp(CFrame.new(448.46756, 199.356781, -441.389252))

                            if not (v613.Humanoid.Health <= 0) then
                                if _G.AutoFactory == false then
                                    break
                                end
                            else
                                break
                            end
                        end
                    end
                end
            end)
        end
    end)
    task.spawn(function()
        local v614 = CFrame.new(-5496.17432, 313.768921, -2841.53027, 0.924894512, 7.37058015e-09, 0.380223751, 3.5881019e-08, 1, -1.06665446e-07, -0.380223751, 1.12297109e-07, 0.924894512)
        local v615 = Vector3.new(-5539.3115234375, 313.800537109375, -2972.372314453125)

        while true do
            if not task.wait(0.1) then
                break
            end

            if not _G.AutoRaidCastle then
                continue
            end

            pcall(function()
                local v616 = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")

                if v616 then
                    do
                        local Position8 = v616.Position
                        local Magnitude6 = (v615 - Position8).Magnitude

                        if not (Magnitude6 <= 500) then
                            _tp(v614)
                        else
                            local v619, v620, v621 = pairs(workspace.Enemies:GetChildren())
                            local v622 = 0

                            for v623, v624 in v619, v620, v621 do
                                local Magnitude7

                                if v622 == 0 then
                                    local Humanoid12 = v624:FindFirstChild("Humanoid")
                                    local HumanoidRootPart12 = v624:FindFirstChild("HumanoidRootPart")

                                    if not Humanoid12 or not HumanoidRootPart12 or not (0 < Humanoid12.Health) or not ((HumanoidRootPart12.Position - v615).Magnitude <= 700) then
                                        continue
                                    end

                                    Magnitude7 = (HumanoidRootPart12.Position - v616.Position).Magnitude
                                else
                                    local Humanoid13 = v624:FindFirstChild("Humanoid")
                                    local HumanoidRootPart13 = v624:FindFirstChild("HumanoidRootPart")

                                    if not Humanoid13 or not HumanoidRootPart13 or not (0 < Humanoid13.Health) or not ((HumanoidRootPart13.Position - v615).Magnitude <= 700) then
                                        v622 = 1
                                        continue
                                    end

                                    Magnitude7 = (HumanoidRootPart13.Position - v616.Position).Magnitude

                                    if not (not Position8 or Magnitude7 < Position8) then
                                        v622 = 1
                                        continue
                                    end
                                end

                                Magnitude6 = v624
                                Position8 = Magnitude7
                                v622 = 1
                            end

                            if v622 == 0 or not Magnitude6 then
                                _tp(v614)
                            else
                                local v630 = tick() + 30

                                repeat
                                    task.wait()
                                    Attack.Kill(Magnitude6, _G.AutoRaidCastle)

                                    if not _G.AutoRaidCastle or not Magnitude6.Parent or Magnitude6.Humanoid.Health <= 0 then
                                        break
                                    end
                                until v630 < tick()
                            end
                        end
                    end
                end
            end)
        end
    end)
    task.spawn(function()
        while true do
            if not task.wait(0.1) then
                break
            end

            pcall(function()
                if _G.AutoEctoplasm then
                    local v631 = GetConnectionEnemies({"Ship Deckhand", "Ship Engineer", "Ship Steward", "Ship Officer", "Arctic Warrior"})

                    if not Attack.Alive(v631) then
                        replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(923.21252441406, 126.9760055542, 32852.83203125))
                    else
                        repeat
                            task.wait()
                            Attack.Kill(v631, _G.AutoEctoplasm)

                            if not _G.AutoEctoplasm or not v631.Parent then
                                break
                            end
                        until v631.Humanoid.Health <= 0
                    end
                end
            end)
        end
    end)
    task.spawn(function()
        while true do
            if not task.wait(0.1) then
                break
            end

            if not _G.AutoFarmChest then
                continue
            end

            pcall(function()
                local CollectionService = game:GetService("CollectionService")
                local LocalPlayer6 = game:GetService("Players").LocalPlayer
                local v634 = LocalPlayer6.Character or LocalPlayer6.CharacterAdded:Wait()

                if v634 then
                    local Position9 = v634:GetPivot().Position
                    local v636 = CollectionService:GetTagged("_ChestTagged")
                    local v637 = math.huge
                    local v638

                    for i3 = 1, # v636, 1 do
                        local v640 = v636[i3]
                        local Magnitude8 = (v640:GetPivot().Position - Position9).Magnitude

                        if (not SelectedIsland or v640:IsDescendantOf(SelectedIsland)) and not v640:GetAttribute("IsDisabled") and Magnitude8 < v637 then
                            v637 = Magnitude8
                            v638 = v640
                        end
                    end

                    if v638 then
                        _tp(v638:GetPivot())
                    end
                end
            end)
        end
    end)
    task.spawn(function()
        while true do
            if not task.wait(0.2) then
                break
            end

            if not _G.StopWhenChalice or not _G.AutoFarmChest and not _G.AutoChestBP then
                continue
            end

            pcall(function()
                local v642 = GetBP("God's Chalice")
                local v643 = false
                local v644
                local v645

                repeat
                    if not v642 then
                        v644 = GetBP
                        v645 = "Sweet Chalice"
                    else
                        _G.AutoFarmChest = false
                        _G.AutoChestBP = false
                        v643 = true
                        break
                    end
                until true

                if v643 then
                    return 
                end

                if not (not v644(v645) and not GetBP("Fist of Darkness")) then
                    _G.AutoFarmChest = false
                    _G.AutoChestBP = false
                end
            end)
        end
    end)
    task.spawn(function()
        while true do
            if not task.wait(0.1) then
                break
            end

            if not _G.AutoBerry then
                continue
            end

            local CollectionService2 = game:GetService("CollectionService")
            local Players = game:GetService("Players")
            local v648 = CollectionService2:GetTagged("BerryBush")

            for i4 = 1, # v648, 1 do
                local v650 = v648[i4]

                for key12, value19 in pairs(v650:GetAttributes()) do
                    if BerryArray and not table.find(BerryArray, value19) then
                        continue
                    end

                    _tp(v650.Parent:GetPivot())

                    for i5 = 1, # v648, 1 do
                        for v654, child24 in pairs(v648[i5]:GetChildren()) do
                            if not BerryArray or table.find(BerryArray, child24) then
                                _tp(child24.WorldPivot)
                                fireproximityprompt(child24.ProximityPrompt, math.huge)
                            end
                        end
                    end
                end
            end
        end
    end)
    task.spawn(function()
        while true do
            if not task.wait(0.1) then
                break
            end

            do
                if not _G.AutoBerryH then
                    continue
                end

                local CollectionService3 = game:GetService("CollectionService")
                local LocalPlayer7 = game:GetService("Players").LocalPlayer
                local v658 = CollectionService3:GetTagged("BerryBush")

                if # v658 == 0 then
                    local TeleportService2 = game:GetService("TeleportService")
                    local v660 = {}
                    local ok8, result8 = pcall(function()
                        v660 = game:GetService("HttpService"):JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"))
                    end)

                    if not ok8 then
                        continue
                    end

                    if not v660.data then
                        continue
                    end

                    for key13, value20 in pairs(v660.data) do
                        if not (not (value20.playing < value20.maxPlayers) or not (value20.id ~= game.JobId)) then
                            TeleportService2:TeleportToPlaceInstance(game.PlaceId, value20.id, LocalPlayer7)
                            break
                        end
                    end

                    continue
                end

                for i6 = 1, # v658, 1 do
                    local v666 = v658[i6]

                    for key14, value21 in pairs(v666:GetAttributes()) do
                        if not BerryArray or table.find(BerryArray, value21) then
                            _tp(v666.Parent:GetPivot())

                            for i7 = 1, # v658, 1 do
                                for v670, child25 in pairs(v658[i7]:GetChildren()) do
                                    if not BerryArray or table.find(BerryArray, child25.Name) then
                                        _tp(child25.WorldPivot)
                                        fireproximityprompt(child25.ProximityPrompt, math.huge)
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end)
    task.spawn(function()
        while true do
            if not task.wait() then
                break
            end

            if not _G.AutoKillMob then
                continue
            end

            pcall(function()
                if game:GetService("Workspace").Enemies:FindFirstChild(getgenv().SelectMob) then
                    for v672, child26 in pairs(game:GetService("Workspace").Enemies:GetChildren()) do
                        if child26.Name == getgenv().SelectMob and child26:FindFirstChild("Humanoid") and child26:FindFirstChild("HumanoidRootPart") and 0 < child26.Humanoid.Health then
                            repeat
                                game:GetService("RunService").Heartbeat:Wait()
                                Attack.Kill(child26, _G.AutoKillMob)

                                if not _G.AutoKillMob or not child26.Parent then
                                    break
                                end
                            until child26.Humanoid.Health <= 0
                        end
                    end
                end
            end)
        end
    end)
    local v674 = {Pirates = {CFrame = CFrame.new(-2709.67944, 24.5206585, 2104.24585, -0.744724929, -3.97967455e-08, -0.667371571, 4.32403588e-08, 1, -1.07884304e-07, 0.667371571, -1.09201515e-07, -0.744724929), Mobs = {"Bandit"}}, Marine = {CFrame = CFrame.new(-2709.67944, 24.5206585, 2104.24585, -0.744724929, -3.97967455e-08, -0.667371571, 4.32403588e-08, 1, -1.07884304e-07, 0.667371571, -1.09201515e-07, -0.744724929), Mobs = {"Trainee"}}, Jungle = {CFrame = CFrame.new(-1600, 36, 150), Mobs = {"Monkey", "Gorilla"}}}
    v674["Pirate Village"] = {CFrame = CFrame.new(-1100, 4, 3850), Mobs = {"Pirate", "Brute"}}
    v674.Desert = {CFrame = CFrame.new(1090, 7, 4370), Mobs = {"Desert Bandit", "Desert Officer"}}
    v674["Frozen Village"] = {CFrame = CFrame.new(1200, 28, -1500), Mobs = {"Snow Bandit", "Snowman"}}
    v674["Marine Fortress"] = {CFrame = CFrame.new(-4500, 20, 4250), Mobs = {"Chief Petty Officer"}}
    v674["Skylands Lower"] = {CFrame = CFrame.new(-5000, 700, -2500), Mobs = {"Sky Bandit", "Dark Master"}}
    v674.Prison = {CFrame = CFrame.new(4875, 6, 735), Mobs = {"Prisoner", "Dangerous Prisoner"}}
    v674.Colosseum = {CFrame = CFrame.new(-1500, 60, -290), Mobs = {"Toga Warrior", "Gladiator"}}
    v674["Magma Village"] = {CFrame = CFrame.new(-5200, 8, 8400), Mobs = {"Military Soldier", "Military Spy"}}
    v674["Underwater City"] = {CFrame = CFrame.new(61160, 5, 1819), Mobs = {"Fishman Warrior", "Fishman Commando"}}
    v674["Skylands Upper"] = {CFrame = CFrame.new(-7880, 5545, -380), Mobs = {"God's Guard", "Shanda", "Royal Squad", "Royal Soldier"}}
    local v675 = {CFrame = CFrame.new(5258, 38, 4050)}
    local v676 = table.create(2)
    v676[1] = "Galley Pirate"
    v676[2] = "Galley Captain"
    v675.Mobs = v676
    v674["Fountain City"] = v675
    Sea1_Islands = v674
    Core.Sea1_Islands = v674
    getgenv().Sea1_Islands = v674
    local v677 = {}
    v677["Kingdom of Rose"] = {CFrame = CFrame.new(600, 73, 1000), Mobs = {"Raider", "Mercenary", "Swan Pirate", "Factory Staff"}}
    v677["Green Zone"] = {CFrame = CFrame.new(-2400, 73, -2700), Mobs = {"Marine Lieutenant", "Marine Captain"}}
    v677["Graveyard Island"] = {CFrame = CFrame.new(-5500, 8, -700), Mobs = {"Zombie", "Vampire"}}
    v677["Snow Mountain"] = {CFrame = CFrame.new(600, 400, -5300), Mobs = {"Snow Trooper", "Winter Warrior"}}
    v677["Hot and Cold (Cold)"] = {CFrame = CFrame.new(-6000, 15, -4500), Mobs = {"Lab Subordinate", "Horned Warrior"}}
    v677["Hot and Cold (Hot)"] = {CFrame = CFrame.new(-5400, 15, -5900), Mobs = {"Magma Ninja", "Lava Pirate"}}
    v677["Cursed Ship"] = {CFrame = CFrame.new(923, 126, 32852), Mobs = {"Ship Deckhand", "Ship Engineer", "Ship Steward", "Ship Officer"}}
    v677["Ice Castle"] = {CFrame = CFrame.new(5500, 28, -6800), Mobs = {"Arctic Warrior", "Snow Lurker"}}
    v677["Forgotten Island"] = {CFrame = CFrame.new(-3050, 237, -10150), Mobs = {"Sea Soldier", "Water Fighter"}}
    Sea2_Islands = v677
    Core.Sea2_Islands = v677
    getgenv().Sea2_Islands = v677
    local v678 = {}
    v678["Port Town"] = {CFrame = CFrame.new(-290, 7, 5300), Mobs = {"Pirate Millionaire", "Pistol Billionaire"}}
    v678["Hydra Island"] = {CFrame = CFrame.new(5700, 600, 200), Mobs = {"Dragon Crew Warrior", "Dragon Crew Archer", "Female Islander", "Giant Islander"}}
    v678["Great Tree"] = {CFrame = CFrame.new(2300, 25, -6400), Mobs = {"Marine Commodore", "Marine Rear Admiral"}}
    v678["Floating Turtle"] = {CFrame = CFrame.new(-12500, 330, -7500), Mobs = {"Fishman Raider", "Fishman Captain", "Forest Pirate", "Mythological Pirate", "Jungle Pirate", "Musketeer Pirate"}}
    v678["Haunted Castle"] = {CFrame = CFrame.new(-9500, 140, 5500), Mobs = {"Reborn Skeleton", "Living Zombie", "Demonic Soul", "Posessed Mummy"}}
    v678["Sea of Treats"] = {CFrame = CFrame.new(-2100, 38, -12000), Mobs = {"Peanut Scout", "Peanut President", "Ice Cream Chef", "Ice Cream Commander", "Cookie Crafter", "Cake Guard", "Baking Staff", "Head Baker", "Cocoa Warrior", "Chocolate Bar Battler", "Sweet Thief", "Candy Rebel", "Candy Pirate", "Snow Demon"}}
    v678["Tiki Outpost"] = {CFrame = CFrame.new(-16200, 90, -17300), Mobs = {"Isle Outlaw", "Island Boy", "Sun-kissed Warrior", "Isle Champion"}}
    v678["Submerged Island"] = {CFrame = CFrame.new(-3200, -10, -10000), Mobs = {"Reef Bandit", "Coral Pirate", "Sea Chanter", "Ocean Prophet", "High Disciple", "Grand Devotee"}}
    Sea3_Islands = v678
    Core.Sea3_Islands = v678
    getgenv().Sea3_Islands = v678
    Core.Island = World1 and v674 or World2 and v677 or World3 and v678 or {}
    IslandData = Core.Island
    getgenv().IslandData = IslandData

    Core.GetMobs = function()
        local v679 = {}
        local v680 = IslandData or Core.Island
        local v681 = false

        repeat
            if not v680 then
                if World1 and Sea1_Islands then
                    v681 = true
                    break
                end

                v680 = World2

                if not World2 then
                    v681 = true
                    break
                end

                v680 = Sea2_Islands
                v681 = true
            end
        until true

        if v681 and not v680 then
            v680 = World3 and Sea3_Islands
        end

        if not v680 then
            v680 = {}
        end

        for key15, value22 in pairs(v680) do
            if value22.Mobs then
                for index8, value23 in ipairs(value22.Mobs) do
                    if not table.find(v679, value23) then
                        table.insert(v679, value23)
                    end
                end
            end
        end

        table.sort(v679)
        return v679
    end

    getgenv().GetMobs = Core.GetMobs
    task.spawn(function()
        while true do
            if not task.wait(0.2) then
                break
            end

            if not _G.AutoFarmIsland or not _G.SelectIsland or not IslandData then
                continue
            end

            local v686 = IslandData[_G.SelectIsland]

            if not v686 then
                continue
            end

            local CFrame2 = v686.CFrame
            local v688 = {}

            for index9, value24 in ipairs(v686.Mobs) do
                v688[value24] = true
            end

            local v691 = false

            for v692, child27 in pairs(workspace.Enemies:GetChildren()) do
                if not (not v688[child27.Name] or not child27:FindFirstChild("Humanoid") or not child27:FindFirstChild("HumanoidRootPart") or not (0 < child27.Humanoid.Health)) then
                    v691 = true

                    repeat
                        task.wait()
                        _tp(child27.HumanoidRootPart.CFrame * CFrame.new(0, 10, 0))
                        Attack.Kill(child27, true)

                        if not _G.AutoFarmIsland or not child27.Parent then
                            break
                        end
                    until child27.Humanoid.Health <= 0
                end
            end

            if v691 then
                continue
            end

            _tp(CFrame2)
        end
    end)
    task.spawn(function()
        while true do
            if not task.wait(1) then
                break
            end

            pcall(function()
                if _G.FarmEliteHunt then
                    local v694 = GuiShown("Quest")
                    local v695 = QuestText()

                    if not v694 then
                        local response = replicated.Remotes.CommF_:InvokeServer("EliteHunter")

                        if response ~= nil and not string.find(tostring(response), "Cooldown") then
                            task.wait(1)
                        else
                            task.wait(10)
                        end
                    else
                        local v697, v698, v699 = pairs({"Diablo", "Urban", "Deandre"})
                        local v705 = coroutine.wrap(function(v700, v701, v702)
                            coroutine.yield()

                            for v703, v704 in v700, v701, v702 do
                                coroutine.yield(true, v703, v704)
                            end
                        end)
                        v705(v697, v698, v699)
                        local v706
                        local v707
                        local v708

                        while true do
                            local v709
                            v709, v706, v707 = v705()

                            if v709 then
                                v708 = v707

                                if not string.find(v695, v707) then
                                    continue
                                end

                                break
                            end

                            replicated.Remotes.CommF_:InvokeServer("AbandonQuest")
                            return 
                        end

                        if not v708 then
                            replicated.Remotes.CommF_:InvokeServer("AbandonQuest")
                        else
                            local v710 = 1570
                            local v711

                            for v712, child28 in pairs(replicated:GetChildren()) do
                                v711 = child28

                                if child28.Name == v708 and child28:FindFirstChild("HumanoidRootPart") then
                                    v710 = 1698
                                    break
                                end
                            end

                            local v714
                            local v715
                            local v716
                            local v717

                            if v710 == 1570 then
                                local v718 = false

                                for v719, child29 in pairs(Enemies:GetChildren()) do
                                    v711 = child29

                                    if child29.Name == v708 then
                                        v718 = true
                                        break
                                    end
                                end

                                if not v718 then
                                    task.wait(5)
                                    return 
                                end

                                while true do
                                    if not Attack.Alive(v711) then
                                        while true do
                                            local v721
                                            v721, v715, v716 = v714()

                                            if v721 then
                                                v711 = v716

                                                if v716.Name == v708 then
                                                    break
                                                end
                                            else
                                                task.wait(5)
                                                return 
                                            end
                                        end

                                        continue
                                    end

                                    break
                                end

                                v717 = v711
                            else
                                v717 = v711

                                if not v711 then
                                    v710 = 1614

                                    for v722, child30 in pairs(Enemies:GetChildren()) do
                                        v711 = child30

                                        if child30.Name == v708 then
                                            v710 = 1599
                                            break
                                        end
                                    end

                                    if v710 == 1599 then
                                        while true do
                                            if not Attack.Alive(v711) then
                                                while true do
                                                    local v724
                                                    v724, v715, v716 = v714()

                                                    if v724 then
                                                        v711 = v716

                                                        if v716.Name == v708 then
                                                            break
                                                        end
                                                    else
                                                        task.wait(5)
                                                        return 
                                                    end
                                                end

                                                continue
                                            end

                                            break
                                        end

                                        v717 = v711
                                    end
                                end
                            end

                            if not v717 or not v717:FindFirstChild("HumanoidRootPart") then
                                task.wait(5)
                            else
                                _tp(v717.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))

                                repeat
                                    task.wait()
                                    Attack.Kill(v717, _G.FarmEliteHunt)

                                    if not _G.FarmEliteHunt or not v717.Parent or v717.Humanoid.Health <= 0 then
                                        break
                                    end
                                until not GuiShown("Quest")
                            end
                        end
                    end
                end
            end)
        end
    end)

    function HopServer()
        local HttpService = game:GetService("HttpService")
        local TeleportService3 = game:GetService("TeleportService")
        local PlaceId = game.PlaceId
        local v728 = ""

        repeat
            local ok9, result9 = pcall(function()
                return game:HttpGet("https://games.roblox.com/v1/games/" .. PlaceId .. "/servers/Public?sortOrder=Asc&limit=100&cursor=" .. v728)
            end)

            if not (not ok9 or not result9) then
                local v731 = HttpService:JSONDecode(result9)

                if v731.data then
                    for key16, value25 in pairs(v731.data) do
                        if not (not (value25.playing < value25.maxPlayers) or not (value25.id ~= game.JobId)) then
                            TeleportService3:TeleportToPlaceInstance(PlaceId, value25.id)
                            break
                        end
                    end

                    v728 = v731.nextPageCursor or ""
                end
            end
        until not v728
    end

    task.spawn(function()
        while true do
            if not task.wait(1) then
                break
            end

            pcall(function()
                if _G.FarmEliteH then
                    local v734 = GuiShown("Quest")
                    local v735 = QuestText()

                    if not v734 then
                        local response2 = replicated.Remotes.CommF_:InvokeServer("EliteHunter")

                        if response2 ~= nil and not string.find(tostring(response2), "Cooldown") then
                            task.wait(1)
                        else
                            HopServer()
                        end
                    else
                        local v737, v738, v739 = pairs({"Diablo", "Urban", "Deandre"})
                        local v745 = coroutine.wrap(function(v740, v741, v742)
                            coroutine.yield()

                            for v743, v744 in v740, v741, v742 do
                                coroutine.yield(true, v743, v744)
                            end
                        end)
                        v745(v737, v738, v739)
                        local v746
                        local v747
                        local v748

                        while true do
                            local v749
                            v749, v746, v747 = v745()

                            if v749 then
                                v748 = v747

                                if not string.find(v735, v747) then
                                    continue
                                end

                                break
                            end

                            replicated.Remotes.CommF_:InvokeServer("AbandonQuest")
                            return 
                        end

                        if not v748 then
                            replicated.Remotes.CommF_:InvokeServer("AbandonQuest")
                        else
                            local v750 = 1474
                            local v751

                            for v752, child31 in pairs(replicated:GetChildren()) do
                                v751 = child31

                                if child31.Name == v748 and child31:FindFirstChild("HumanoidRootPart") then
                                    v750 = 1622
                                    break
                                end
                            end

                            local v754
                            local v755
                            local v756
                            local v757

                            if v750 == 1474 then
                                local v758 = false

                                for v759, child32 in pairs(workspace.Enemies:GetChildren()) do
                                    v751 = child32

                                    if child32.Name == v748 then
                                        v758 = true
                                        break
                                    end
                                end

                                if not v758 then
                                    task.wait(5)
                                    HopServer()
                                    return 
                                end

                                while true do
                                    if not Attack.Alive(v751) then
                                        while true do
                                            local v761
                                            v761, v755, v756 = v754()

                                            if v761 then
                                                v751 = v756

                                                if v756.Name == v748 then
                                                    break
                                                end
                                            else
                                                task.wait(5)
                                                HopServer()
                                                return 
                                            end
                                        end

                                        continue
                                    end

                                    break
                                end

                                v757 = v751
                            else
                                v757 = v751
                                v750 = 1522

                                for v762, child33 in pairs(workspace.Enemies:GetChildren()) do
                                    v751 = child33

                                    if child33.Name == v748 then
                                        v750 = 1507
                                        break
                                    end
                                end

                                if v750 == 1507 then
                                    while true do
                                        if not Attack.Alive(v751) then
                                            while true do
                                                local v764
                                                v764, v755, v756 = v754()

                                                if v764 then
                                                    v751 = v756

                                                    if v756.Name == v748 then
                                                        break
                                                    end
                                                else
                                                    task.wait(5)
                                                    HopServer()
                                                    return 
                                                end
                                            end

                                            continue
                                        end

                                        break
                                    end

                                    v757 = v751
                                end
                            end

                            if not v757 or not v757:FindFirstChild("HumanoidRootPart") then
                                task.wait(5)
                                HopServer()
                            else
                                _tp(v757.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))

                                repeat
                                    task.wait()
                                    Attack.Kill(v757, _G.FarmEliteH)

                                    if not _G.FarmEliteH or not v757.Parent or v757.Humanoid.Health <= 0 then
                                        break
                                    end
                                until not GuiShown("Quest")
                            end
                        end
                    end
                end
            end)
        end
    end)
    task.spawn(function()
        local v765 = Vector3.new(-5097.93164, 316.447021, -3142.66602)
        local v766 = CFrame.new(-5344.822265625, 423.98541259766, -2725.0930175781)
        local v767 = 0

        while true do
            if not task.wait(0.1) then
                break
            end

            pcall(function()
                if _G.AutoRipIngay then
                    local v768 = GetConnectionEnemies({"rip_indra", "rip_indra True Form"})

                    if not v768 then
                        local v769 = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")

                        if not (not v769 or not (400 < (v769.Position - v766.Position).Magnitude) or not (5 < tick() - v767)) then
                            v767 = tick()
                            replicated.Remotes.CommF_:InvokeServer("requestEntrance", v765)
                            task.wait(0.1)
                        end

                        _tp(v766)
                    else
                        local v770 = tick() + 120

                        repeat
                            task.wait()
                            Attack.Kill(v768, _G.AutoRipIngay)

                            if not _G.AutoRipIngay or not v768.Parent or v768.Humanoid.Health <= 0 then
                                break
                            end
                        until v770 < tick()
                    end
                end
            end)
        end
    end)

    function AuraSkin(v771)
        replicated:WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RF/FruitCustomizerRF"):InvokeServer({StorageName = v771, Type = "AuraSkin", Context = "Equip"})
    end

    function VaildColor(v772)
        if not v772 or not v772.BrickColor then
            return 
        end

        return tostring(v772.BrickColor) == "Lime green"
    end

    function HakiCalculate(v773)
        local v774 = {}
        v774["Really red"] = "Pure Red"
        v774.Oyster = "Snow White"
        v774["Hot pink"] = "Winter Sky"

        if not v773 or not v773.BrickColor then
            return 
        end

        return v774[tostring(v773.BrickColor)]
    end

    task.spawn(function()
        while true do
            if not task.wait(0.1) then
                break
            end

            if not _G.AutoUnHaki then
                continue
            end

            pcall(function()
                local Summoner = workspace.Map["Boat Castle"]:FindFirstChild("Summoner")

                if not (not Summoner or not Summoner:FindFirstChild("Circle")) then
                    for v776, child34 in pairs(Summoner:FindFirstChild("Circle"):GetChildren()) do
                        if child34.Name == "Part" then
                            local Part = child34:FindFirstChild("Part")

                            if VaildColor(Part) == false then
                                AuraSkin(HakiCalculate(child34))

                                while true do
                                    task.wait()
                                    _tp(child34.CFrame)

                                    if VaildColor(Part) == true then
                                        break
                                    end

                                    if _G.AutoUnHaki then
                                        continue
                                    end

                                    break
                                end
                            end
                        end
                    end
                end
            end)
        end
    end)
    task.spawn(function()
        while true do
            if not task.wait() then
                break
            end

            if not _G.Auto_Cake_Prince or _G.AutoRaidCastle then
                continue
            end

            pcall(function()
                local LocalPlayer8 = game.Players.LocalPlayer
                local v780 = LocalPlayer8.Character and LocalPlayer8.Character:FindFirstChild("HumanoidRootPart")
                local Enemies2 = workspace.Enemies
                local CakeLoaf = workspace.Map:FindFirstChild("CakeLoaf")
                local v783 = CakeLoaf and CakeLoaf:FindFirstChild("BigMirror")
                local v784 = false
                local v785

                if v780 then
                    local v786

                    if _G.AcceptQuestC and not _G.CheckQuestVisible(LocalPlayer8) then
                        local v787 = CFrame.new(-1927.92, 37.8, -12842.54)
                        _tp(v787)

                        while true do
                            if not (50 < (v787.Position - v780.Position).Magnitude) then
                                break
                            end

                            task.wait(0.2)
                        end

                        v786 = math.random(1, 4)
                        v785 = {{"StartQuest", "CakeQuest2", 2}}
                        local v788 = table.create(3)
                        v788[1] = "StartQuest"
                        v788[2] = "CakeQuest2"
                        v788[3] = 1
                        v785[2] = v788
                        local v789 = table.create(3)
                        v789[1] = "StartQuest"
                        v789[2] = "CakeQuest1"
                        v789[3] = 1
                        v785[3] = v789
                        local v790 = table.create(3)
                        v790[1] = "StartQuest"
                        v790[2] = "CakeQuest1"
                        v790[3] = 2
                        v785[4] = v790
                        pcall(function()
                            game.ReplicatedStorage.Remotes.CommF_:InvokeServer(unpack(v785[v786]))
                        end)
                    end

                    while true do
                        if not CakeLoaf then
                            v785 = -2077
                            _tp(CFrame.new(v785, 252, -12373))
                            v786 = 2
                            task.wait(2)
                            break
                        end

                        if not v783 then
                            local v791 = {"Cookie Crafter", "Cake Guard", "Baking Staff", "Head Baker"}
                            v785 = v791
                            v786 = GetConnectionEnemies(v791)

                            if not v786 then
                                v785 = _tp
                                _tp(CFrame.new(-2077, 252, -12373))
                                break
                            end

                            repeat
                                task.wait()
                                Attack.Kill(v786, _G.Auto_Cake_Prince)
                                v785 = _G.Auto_Cake_Prince

                                if not v785 then
                                    break
                                end

                                v785 = v786.Parent

                                if not v785 then
                                    break
                                end

                                v785 = v786.Humanoid.Health
                            until not (not (v785 <= 0) and (not v783 or v783.Other.Transparency ~= 0))

                            break
                        end

                        if v783.Other.Transparency ~= 0 then
                            v785 = Enemies2
                            v786 = Enemies2:FindFirstChild("Cake Prince")

                            if not v786 then
                                local v792 = {"Cookie Crafter", "Cake Guard", "Baking Staff", "Head Baker"}
                                v785 = v792
                                v786 = GetConnectionEnemies(v792)

                                if not v786 then
                                    v784 = true
                                    break
                                end

                                repeat
                                    task.wait()
                                    Attack.Kill(v786, _G.Auto_Cake_Prince)
                                    v785 = _G.Auto_Cake_Prince

                                    if not v785 then
                                        break
                                    end

                                    v785 = v786.Parent

                                    if not v785 then
                                        break
                                    end

                                    v785 = v786.Humanoid.Health
                                until not (not (v785 <= 0) and (not v783 or v783.Other.Transparency ~= 0))

                                break
                            end
                        end

                        v786 = "Cake Prince"
                        local v793 = GetConnectionEnemies("Cake Prince")

                        if not v793 then
                            v786 = _tp
                            v785 = CFrame.new
                            _tp(v785(-2151.82, 149.32, -12404.91))
                            break
                        end

                        local v794 = false
                        local v795 = false
                        local v796 = false

                        while true do
                            task.wait()
                            v786 = 744645808
                            v786 = Attack.Kill2
                            v785 = v793
                            v786(v793, _G.Auto_Cake_Prince)
                            v786 = _G.Auto_Cake_Prince

                            if not v786 then
                                v794 = true
                                break
                            end

                            v786 = v793.Parent

                            if not v786 then
                                v795 = true
                                break
                            end

                            v786 = v793.Humanoid.Health

                            if v786 <= 0 then
                                v796 = true
                                break
                            end
                        end

                        if v794 then
                            break
                        end

                        if v795 then
                            break
                        end

                        if not v796 then
                            continue
                        end

                        break
                    end
                end

                if v784 then
                    v785 = _tp
                    _tp(CFrame.new(-2077, 252, -12373))
                end
            end)
        end
    end)
    task.spawn(function()
        while true do
            if not task.wait(2) then
                return 
            end

            local v797 = false

            while true do
                if not _G.AutoSpawnCP then
                    v797 = true
                    break
                end

                pcall(function()
                    local BigMirror = workspace.Map.CakeLoaf:FindFirstChild("BigMirror")

                    if not (not BigMirror or workspace.Enemies:FindFirstChild("Cake Prince") or BigMirror.Other.Transparency == 0) then
                        game.ReplicatedStorage.Remotes.CommF_:InvokeServer("CakePrinceSpawner", true)
                    end
                end)

                if task.wait(2) then
                    continue
                end

                break
            end

            if v797 then
                continue
            end

            return 
        end
    end)
    task.spawn(function()
        while true do
            if not task.wait() then
                break
            end

            if not _G.AutoDoughKing then
                continue
            end

            pcall(function()
                local v799 = false
                local v800 = false
                local v801

                if workspace.Map.CakeLoaf:FindFirstChild("RedDoor") then
                    if not workspace.Map.CakeLoaf:FindFirstChild("RedDoor") then
                        if GetConnectionEnemies("Dough King") then
                            local v802 = GetConnectionEnemies("Dough King")

                            if not v802 then
                                _tp(CFrame.new(-1943.676513671875, 251.5095672607422, -12337.880859375))
                            else
                                repeat
                                    task.wait()
                                    Attack.Kill(v802, _G.AutoDoughKing)

                                    if not _G.AutoDoughKing or not v802.Parent then
                                        break
                                    end
                                until v802.Humanoid.Health <= 0
                            end
                        end
                    elseif GetBP("Red Key") then
                        repeat
                            task.wait()
                            _tp(CFrame.new(-2681.97998, 64.3921585, -12853.7363, 0.149007782, -1.87902192e-08, 0.98883605, 3.60619588e-08, 1, 1.35681812e-08, -0.98883605, 3.36376011e-08, 0.149007782))

                            if not getgenv().AutoDoughKing then
                                break
                            end
                        until (plr.Character.HumanoidRootPart.CFrame - CFrame.new(-2681.97998, 64.3921585, -12853.7363, 0.149007782, -1.87902192e-08, 0.98883605, 3.60619588e-08, 1, 1.35681812e-08, -0.98883605, 3.36376011e-08, 0.149007782)).Magnitude <= 5

                        EquipWeapon("Red Key")
                    end

                    v799 = true
                else
                    v801 = GetBP("Red Key")
                end

                local v803

                if v799 then
                    repeat
                        if not GetBP("Sweet Chalice") then
                            _G.AutoAttackDoughKing = false
                        else
                            replicated.Remotes.CommF_:InvokeServer("CakePrinceSpawner", true)
                            _G.AutoAttackDoughKing = true
                        end

                        if not (not GetBP("God's Chalice") or not (10 <= GetM("Conjured Cocoa"))) then
                            replicated.Remotes.CommF_:InvokeServer("SweetChaliceNpc")
                        end

                        if not plr.Backpack:FindFirstChild("God's Chalice") or plr.Character.FindFirstChild(plr.Character, "God's Chalice") then
                            _G.FarmEliteHunt = true
                        else
                            _G.FarmEliteHunt = false
                        end

                        if not (GetM("Conjured Cocoa") <= 10) then
                            v800 = true
                            break
                        end

                        v803 = GetConnectionEnemies({"Cocoa Warrior", "Chocolate Bar Battler"})

                        if v803 then
                            repeat
                                task.wait()
                                Attack.Kill(v803, _G.AutoDoughKing)

                                if _G.AutoDoughKing == false or not v803.Parent then
                                    break
                                end
                            until v803.Humanoid.Health <= 0

                            v800 = true
                            break
                        end

                        do
                            _tp(CFrame.new(402.7189025878906, 81.06050109863281, -12259.54296875))
                            v800 = true
                            break
                        end
                    until true
                end

                if v800 then
                    return 
                end

                while true do
                    if v801 then
                        replicated.Remotes.CommF_:InvokeServer("CakeScientist", "Check")
                        replicated.Remotes.CommF_:InvokeServer("RaidsNpc", "Check")
                    end

                    if not GetBP("Sweet Chalice") then
                        _G.AutoAttackDoughKing = false
                    else
                        replicated.Remotes.CommF_:InvokeServer("CakePrinceSpawner", true)
                        _G.AutoAttackDoughKing = true
                    end

                    if not (not GetBP("God's Chalice") or not (10 <= GetM("Conjured Cocoa"))) then
                        replicated.Remotes.CommF_:InvokeServer("SweetChaliceNpc")
                    end

                    if not plr.Backpack:FindFirstChild("God's Chalice") or plr.Character.FindFirstChild(plr.Character, "God's Chalice") then
                        _G.FarmEliteHunt = true
                    else
                        _G.FarmEliteHunt = false
                    end

                    if not (GetM("Conjured Cocoa") <= 10) then
                        return 
                    end

                    if GetConnectionEnemies({"Cocoa Warrior", "Chocolate Bar Battler"}) then
                        break
                    end

                    _tp(CFrame.new(402.7189025878906, 81.06050109863281, -12259.54296875))
                    return 
                end

                repeat
                    task.wait()
                    Attack.Kill(v803, _G.AutoDoughKing)

                    if _G.AutoDoughKing == false or not v803.Parent then
                        break
                    end
                until v803.Humanoid.Health <= 0
            end)
        end
    end)
    task.spawn(function()
        while true do
            if not task.wait() then
                break
            end

            if not _G.AutoAttackDoughKing then
                continue
            end

            pcall(function()
                local v804 = GetConnectionEnemies("Dough King")

                if not v804 then
                    _tp(CFrame.new(-1943.6765, 251.5095, -12337.8809))
                else
                    repeat
                        task.wait()
                        Attack.Kill(v804, _G.AutoAttackDoughKing)

                        if not _G.AutoAttackDoughKing or not v804.Parent then
                            break
                        end
                    until v804.Humanoid.Health <= 0
                end
            end)
        end
    end)
    task.spawn(function()
        while true do
            if not task.wait() then
                break
            end

            if not _G.AutoHop_Dough then
                continue
            end

            pcall(function()
                local v805 = GetConnectionEnemies("Dough King")

                if not v805 then
                    _tp(CFrame.new(-1943.6765, 251.5095, -12337.8809))
                    task.wait(2)
                    HopServer()
                else
                    while true do
                        task.wait()
                        Attack.Kill(v805, _G.AutoHop_Dough)

                        if not (not _G.AutoHop_Dough or not v805.Parent or v805.Humanoid.Health <= 0) then
                            continue
                        end

                        break
                    end
                end
            end)
        end
    end)
    task.spawn(function()
        local LocalPlayer9 = game.Players.LocalPlayer
        local v807 = {{"HauntedQuest1", 1, "Reborn Skeleton", 1975}, {"HauntedQuest1", 2, "Living Zombie", 2000}, {"HauntedQuest2", 1, "Demonic Soul", 2025}, {"HauntedQuest2", 2, "Posessed Mummy", 2050}}
        local v808 = {CFrame.new(-9495.6806640625, 453.58624267578125, 5977.3486328125), PosMsList["Reborn Skeleton"], PosMsList["Living Zombie"], PosMsList["Demonic Soul"]}
        local v809 = 1

        function QuestWantedMob()
            local ok10, result10 = pcall(function()
                local Quest = LocalPlayer9.PlayerGui.Main.Quest

                if not Quest.Visible then
                    return nil
                end

                return Quest.Container.QuestTitle.Title.Text
            end)

            if not ok10 or not result10 then
                return nil
            end

            local v813 = string.lower(result10)

            for index10, value26 in ipairs(v807) do
                local v816 = string.lower(value26[3])

                if string.find(v813, string.sub(v816, 1, # v816 - 1), 1, true) then
                    return value26[3]
                end
            end

            return nil
        end

        local v817

        while true do
            if not task.wait(0.5) then
                break
            end

            if not _G.AutoFarm_Bone then
                continue
            end

            pcall(function()
                local v818 = LocalPlayer9.Character and LocalPlayer9.Character:FindFirstChild("HumanoidRootPart")
                local v819 = false
                local v820 = false

                repeat
                    if v818 then
                        if not _G.AcceptQuestB or _G.CheckQuestVisible(LocalPlayer9) then
                            v819 = true
                            break
                        end

                        local v821 = CFrame.new(-9516.99316, 172.01718, 6078.46533)
                        local v822 = tick() + 45

                        repeat
                            _tp(v821)
                            task.wait(0.5)
                            v818 = LocalPlayer9.Character and LocalPlayer9.Character:FindFirstChild("HumanoidRootPart")
                        until not _G.AutoFarm_Bone or not v818 or (v821.Position - v818.Position).Magnitude <= 50 or v822 < tick()

                        if not (not _G.AutoFarm_Bone or (not v818 or 50 < (v821.Position - v818.Position).Magnitude)) then
                            local Value2 = LocalPlayer9.Data.Level.Value
                            local v824 = {}

                            for index11, value27 in ipairs(v807) do
                                if value27[4] <= Value2 then
                                    table.insert(v824, value27)
                                end
                            end

                            if not (0 < # v824) then
                                v819 = true
                                break
                            end

                            local v827 = v824[math.random(1, # v824)]
                            game.ReplicatedStorage.Remotes.CommF_:InvokeServer("StartQuest", v827[1], v827[2])
                            v819 = true
                        end
                    end
                until true

                local v828
                local v829
                local v830

                if v819 then
                    repeat
                        local v831 = QuestWantedMob()
                        local v832 = GetNearestEnemy(v831 and {v831})

                        if not v832 then
                            if not GetConnectionEnemies(v831 and {v831}) then
                                local v833 = false

                                if not v831 or not PosMsList[v831] then
                                    v828 = v808[v809]

                                    if not ((v828.Position - v818.Position).Magnitude <= 60) then
                                        v817 = nil
                                    else
                                        v817 = v817 or tick()

                                        if 5 < tick() - v817 then
                                            v809 = v809 % # v808 + 1
                                            v833 = true
                                        end
                                    end
                                else
                                    v828 = PosMsList[v831]
                                end

                                if not v833 then
                                    v820 = true
                                    break
                                end

                                v817 = nil
                                v820 = true
                                break
                            end

                            local v834 = GetConnectionEnemies(v831 and {v831})

                            if not (not v834 or not v834:FindFirstChild("HumanoidRootPart")) then
                                v829 = _tp
                                v830 = v834.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0)
                                _tp(v830)
                            end
                        else
                            v817 = nil
                            local v835 = tick() + 30

                            repeat
                                task.wait()
                                Attack.Kill(v832, true)

                                if not _G.AutoFarm_Bone or not v832.Parent or v832.Humanoid.Health <= 0 then
                                    break
                                end
                            until v835 < tick()
                        end
                    until true
                end

                if v820 then
                    v829 = _tp
                    v830 = v828
                end

                if v820 then
                    v829(v830)
                end
            end)
        end
    end)
    task.spawn(function()
        while true do
            if not task.wait(0.1) then
                return 
            end

            if not _G.AutoHytHallow then
                continue
            end

            pcall(function()
                local v836 = GetConnectionEnemies("Soul Reaper")

                if not v836 then
                    if not GetBP("Hallow Essence") then
                        repeat
                            task.wait(0.1)
                            replicated.Remotes.CommF_:InvokeServer("Bones", "Buy", 1, 1)

                            if _G.AutoHytHallow == false then
                                break
                            end
                        until GetBP("Hallow Essence")
                    else
                        while true do
                            task.wait(0.1)
                            _tp(CFrame.new(-8932.322265625, 146.83154296875, 6062.55078125))

                            if _G.AutoHytHallow == false then
                                break
                            end

                            if not (plr.Character.HumanoidRootPart.CFrame == CFrame.new(-8932.322265625, 146.83154296875, 6062.55078125)) then
                                continue
                            end

                            break
                        end

                        EquipWeapon("Hallow Essence")
                    end
                else
                    while true do
                        task.wait()
                        Attack.Kill(v836, _G.AutoHytHallow)

                        if v836.Humanoid.Health <= 0 then
                            break
                        end

                        if not (_G.AutoHytHallow == false) then
                            continue
                        end

                        break
                    end
                end
            end)
        end
    end)
    task.spawn(function()
        while true do
            if not task.wait(0.1) then
                break
            end

            pcall(function()
                while true do
                    if not _G.Auto_Random_Bone then
                        break
                    end

                    task.wait()
                    replicated.Remotes.CommF_:InvokeServer("Bones", "Buy", 1, 1)
                end
            end)
        end
    end)
    task.spawn(function()
        while true do
            if not task.wait(0.1) then
                break
            end

            if not _G.TryLucky then
                continue
            end

            local v837 = CFrame.new(-8761.3154296875, 164.85829162598, 6161.1567382813)

            if not (plr.Character.HumanoidRootPart.CFrame ~= v837) then
                if not (plr.Character.HumanoidRootPart.CFrame == v837) then
                    continue
                end

                replicated.Remotes.CommF_:InvokeServer("gravestoneEvent", 1)
                continue
            end

            _tp(CFrame.new(-8761.3154296875, 164.85829162598, 6161.1567382813))
        end
    end)
    task.spawn(function()
        while true do
            if not task.wait(0.1) then
                break
            end

            if not _G.Praying then
                continue
            end

            local v838 = CFrame.new(-8761.3154296875, 164.85829162598, 6161.1567382813)

            if plr.Character.HumanoidRootPart.CFrame ~= v838 then
                _tp(CFrame.new(-8761.3154296875, 164.85829162598, 6161.1567382813))
                continue
            end

            if not (plr.Character.HumanoidRootPart.CFrame == v838) then
                continue
            end

            replicated.Remotes.CommF_:InvokeServer("gravestoneEvent", 2)
        end
    end)

    function Check_Eye()
        local IslandModel = workspace.Map.TikiOutpost.IslandModel
        local v840 = 0

        for index12, value28 in ipairs({IslandModel.Eye1, IslandModel.Eye2, IslandModel.IslandChunks.E.Eye3, IslandModel.IslandChunks.E.Eye4}) do
            if not (not value28 or value28.Transparency == 1) then
                v840 = v840 + 1
            end
        end

        return v840, v840 == 4
    end

    task.spawn(function()
        while true do
            if not task.wait(0.1) then
                break
            end

            if not _G.FarmTyrant then
                continue
            end

            pcall(function()
                if plr.Character then
                    local HumanoidRootPart14 = plr.Character:FindFirstChild("HumanoidRootPart")

                    if HumanoidRootPart14 then
                        local v844 = Vector3.new(-16268.287, 152.616, 1390.773)
                        local TyrantOfTheSkies
                        local v846

                        if 5 < (HumanoidRootPart14.Position - v844).Magnitude then
                            _tp(CFrame.new(v844))

                            while true do
                                task.wait()

                                if not _G.FarmTyrant then
                                    break
                                end

                                if plr.Character then
                                    if not plr.Character:FindFirstChild("HumanoidRootPart") or not ((plr.Character.HumanoidRootPart.Position - v844).Magnitude <= 5) then
                                        continue
                                    end

                                    break
                                end
                            end

                            TyrantOfTheSkies = workspace.Enemies:FindFirstChild("Tyrant of the Skies")

                            if not TyrantOfTheSkies or not TyrantOfTheSkies:FindFirstChild("Humanoid") or not (0 < TyrantOfTheSkies.Humanoid.Health) then
                                for index13, value29 in ipairs({"Serpent Hunter", "Skull Slayer", "Isle Champion", "Sun-kissed Warrior"}) do
                                    if not _G.FarmTyrant then
                                        break
                                    end

                                    local v849
                                    local v850
                                    v849, v850, v846 = pairs(workspace.Enemies:GetChildren())

                                    for v851, v852 in v849, v850, v846 do
                                        v846 = v852

                                        if not _G.FarmTyrant then
                                            break
                                        end

                                        if not (not v852 or v852.Name ~= value29 or not v852:FindFirstChild("HumanoidRootPart") or (not v852:FindFirstChild("Humanoid") or not (0 < v852.Humanoid.Health))) then
                                            if 5000 < (HumanoidRootPart14.Position - v852.HumanoidRootPart.Position).Magnitude then
                                                _tp(v852.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))
                                                local v853 = tick()

                                                repeat
                                                    task.wait()
                                                    HumanoidRootPart14 = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
                                                until not _G.FarmTyrant or not HumanoidRootPart14 or (HumanoidRootPart14.Position - v846.HumanoidRootPart.Position).Magnitude <= 6 or 8 < tick() - v853
                                            end

                                            repeat
                                                if not _G.FarmTyrant then
                                                    break
                                                end

                                                if not (not Attack or not Attack.Kill) then
                                                    Attack.Kill(v852, _G.FarmTyrant)
                                                end

                                                task.wait()
                                            until not _G.FarmTyrant or (not v852.Parent or v852.Humanoid.Health <= 0)
                                        end
                                    end
                                end
                            else
                                repeat
                                    if not _G.FarmTyrant then
                                        break
                                    end

                                    if not (not Attack or not Attack.Kill) then
                                        Attack.Kill(TyrantOfTheSkies, _G.FarmTyrant)
                                    end

                                    task.wait()
                                until not _G.FarmTyrant or (not TyrantOfTheSkies.Parent or TyrantOfTheSkies.Humanoid.Health <= 0)
                            end
                        else
                            TyrantOfTheSkies = workspace.Enemies:FindFirstChild("Tyrant of the Skies")

                            if not TyrantOfTheSkies or not TyrantOfTheSkies:FindFirstChild("Humanoid") or not (0 < TyrantOfTheSkies.Humanoid.Health) then
                                for index14, value30 in ipairs({"Serpent Hunter", "Skull Slayer", "Isle Champion", "Sun-kissed Warrior"}) do
                                    if not _G.FarmTyrant then
                                        break
                                    end

                                    local v856
                                    local v857
                                    v856, v857, v846 = pairs(workspace.Enemies:GetChildren())

                                    for v858, v859 in v856, v857, v846 do
                                        v846 = v859

                                        if not _G.FarmTyrant then
                                            break
                                        end

                                        if not (not v859 or v859.Name ~= value30 or not v859:FindFirstChild("HumanoidRootPart") or (not v859:FindFirstChild("Humanoid") or not (0 < v859.Humanoid.Health))) then
                                            if 5000 < (HumanoidRootPart14.Position - v859.HumanoidRootPart.Position).Magnitude then
                                                _tp(v859.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))
                                                local v860 = tick()

                                                repeat
                                                    task.wait()
                                                    HumanoidRootPart14 = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
                                                until not _G.FarmTyrant or not HumanoidRootPart14 or (HumanoidRootPart14.Position - v846.HumanoidRootPart.Position).Magnitude <= 6 or 8 < tick() - v860
                                            end

                                            repeat
                                                if not _G.FarmTyrant then
                                                    break
                                                end

                                                if not (not Attack or not Attack.Kill) then
                                                    Attack.Kill(v859, _G.FarmTyrant)
                                                end

                                                task.wait()
                                            until not _G.FarmTyrant or (not v859.Parent or v859.Humanoid.Health <= 0)
                                        end
                                    end
                                end
                            else
                                repeat
                                    if not _G.FarmTyrant then
                                        break
                                    end

                                    if not (not Attack or not Attack.Kill) then
                                        Attack.Kill(TyrantOfTheSkies, _G.FarmTyrant)
                                    end

                                    task.wait()
                                until not _G.FarmTyrant or (not TyrantOfTheSkies.Parent or TyrantOfTheSkies.Humanoid.Health <= 0)
                            end
                        end
                    end
                end
            end)
        end
    end)

    function sendSkillKey(v861)
        local VirtualInputManager = game:GetService("VirtualInputManager")
        VirtualInputManager:SendKeyEvent(true, v861, false, game)
        task.wait(0.05)
        VirtualInputManager:SendKeyEvent(false, v861, false, game)
    end

    function equipAndUseSkill(v863)
        local Character15 = plr.Character
        local Backpack2 = plr.Backpack

        if Character15 and Character15:FindFirstChild("Humanoid") and 0 < Character15.Humanoid.Health then
            for v866, child35 in pairs(Backpack2:GetChildren()) do
                if not (not child35:IsA("Tool") or not (child35.ToolTip == v863)) then
                    child35.Parent = Character15
                    task.wait(0.12)
                    local v868, v869, v870 = ipairs({"Z", "X", "C", "V", "F"})

                    for v871, v872 in v868, v869, v870 do
                        v870 = v872

                        if _G.FarmPhaBinh then
                            pcall(function()
                                sendSkillKey(v870)
                            end)
                            task.wait(0.12)
                        else
                            break
                        end
                    end

                    child35.Parent = Backpack2
                    break
                end
            end
        end
    end

    local v873 = {CFrame.new(-16332.5263671875, 158.07200622558594, 1440.324951171875), CFrame.new(-16288.609375, 158.16700744628906, 1470.3680419921875), CFrame.new(-16245.412109375, 158.43699645996094, 1463.365966796875), CFrame.new(-16212.46875, 158.16700744628906, 1466.343994140625), CFrame.new(-16211.9462890625, 158.07200622558594, 1322.39794921875), CFrame.new(-16260.921875, 154.92100524902344, 1323.615966796875), CFrame.new(-16297.0595703125, 159.322998046875, 1317.2239990234375), CFrame.new(-16335.0966796875, 159.33399963378906, 1324.885986328125)}
    Core.PhaBinhPoints = v873
    task.spawn(function()
        while true do
            if not task.wait(0.1) then
                break
            end

            while true do
                if not _G.FarmPhaBinh then
                    break
                end

                pcall(function()
                    if not (not plr or not plr.Character or not plr.Character.FindFirstChild(plr.Character, "HumanoidRootPart") or (not plr.Character.FindFirstChild(plr.Character, "Humanoid") or not (0 < plr.Character.Humanoid.Health))) then
                        for index15, value31 in ipairs(v873) do
                            if not _G.FarmPhaBinh then
                                break
                            end

                            _tp(value31)
                            local v876 = false
                            local v877 = tick()

                            while true do
                                if not (tick() - v877 < 12 and _G.FarmPhaBinh) then
                                    break
                                end

                                local v878 = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")

                                if not v878 then
                                    break
                                end

                                if (v878.Position - value31.Position).Magnitude <= 3 then
                                    v876 = true
                                    break
                                end

                                task.wait(0.1)
                            end

                            if not (not _G.FarmPhaBinh or not v876) then
                                equipAndUseSkill("Melee")
                                equipAndUseSkill("Sword")
                                equipAndUseSkill("Gun")
                            end
                        end
                    end
                end)
                break
            end
        end
    end)
    task.spawn(function()
        function processEnemy(v879, v880)
            if not (not v879:FindFirstChild("Humanoid") or not v879:FindFirstChild("HumanoidRootPart") or not (0 < v879.Humanoid.Health) or not (v879.Name == v880)) then
                repeat
                    task.wait()
                    Attack.Kill(v879, getgenv().AutoMaterial)

                    if not getgenv().AutoMaterial or not v879.Parent then
                        break
                    end
                until v879.Humanoid.Health <= 0
            end
        end

        function handleEnemySpawns()
            for v881, child36 in pairs(game:GetService("Workspace")._WorldOrigin.EnemySpawns:GetChildren()) do
                for index16, value32 in ipairs(MMon) do
                    if not (not string.find(child36.Name, value32) or not (10 <= (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - child36.Position).Magnitude)) then
                        _tp(child36.CFrame * Pos)
                    end
                end
            end
        end

        while true do
            if not task.wait() then
                break
            end

            if not getgenv().AutoMaterial then
                continue
            end

            pcall(function()
                if getgenv().SelectMaterial then
                    MaterialMon(getgenv().SelectMaterial)
                    _tp(MPos)
                end

                for index17, value33 in ipairs(MMon) do
                    for v887, child37 in pairs(workspace.Enemies:GetChildren()) do
                        processEnemy(child37, value33)
                    end
                end

                handleEnemySpawns()
            end)
        end
    end)
    task.spawn(function()
        while true do
            if not task.wait(0.1) then
                break
            end

            if not _G.FarmBoss then
                continue
            end

            pcall(function()
                local v889 = QuestBeta()[2] ~= nil and QuestBeta()[3] ~= nil
                local Text = plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text
                local AcceptQuestBoss = _G.AcceptQuestBoss
                local v892 = false

                repeat
                    if not AcceptQuestBoss or not v889 then
                        if workspace.Enemies:FindFirstChild(QuestBeta()[1]) then
                            for v893, child38 in pairs(workspace.Enemies:GetChildren()) do
                                if not (not Attack.Alive(child38) or not (child38.Name == QuestBeta()[1])) then
                                    repeat
                                        task.wait()
                                        Attack.Kill(child38, _G.FarmBoss)

                                        if not _G.FarmBoss then
                                            break
                                        end
                                    until not (not (child38.Humanoid.Health <= 0) and child38.Parent)
                                end
                            end

                            v892 = true
                        end
                    else
                        if not string.find(Text, QuestBeta()[0]) then
                            replicated.Remotes.CommF_:InvokeServer("AbandonQuest")
                        end

                        if plr.PlayerGui.Main.Quest.Visible == false then
                            _tp(QuestBeta()[5])

                            if not ((Root.Position - QuestBeta()[5].Position).Magnitude <= 5) then
                                v892 = true
                                break
                            end

                            replicated.Remotes.CommF_:InvokeServer("StartQuest", QuestBeta()[3], QuestBeta()[2])
                            v892 = true
                            break
                        end

                        if not (plr.PlayerGui.Main.Quest.Visible == true) then
                            v892 = true
                            break
                        end

                        if workspace.Enemies:FindFirstChild(QuestBeta()[1]) then
                            for v895, child39 in pairs(workspace.Enemies:GetChildren()) do
                                if not (not Attack.Alive(child39) or not (child39.Name == QuestBeta()[1])) then
                                    if not string.find(Text, QuestBeta()[0]) then
                                        replicated.Remotes.CommF_:InvokeServer("AbandonQuest")
                                    else
                                        while true do
                                            task.wait()
                                            Attack.Kill(child39, _G.FarmBoss)

                                            if not _G.FarmBoss or child39.Humanoid.Health <= 0 or not child39.Parent then
                                                break
                                            end

                                            if not (plr.PlayerGui.Main.Quest.Visible == false) then
                                                continue
                                            end

                                            break
                                        end
                                    end
                                end
                            end

                            v892 = true
                        end
                    end
                until true

                if v892 then
                    return 
                end

                _tp(QuestBeta()[4])

                if replicated:FindFirstChild(QuestBeta()[1]) then
                    _tp(replicated:FindFirstChild(QuestBeta()[1]).HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))
                end
            end)
        end
    end)
    task.spawn(function()
        while true do
            if not task.wait(0.3) then
                break
            end

            if not _G.AutoFarmAllBoss then
                continue
            end

            pcall(function()
                local LocalPlayer10 = game.Players.LocalPlayer

                if not (not LocalPlayer10.Character or not LocalPlayer10.Character.FindFirstChild(LocalPlayer10.Character, "HumanoidRootPart")) then
                    local HumanoidRootPart15 = LocalPlayer10.Character.HumanoidRootPart
                    local v899 = math.huge
                    local v900, v901, v902 = pairs(workspace.Enemies:GetChildren())
                    local v903 = 0
                    local v904

                    for v905, v906 in v900, v901, v902 do
                        if v903 == 0 then
                            if not v906:FindFirstChild("HumanoidRootPart") or not v906:FindFirstChild("Humanoid") then
                                continue
                            end
                        elseif not v906:FindFirstChild("HumanoidRootPart") or not v906:FindFirstChild("Humanoid") then
                            v903 = 1
                            continue
                        end

                        while true do
                            if not (0 < v906.Humanoid.Health and table.find(BossList, v906.Name)) then
                                break
                            end

                            local Magnitude9 = (HumanoidRootPart15.Position - v906.HumanoidRootPart.Position).Magnitude

                            if not (Magnitude9 < v899) then
                                break
                            end

                            v904 = v906
                            v899 = Magnitude9
                            v903 = 1
                            break
                        end
                    end

                    if not (v903 == 0 or (not v904 or not v904:FindFirstChild("HumanoidRootPart"))) then
                        v900 = v904.HumanoidRootPart
                        local Humanoid14 = v904.Humanoid
                        task.wait(0.1)

                        if _G.AutoFarmAllBoss then
                            local v909 = v900.CFrame * CFrame.new(0, 5, 0)

                            if 100 < (HumanoidRootPart15.Position - v909.Position).Magnitude then
                                LocalPlayer10.Character:PivotTo(v909)
                            else
                                _tp(v909)
                            end

                            if not (not Attack or not (typeof(Attack.Kill) == "function")) then
                                Attack.Kill(v904, true)
                            end

                            if not (not v904.Parent or Humanoid14.Health <= 0) then
                                local AutoFarmAllBoss = _G.AutoFarmAllBoss

                                while AutoFarmAllBoss do
                                    task.wait(0.1)

                                    if not _G.AutoFarmAllBoss then
                                        break
                                    end

                                    local v911 = v900.CFrame * CFrame.new(0, 5, 0)
                                    local v912 = false
                                    local v913 = false

                                    if 100 < (HumanoidRootPart15.Position - v911.Position).Magnitude then
                                        v912 = true
                                    else
                                        v913 = true
                                    end

                                    if v912 then
                                        LocalPlayer10.Character:PivotTo(v911)
                                    end

                                    if v913 then
                                        _tp(v911)
                                    end

                                    local v914 = false

                                    if not (not Attack or not (typeof(Attack.Kill) == "function")) then
                                        v914 = true
                                    end

                                    if v914 then
                                        Attack.Kill(v904, true)
                                    end

                                    if not (not v904.Parent or Humanoid14.Health <= 0) then
                                        AutoFarmAllBoss = _G.AutoFarmAllBoss
                                        continue
                                    end

                                    break
                                end
                            end
                        end
                    end
                end
            end)
        end
    end)
    RunSer.RenderStepped:Connect(function()
        pcall(function()
            if not (not _G.FarmMastery_Dev and not _G.FarmMastery_G and not _G.FarmMastery_S) then
                for v915, child40 in pairs(plr.PlayerGui.Notifications:GetChildren()) do
                    if child40.Name == "NotificationTemplate" and string.find(child40.Text, "Skill locked!") then
                        child40:Destroy()
                    end
                end
            end
        end)
    end)

    local function v917(v918)
        local v919 = false
        local v920
        local v921
        local v922
        local v923
        local v924
        local v925
        local v926

        repeat
            if v918 == "Cake" then
                v920 = GetConnectionEnemies(mastery1)
                v921 = CFrame.new
                v922 = -1943.676513671875
                v923 = 251.5095672607422
                v924 = -12337.880859375
            else
                if not (v918 == "Bone") then
                    if v918 == "Selected Mob" and getgenv().SelectMob then
                        local SelectMob = getgenv().SelectMob
                        v925 = GetConnectionEnemies({SelectMob})
                        v926 = nil

                        if not (not v925 and IslandData) then
                            v919 = true
                            break
                        end

                        for key17, value34 in pairs(IslandData) do
                            if not (not value34.Mobs or not table.find(value34.Mobs, SelectMob) or not value34.CFrame) then
                                v926 = value34.CFrame
                                break
                            end
                        end

                        v919 = true
                        break
                    end

                    if not World3 then
                        local v930
                        local v931

                        if not getgenv().SelectMob then
                            v930 = nil
                            v931 = nil
                        else
                            v930 = GetConnectionEnemies({getgenv().SelectMob})
                            v931 = nil
                        end

                        return v930, v931
                    end

                    return GetConnectionEnemies(mastery1), CFrame.new(-1943.676513671875, 251.5095672607422, -12337.880859375)
                end

                v920 = GetConnectionEnemies(mastery2)
                v921 = CFrame.new
                v922 = -9495.6806640625
                v923 = 453.58624267578125
                v924 = 5977.3486328125
            end
        until true

        if v919 then
            return v925, v926
        end

        return v920, v921(v922, v923, v924)
    end

    task.spawn(function()
        while true do
            if not task.wait(0.1) then
                break
            end

            if not _G.FarmMastery_Dev and not _G.Auto_Fruit_Mastery then
                continue
            end

            pcall(function()
                local v932, v933 = v917(getgenv().SelectIslandMastery or _G.SelectIslandMastery or SelectIsland or "Cake")

                if not v932 then
                    if v933 then
                        _tp(v933)
                    end
                else
                    HealthM = v932.Humanoid.MaxHealth * (_G.MasteryHealthPct or 70) / 100

                    repeat
                        task.wait()
                        MousePos = v932.HumanoidRootPart.Position
                        Attack.Mas(v932, _G.FarmMastery_Dev or _G.Auto_Fruit_Mastery)
                    until not _G.FarmMastery_Dev and not _G.Auto_Fruit_Mastery or v932.Humanoid.Health <= 0 or not v932.Parent
                end
            end)
        end
    end)
    task.spawn(function()
        while true do
            if not task.wait(0.1) then
                break
            end

            if not _G.FarmMastery_G and not _G.Auto_Gun_Mastery then
                continue
            end

            pcall(function()
                local v934, v935 = v917(getgenv().SelectIslandMastery or _G.SelectIslandMastery or SelectIsland or "Cake")

                if not v934 then
                    if v935 then
                        _tp(v935)
                    end
                else
                    HealthM = v934.Humanoid.MaxHealth * (_G.MasteryHealthPct or 70) / 100

                    repeat
                        task.wait()
                        MousePos = v934.HumanoidRootPart.Position
                        Attack.Masgun(v934, _G.FarmMastery_G or _G.Auto_Gun_Mastery)
                        local Modules = replicated:FindFirstChild("Modules")
                        local v937 = Modules and Modules:FindFirstChild("Net")
                        local v938 = v937 and v937:FindFirstChild("RE/ShootGunEvent")
                        local Tool4 = plr.Character:FindFirstChildOfClass("Tool")

                        if not (not Tool4 or not (Tool4.ToolTip == "Gun")) then
                            local v940
                            local SendMouseButtonEvent
                            local v942
                            local v943

                            if Tool4.Name == "Skull Guitar" then
                                SoulGuitar = true
                                Tool4.RemoteEvent:FireServer("TAP", MousePos)
                                v940 = vim1
                                SendMouseButtonEvent = vim1.SendMouseButtonEvent
                                v942 = 0
                                v943 = 0
                            else
                                SoulGuitar = false

                                if v938 then
                                    v938:FireServer(MousePos, {v934.HumanoidRootPart})
                                end

                                v940 = vim1
                                SendMouseButtonEvent = vim1.SendMouseButtonEvent
                                v942 = 0
                                v943 = 0
                            end

                            SendMouseButtonEvent(v940, v942, v943, 0, true, game, 1)
                            task.wait(0.05)
                            vim1:SendMouseButtonEvent(0, 0, 0, false, game, 1)
                            task.wait(0.05)
                        end
                    until not _G.FarmMastery_G and not _G.Auto_Gun_Mastery or not (not (v934.Humanoid.Health <= 0) and v934.Parent)

                    SoulGuitar = false
                end

                while true do
                    return 
                end
            end)
        end
    end)
    task.spawn(function()
        while true do
            if not task.wait(0.1) then
                break
            end

            pcall(function()
                if not (not _G.FarmMastery_S and not _G.Auto_Mastery_All_Sword) then
                    local v944, v945 = v917(getgenv().SelectIslandMastery or _G.SelectIslandMastery or SelectIsland or "Cake")
                    local v946, v947 = replicated.Remotes.CommF_:InvokeServer("getInventory")

                    for v948, v949 in next, v946, v947 do
                        if type(v949) == "table" and v949.Type == "Sword" then
                            local Name4 = v949.Name

                            if 1 <= tonumber(v949.Mastery) and tonumber(v949.Mastery) <= 599 then
                                if not GetBP(Name4) then
                                    replicated.Remotes.CommF_:InvokeServer("LoadItem", Name4)
                                    break
                                end

                                if not v944 then
                                    if not v945 then
                                        break
                                    end

                                    _tp(v945)
                                    break
                                end

                                while true do
                                    task.wait()
                                    Attack.Sword(v944, _G.FarmMastery_S or _G.Auto_Mastery_All_Sword)

                                    if not _G.FarmMastery_S and not _G.Auto_Mastery_All_Sword then
                                        break
                                    end

                                    if not (not v944.Parent or v944.Humanoid.Health <= 0) then
                                        continue
                                    end

                                    break
                                end

                                break
                            end

                            if 600 <= tonumber(v949.Mastery) and not GetBP(Name4) then
                                replicated.Remotes.CommF_:InvokeServer("LoadItem", Name4)
                            end
                        end
                    end
                end
            end)
        end
    end)
    local module3 = require(game.ReplicatedStorage.EventConfig.MagnetEvent26)

    function IsMagnetEventActive()
        local v952 = workspace:GetServerTimeNow()
        local v953 = module3.START_AT._Value
        local v954 = module3.NO_MORE_GAMEPLAY_AT._Value
        return module3.ENABLED and v952 >= v953 and v952 < v954
    end

    _G.MagnetEventSpawnIndex = _G.MagnetEventSpawnIndex or 1
    local v955 = {sky = true, skyarea2 = true, uppersky = true}
    v955["upper sky"] = true
    v955["underwater city"] = true
    v955["fishman island"] = true
    v955.sewers = true
    v955["sewer gangs"] = true
    Core.MAGNET_BLACKLIST_ISLANDS = v955
    local v956 = {}

    function MagnetGetPos(v957)
        if not v957 then
            return 
        end

        if not v957:IsA("BasePart") then
            local ok11, result11 = pcall(function()
                return v957:GetPivot()
            end)
            return ok11 and typeof(result11) == "CFrame" and result11.Position or nil
        end

        return v957.Position
    end

    function MagnetIsland(v960)
        local v961 = workspace:FindFirstChild("_WorldOrigin") and workspace._WorldOrigin:FindFirstChild("Locations")

        if not v961 then
            return "unknown"
        end

        local Name5
        local v963

        for index18, value35 in ipairs(v961:GetChildren()) do
            if value35:IsA("BasePart") then
                local Magnitude10 = (value35.Position - v960).Magnitude

                if not Name5 or Magnitude10 < v963 then
                    Name5 = value35.Name
                    v963 = Magnitude10
                end
            end
        end

        return Name5 and string.lower(Name5) or "unknown"
    end

    function MagnetSkipSpawn(v967, v968)
        local v969 = string.lower(tostring(v968 or ""))
        local v970 = string.lower(tostring(v967.Name or ""))
        local v971 = string.lower(tostring(v967:GetAttribute("DisplayName") or ""))
        local v972 = v970 .. " " .. v971
        local v973

        if not v955[v969] and not v969:find("fishman", 1, true) and not v969:find("underwater", 1, true) and (not v969:find("sewer", 1, true) and not v972:find("boss", 1, true)) then
            v973 = v956[v970] or v956[v971]
        else
            v973 = true
        end

        return v973
    end

    function MagnetBuildPoints()
        local v974 = {}
        local v975 = {}
        local WorldOrigin2 = workspace:FindFirstChild("_WorldOrigin")
        local v977 = WorldOrigin2 and WorldOrigin2:FindFirstChild("EnemySpawns")

        if not v977 then
            return v974
        end

        local v978, v979, v980 = ipairs(v977:GetChildren())
        local v986 = coroutine.wrap(function(v981, v982, v983)
            coroutine.yield()

            for v984, v985 in v981, v982, v983 do
                coroutine.yield(true, v984, v985)
            end
        end)
        v986(v978, v979, v980)

        do
            local v987
            local v988
            local v989
            local v990
            local v991

            while true do
                local v992
                v992, v987, v988 = v986()

                if not v992 then
                    break
                end

                v991 = MagnetGetPos(v988)

                if v991 then
                    v989 = MagnetIsland(v991)
                    v990 = tostring(v988:GetAttribute("DisplayName") or v988.Name or "")

                    if not (v990 == "" or MagnetSkipSpawn(v988, v989)) then
                        v975[v989] = v975[v989] or {}
                        v975[v989][v990] = v975[v989][v990] or {}
                        v975[v989][v990][# v975[v989][v990] + 1] = v991
                        continue
                    end
                end
            end

            v978 = {}
            local v993
            v993, v980, v991 = pairs(v975)

            for v994, v995 in v993, v980, v991 do
                v978[# v978 + 1] = v994
            end

            table.sort(v978)
            local v996
            local v997
            v991, v989, v990 = ipairs(v978)

            for v998, v999 in v991, v989, v990 do
                local v1000 = v975[v999]
                local v1001 = {}
                local v1002
                v997, v996, v1002 = pairs(v1000)

                for v1003, v1004 in v997, v996, v1002 do
                    v1001[# v1001 + 1] = v1003
                end

                table.sort(v1001)
                v997 = nil
                v996 = WorldOrigin2 and WorldOrigin2:FindFirstChild("Locations")

                if v996 then
                    for index19, value36 in ipairs(v996:GetChildren()) do
                        if not (not value36:IsA("BasePart") or string.lower(value36.Name) ~= v999) then
                            v997 = value36.Position
                            break
                        end
                    end
                end

                for index20, value37 in ipairs(v1001) do
                    local v1009 = v1000[value37][1]
                    local v1010 = # v1001

                    if not (1 < v1010) then
                        v1010 = Vector3.new(1, 0, 0)

                        if v997 then
                            local v1011 = Vector3.new(v1009.X - v997.X, 0, v1009.Z - v997.Z)

                            if 0.01 < v1011.Magnitude then
                                v1010 = v1011.Unit
                            end
                        end

                        local v1012 = v1009 + v1010 * 60
                        local v1013 = v1009 - v1010 * 60
                        v974[# v974 + 1] = {Island = v999, Name = value37, CFrame = CFrame.new(v1012 + Vector3.new(0, 40, 0))}
                        v974[# v974 + 1] = {Island = v999, Name = value37, CFrame = CFrame.new(v1013 + Vector3.new(0, 40, 0))}
                    else
                        v1010 = # v974 + 1
                        v974[v1010] = {Island = v999, Name = value37, CFrame = CFrame.new(v1009 + Vector3.new(0, 40, 0))}
                    end
                end
            end
        end

        return v974
    end

    function MagnetFindTarget()
        local Enemies3 = workspace:FindFirstChild("Enemies")

        if not Enemies3 then
            return 
        end

        local Character16 = game.Players.LocalPlayer.Character
        local v1016 = Character16 and Character16:FindFirstChild("HumanoidRootPart")
        local v1017
        local v1018

        for index21, value38 in ipairs(Enemies3:GetChildren()) do
            if not (not value38:IsA("Model") or not (value38:GetAttribute("MagnetEnemy") == true or string.find(string.lower(value38.Name), "magnetized")) or not value38:FindFirstChild("Humanoid") or not (0 < value38.Humanoid.Health and value38:FindFirstChild("HumanoidRootPart"))) then
                local v1021 = v1016 and (value38.HumanoidRootPart.Position - v1016.Position).Magnitude or 0

                if not v1017 or v1021 < v1018 then
                    v1017 = value38
                    v1018 = v1021
                end
            end
        end

        return v1017
    end

    function SetMagnetStatus(v1022)
        if _G.SetMagnetStatus then
            pcall(_G.SetMagnetStatus, v1022)
        end
    end

    function MagnetTravel(v1023)
        local v1024 = false
        local v1025

        repeat
            if v1023 and typeof(v1023.CFrame) == "CFrame" then
                local LocalPlayer11 = game.Players.LocalPlayer
                local Character17 = LocalPlayer11.Character

                if not (Character17 and Character17:FindFirstChild("HumanoidRootPart")) then
                    return false
                end

                SetMagnetStatus("Patrolling - " .. tostring(v1023.Island))
                pcall(function()
                    _tp(v1023.CFrame)
                end)
                local v1028 = tick()

                while true do
                    if not _G.AutoMagnetToken then
                        break
                    end

                    local v1029 = MagnetFindTarget()

                    if not v1029 then
                        do
                            local Character18 = LocalPlayer11.Character
                            local v1031 = Character18 and Character18:FindFirstChild("HumanoidRootPart")

                            if not v1031 then
                                return false
                            end

                            if not (not ((v1023.CFrame.Position - v1031.Position).Magnitude <= 15) and not (10 < tick() - v1028)) then
                                break
                            end

                            task.wait(0.1)
                            continue
                        end
                    end

                    return v1029
                end

                if not _G.AutoMagnetToken then
                    return false
                end

                SetMagnetStatus("Searching - " .. tostring(v1023.Island))
                local v1032 = tick()

                while true do
                    if not _G.AutoMagnetToken or not (tick() - v1032 < 1) then
                        break
                    end

                    local v1033 = MagnetFindTarget()

                    if not v1033 then
                        task.wait(0.05)
                        continue
                    end

                    return v1033
                end

                v1025 = MagnetFindTarget()
                local v1034 = false

                if not v1025 then
                    v1034 = true
                end

                if not v1034 then
                    v1024 = true
                    break
                end

                v1025 = false
                v1024 = true
            end
        until true

        if v1024 then
            return v1025
        end

        return false
    end

    task.spawn(function()
        local v1035 = {}
        local v1036 = 1
        local v1037 = true

        while true do
            if not task.wait() then
                break
            end

            local v1038
            local v1039

            if not _G.AutoMagnetToken then
                SetMagnetStatus("Idle")
                _G.MagnetEventSpawnIndex = v1036
                v1038 = task.wait
                v1039 = 1
            else
                local v1040
                local v1041

                if not v1037 and # v1035 ~= 0 then
                    v1040 = v1035[v1036]

                    if not v1040 then
                        v1036 = 1
                        v1040 = v1035[1]
                    end

                    v1041 = MagnetTravel(v1040)

                    if not v1041 then
                        v1036 = v1036 + 1

                        if # v1035 < v1036 then
                            v1036 = 1
                        end

                        _G.MagnetEventSpawnIndex = v1036
                        task.wait(0.2)
                        continue
                    end

                    SetMagnetStatus("Farming - " .. tostring(v1041.Name))

                    while true do
                        task.wait(0.1)

                        if not v1041.Parent or not v1041:FindFirstChild("HumanoidRootPart") then
                            break
                        end

                        _tp(v1041.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))
                        Attack.Kill(v1041, _G.AutoMagnetToken)

                        if not (not _G.AutoMagnetToken or (not v1041 or v1041.Humanoid.Health <= 0) or not v1041.Parent) then
                            continue
                        end

                        break
                    end

                    v1036 = v1036 + 1

                    if not (# v1035 < v1036) then
                        _G.MagnetEventSpawnIndex = v1036
                        continue
                    end

                    v1036 = 1
                    _G.MagnetEventSpawnIndex = 1
                    continue
                end

                v1035 = MagnetBuildPoints()

                if not (# v1035 == 0) then
                    local v1042 = _G.MagnetEventSpawnIndex or 1
                    v1036 = v1042

                    if # v1035 < v1042 then
                        v1036 = 1
                    end

                    v1037 = false
                    _G.MagnetEventSpawnRoute = v1035
                    v1040 = v1035[v1036]
                    local v1043 = false

                    if not v1040 then
                        v1043 = true
                    end

                    if v1043 then
                        v1036 = 1
                        v1040 = v1035[1]
                    end

                    v1041 = MagnetTravel(v1040)

                    if not v1041 then
                        v1036 = v1036 + 1
                        local v1044 = false

                        if # v1035 < v1036 then
                            v1044 = true
                        end

                        if v1044 then
                            v1036 = 1
                        end

                        _G.MagnetEventSpawnIndex = v1036
                        task.wait(0.2)
                        continue
                    end

                    SetMagnetStatus("Farming - " .. tostring(v1041.Name))

                    while true do
                        task.wait(0.1)

                        if not v1041.Parent or not v1041:FindFirstChild("HumanoidRootPart") then
                            break
                        end

                        _tp(v1041.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))
                        Attack.Kill(v1041, _G.AutoMagnetToken)

                        if not (not _G.AutoMagnetToken or (not v1041 or v1041.Humanoid.Health <= 0) or not v1041.Parent) then
                            continue
                        end

                        break
                    end

                    v1036 = v1036 + 1
                    local v1045 = false

                    if # v1035 < v1036 then
                        v1045 = true
                    end

                    if not v1045 then
                        _G.MagnetEventSpawnIndex = v1036
                        continue
                    end

                    v1036 = 1
                    _G.MagnetEventSpawnIndex = 1
                    continue
                end

                v1038 = task.wait
                v1039 = 5
            end

            v1038(v1039)
        end
    end)
    Spawn(function()
        while true do
            if not Wait(1) then
                break
            end

            if not _G.AutoHopServer then
                continue
            end

            pcall(function()
                if not _G.HopTimer then
                    _G.HopTimer = tick()
                end

                if (_G.HopDelay or 1800) <= tick() - _G.HopTimer then
                    _G.HopTimer = tick()

                    if not (not syn or not syn.queue_on_teleport) then
                        syn.queue_on_teleport("loadstring(game:HttpGet('https://raw.githubusercontent.com/bloxfruitsnokey/Redz/refs/heads/main/Chest'))()")
                    end

                    game:GetService("TeleportService"):Teleport(game.PlaceId, game.Players.LocalPlayer)
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            pcall(function()
                if Boud then
                    local v1046 = {"HasBuso", "Buso"}

                    if not plr.Character:FindFirstChild(v1046[1]) then
                        replicated.Remotes.CommF_:InvokeServer(v1046[2])
                    end
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait() then
                break
            end

            if not getgenv().Observation then
                continue
            end

            pcall(function()
                game:GetService("ReplicatedStorage").Remotes.CommE:FireServer("Ken", true)
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.2) then
                break
            end

            pcall(function()
                while true do
                    if not _G.RaceClickAutov3 then
                        break
                    end

                    replicated.Remotes.CommE:FireServer("ActivateAbility")
                    wait(30)
                end
            end)
        end
    end)
    spawn(function()
        if not wait(0.2) then
            return 
        end

        repeat
            pcall(function()
                if not (not _G.RaceClickAutov4 or not plr.Character.FindFirstChild(plr.Character, "RaceEnergy") or not (plr.Character.FindFirstChild(plr.Character, "RaceEnergy").Value == 1)) then
                    Useskills("nil", "Y")
                end
            end)
            local v1047 = false

            while true do
                if not wait(0.2) then
                    break
                end

                v1047 = true
                break
            end
        until not v1047
    end)
    spawn(function()
        if not task.wait(0.1) then
            return 
        end

        repeat
            pcall(function()
                if _G.Safemode then
                    if not (plr.Character.Humanoid.Health / plr.Character.Humanoid.MaxHealth * 100 < 25) then
                        shouldTween = false
                    else
                        shouldTween = true
                        _tp(Root.CFrame * CFrame.new(0, 500, 0))
                    end
                end
            end)
        until not task.wait(0.1)
    end)
    local v1048 = {"SlashHit", "CurvedRing", "SwordSlash", "SlashTail"}
    task.spawn(function()
        while true do
            if not task.wait(0.1) then
                return 
            end

            if not _G.DestroyHit then
                continue
            end

            pcall(function()
                for v1049, child41 in pairs(workspace._WorldOrigin:GetChildren()) do
                    if table.find(v1048, child41.Name) then
                        child41:Destroy()
                    end
                end
            end)
            break
        end

        while true do
            if not task.wait(0.1) then
                break
            end

            if not _G.DestroyHit then
                continue
            end

            pcall(function()
                for v1051, child42 in pairs(workspace._WorldOrigin:GetChildren()) do
                    if table.find(v1048, child42.Name) then
                        child42:Destroy()
                    end
                end
            end)
        end
    end)
    spawn(function()
        if not wait(0.1) then
            return 
        end

        repeat
            do
                pcall(function()
                    if RDeath then
                        if replicated.Effect.Container:FindFirstChild("Death") then
                            replicated.Effect.Container.Death:Destroy()
                        end

                        if replicated.Effect.Container:FindFirstChild("Respawn") then
                            replicated.Effect.Container.Respawn:Destroy()
                        end
                    end
                end)
            end
        until not wait(0.1)
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            pcall(function()
                if not RemoveDamage then
                    replicated.Assets.GUI.DamageCounter.Enabled = true
                    plr.PlayerGui.Notifications.Enabled = true
                else
                    replicated.Assets.GUI.DamageCounter.Enabled = false
                    plr.PlayerGui.Notifications.Enabled = false
                end
            end)
        end
    end)
    spawn(function()
        if not wait() then
            return 
        end

        repeat
            pcall(function()
                if getgenv().HopServerAdmin then
                    for v1053, player2 in pairs(game.Players:GetPlayers()) do
                        if table.find({"red_game43", "rip_indra", "Axiore", "Polkster", "wenlocktoad", "Daigrock", "toilamvidamme", "oofficialnoobie", "Uzoth", "Azarth", "arlthmetic", "Death_King", "Lunoven", "TheGreateAced", "rip_fud", "drip_mama", "layandikit12", "Hingoi"}, player2.Name) then
                            Hop()
                        end
                    end
                end
            end)
            local v1055 = false

            while true do
                if not wait() then
                    break
                end

                v1055 = true
                break
            end
        until not v1055
    end)
    spawn(function()
        pcall(function()
            game:GetService("RunService").Stepped:Connect(function()
                if getgenv().NoClip then
                    for v1056, descendant2 in pairs(game.Players.LocalPlayer.Character:GetDescendants()) do
                        if not (not descendant2:IsA("BasePart") and not descendant2:IsA("Part")) then
                            descendant2.CanCollide = false
                        end
                    end
                end
            end)
        end)
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            pcall(function()
                if _G.Auto_Melee then
                    statsSetings("Melee", pSats)
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            pcall(function()
                if _G.Auto_Sword then
                    statsSetings("Sword", pSats)
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            pcall(function()
                if _G.Auto_Gun then
                    statsSetings("Gun", pSats)
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            pcall(function()
                if _G.Auto_DevilFruit then
                    statsSetings("Devil", pSats)
                end
            end)
        end
    end)
    spawn(function()
        local v1058 = wait(0.1)

        while v1058 do
            while true do
                pcall(function()
                    if _G.Auto_Defense then
                        statsSetings("Defense", pSats)
                    end
                end)

                if wait(0.1) then
                    continue
                end

                return 
            end
        end
    end)
    task.spawn(function()
        while true do
            if not task.wait(2) then
                return 
            end

            if not _G.AutoBuyBait or not _G.SelectedBait then
                continue
            end

            pcall(function()
                replicated.Modules.Net["RF/Craft"]:InvokeServer("Craft", _G.SelectedBait, {})
            end)
            break
        end

        while true do
            if not task.wait(2) then
                break
            end

            if not _G.AutoBuyBait or not _G.SelectedBait then
                continue
            end

            pcall(function()
                replicated.Modules.Net["RF/Craft"]:InvokeServer("Craft", _G.SelectedBait, {})
            end)
        end
    end)
    local FishReplicated = replicated:WaitForChild("FishReplicated", 10)
    local v1060 = FishReplicated and FishReplicated:WaitForChild("FishingRequest", 10)
    local v1061 = FishReplicated and require(FishReplicated.FishingClient.Config)
    local module4 = require(replicated.Util.GetWaterHeightAtLocation)
    local v1063 = v1061 and v1061.Rod and v1061.Rod.MaxLaunchDistance
    local v1064 = {bite = false, biteAt = 0, casting = false, castAt = 0, blockedSince = v25}
    task.spawn(function()
        while true do
            local ok12, result12 = pcall(function()
                return FishReplicated:WaitForChild("FishingRemote", 15)
            end)

            if not ok12 or not result12 then
                break
            end

            result12.OnClientEvent:Connect(function(v1067, v1068)
                if v1067 == plr then
                    if v1068 == "SpawnFishOnBob" then
                        v1064.bite = true
                        v1064.biteAt = tick()
                    elseif v1068 == "ResetBiting" then
                        v1064.bite = false
                    elseif v1068 == "ReeledIn" then
                        v1064.bite = false
                        v1064.casting = false
                    end
                end
            end)
            break
        end
    end)

    function FindCastTarget(v1069, v1070, v1071)
        local v1072 = {v1069, workspace.Characters, workspace.Enemies}
        local v1073 = module4(v1070.Position)
        local v1074 = v1071:GetAttribute("MaxLaunchDistance") * 0.9975124378109452

        for index22, value39 in ipairs({0, 45, -45, 90, -90, 135, -135, 180}) do
            local v1077 = CFrame.Angles(0, math.rad(value39), 0) * v1070.CFrame.LookVector
            local v1078, v1079 = workspace:FindPartOnRayWithIgnoreList(Ray.new(v1069.Head.Position, v1077 * v1074), v1072)
            local v1080, v1081 = workspace:FindPartOnRayWithIgnoreList(Ray.new(v1079 + Vector3.new(0, 3, 0), Vector3.new(0, -500, 0)), v1072)

            if not (not v1080 and not (v1081.Y < v1073)) then
                local v1082 = Vector3.new(v1079.X, math.max(v1081.Y, v1073), v1079.Z)

                if v1080 and game:GetService("CollectionService"):HasTag(v1080, v1061.WATER_BODY_TAG) or v1082.Y <= v1073 then
                    v1070.CFrame = CFrame.new(v1070.Position, v1070.Position + Vector3.new(v1077.X, 0, v1077.Z))
                    return v1082
                end
            end
        end

        local v1083, v1084 = workspace:FindPartOnRayWithIgnoreList(Ray.new(v1069.Head.Position, v1070.CFrame.LookVector * v1074), v1072)
        return Vector3.new(v1084.X, math.max(v1084.Y, v1073), v1084.Z)
    end

    task.spawn(function()
        while true do
            if not task.wait(0.4) then
                break
            end

            if not _G.AutoFishing then
                v1064.casting = false
                v1064.bite = false
                continue
            end

            pcall(function()
                local Character19 = plr.Character
                local v1086 = Character19 and Character19:FindFirstChild("HumanoidRootPart")
                local v1087 = Character19 and Character19:FindFirstChildOfClass("Humanoid")
                local v1088 = false
                local v1089 = false
                local v1090 = false
                local v1091 = false
                local v1092 = false
                local v1093 = false
                local v1094 = false
                local Tool5
                local v1096
                local v1097
                local v1098

                repeat
                    if not (not v1086 or not v1087 or v1087.Health <= 0) then
                        Tool5 = Character19:FindFirstChildOfClass("Tool")
                        local SelectedRod = _G.SelectedRod
                        local v1100 = Tool5 and SelectedRod and Tool5.Name ~= SelectedRod and plr.Backpack:FindFirstChild(SelectedRod)

                        if not Tool5 or not Tool5:FindFirstChild("FishingRodData") or v1100 then
                            v1096 = SelectedRod and plr.Backpack:FindFirstChild(SelectedRod)

                            if v1096 then
                                v1088 = true
                                break
                            end

                            for index23, value40 in ipairs(plr.Backpack:GetChildren()) do
                                if not (not value40:IsA("Tool") or not value40:FindFirstChild("FishingRodData")) then
                                    v1096 = value40
                                    break
                                end
                            end

                            v1088 = true
                            break
                        end

                        if not v1064.bite and (not v1064.casting or Tool5:GetAttribute("ServerState") ~= "Biting") then
                            if not v1064.casting then
                                local v1103 = Tool5:GetAttribute("State")
                                local v1104 = Tool5:GetAttribute("ServerState")

                                if v1103 ~= v1097 and v1103 ~= "ReeledIn" then
                                    v1089 = true
                                    break
                                end

                                if not (v1104 ~= v1097) then
                                    v1089 = true
                                    break
                                end

                                v1098 = v1104 ~= "ReeledIn"
                                v1089 = true
                                break
                            end

                            if 25 < tick() - v1064.castAt then
                                pcall(function()
                                    v1060:InvokeServer("ReeledIn")
                                end)
                                v1064.casting = false

                                repeat

                                until true

                                v1090 = true
                                break
                            end
                        else
                            v1064.bite = false
                            v1060:InvokeServer("Catching", true)
                            task.wait(_G.FishCatchDelay or math.random(35, 55) / 10)
                            v1060:InvokeServer("Catch", 1, 0, math.random(80, 95) / 100)
                            v1064.casting = false
                            task.wait(1)
                        end
                    end
                until true

                if v1088 and v1096 then
                    v1064.casting = false
                    v1087:EquipTool(v1096)
                    task.wait(0.6)
                end

                local v1105
                local v1106
                local v1107

                if v1089 then
                    if not v1098 then
                        v1064.blockedSince = v1097
                        local v1108 = plr.Data.FishingData:GetAttribute("SelectedBait")

                        if v1108 ~= v1097 and v1108 ~= "None" then
                            v1105 = FindCastTarget(Character19, v1086, Tool5)

                            if v1105 then
                                v1060:InvokeServer("StartCasting")
                                task.wait(0.2)
                                v1106, v1107 = v1060:InvokeServer("CastLineAtLocation", v1105, 100, true)

                                if not (not v1106 or v1107) then
                                    v1064.casting = true
                                    v1064.castAt = tick()
                                    v1064.blockedSince = v1097
                                end
                            end
                        end
                    else
                        v1064.blockedSince = v1064.blockedSince or tick()

                        if not (tick() - v1064.blockedSince < 15) then
                            v1091 = true
                        end
                    end
                end

                if v1090 then
                    return 
                end

                if v1091 then
                    local v1109 = plr.Data.FishingData:GetAttribute("SelectedBait")

                    if v1109 ~= v1097 and v1109 ~= "None" then
                        v1092 = true
                    end
                end

                if v1092 then
                    v1105 = FindCastTarget(Character19, v1086, Tool5)

                    if v1105 then
                        v1093 = true
                    end
                end

                if v1093 then
                    v1060:InvokeServer("StartCasting")
                    task.wait(0.2)
                    v1106, v1107 = v1060:InvokeServer("CastLineAtLocation", v1105, 100, true)

                    if not (not v1106 or v1107) then
                        v1094 = true
                    end
                end

                if v1094 then
                    v1064.casting = true
                    v1064.castAt = tick()
                    v1064.blockedSince = v1097
                end
            end)
        end
    end)

    function HasQuest3()
        local v1110 = plr.PlayerGui:FindFirstChild("Quest") or plr.PlayerGui:FindFirstChild("QuestGui")

        if not (not v1110 or not v1110:FindFirstChild("Container")) and v1110.Container:FindFirstChild("QuestTitle") then
            return true
        end

        return false
    end

    task.spawn(function()
        while true do
            if not task.wait(1) then
                return 
            end

            if not _G.AutoFishingQuest then
                continue
            end

            pcall(function()
                if not HasQuest3() then
                    replicated.Modules.Net["RF/JobsRemoteFunction"]:InvokeServer("FishingNPC", "Angler", "AskQuest")
                end
            end)
            break
        end

        local AutoFishingQuest

        repeat
            if not task.wait(1) then
                return 
            end

            AutoFishingQuest = _G.AutoFishingQuest
        until AutoFishingQuest

        while true do
            pcall(function()
                if not HasQuest3() then
                    replicated.Modules.Net["RF/JobsRemoteFunction"]:InvokeServer("FishingNPC", "Angler", "AskQuest")
                end
            end)

            repeat
                if not task.wait(1) then
                    return 
                end

                AutoFishingQuest = _G.AutoFishingQuest
            until AutoFishingQuest
        end
    end)
    task.spawn(function()
        while true do
            if not task.wait(5) then
                return 
            end

            if not _G.AutoQuestComplete then
                continue
            end

            pcall(function()
                replicated.Modules.Net["RF/JobsRemoteFunction"]:InvokeServer("FishingNPC", "FinishQuest")
            end)
            break
        end

        while true do
            if not task.wait(5) then
                break
            end

            if not _G.AutoQuestComplete then
                continue
            end

            pcall(function()
                replicated.Modules.Net["RF/JobsRemoteFunction"]:InvokeServer("FishingNPC", "FinishQuest")
            end)
        end
    end)
    task.spawn(function()
        while true do
            if not task.wait(5) then
                break
            end

            if not _G.AutoSellFish then
                continue
            end

            pcall(function()
                replicated.Modules.Net["RF/JobsRemoteFunction"]:InvokeServer("FishingNPC", "SellFish")
            end)
        end
    end)
    task.spawn(function()
        while true do
            if not task.wait(0.5) then
                break
            end

            if not _G.AutoSkillZ then
                continue
            end

            pcall(function()
                replicated.Modules.Net["RF/JobToolAbilities"]:InvokeServer("Z", true)
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            pcall(function()
                if not (not _G.TravelDres or not (700 <= plr.Data.Level.Value)) then
                    if workspace.Map.Ice.Door.CanCollide == true and workspace.Map.Ice.Door.Transparency == 0 then
                        replicated.Remotes.CommF_:InvokeServer("DressrosaQuestProgress", "Detective")
                        EquipWeapon("Key")

                        while true do
                            wait()
                            _tp(CFrame.new(1347.7124, 37.3751602, -1325.6488))

                            if not _G.TravelDres then
                                break
                            end

                            if not (Root.Position == CFrame.new(1347.7124, 37.3751602, -1325.6488).Position) then
                                continue
                            end

                            break
                        end
                    elseif workspace.Map.Ice.Door.CanCollide == false and workspace.Map.Ice.Door.Transparency == 1 then
                        if not Enemies:FindFirstChild("Ice Admiral") then
                            _tp(CFrame.new(1347.7124, 37.3751602, -1325.6488))
                        else
                            for v1112, child43 in pairs(Enemies:GetChildren()) do
                                if child43.Name == "Ice Admiral" and Attack.Alive(child43) then
                                    repeat
                                        task.wait()
                                        Attack.Kill(child43, _G.TravelDres)

                                        if _G.TravelDres == false then
                                            break
                                        end
                                    until child43.Humanoid.Health <= 0

                                    replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
                                end
                            end
                        end
                    else
                        replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
                    end
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            pcall(function()
                local AutoZou = _G.AutoZou
                local v1115 = false
                local v1116 = false
                local v1117 = false
                local v1118
                local v1119
                local v1120
                local v1121
                local v1122
                local v1123
                local v1124
                local v1125
                local v1126
                local v1127
                local v1128

                repeat
                    if AutoZou and 1500 <= plr.Data.Level.Value then
                        if replicated.Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") == 3 then
                            if replicated.Remotes.CommF_:InvokeServer("GetUnlockables").FlamingoAccess ~= v1118 then
                                replicated.Remotes.CommF_:InvokeServer("F_", "TravelZou")

                                if replicated.Remotes.CommF_:InvokeServer("ZQuestProgress", "Check") == 0 then
                                    local v1129 = GetConnectionEnemies("rip_indra")

                                    if v1129 then
                                        repeat
                                            wait()
                                            Attack.Kill(v1129, _G.AutoZou)

                                            if not _G.AutoZou then
                                                break
                                            end

                                            if not v1129.Parent then
                                                break
                                            end
                                        until v1129.Humanoid.Health <= 0

                                        v1115 = true
                                        break
                                    end

                                    replicated.Remotes.CommF_:InvokeServer("F_", "ZQuestProgress", "Check")
                                    wait(0.1)
                                    replicated.Remotes.CommF_:InvokeServer("F_", "ZQuestProgress", "Begin")
                                elseif replicated.Remotes.CommF_:InvokeServer("ZQuestProgress", "Check") == 1 then
                                    replicated.Remotes.CommF_:InvokeServer("F_", "TravelZou")
                                else
                                    local v1130 = GetConnectionEnemies("Don Swan")

                                    if not v1130 then
                                        while true do
                                            wait()
                                            _tp(CFrame.new(2288.802, 15.1870775, 863.034607))

                                            if not _G.AutoZou then
                                                break
                                            end

                                            if not (Root.Position == CFrame.new(2288.802, 15.1870775, 863.034607).Position) then
                                                continue
                                            end

                                            break
                                        end

                                        if Root.CFrame == CFrame.new(2288.802, 15.1870775, 863.034607) then
                                            v1119 = notween
                                            v1120 = CFrame.new
                                            v1121 = 2288.802
                                            v1122 = 15.1870775
                                            v1123 = 863.034607
                                            notween(v1120(2288.802, 15.1870775, 863.034607))
                                        end
                                    else
                                        repeat
                                            wait()
                                            Attack.Kill(v1130, _G.AutoZou)

                                            if not _G.AutoZou then
                                                break
                                            end

                                            if not v1130.Parent then
                                                break
                                            end
                                        until v1130.Humanoid.Health <= 0
                                    end
                                end
                            elseif replicated.Remotes.CommF_:InvokeServer("GetUnlockables").FlamingoAccess == v1118 then
                                TabelDevilFruitStore = {}
                                TabelDevilFruitOpen = {}

                                for key18, value41 in pairs(replicated.Remotes.CommF_:InvokeServer("getInventoryFruits")) do
                                    for key19, value42 in pairs(value41) do
                                        if key19 == "Name" then
                                            table.insert(TabelDevilFruitStore, value42)
                                        end
                                    end
                                end

                                local v1135, v1136 = game.ReplicatedStorage:WaitForChild("Remotes").CommF_:InvokeServer("GetFruits")

                                for v1137, v1138 in next, v1135, v1136 do
                                    if 1000000 <= v1138.Price then
                                        table.insert(TabelDevilFruitOpen, v1138.Name)
                                    end
                                end

                                for key20, value43 in pairs(TabelDevilFruitOpen) do
                                    for key21, value44 in pairs(TabelDevilFruitStore) do
                                        if value43 == value44 and replicated.Remotes.CommF_.InvokeServer(replicated.Remotes.CommF_, "GetUnlockables").FlamingoAccess == v1118 then
                                            local v1143
                                            local InvokeServer2
                                            local v1145
                                            local v1146
                                            local v1147

                                            if not plr.Backpack:FindFirstChild(value44) then
                                                local CommF6 = replicated.Remotes.CommF_
                                                v1143 = CommF6
                                                InvokeServer2 = CommF6.InvokeServer
                                                v1145 = "F_"
                                                v1146 = "LoadFruit"
                                                v1147 = value44
                                            else
                                                replicated.Remotes.CommF_:InvokeServer("F_", "TalkTrevor", "1")
                                                replicated.Remotes.CommF_:InvokeServer("F_", "TalkTrevor", "2")
                                                local CommF7 = replicated.Remotes.CommF_
                                                v1143 = CommF7
                                                InvokeServer2 = CommF7.InvokeServer
                                                v1145 = "F_"
                                                v1146 = "TalkTrevor"
                                                v1147 = "3"
                                            end

                                            InvokeServer2(v1143, v1145, v1146, v1147)
                                        end
                                    end
                                end

                                replicated.Remotes.CommF_:InvokeServer("F_", "TalkTrevor", "1")
                                replicated.Remotes.CommF_:InvokeServer("F_", "TalkTrevor", "2")
                                replicated.Remotes.CommF_:InvokeServer("F_", "TalkTrevor", "3")
                            end
                        else
                            if replicated.Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") == 0 then
                                if not string.find(plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text, "Swan Pirates") then
                                    v1116 = true
                                    break
                                end

                                if not string.find(plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text, "50") then
                                    v1116 = true
                                    break
                                end

                                if not (plr.PlayerGui.Main.Quest.Visible == true) then
                                    v1116 = true
                                    break
                                end

                                local v1150 = GetConnectionEnemies("Swan Pirate")

                                if not v1150 then
                                    _tp(CFrame.new(1057.92761, 137.614319, 1242.08069))
                                else
                                    pcall(function()
                                        repeat
                                            wait()
                                            Attack.Kill(v1150, _G.AutoZou)
                                        until not v1150.Parent or v1150.Humanoid.Health <= 0 or _G.AutoZou == false or plr.PlayerGui.Main.Quest.Visible == false
                                    end)
                                end

                                return 
                            end

                            if replicated.Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") == 1 then
                                local v1151 = GetConnectionEnemies("Jeremy")

                                if not v1151 then
                                    v1119 = _tp
                                    v1120 = CFrame.new
                                    v1121 = 2099.88159
                                    v1122 = 448.931
                                    v1123 = 648.997375
                                    v1117 = true
                                    break
                                end

                                repeat
                                    wait()
                                    Attack.Kill(v1151, _G.AutoZou)

                                    if not v1151.Parent then
                                        break
                                    end
                                until not (not (v1151.Humanoid.Health <= 0) and _G.AutoZou ~= false)
                            elseif replicated.Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") == 2 then
                                while true do
                                    wait()
                                    _tp(CFrame.new(-1836, 11, 1714))

                                    if not _G.AutoZou then
                                        break
                                    end

                                    if not (Root.Position == CFrame.new(-1836, 11, 1714).Position) then
                                        continue
                                    end

                                    break
                                end

                                if Root.CFrame == CFrame.new(-1836, 11, 1714) then
                                    notween(CFrame.new(-1836, 11, 1714))
                                end

                                notween(CFrame.new(-1850.49329, 13.1789551, 1750.89685))
                                wait(0.1)
                                notween(CFrame.new(-1858.87305, 19.3777466, 1712.01807))
                                wait(0.1)
                                notween(CFrame.new(-1803.94324, 16.5789185, 1750.89685))
                                wait(0.1)
                                notween(CFrame.new(-1858.55835, 16.8604317, 1724.79541))
                                wait(0.1)
                                notween(CFrame.new(-1869.54224, 15.987854, 1681.00659))
                                wait(0.1)
                                notween(CFrame.new(-1800.0979, 16.4978027, 1684.52368))
                                wait(0.1)
                                notween(CFrame.new(-1819.26343, 14.795166, 1717.90625))
                                wait(0.1)
                                v1124 = notween
                                v1125 = CFrame.new
                                v1126 = -1813.51843
                                v1127 = 14.8604736
                                v1128 = 1724.79541
                                notween(v1125(v1126, 14.8604736, 1724.79541))
                            end
                        end
                    end
                until true

                if v1115 then
                    Check = 2

                    while true do
                        wait()
                        replicated.Remotes.CommF_:InvokeServer("F_", "TravelZou")
                    end
                end

                if v1116 then
                    v1124 = _tp
                    v1125 = CFrame.new
                    v1126 = -456.28952
                    v1127 = 73.0200958
                    v1128 = 299.895966
                end

                if v1116 then
                    v1124(v1125(v1126, v1127, v1128))
                end

                if v1117 then
                    v1119(v1120(v1121, v1122, v1123))
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            pcall(function()
                if _G.Auto_Tushita then
                    if not workspace.Map.Turtle:FindFirstChild("TushitaGate") then
                        local v1152 = GetConnectionEnemies("Longma")

                        if not v1152 then
                            if replicated:FindFirstChild("Longma") then
                                _tp(replicated:FindFirstChild("Longma").HumanoidRootPart.CFrame * CFrame.new(0, 40, 0))
                            end
                        else
                            while true do
                                task.wait()
                                Attack.Kill(v1152, _G.Auto_Tushita)

                                if not (not (v1152.Humanoid.Health <= 0) and _G.Auto_Tushita) then
                                    break
                                end

                                if v1152.Parent then
                                    continue
                                end

                                break
                            end
                        end
                    else
                        local v1153 = 1

                        if GetBP("Holy Torch") then
                            EquipWeapon("Holy Torch")
                            task.wait(1)

                            while true do
                                task.wait()
                                _tp(CFrame.new(-10752, 417, -9366))

                                if not (not _G.Auto_Tushita or (CFrame.new(-10752, 417, -9366).Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 10) then
                                    continue
                                end

                                v1153 = -1
                                break
                            end
                        else
                            v1153 = -2
                        end

                        if v1153 == -1 then
                            wait(0.7)

                            repeat
                                task.wait()
                                _tp(CFrame.new(-11672, 334, -9474))

                                if not _G.Auto_Tushita then
                                    break
                                end
                            until (CFrame.new(-11672, 334, -9474).Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 10

                            wait(0.7)

                            repeat
                                task.wait()
                                _tp(CFrame.new(-12132, 521, -10655))

                                if not _G.Auto_Tushita then
                                    break
                                end
                            until (CFrame.new(-12132, 521, -10655).Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 10

                            wait(0.7)

                            repeat
                                task.wait()
                                _tp(CFrame.new(-13336, 486, -6985))

                                if not _G.Auto_Tushita then
                                    break
                                end
                            until (CFrame.new(-13336, 486, -6985).Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 10

                            wait(0.7)

                            repeat
                                task.wait()
                                _tp(CFrame.new(-13489, 332, -7925))

                                if not _G.Auto_Tushita then
                                    break
                                end
                            until (CFrame.new(-13489, 332, -7925).Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 10
                        else
                            _tp(CFrame.new(5148.03613, 162.352493, 910.548218))
                            wait(0.7)
                        end
                    end
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            pcall(function()
                if _G.Auto_Yama then
                    if replicated.Remotes.CommF_:InvokeServer("EliteHunter", "Progress") < 30 then
                        _G.FarmEliteHunt = true
                    elseif 30 < replicated.Remotes.CommF_:InvokeServer("EliteHunter", "Progress") then
                        _G.FarmEliteHunt = false

                        if 20 <= (workspace.Map.Waterfall.SealedKatana.Handle.Position - plr.Character.HumanoidRootPart.Position).Magnitude then
                            _tp(workspace.Map.Waterfall.SealedKatana.Handle.CFrame)
                            local v1154 = GetConnectionEnemies("Ghost")

                            if v1154 then
                                while true do
                                    wait()
                                    Attack.Kill(v1154, _G.Auto_Yama)

                                    if not (not (v1154.Humanoid.Health <= 0) and v1154.Parent) then
                                        break
                                    end

                                    if _G.Auto_Yama then
                                        continue
                                    end

                                    break
                                end

                                fireclickdetector(workspace.Map.Waterfall.SealedKatana.Handle.ClickDetector)
                            end
                        end
                    end
                end
            end)
        end
    end)
    task.spawn(function()
        while true do
            if not wait() then
                break
            end

            if not _G.Auto_Soul_Guitar then
                continue
            end

            pcall(function()
                local v1155 = GetConnectionEnemies("Living Zombie")

                if v1155 then
                    v1155.HumanoidRootPart.CFrame = CFrame.new(-10138.3974609375, 138.6524658203125, 5902.89208984375)
                    v1155.Head.CanCollide = false
                    v1155.Humanoid.Sit = false
                    v1155.HumanoidRootPart.CanCollide = false
                    v1155.Humanoid.JumpPower = 0
                    v1155.Humanoid.WalkSpeed = 0

                    if v1155.Humanoid:FindFirstChild("Animator") then
                        v1155.Humanoid:FindFirstChild("Animator"):Destroy()
                    end
                end
            end)
        end
    end)

    function getT(v1156)
        local v1157 = false
        local Segment1

        repeat
            if v1156 == 1 then
                Segment1 = workspace.Map["Haunted Castle"].Tablet.Segment1
            elseif v1156 == 3 then
                Segment1 = workspace.Map["Haunted Castle"].Tablet.Segment3
            elseif v1156 == 4 then
                Segment1 = workspace.Map["Haunted Castle"].Tablet.Segment4
            elseif v1156 == 7 then
                Segment1 = workspace.Map["Haunted Castle"].Tablet.Segment7
            else
                if not (v1156 == 10) then
                    v1157 = true
                    break
                end

                Segment1 = workspace.Map["Haunted Castle"].Tablet.Segment10
            end
        until true

        if v1157 then
            return 
        end

        local Rotation = Segment1.Line.Rotation

        if Rotation then
            return Rotation.Z
        end
    end

    function getRT(v1160)
        local v1161, v1162, v1163 = pairs(workspace.Map["Haunted Castle"].Trophies.Quest:GetChildren())
        local v1164 = 0
        local Rotation2

        for v1166, v1167 in v1161, v1162, v1163 do
            if v1164 == 0 then
                if not (v1160 == 1 and v1167.Name == "Trophy1" and v1167:FindFirstChild("Handle") or v1160 == 2 and (v1167.Name == "Trophy2" and v1167:FindFirstChild("Handle")) or v1160 == 3 and v1167.Name == "Trophy3" and v1167:FindFirstChild("Handle") or (v1160 == 4 and (v1167.Name == "Trophy4" and v1167:FindFirstChild("Handle")) or v1160 == 5 and v1167.Name == "Trophy5" and v1167:FindFirstChild("Handle"))) then
                    continue
                end
            elseif not (v1160 == 1 and v1167.Name == "Trophy1" and v1167:FindFirstChild("Handle") or v1160 == 2 and (v1167.Name == "Trophy2" and v1167:FindFirstChild("Handle")) or v1160 == 3 and v1167.Name == "Trophy3" and v1167:FindFirstChild("Handle") or (v1160 == 4 and (v1167.Name == "Trophy4" and v1167:FindFirstChild("Handle")) or v1160 == 5 and v1167.Name == "Trophy5" and v1167:FindFirstChild("Handle"))) then
                if not Rotation2 then
                    v1164 = 1
                    continue
                end

                return Rotation2.Z
            end

            Rotation2 = v1167.Handle.Rotation

            if Rotation2 then
                return Rotation2.Z
            end

            v1164 = 1
        end
    end

    function GetFirePlacard(v1168, v1169)
        if tostring(workspace.Map["Haunted Castle"]["Placard" .. v1168][v1169].Indicator.BrickColor) ~= "Pearl" then
            fireclickdetector(workspace.Map["Haunted Castle"]["Placard" .. v1168][v1169].ClickDetector)
        end
    end

    spawn(function()
        repeat
            task.wait()
        until _G.Auto_Soul_Guitar

        while true do
            if not wait(0.1) then
                break
            end

            pcall(function()
                local AutoSoulGuitar = _G.Auto_Soul_Guitar
                local v1171 = false
                local v1172
                local v1173
                local InvokeServer3
                local v1175
                local v1176

                repeat
                    if not (not AutoSoulGuitar or not World3) then
                        replicated.Remotes.CommF_:InvokeServer("gravestoneEvent", 2)
                        replicated.Remotes.CommF_:InvokeServer("gravestoneEvent", 2, true)

                        if replicated.Remotes.CommF_:InvokeServer("GuitarPuzzleProgress", "Check") == v1172 then
                            _tp(CFrame.new(-8655.0166015625, 141.3166961669922, 6160.0224609375))
                            replicated.Remotes.CommF_:InvokeServer("gravestoneEvent", 2)
                            local CommF8 = replicated.Remotes.CommF_
                            v1173 = CommF8
                            InvokeServer3 = CommF8.InvokeServer
                            v1175 = "gravestoneEvent"
                            v1176 = 2
                            InvokeServer3(CommF8, "gravestoneEvent", 2, true)
                        elseif replicated.Remotes.CommF_:InvokeServer("GuitarPuzzleProgress", "Check").Swamp == false then
                            Quest1 = true
                            Quest2 = false
                            Quest3 = false
                            Quest4 = false
                            local v1178 = GetConnectionEnemies("Living Zombie")

                            if not v1178 then
                                _tp(CFrame.new(-10170.7275390625, 138.6524658203125, 5934.26513671875))
                            else
                                while true do
                                    task.wait()
                                    Attack.Kill(v1178, _G.Auto_Soul_Guitar)

                                    if not _G.Auto_Soul_Guitar or v1178.Humanoid.Health <= 0 or not v1178.Parent then
                                        break
                                    end

                                    if not (workspace.Map["Haunted Castle"].SwampWater.Color ~= Color3.fromRGB(117, 0, 0)) then
                                        continue
                                    end

                                    break
                                end
                            end
                        elseif replicated.Remotes.CommF_:InvokeServer("GuitarPuzzleProgress", "Check").Gravestones == false then
                            Quest1 = false
                            Quest2 = true
                            Quest3 = false
                            Quest4 = false
                            GetFirePlacard("7", "Left")
                            GetFirePlacard("6", "Left")
                            GetFirePlacard("5", "Left")
                            GetFirePlacard("4", "Right")
                            GetFirePlacard("3", "Left")
                            GetFirePlacard("2", "Right")
                            GetFirePlacard("1", "Right")
                        else
                            if replicated.Remotes.CommF_:InvokeServer("GuitarPuzzleProgress", "Check").Ghost == false then
                                replicated.Remotes.CommF_:InvokeServer("GuitarPuzzleProgress", "Ghost")
                                local CommF9 = replicated.Remotes.CommF_
                                v1173 = CommF9
                                InvokeServer3 = CommF9.InvokeServer
                                v1175 = "GuitarPuzzleProgress"
                                v1176 = "Ghost"
                                v1171 = true
                                break
                            end

                            if replicated.Remotes.CommF_:InvokeServer("GuitarPuzzleProgress", "Check").Trophies == false then
                                Quest1 = false
                                Quest2 = false
                                Quest3 = true
                                Quest4 = false
                                _tp(CFrame.new(-9532.8232421875, 6.471667766571045, 6078.068359375))

                                repeat
                                    wait()
                                    local v1180 = getRT(1)
                                    local v1181 = getT(1)

                                    if not (not v1180 or not v1181) then
                                        fireclickdetector(workspace.Map["Haunted Castle"].Tablet.Segment1:FindFirstChild("ClickDetector"))
                                    end
                                until v1180 == v1181

                                repeat
                                    wait()
                                    local v1182 = getRT(2)
                                    local v1183 = getT(3)

                                    if not (not v1182 or not v1183) then
                                        fireclickdetector(workspace.Map["Haunted Castle"].Tablet.Segment3:FindFirstChild("ClickDetector"))
                                    end
                                until v1182 == v1183

                                repeat
                                    wait()
                                    local v1184 = getRT(3)
                                    local v1185 = getT(4)

                                    if not (not v1184 or not v1185) then
                                        fireclickdetector(workspace.Map["Haunted Castle"].Tablet.Segment4:FindFirstChild("ClickDetector"))
                                    end
                                until v1184 == v1185

                                repeat
                                    wait()
                                    local v1186 = getRT(4)
                                    local v1187 = getT(7)

                                    if not (not v1186 or not v1187) then
                                        fireclickdetector(workspace.Map["Haunted Castle"].Tablet.Segment7:FindFirstChild("ClickDetector"))
                                    end
                                until v1186 == v1187

                                repeat
                                    wait()
                                    local v1188 = getRT(5)
                                    local v1189 = getT(10)

                                    if not (not v1188 or not v1189) then
                                        fireclickdetector(workspace.Map["Haunted Castle"].Tablet.Segment10:FindFirstChild("ClickDetector"))
                                    end
                                until v1188 == v1189

                                while true do
                                    wait()
                                    fireclickdetector(workspace.Map["Haunted Castle"].Tablet.Segment2:FindFirstChild("ClickDetector"))
                                    fireclickdetector(workspace.Map["Haunted Castle"].Tablet.Segment5:FindFirstChild("ClickDetector"))
                                    fireclickdetector(workspace.Map["Haunted Castle"].Tablet.Segment6:FindFirstChild("ClickDetector"))
                                    fireclickdetector(workspace.Map["Haunted Castle"].Tablet.Segment8:FindFirstChild("ClickDetector"))
                                    fireclickdetector(workspace.Map["Haunted Castle"].Tablet.Segment9:FindFirstChild("ClickDetector"))

                                    if workspace.Map["Haunted Castle"].Tablet.Segment2.Line.Rotation.Z == 0 or workspace.Map["Haunted Castle"].Tablet.Segment5.Line.Rotation.Z == 0 or workspace.Map["Haunted Castle"].Tablet.Segment6.Line.Rotation.Z == 0 then
                                        break
                                    end

                                    if not (workspace.Map["Haunted Castle"].Tablet.Segment8.Line.Rotation.Z == 0 or workspace.Map["Haunted Castle"].Tablet.Segment9.Line.Rotation.Z == 0) then
                                        continue
                                    end

                                    break
                                end
                            elseif replicated.Remotes.CommF_:InvokeServer("GuitarPuzzleProgress", "Check").Pipes == false then
                                Quest1 = false
                                Quest2 = false
                                Quest3 = false
                                Quest4 = true
                                _tp(workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model.Part3.CFrame)
                                fireclickdetector(workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model.Part3.ClickDetector)
                                _tp(workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model.Part4.CFrame)
                                fireclickdetector(workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model.Part4.ClickDetector)
                                fireclickdetector(workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model.Part4.ClickDetector)
                                fireclickdetector(workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model.Part4.ClickDetector)
                                _tp(workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model.Part6.CFrame)
                                fireclickdetector(workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model.Part6.ClickDetector)
                                fireclickdetector(workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model.Part6.ClickDetector)
                                _tp(workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model.Part8.CFrame)
                                fireclickdetector(workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model.Part8.ClickDetector)
                                _tp(workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model.Part10.CFrame)
                                fireclickdetector(workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model.Part10.ClickDetector)
                                fireclickdetector(workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model.Part10.ClickDetector)
                                fireclickdetector(workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model.Part10.ClickDetector)
                            end
                        end
                    end
                until true

                if v1171 then
                    InvokeServer3(v1173, v1175, v1176, true)
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            pcall(function()
                local AutoMatSoul = _G.AutoMatSoul
                local v1191 = false
                local v1192 = false
                local v1193
                local InvokeServer4
                local v1195

                repeat
                    if not (not AutoMatSoul or not (GetWP("Skull Guitar") == false)) then
                        if 500 <= GetM("Bones") and (250 <= GetM("Ectoplasm") and 1 <= GetM("Dark Fragment")) then
                            replicated.Remotes.CommF_:InvokeServer("soulGuitarBuy", true)
                        elseif not (GetM("Ectoplasm") <= 250) then
                            if GetM("Dark Fragment") < 1 then
                                if not _G.AutoMatSoul or not World2 then
                                    replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
                                else
                                    local v1196 = GetConnectionEnemies("Darkbeard")

                                    if not v1196 then
                                        _tp(CFrame.new(3798.4575195313, 13.826690673828, -3399.806640625))
                                    else
                                        while true do
                                            task.wait()
                                            Attack.Kill(v1196, _G.AutoMatSoul)

                                            if not _G.AutoMatSoul or v1196.Humanoid.Health <= 0 then
                                                break
                                            end

                                            if v1196.Parent then
                                                continue
                                            end

                                            break
                                        end
                                    end
                                end

                                v1191 = true
                                break
                            end

                            if GetM("Bones") <= 500 then
                                if not _G.AutoMatSoul or not World3 then
                                    local CommF10 = replicated.Remotes.CommF_
                                    v1193 = CommF10
                                    InvokeServer4 = CommF10.InvokeServer
                                    v1195 = "TravelZou"
                                    InvokeServer4(CommF10, "TravelZou")
                                else
                                    local v1198 = GetConnectionEnemies({"Reborn Skeleton", "Living Zombie", "Demonic Soul", "Posessed Mummy"})

                                    if not v1198 then
                                        _tp(CFrame.new(-9504.8564453125, 172.14292907714844, 6057.259765625))
                                    else
                                        repeat
                                            task.wait()
                                            Attack.Kill(v1198, _G.AutoMatSoul)

                                            if not _G.AutoMatSoul or v1198.Humanoid.Health <= 0 or not v1198.Parent then
                                                break
                                            end
                                        until v1198.Humanoid.Health <= 0
                                    end
                                end
                            end
                        else
                            if not _G.AutoMatSoul or not World2 then
                                local CommF11 = replicated.Remotes.CommF_
                                v1193 = CommF11
                                InvokeServer4 = CommF11.InvokeServer
                                v1195 = "TravelDressrosa"
                                v1192 = true
                                break
                            end

                            local v1200 = GetConnectionEnemies({"Ship Deckhand", "Ship Engineer", "Ship Steward", "Ship Officer", "Arctic Warrior"})

                            if not v1200 then
                                replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(923.21252441406, 126.9760055542, 32852.83203125))
                            else
                                repeat
                                    task.wait()
                                    Attack.Kill(v1200, _G.AutoMatSoul)

                                    if not _G.AutoMatSoul or not v1200.Parent then
                                        break
                                    end
                                until v1200.Humanoid.Health <= 0
                            end
                        end
                    end
                until true

                if v1191 and not GetConnectionEnemies("Darkbeard") then
                    Hop()
                end

                if v1192 then
                    InvokeServer4(v1193, v1195)
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            pcall(function()
                if _G.CDK then
                    if 3 < tick() - (getgenv().LastCDKBossKick or 0) then
                        getgenv().LastCDKBossKick = tick()
                        replicated.Remotes.CommF_:InvokeServer("CDKQuest", "Progress", "Good")
                        replicated.Remotes.CommF_:InvokeServer("CDKQuest", "Progress", "Evil")
                        replicated.Remotes.CommF_:InvokeServer("CDKQuest", "StartTrial", "Boss")
                    end

                    local v1201 = GetConnectionEnemies("Cursed Skeleton Boss")

                    if not v1201 then
                        _tp(CFrame.new(-12318.193359375, 601.9518432617188, -6538.662109375))
                        wait(0.5)
                        _tp(workspace.Map.Turtle.Cursed.BossDoor.CFrame)
                    else
                        local v1202
                        local v1203

                        repeat
                            wait()
                            local v1204 = false

                            if not plr.Character:FindFirstChild("Yama") and not plr.Backpack.FindFirstChild(plr.Backpack, "Yama") then
                                if not (not plr.Character:FindFirstChild("Tushita") and not plr.Backpack.FindFirstChild(plr.Backpack, "Tushita")) then
                                    v1202 = EquipWeapon
                                    v1203 = "Tushita"
                                    EquipWeapon("Tushita")
                                end
                            else
                                v1202 = EquipWeapon
                                v1203 = "Yama"
                                v1204 = true
                            end

                            if v1204 then
                                v1202(v1203)
                            end

                            _tp(v1201.HumanoidRootPart.CFrame * CFrame.new(0, 20, 0))
                        until not _G.CDK or not v1201.Parent or v1201.Humanoid.Health <= 0
                    end
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait() then
                break
            end

            pcall(function()
                if not (not _G.CDK_YM or not CDKEnsureDoor()) then
                    if CDKProgress().Finished == nil then
                        replicated.Remotes.CommF_:InvokeServer("CDKQuest", "StartTrial", "Evil")
                        replicated.Remotes.CommF_:InvokeServer("CDKQuest", "StartTrial", "Evil")
                    elseif CDKProgress().Finished == false then
                        if tonumber(CDKProgress().Evil) == -3 then
                            QuestYama_1 = true
                            QuestYama_2 = false
                            QuestYama_3 = false

                            repeat
                                task.wait()

                                if not workspace.Enemies:FindFirstChild("Forest Pirate") then
                                    _tp(CFrame.new(-13223.521484375, 428.1938171386719, -7766.06787109375))
                                elseif GetConnectionEnemies("Forest Pirate") then
                                    _tp(workspace.Enemies:FindFirstChild("Forest Pirate").HumanoidRootPart.CFrame)
                                end
                            until tonumber(CDKProgress().Evil) == 1 or not _G.CDK_YM
                        elseif tonumber(CDKProgress().Evil) == -4 then
                            QuestYama_1 = false
                            QuestYama_2 = true
                            QuestYama_3 = false

                            for v1205, child44 in pairs(game:GetService("Players").LocalPlayer.QuestHaze:GetChildren()) do
                                for key22, value45 in pairs(PosMsList) do
                                    if not (not string.find(key22, child44.Name) or not (0 < child44.Value)) then
                                        if not ((value45.Position - Root.Position).Magnitude <= 1000) or not workspace.Enemies.FindFirstChild(workspace.Enemies, key22) then
                                            _tp(value45)
                                        else
                                            for v1209, child45 in pairs(workspace.Enemies:GetChildren()) do
                                                if not (not child45:FindFirstChild("HumanoidRootPart") or not child45:FindFirstChild("Humanoid") or not (0 < child45:FindFirstChild("Humanoid").Health) or not child45:FindFirstChild("HazeESP")) then
                                                    repeat
                                                        wait()
                                                        Attack.Kill(child45, _G.CDK_YM)

                                                        if not _G.CDK_YM or tonumber(CDKProgress().Evil) == 2 or not child45:FindFirstChild("HazeESP") then
                                                            break
                                                        end
                                                    until child45.Humanoid.Health <= 0
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        elseif tonumber(CDKProgress().Evil) == -5 then
                            QuestYama_1 = false
                            QuestYama_2 = false
                            QuestYama_3 = true

                            if not (not workspace.Map:FindFirstChild("HellDimension") or not ((Root.Position - workspace.Map.HellDimension.Spawn.Position).Magnitude <= 1000)) then
                                for v1211, child46 in pairs(workspace.Map.HellDimension.Exit:GetChildren()) do
                                    if tonumber(v1211) == 2 then
                                        while true do
                                            task.wait()
                                            Root.CFrame = workspace.Map.HellDimension.Exit.CFrame

                                            if not _G.CDK_YM then
                                                break
                                            end

                                            if not (tonumber(CDKProgress().Evil) == 3) then
                                                continue
                                            end

                                            break
                                        end
                                    end
                                end

                                EquipWeapon(_G.SelectWeapon)

                                if tonumber(CDKProgress().Evil) ~= 3 then
                                    repeat
                                        task.wait()

                                        repeat
                                            task.wait()
                                            _tp(workspace.Map.HellDimension.Torch1.Particles.CFrame)

                                            for v1213, descendant3 in pairs(workspace.Map.HellDimension:GetDescendants()) do
                                                if descendant3:IsA("ProximityPrompt") then
                                                    fireproximityprompt(descendant3)
                                                end
                                            end
                                        until (workspace.Map.HellDimension.Torch1.Particles.Position - Root.Position).Magnitude < 5

                                        wait(2)
                                        _G.T1Yama = true
                                    until not _G.CDK_YM or _G.T1Yama or tonumber(CDKProgress().Evil) == 3

                                    repeat
                                        task.wait()

                                        repeat
                                            task.wait()
                                            _tp(workspace.Map.HellDimension.Torch2.Particles.CFrame)

                                            for v1215, descendant4 in pairs(workspace.Map.HellDimension:GetDescendants()) do
                                                if descendant4:IsA("ProximityPrompt") then
                                                    fireproximityprompt(descendant4)
                                                end
                                            end
                                        until (workspace.Map.HellDimension.Torch2.Particles.Position - Root.Position).Magnitude < 5

                                        wait(2)
                                        _G.T2Yama = true
                                    until not (not _G.T2Yama and _G.CDK_YM ~= false and tonumber(CDKProgress().Evil) ~= 3)

                                    repeat
                                        wait()

                                        repeat
                                            task.wait()
                                            _tp(workspace.Map.HellDimension.Torch3.Particles.CFrame)

                                            for v1217, descendant5 in pairs(workspace.Map.HellDimension:GetDescendants()) do
                                                if descendant5:IsA("ProximityPrompt") then
                                                    fireproximityprompt(descendant5)
                                                end
                                            end
                                        until (workspace.Map.HellDimension.Torch3.Particles.Position - Root.Position).Magnitude < 5

                                        wait(2)
                                        _G.T3Yama = true
                                    until not (not _G.T3Yama and _G.CDK_YM ~= false and tonumber(CDKProgress().Evil) ~= 3)
                                end

                                for v1219, child47 in pairs(workspace.Enemies:GetChildren()) do
                                    if not (not ((child47:FindFirstChild("HumanoidRootPart").Position - workspace.Map.HellDimension.Spawn.Position).Magnitude <= 300) or not child47:FindFirstChild("HumanoidRootPart") or not child47:FindFirstChild("Humanoid") or not (0 < child47:FindFirstChild("Humanoid").Health)) then
                                        while true do
                                            task.wait()
                                            Attack.Kill(child47, _G.CDK_YM)

                                            if not _G.CDK_YM or child47.Humanoid.Health <= 0 or not child47.Parent then
                                                break
                                            end

                                            if not (tonumber(CDKProgress().Evil) == 3) then
                                                continue
                                            end

                                            break
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end)
        end
    end)
    spawn(function()
        if not wait() then
            return 
        end

        repeat
            pcall(function()
                local CDKYM = _G.CDK_YM
                local v1222 = false
                local v1223
                local v1224

                repeat
                    if not (not CDKYM or not (tonumber(CDKProgress().Evil) == -5) or not (not workspace.Map.FindFirstChild(workspace.Map, "HellDimension") or 1000 < (Root.Position - workspace.Map.HellDimension.Spawn.Position).Magnitude)) then
                        local v1225 = GetConnectionEnemies("Soul Reaper")

                        if not v1225 then
                            if not (not plr.Backpack:FindFirstChild("Hallow Essence") and not plr.Character.FindFirstChild(plr.Character, "Hallow Essence")) then
                                repeat
                                    _tp(CFrame.new(-8932.322265625, 146.83154296875, 6062.55078125))
                                    task.wait()
                                until (CFrame.new(-8932.322265625, 146.83154296875, 6062.55078125).Position - Root.Position).Magnitude <= 8

                                v1223 = EquipWeapon
                                v1224 = "Hallow Essence"
                                v1222 = true
                                break
                            end

                            if not replicated:FindFirstChild("Soul Reaper") or not (0 < replicated:FindFirstChild("Soul Reaper").Humanoid.Health) then
                                if replicated.Remotes.CommF_:InvokeServer("Bones", "Check") < 50 and not workspace.Enemies.FindFirstChild(workspace.Enemies, "Soul Reaper") and (not replicated:FindFirstChild("Soul Reaper") and not workspace.Map.FindFirstChild(workspace.Map, "HellDimension")) then
                                    if not workspace.Enemies:FindFirstChild("Reborn Skeleton") and not workspace.Enemies.FindFirstChild(workspace.Enemies, "Living Zombie") and (not workspace.Enemies.FindFirstChild(workspace.Enemies, "Demonic Soul") and not workspace.Enemies.FindFirstChild(workspace.Enemies, "Posessed Mummy")) then
                                        _tp(CFrame.new(-9515.2255859375, 164.0062255859375, 5785.38330078125))
                                    else
                                        for v1226, child48 in pairs(workspace.Enemies:GetChildren()) do
                                            if (child48.Name == "Reborn Skeleton" or child48.Name == "Living Zombie" or child48.Name == "Demonic Soul" or child48.Name == "Posessed Mummy") and child48:FindFirstChild("HumanoidRootPart") and not (not child48:FindFirstChild("Humanoid") or not (0 < child48:FindFirstChild("Humanoid").Health)) then
                                                repeat
                                                    task.wait()
                                                    Attack.Kill(child48, _G.CDK_YM)

                                                    if not _G.CDK_YM then
                                                        break
                                                    end
                                                until not (not (child48.Humanoid.Health <= 0) and child48.Parent)
                                            end
                                        end
                                    end
                                else
                                    replicated.Remotes.CommF_:InvokeServer("Bones", "Buy", 1, 1)
                                end
                            else
                                v1223 = _tp
                                v1224 = replicated:FindFirstChild("Soul Reaper").HumanoidRootPart.CFrame
                                _tp(v1224)
                            end
                        else
                            repeat
                                task.wait()
                                _tp(v1225.HumanoidRootPart.CFrame)

                                if not (not (v1225.Humanoid.Health <= 0) and _G.CDK_YM and v1225.Parent and tonumber(CDKProgress().Evil) ~= 3) then
                                    break
                                end
                            until not (not workspace.Map:FindFirstChild("HellDimension") or not ((Root.Position - workspace.Map.HellDimension.Spawn.Position).Magnitude <= 1000))
                        end
                    end
                until true

                if v1222 then
                    v1223(v1224)
                end
            end)
        until not wait()
    end)
    spawn(function()
        while true do
            if not wait() then
                break
            end

            pcall(function()
                local CDKTS = _G.CDK_TS
                local v1229 = false
                local v1230
                local v1231
                local v1232

                repeat
                    if not (not CDKTS or not CDKEnsureDoor()) then
                        if CDKProgress().Finished == v1230 then
                            replicated.Remotes.CommF_:InvokeServer("CDKQuest", "StartTrial", "Good")
                        elseif CDKProgress().Finished == false then
                            if tonumber(CDKProgress().Good) == -3 then
                                QuestTushita_1 = true
                                QuestTushita_2 = false
                                QuestTushita_3 = false

                                while true do
                                    wait()
                                    _tp(CFrame.new(-4602.5107421875, 16.446542739868164, -2880.998046875))

                                    if not (not ((CFrame.new(-4602.5107421875, 16.446542739868164, -2880.998046875).Position - game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 3) and _G.CDK_TS) then
                                        break
                                    end

                                    if not (tonumber(CDKProgress().Good) == 1) then
                                        continue
                                    end

                                    break
                                end

                                if (CFrame.new(-4602.5107421875, 16.446542739868164, -2880.998046875).Position - game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 10 then
                                    wait(0.7)
                                    replicated.Remotes.CommF_:InvokeServer("CDKQuest", "BoatQuest", workspace.NPCs:FindFirstChild("Luxury Boat Dealer"), "Check")
                                    wait(0.5)
                                    replicated.Remotes.CommF_:InvokeServer("CDKQuest", "BoatQuest", workspace.NPCs:FindFirstChild("Luxury Boat Dealer"))
                                end

                                wait(1)

                                while true do
                                    wait()
                                    _tp(CFrame.new(4001.185302734375, 10.089399337768555, -2654.86328125))

                                    if not (not ((CFrame.new(4001.185302734375, 10.089399337768555, -2654.86328125).Position - game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 3) and _G.CDK_TS) then
                                        break
                                    end

                                    if not (tonumber(CDKProgress().Good) == 1) then
                                        continue
                                    end

                                    break
                                end

                                if (CFrame.new(4001.185302734375, 10.089399337768555, -2654.86328125).Position - game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 10 then
                                    wait(0.7)
                                    replicated.Remotes.CommF_:InvokeServer("CDKQuest", "BoatQuest", workspace.NPCs:FindFirstChild("Luxury Boat Dealer"), "Check")
                                    wait(0.5)
                                    replicated.Remotes.CommF_:InvokeServer("CDKQuest", "BoatQuest", workspace.NPCs:FindFirstChild("Luxury Boat Dealer"))
                                end

                                wait(1)

                                while true do
                                    wait()
                                    _tp(CFrame.new(-9530.763671875, 7.245208740234375, -8375.5087890625))

                                    if not (not ((CFrame.new(-9530.763671875, 7.245208740234375, -8375.5087890625).Position - game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 3) and _G.CDK_TS) then
                                        break
                                    end

                                    if not (tonumber(CDKProgress().Good) == 1) then
                                        continue
                                    end

                                    break
                                end

                                if (CFrame.new(-9530.763671875, 7.245208740234375, -8375.5087890625).Position - game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 10 then
                                    wait(0.7)
                                    replicated.Remotes.CommF_:InvokeServer("CDKQuest", "BoatQuest", workspace.NPCs:FindFirstChild("Luxury Boat Dealer"), "Check")
                                    wait(0.5)
                                    replicated.Remotes.CommF_:InvokeServer("CDKQuest", "BoatQuest", workspace.NPCs:FindFirstChild("Luxury Boat Dealer"))
                                end

                                v1231 = wait
                                v1232 = 1
                                wait(1)
                            elseif tonumber(CDKProgress().Good) == -4 then
                                QuestTushita_1 = false
                                QuestTushita_2 = true
                                QuestTushita_3 = false

                                while true do
                                    wait()
                                    _G.AutoRaidCastle = true

                                    if not _G.CDK_TS then
                                        break
                                    end

                                    if not (tonumber(CDKProgress().Good) == 2) then
                                        continue
                                    end

                                    break
                                end

                                _G.AutoRaidCastle = false
                            elseif tonumber(CDKProgress().Good) == -5 then
                                QuestTushita_1 = false
                                QuestTushita_2 = false
                                QuestTushita_3 = true

                                if not workspace.Enemies:FindFirstChild("Cake Queen") then
                                    if not (not replicated:FindFirstChild("Cake Queen") or not (0 < replicated:FindFirstChild("Cake Queen").Humanoid.Health)) then
                                        v1231 = _tp
                                        v1232 = replicated:FindFirstChild("Cake Queen").HumanoidRootPart.CFrame * CFrame.new(0, 30, 0)
                                        v1229 = true
                                        break
                                    end

                                    if (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - workspace.Map.HeavenlyDimension.Spawn.Position).Magnitude <= 1000 then
                                        for v1233, child49 in pairs(workspace.Map.HeavenlyDimension.Exit:GetChildren()) do
                                            Ex = v1233
                                        end

                                        if Ex == 2 then
                                            while true do
                                                wait()
                                                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = workspace.Map.HeavenlyDimension.Exit.CFrame

                                                if not _G.CDK_TS then
                                                    break
                                                end

                                                if not (tonumber(CDKProgress().Good) == 3) then
                                                    continue
                                                end

                                                break
                                            end
                                        end

                                        repeat
                                            wait()

                                            repeat
                                                wait()
                                                _tp(CFrame.new(-22529.6171875, 5275.77392578125, 3873.5712890625))

                                                for v1235, descendant6 in pairs(workspace.Map.HeavenlyDimension:GetDescendants()) do
                                                    if descendant6:IsA("ProximityPrompt") then
                                                        fireproximityprompt(descendant6)
                                                    end
                                                end
                                            until (CFrame.new(-22529.6171875, 5275.77392578125, 3873.5712890625).Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude < 5

                                            wait(2)
                                            _G.DoneT1 = true
                                        until not _G.CDK_TS or _G.DoneT1

                                        repeat
                                            wait()

                                            repeat
                                                wait()
                                                _tp(CFrame.new(-22637.291015625, 5281.365234375, 3749.28857421875))

                                                for v1237, descendant7 in pairs(workspace.Map.HeavenlyDimension:GetDescendants()) do
                                                    if descendant7:IsA("ProximityPrompt") then
                                                        fireproximityprompt(descendant7)
                                                    end
                                                end
                                            until (CFrame.new(-22637.291015625, 5281.365234375, 3749.28857421875).Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude < 5

                                            wait(2)
                                            _G.DoneT2 = true
                                        until not (not _G.DoneT2 and _G.CDK_TS ~= false)

                                        repeat
                                            wait()

                                            repeat
                                                task.wait()
                                                _tp(CFrame.new(-22791.14453125, 5277.16552734375, 3764.570068359375))

                                                for v1239, descendant8 in pairs(workspace.Map.HeavenlyDimension:GetDescendants()) do
                                                    if descendant8:IsA("ProximityPrompt") then
                                                        fireproximityprompt(descendant8)
                                                    end
                                                end
                                            until (CFrame.new(-22791.14453125, 5277.16552734375, 3764.570068359375).Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude < 5

                                            wait(2)
                                            _G.DoneT3 = true
                                        until not (not _G.DoneT3 and _G.CDK_TS ~= false)

                                        for v1241, child50 in pairs(workspace.Enemies:GetChildren()) do
                                            if not (not ((child50:FindFirstChild("HumanoidRootPart").Position - CFrame.new(-22695.7012, 5270.93652, 3814.42847, 0.11794927, 3.32185834e-08, 0.99301964, -8.73070718e-08, 1, -2.30819008e-08, -0.99301964, -8.3975138e-08, 0.11794927).Position).Magnitude <= 300) or not child50:FindFirstChild("HumanoidRootPart") or not child50:FindFirstChild("Humanoid") or not (0 < child50:FindFirstChild("Humanoid").Health)) then
                                                while true do
                                                    wait()
                                                    Attack.Kill(child50, _G.CDK_TS)

                                                    if not _G.CDK_TS or child50.Humanoid.Health <= 0 then
                                                        break
                                                    end

                                                    if child50.Parent then
                                                        continue
                                                    end

                                                    break
                                                end
                                            end
                                        end
                                    end
                                else
                                    for v1243, child51 in pairs(workspace.Enemies:GetChildren()) do
                                        if child51.Name == "Cake Queen" and child51:FindFirstChild("Humanoid") and child51:FindFirstChild("HumanoidRootPart") and 0 < child51.Humanoid.Health then
                                            while true do
                                                wait()
                                                Attack.Kill(child51, _G.CDK_TS)

                                                if not _G.CDK_TS or not child51.Parent or child51.Humanoid.Health <= 0 then
                                                    break
                                                end

                                                if not (tonumber(CDKProgress().Good) == 3) then
                                                    continue
                                                end

                                                break
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                until true

                if v1229 then
                    v1231(v1232)
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                return 
            end

            if not _G.Tp_LgS then
                continue
            end

            pcall(function()
                do
                    local v1245 = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")

                    if not v1245 then
                        return 
                    end

                    local v1246 = false
                    local v1247
                    local v1248
                    local v1249

                    for index24, value46 in ipairs({workspace:FindFirstChild("NPCs"), replicated:FindFirstChild("NPCs")}) do
                        v1247 = value46

                        if not value46 then
                            continue
                        end

                        v1248 = value46
                        local v1252
                        local v1253
                        v1252, v1253, v1248 = ipairs(value46:GetChildren())
                        local v1254 = 1240

                        for v1255, v1256 in v1252, v1253, v1248 do
                            v1248 = v1256

                            if not string.find(v1256.Name, "Legendary Sword Dealer", 1, true) then
                                continue
                            end

                            local function v1257()
                                return v1248:GetPivot()
                            end

                            local v1258
                            v1258, v1249 = pcall(v1257)

                            if v1258 then
                                v1254 = 1320
                                break
                            end
                        end

                        if not (v1254 == 1240) then
                            v1246 = true
                            break
                        end
                    end

                    if not v1246 then
                        return 
                    end

                    local Magnitude11 = (v1249.Position - v1245.Position).Magnitude
                    local v1260
                    local v1261
                    local v1262
                    local v1263
                    local v1264
                    local v1265

                    while true do
                        local v1266 = v1249
                        local v1267 = Magnitude11

                        while true do
                            local v1268
                            v1268, v1262, v1263 = v1261()

                            if v1268 then
                                v1248 = v1263

                                if not string.find(v1263.Name, "Legendary Sword Dealer", 1, true) then
                                    continue
                                end

                                local function v1269()
                                    return v1248:GetPivot()
                                end

                                local v1270
                                v1270, v1249 = pcall(v1269)

                                if v1270 then
                                    Magnitude11 = (v1249.Position - v1245.Position).Magnitude

                                    if not v1267 or Magnitude11 < v1267 then
                                        break
                                    end
                                end
                            else
                                while true do
                                    local v1271
                                    v1271, v1264, v1265 = v1260()

                                    if v1271 then
                                        v1247 = v1265

                                        if not v1265 then
                                            continue
                                        end

                                        break
                                    end

                                    if v1266 then
                                        _tp(v1266)
                                    end

                                    return 
                                end

                                v1248 = v1247
                                local v1272
                                local v1273
                                v1272, v1273, v1248 = ipairs(v1247:GetChildren())
                                v1261 = coroutine.wrap(function(v1274, v1275, v1276)
                                    coroutine.yield()

                                    for v1277, v1278 in v1274, v1275, v1276 do
                                        coroutine.yield(true, v1277, v1278)
                                    end
                                end)
                                v1261(v1272, v1273, v1248)
                            end
                        end
                    end
                end
            end)
            break
        end

        while true do
            if not wait(0.1) then
                break
            end

            if not _G.Tp_LgS then
                continue
            end

            pcall(function()
                do
                    local v1279 = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")

                    if not v1279 then
                        return 
                    end

                    local v1280 = false
                    local v1281
                    local v1282
                    local v1283

                    for index25, value47 in ipairs({workspace:FindFirstChild("NPCs"), replicated:FindFirstChild("NPCs")}) do
                        v1281 = value47

                        if not value47 then
                            continue
                        end

                        v1282 = value47
                        local v1286
                        local v1287
                        v1286, v1287, v1282 = ipairs(value47:GetChildren())
                        local v1288 = 1240

                        for v1289, v1290 in v1286, v1287, v1282 do
                            v1282 = v1290

                            if not string.find(v1290.Name, "Legendary Sword Dealer", 1, true) then
                                continue
                            end

                            local function v1291()
                                return v1282:GetPivot()
                            end

                            local v1292
                            v1292, v1283 = pcall(v1291)

                            if v1292 then
                                v1288 = 1320
                                break
                            end
                        end

                        if not (v1288 == 1240) then
                            v1280 = true
                            break
                        end
                    end

                    if not v1280 then
                        return 
                    end

                    local Magnitude12 = (v1283.Position - v1279.Position).Magnitude
                    local v1294
                    local v1295
                    local v1296
                    local v1297
                    local v1298
                    local v1299

                    while true do
                        local v1300 = v1283
                        local v1301 = Magnitude12

                        while true do
                            local v1302
                            v1302, v1296, v1297 = v1295()

                            if v1302 then
                                v1282 = v1297

                                if not string.find(v1297.Name, "Legendary Sword Dealer", 1, true) then
                                    continue
                                end

                                local function v1303()
                                    return v1282:GetPivot()
                                end

                                local v1304
                                v1304, v1283 = pcall(v1303)

                                if v1304 then
                                    Magnitude12 = (v1283.Position - v1279.Position).Magnitude

                                    if not v1301 or Magnitude12 < v1301 then
                                        break
                                    end
                                end
                            else
                                while true do
                                    local v1305
                                    v1305, v1298, v1299 = v1294()

                                    if v1305 then
                                        v1281 = v1299

                                        if not v1299 then
                                            continue
                                        end

                                        break
                                    end

                                    if v1300 then
                                        _tp(v1300)
                                    end

                                    return 
                                end

                                v1282 = v1281
                                local v1306
                                local v1307
                                v1306, v1307, v1282 = ipairs(v1281:GetChildren())
                                v1295 = coroutine.wrap(function(v1308, v1309, v1310)
                                    coroutine.yield()

                                    for v1311, v1312 in v1308, v1309, v1310 do
                                        coroutine.yield(true, v1311, v1312)
                                    end
                                end)
                                v1295(v1306, v1307, v1282)
                            end
                        end
                    end
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            if not _G.AutoPole then
                continue
            end

            pcall(function()
                local v1313 = GetConnectionEnemies("Thunder God")

                if not v1313 then
                    _tp(CFrame.new(-7994.984375, 5761.025390625, -2088.6479492188))
                else
                    repeat
                        task.wait()
                        Attack.Kill(v1313, _G.AutoPole)

                        if not _G.AutoPole or not v1313.Parent then
                            break
                        end
                    until v1313.Humanoid.Health <= 0
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            pcall(function()
                local v1314 = false
                local v1315 = false
                local v1316 = false

                if not _G.AutoPoleV2 then
                    v1314 = true
                else
                    if not GetBP("Pole (1st Form)") then
                        replicated.Remotes.CommF_:InvokeServer("LoadItem", "Pole (1st Form)")
                    end

                    if not GetBP("Pole (2nd Form)") then
                        replicated.Remotes.CommF_:InvokeServer("LoadItem", "Pole (2nd Form)")
                    end

                    if not GetBP("Pole (1st Form)") or not (GetBP("Pole (1st Form)").Level.Value <= 179) then
                        if not (not GetBP("Pole (1st Form)") or not (180 <= GetBP("Pole (1st Form)").Level.Value)) then
                            _G.Level = false
                        end
                    else
                        _G.Level = true
                    end

                    v1315 = true
                end

                if v1315 then
                    repeat
                        if GetBP("Rumble Fruit") then
                            local Z = GetBP("Rumble Fruit").AwakenedMoves:FindFirstChild("Z")

                            repeat
                                if not Z then
                                    break
                                end

                                if not GetBP("Rumble Fruit").AwakenedMoves:FindFirstChild("X") then
                                    break
                                end

                                if not GetBP("Rumble Fruit").AwakenedMoves:FindFirstChild("C") then
                                    break
                                end

                                if not GetBP("Rumble Fruit").AwakenedMoves:FindFirstChild("V") then
                                    break
                                end

                                if not GetBP("Rumble Fruit").AwakenedMoves:FindFirstChild("F") then
                                    break
                                end

                                _G.SelectChip = nil
                                _G.Raiding = false
                                _G.Auto_Awakener = false

                                if not (5000 <= plr.Data.Fragments.Value) then
                                    v1314 = true
                                    break
                                end

                                replicated.Remotes.CommF_:InvokeServer("Thunder God", "Talk")
                                wait(0.1)
                                replicated.Remotes.CommF_:InvokeServer("Thunder God", "Sure")
                                v1314 = true
                            until true

                            if v1314 then
                                break
                            end

                            if not v1314 then
                                v1316 = true
                            end
                        end
                    until true
                end

                if v1316 and not (replicated.Remotes.CommF_:InvokeServer("Awakener", "Check") ~= nil and not (replicated.Remotes.CommF_.InvokeServer(replicated.Remotes.CommF_, "Awakener", "Check") == 0)) then
                    _G.SelectChip = "Rumble"
                    local response3 = replicated.Remotes.CommF_:InvokeServer("RaidsNpc", "Select", _G.SelectChip)

                    if response3 then
                        response3:Stop()
                    end

                    _G.Raiding = true
                    _G.Auto_Awakener = true
                end
            end)
        end
    end)
    spawn(function()
        if not wait(0.2) then
            return 
        end

        repeat
            pcall(function()
                if _G.AutoSaw then
                    local v1319 = GetConnectionEnemies("The Saw")

                    if not v1319 then
                        _tp(CFrame.new(-784.89715576172, 72.427383422852, 1603.5822753906))
                    else
                        repeat
                            task.wait()
                            Attack.Kill(v1319, _G.AutoSaw)

                            if _G.AutoSaw == false then
                                break
                            end
                        until v1319.Humanoid.Health <= 0
                    end
                end
            end)
            local v1320 = false

            while true do
                if not wait(0.2) then
                    break
                end

                v1320 = true
                break
            end
        until not v1320
    end)
    spawn(function()
        while true do
            if not wait(0.2) then
                break
            end

            pcall(function()
                local AutoSaber = _G.AutoSaber
                local v1322 = false
                local v1323 = false
                local v1324
                local v1325
                local v1326
                local v1327
                local v1328
                local v1329
                local v1330
                local v1331
                local v1332
                local v1333
                local v1334
                local v1335
                local v1336
                local v1337
                local v1338
                local v1339
                local InvokeServer5
                local v1341
                local v1342

                repeat
                    if not (not AutoSaber or not (200 <= plr.Data.Level.Value) or plr.Backpack.FindFirstChild(plr.Backpack, "Saber") or plr.Character.FindFirstChild(plr.Character, "Saber")) then
                        if workspace.Map.Jungle.Final.Part.Transparency == 0 then
                            if workspace.Map.Jungle.QuestPlates.Door.Transparency == 0 then
                                if not ((CFrame.new(-1612.55884, 36.9774132, 148.719543, 0.37091279, 3.0717151e-09, -0.928667724, 3.97099491e-08, 1, 1.91679348e-08, 0.928667724, -4.39869794e-08, 0.37091279).Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 100) then
                                    v1324 = _tp
                                    v1325 = CFrame.new
                                    v1326 = -1612.55884
                                    v1327 = 36.9774132
                                    v1328 = 148.719543
                                    v1329 = 0.37091279
                                    v1330 = 3.0717151e-09
                                    v1331 = -0.928667724
                                    v1332 = 3.97099491e-08
                                    v1333 = 1
                                    v1334 = 1.91679348e-08
                                    v1335 = 0.928667724
                                    v1336 = -4.39869794e-08
                                    v1337 = 0.37091279
                                    v1322 = true
                                    break
                                end

                                _tp(plr.Character.HumanoidRootPart.CFrame)
                                wait(0.5)
                                plr.Character.HumanoidRootPart.CFrame = workspace.Map.Jungle.QuestPlates.Plate1.Button.CFrame
                                wait(0.5)
                                plr.Character.HumanoidRootPart.CFrame = workspace.Map.Jungle.QuestPlates.Plate2.Button.CFrame
                                wait(0.5)
                                plr.Character.HumanoidRootPart.CFrame = workspace.Map.Jungle.QuestPlates.Plate3.Button.CFrame
                                wait(0.5)
                                plr.Character.HumanoidRootPart.CFrame = workspace.Map.Jungle.QuestPlates.Plate4.Button.CFrame
                                wait(0.5)
                                plr.Character.HumanoidRootPart.CFrame = workspace.Map.Jungle.QuestPlates.Plate5.Button.CFrame
                                wait(0.5)
                            else
                                if workspace.Map.Desert.Burn.Part.Transparency == 0 then
                                    if not plr.Backpack:FindFirstChild("Torch") and not plr.Character.FindFirstChild(plr.Character, "Torch") then
                                        v1324 = _tp
                                        v1325 = CFrame.new
                                        v1326 = -1610.00757
                                        v1327 = 11.5049858
                                        v1328 = 164.001587
                                        v1329 = 0.984807551
                                        v1330 = -0.167722285
                                        v1331 = -0.0449818149
                                        v1332 = 0.17364943
                                        v1333 = 0.951244235
                                        v1334 = 0.254912198
                                        v1335 = 3.42372805e-05
                                        v1336 = -0.258850515
                                        v1337 = 0.965917408
                                    else
                                        EquipWeapon("Torch")
                                        firetouchinterest(plr.Character.Torch.Handle, workspace.Map.Desert.Burn.Fire, 0)
                                        firetouchinterest(plr.Character.Torch.Handle, workspace.Map.Desert.Burn.Fire, 1)
                                        v1324 = _tp
                                        v1325 = CFrame.new
                                        v1326 = 1114.61475
                                        v1327 = 5.04679728
                                        v1328 = 4350.22803
                                        v1329 = -0.648466587
                                        v1330 = -1.28799094e-09
                                        v1331 = 0.761243105
                                        v1332 = -5.70652914e-10
                                        v1333 = 1
                                        v1334 = 1.20584542e-09
                                        v1335 = -0.761243105
                                        v1336 = 3.47544882e-10
                                        v1337 = -0.648466587
                                    end

                                    v1322 = true
                                    break
                                end

                                if not (replicated.Remotes.CommF_:InvokeServer("ProQuestProgress", "SickMan") == 0) then
                                    replicated.Remotes.CommF_:InvokeServer("ProQuestProgress", "GetCup")
                                    wait(0.5)
                                    EquipWeapon("Cup")
                                    wait(0.5)
                                    replicated.Remotes.CommF_:InvokeServer("ProQuestProgress", "FillCup", plr.Character.Cup)
                                    wait(0.1)
                                    local CommF12 = replicated.Remotes.CommF_
                                    v1339 = CommF12
                                    InvokeServer5 = CommF12.InvokeServer
                                    v1341 = "ProQuestProgress"
                                    v1342 = "SickMan"
                                    v1323 = true
                                    break
                                end

                                if replicated.Remotes.CommF_:InvokeServer("ProQuestProgress", "RichSon") == v1338 then
                                    local CommF13 = replicated.Remotes.CommF_
                                    v1339 = CommF13
                                    InvokeServer5 = CommF13.InvokeServer
                                    v1341 = "ProQuestProgress"
                                    v1342 = "RichSon"
                                    InvokeServer5(CommF13, "ProQuestProgress", "RichSon")
                                elseif replicated.Remotes.CommF_:InvokeServer("ProQuestProgress", "RichSon") == 0 then
                                    if not (not workspace.Enemies:FindFirstChild("Mob Leader") and not replicated:FindFirstChild("Mob Leader")) then
                                        _tp(CFrame.new(-2967.59521, -4.91089821, 5328.70703, 0.342208564, -0.0227849055, 0.939347804, 0.0251603816, 0.999569714, 0.0150796166, -0.939287126, 0.0184739735, 0.342634559))

                                        for v1345, child52 in pairs(workspace.Enemies:GetChildren()) do
                                            if child52.Name == "Mob Leader" and Attack.Alive(child52) then
                                                while true do
                                                    task.wait()
                                                    Attack.Kill(child52, _G.AutoSaber)

                                                    if child52.Humanoid.Health <= 0 then
                                                        break
                                                    end

                                                    if not (_G.AutoSaber == false) then
                                                        continue
                                                    end

                                                    break
                                                end
                                            end
                                        end
                                    end
                                elseif replicated.Remotes.CommF_:InvokeServer("ProQuestProgress", "RichSon") == 1 then
                                    replicated.Remotes.CommF_:InvokeServer("ProQuestProgress", "RichSon")
                                    EquipWeapon("Relic")
                                    v1324 = _tp
                                    v1325 = CFrame.new
                                    v1326 = -1404.91504
                                    v1327 = 29.9773273
                                    v1328 = 3.80598116
                                    v1329 = 0.876514494
                                    v1330 = 5.66906877e-09
                                    v1331 = 0.481375456
                                    v1332 = 2.53851997e-08
                                    v1333 = 1
                                    v1334 = -5.79995607e-08
                                    v1335 = -0.481375456
                                    v1336 = 6.30572643e-08
                                    v1337 = 0.876514494
                                    v1322 = true
                                end
                            end
                        else
                            if not workspace.Enemies:FindFirstChild("Saber Expert") and not replicated:FindFirstChild("Saber Expert") then
                                v1324 = _tp
                                v1325 = CFrame.new
                                v1326 = -1401.85046
                                v1327 = 29.9773273
                                v1328 = 8.81916237
                                v1329 = 0.85820812
                                v1330 = 8.76083845e-08
                                v1331 = 0.513301849
                                v1332 = -8.55007443e-08
                                v1333 = 1
                                v1334 = -2.77243419e-08
                                v1335 = -0.513301849
                                v1336 = -2.00944328e-08
                                v1337 = 0.85820812
                                v1322 = true
                                break
                            end

                            for v1347, child53 in pairs(workspace.Enemies:GetChildren()) do
                                if child53.Name == "Saber Expert" and Attack.Alive(child53) then
                                    while true do
                                        task.wait()
                                        Attack.Kill(child53, _G.AutoSaber)

                                        if child53.Humanoid.Health <= 0 then
                                            break
                                        end

                                        if not (_G.AutoSaber == false) then
                                            continue
                                        end

                                        break
                                    end

                                    if child53.Humanoid.Health <= 0 then
                                        replicated.Remotes.CommF_:InvokeServer("ProQuestProgress", "PlaceRelic")
                                    end
                                end
                            end
                        end
                    end
                until true

                if v1322 then
                    v1324(v1325(v1326, v1327, v1328, v1329, v1330, v1331, v1332, v1333, v1334, v1335, v1336, v1337))
                end

                if v1323 then
                    InvokeServer5(v1339, v1341, v1342)
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.2) then
                break
            end

            if not _G.AutoColShad then
                continue
            end

            pcall(function()
                local v1349 = GetConnectionEnemies("Cyborg")

                if not v1349 then
                    _tp(CFrame.new(6094.0249023438, 73.770050048828, 3825.7348632813))
                else
                    repeat
                        task.wait()
                        Attack.Kill(v1349, _G.AutoColShad)

                        if _G.AutoColShad == false or not v1349.Parent then
                            break
                        end
                    until v1349.Humanoid.Health <= 0
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not task.wait(0.1) then
                break
            end

            while true do
                pcall(function()
                    if _G.AutoGetUsoap then
                        for v1350, child54 in pairs(workspace.Characters:GetChildren()) do
                            if child54.Name ~= plr.Name and 0 < child54.Humanoid.Health and child54:FindFirstChild("HumanoidRootPart") and not (not child54.Parent or not ((Root.Position - child54.HumanoidRootPart.Position).Magnitude <= 230)) then
                                while true do
                                    task.wait()
                                    EquipWeapon(_G.SelectWeapon)
                                    _tp(child54.HumanoidRootPart.CFrame * CFrame.new(1, 1, 2))

                                    if _G.AutoGetUsoap == false or not (not (child54.Humanoid.Health <= 0) and child54.Parent) then
                                        break
                                    end

                                    if not (not child54:FindFirstChild("HumanoidRootPart") or not child54:FindFirstChild("Humanoid")) then
                                        continue
                                    end

                                    break
                                end
                            end
                        end
                    end
                end)

                if task.wait(0.1) then
                    continue
                end

                return 
            end
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            if _G.Greybeard then
                pcall(function()
                    if not GetWP("Bisento") then
                        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Bisento")
                    elseif GetWP("Bisento") then
                        replicated.Remotes.CommF_:InvokeServer("LoadItem", "Bisento")
                        local v1352 = GetConnectionEnemies("Greybeard")

                        if not v1352 then
                            _tp(CFrame.new(-5023.38330078125, 28.65203285217285, 4332.3818359375))
                        else
                            repeat
                                wait()
                                Attack.Kill(v1352, _G.Greybeard)

                                if _G.Greybeard == false or not v1352.Parent then
                                    break
                                end
                            until v1352.Humanoid.Health <= 0
                        end
                    end
                end)
            end
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            if not _G.WardenBoss then
                continue
            end

            pcall(function()
                local v1353 = GetConnectionEnemies("Chief Warden")

                if not v1353 then
                    _tp(CFrame.new(5206.92578, 0.997753382, 814.976746, 0.342041343, -0.00062915677, 0.939684749, 0.00191645394, 0.999998152, -2.80422337e-05, -0.939682961, 0.00181045406, 0.342041939))
                else
                    repeat
                        wait()
                        Attack.Kill(v1353, _G.WardenBoss)

                        if _G.WardenBoss == false or not v1353.Parent then
                            break
                        end
                    until v1353.Humanoid.Health <= 0
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            if not _G.MarinesCoat then
                continue
            end

            pcall(function()
                local v1354 = GetConnectionEnemies("Vice Admiral")

                if not v1354 then
                    _tp(CFrame.new(-5006.5454101563, 88.032081604004, 4353.162109375))
                else
                    repeat
                        wait()
                        Attack.Kill(v1354, _G.MarinesCoat)

                        if _G.MarinesCoat == false or not v1354.Parent then
                            break
                        end
                    until v1354.Humanoid.Health <= 0
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            if not _G.SwanCoat then
                continue
            end

            pcall(function()
                local v1355 = GetConnectionEnemies("Swan")

                if not v1355 then
                    _tp(CFrame.new(5325.09619, 7.03906584, 719.570679, -0.309060812, 0, 0.951042235, 0, 1, 0, -0.951042235, 0, -0.309060812))
                else
                    repeat
                        wait()
                        Attack.Kill(v1355, _G.SwanCoat)

                        if _G.SwanCoat == false or not v1355.Parent then
                            break
                        end
                    until v1355.Humanoid.Health <= 0
                end
            end)
        end
    end)
    spawn(function()
        pcall(function()
            while true do
                if not wait(0.1) then
                    break
                end

                if not _G.IceBossRen then
                    continue
                end

                local v1356 = GetConnectionEnemies("Awakened Ice Admiral")

                if not v1356 then
                    _tp(CFrame.new(5668.9780273438, 28.519989013672, -6483.3520507813))
                    continue
                end

                repeat
                    task.wait()
                    Attack.Kill(v1356, _G.IceBossRen)

                    if _G.IceBossRen == false or not v1356.Parent then
                        break
                    end
                until v1356.Humanoid.Health <= 0
            end
        end)
    end)
    spawn(function()
        if wait(0.1) then
            repeat
                pcall(function()
                    if _G.KeysRen then
                        if not plr.Backpack:FindFirstChild(RenMon[3]) and not plr.Character.FindFirstChild(plr.Character, RenMon[3]) then
                            local v1357 = GetConnectionEnemies(RenMon)

                            if not v1357 then
                                _tp(CFrame.new(5439.716796875, 84.420944213867, -6715.1635742188))
                            else
                                repeat
                                    task.wait()
                                    Attack.Kill(v1357, _G.KeysRen)

                                    if not (not plr.Backpack:FindFirstChild(RenMon[3]) and _G.KeysRen ~= false and v1357.Parent) then
                                        break
                                    end
                                until v1357.Humanoid.Health <= 0
                            end
                        else
                            EquipWeapon(RenMon[3])
                            wait(0.1)
                            _tp(CFrame.new(6571.1201171875, 299.23028564453, -6967.841796875))
                        end
                    end
                end)
            until not wait(0.1)

            return 
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            pcall(function()
                if _G.AutoTridentW2 then
                    local v1358 = GetConnectionEnemies("Tide Keeper")

                    if not v1358 then
                        _tp(CFrame.new(-3795.6423339844, 105.88877105713, -11421.307617188))
                    else
                        repeat
                            task.wait()
                            Attack.Kill(v1358, _G.AutoTridentW2)

                            if _G.AutoTridentW2 == false or not v1358.Parent then
                                break
                            end
                        until v1358.Humanoid.Health <= 0
                    end
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            pcall(function()
                if _G.LongsWord then
                    local v1359 = GetConnectionEnemies("Diamond")

                    if not v1359 then
                        _tp(CFrame.new(-1576.7166748047, 198.59265136719, 13.724286079407))
                    else
                        repeat
                            task.wait()
                            Attack.Kill(v1359, _G.LongsWord)

                            if _G.LongsWord == false or not v1359.Parent then
                                break
                            end
                        until v1359.Humanoid.Health <= 0
                    end
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                return 
            end

            if not _G.BlackSpikey then
                continue
            end

            pcall(function()
                local v1360 = GetConnectionEnemies("Jeremy")

                while true do
                    if not v1360 then
                        _tp(CFrame.new(2006.9261474609, 448.95666503906, 853.98284912109))
                        break
                    end

                    while true do
                        wait()
                        Attack.Kill(v1360, _G.BlackSpikey)

                        if not (_G.BlackSpikey == false or not v1360.Parent or v1360.Humanoid.Health <= 0) then
                            continue
                        end

                        break
                    end

                    break
                end
            end)
            break
        end

        while true do
            if not wait(0.1) then
                break
            end

            if not _G.BlackSpikey then
                continue
            end

            pcall(function()
                local v1361 = GetConnectionEnemies("Jeremy")

                while true do
                    if not v1361 then
                        _tp(CFrame.new(2006.9261474609, 448.95666503906, 853.98284912109))
                        break
                    end

                    while true do
                        wait()
                        Attack.Kill(v1361, _G.BlackSpikey)

                        if not (_G.BlackSpikey == false or not v1361.Parent or v1361.Humanoid.Health <= 0) then
                            continue
                        end

                        break
                    end

                    break
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            pcall(function()
                if not (not _G.DarkBladev3 or not World2) then
                    if not GetBP("Dark Blade") then
                        replicated.Remotes.CommF_:InvokeServer("LoadItem", "Dark Blade")
                    end

                    if not GetBP("Fist of Darkness") then
                        _G.AutoFarmChest = true
                    elseif not workspace.Enemies:FindFirstChild("Darkbeard") then
                        _tp(CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531))
                    elseif not (not GetConnectionEnemies("Darkbeard") or not (1 <= GetBP("Fist of Darkness"))) then
                        while true do
                            wait()
                            _tp(CFrame.new(-5719.36376953125, 48.50590515136719, -782.9759521484375))

                            if not _G.DarkBladev3 then
                                break
                            end

                            if not (Root.Position == CFrame.new(-5719.36376953125, 48.50590515136719, -782.9759521484375).Position) then
                                continue
                            end

                            break
                        end

                        fireclickdetector(workspace.Map.GraveIsland.Mountain.Rocks.Button.ClickDetector)
                    end
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            pcall(function()
                if _G.AutoEcBoss then
                    if 99 <= GetM("Ectoplasm") then
                        replicated.Remotes.CommF_:InvokeServer("Ectoplasm", "Buy", 3)
                    elseif GetM("Ectoplasm") <= 99 then
                        local v1362 = GetConnectionEnemies("Cursed Captain")

                        if not v1362 then
                            replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(923.21252441406, 126.9760055542, 32852.83203125))
                            wait(0.5)
                            _tp(CFrame.new(916.928589, 181.092773, 33422))
                        else
                            repeat
                                wait()
                                Attack.Kill(v1362, _G.AutoEcBoss)

                                if not _G.AutoEcBoss or not v1362.Parent then
                                    break
                                end
                            until v1362.Humanoid.Health <= 0
                        end
                    end
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            if not _G.Auto_Def_DarkCoat then
                continue
            end

            pcall(function()
                if not GetBP("Fist of Darkness") or workspace.Enemies.FindFirstChild(workspace.Enemies, "Darkbeard") then
                    if not GetConnectionEnemies("Darkbeard") then
                        if not GetBP("Fist of Darkness") and not GetConnectionEnemies("Darkbeard") then
                            repeat
                                wait(0.1)
                                _G.AutoFarmChest = true

                                if not _G.Auto_Def_DarkCoat then
                                    break
                                end
                            until not (not GetBP("Fist of Darkness") and not GetConnectionEnemies("Darkbeard"))

                            _G.AutoFarmChest = false
                        end
                    else
                        local v1363 = GetConnectionEnemies("Darkbeard")

                        if v1363 then
                            repeat
                                wait()
                                Attack.Kill(v1363, _G.Auto_Def_DarkCoat)

                                if _G.Auto_Def_DarkCoat == false or not v1363.Parent then
                                    break
                                end
                            until v1363.Humanoid.Health <= 0
                        end
                    end
                else
                    _tp(CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531))
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            if not _G.Auto_DonAcces then
                continue
            end

            pcall(function()
                if replicated.Remotes.CommF_:InvokeServer("GetUnlockables").FlamingoAccess == nil and 1500 <= plr.Data.Level.Value then
                    FruitPrice = {}
                    FruitStore = {}
                    local v1364, v1365 = replicated:WaitForChild("Remotes").CommF_:InvokeServer("GetFruits")

                    for v1366, v1367 in next, v1364, v1365 do
                        if 1000000 <= v1367.Price then
                            table.insert(FruitPrice, v1367.Name)
                        end
                    end

                    for key23, value48 in pairs(replicated.Remotes.CommF_:InvokeServer("getInventoryFruits")) do
                        for key24, value49 in pairs(value48) do
                            if key24 == "Name" then
                                table.insert(FruitStore, value49)
                            end
                        end

                        replicated.Remotes.CommF_:InvokeServer("Cousin", "Buy")

                        for key25, value50 in pairs(FruitPrice) do
                            for key26, value51 in pairs(FruitStore) do
                                if value50 == value51 and replicated.Remotes.CommF_.InvokeServer(replicated.Remotes.CommF_, "GetUnlockables").FlamingoAccess == nil then
                                    _G.StoreF = false

                                    if not plr.Backpack:FindFirstChild(FruitStore) then
                                        replicated.Remotes.CommF_:InvokeServer("LoadFruit", tostring(value50))
                                    else
                                        replicated.Remotes.CommF_:InvokeServer("TalkTrevor", "1")
                                        replicated.Remotes.CommF_:InvokeServer("TalkTrevor", "2")
                                        replicated.Remotes.CommF_:InvokeServer("TalkTrevor", "3")
                                    end
                                end
                            end
                        end

                        if replicated.Remotes.CommF_:InvokeServer("GetUnlockables").FlamingoAccess ~= nil then
                            _G.StoreF = true
                            _G.Auto_DonAcces = false
                        end
                    end
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.2) then
                break
            end

            if not _G.Auto_SwanGG then
                continue
            end

            pcall(function()
                local v1376 = GetConnectionEnemies("Don Swan")

                if not v1376 then
                    _tp(CFrame.new(2286.2004394531, 15.177839279175, 863.8388671875))
                else
                    repeat
                        wait()
                        Attack.Kill(v1376, _G.Auto_SwanGG)

                        if _G.Auto_SwanGG == false or not v1376.Parent then
                            break
                        end
                    until v1376.Humanoid.Health <= 0
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            if not _G.AutoBigmom then
                continue
            end

            pcall(function()
                do
                    local v1377 = GetConnectionEnemies("Cake Queen")

                    if not v1377 then
                        _tp(CFrame.new(-709.3132934570312, 381.6005859375, -11011.396484375))
                    else
                        repeat
                            task.wait()
                            Attack.Kill(v1377, _G.AutoBigmom)

                            if not _G.AutoBigmom or not v1377.Parent then
                                break
                            end
                        until v1377.Humanoid.Health <= 0
                    end
                end
            end)
        end
    end)
    spawn(function()
        local v1378 = wait(0.1)

        while v1378 do
            pcall(function()
                if _G.Auto_Cavender then
                    local v1379 = GetConnectionEnemies("Beautiful Pirate")

                    if not v1379 then
                        _tp(CFrame.new(5283.609375, 22.56223487854, -110.78285217285))
                    else
                        repeat
                            wait()
                            Attack.Kill(v1379, _G.Auto_Cavender)

                            if not _G.Auto_Cavender then
                                break
                            end
                        until v1379.Humanoid.Health <= 0
                    end
                end
            end)
            local v1380 = getfenv()[nil]
            v1378 = wait(0.1)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            pcall(function()
                if _G.TwinHook then
                    local v1381 = GetConnectionEnemies("Captain Elephant")

                    if not v1381 then
                        replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-12471.169921875, 374.94024658203, -7551.677734375))
                        wait(0.2)
                        _tp(CFrame.new(-13376.7578125, 433.28689575195, -8071.392578125))
                    else
                        repeat
                            wait()
                            Attack.Kill(v1381, _G.TwinHook)

                            if not _G.TwinHook then
                                break
                            end
                        until v1381.Humanoid.Health <= 0
                    end
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            if not _G.AutoSerpentBow then
                continue
            end

            local v1382 = GetConnectionEnemies("Hydra Leader")

            if not v1382 then
                _tp(CFrame.new(5821.89794921875, 1019.0950927734375, -73.71923065185547))
                continue
            end

            repeat
                wait()
                Attack.Kill(v1382, _G.AutoSerpentBow)

                if not _G.AutoSerpentBow or not v1382.Parent then
                    break
                end
            until v1382.Humanoid.Health <= 0
        end
    end)
    spawn(function()
        while true do
            if not wait(0.2) then
                return 
            end

            if not _G.AutoKilo then
                continue
            end

            pcall(function()
                local v1383 = GetConnectionEnemies("Kilo Admiral")

                if not v1383 then
                    _tp(CFrame.new(2764.2233886719, 432.46154785156, -7144.4580078125))
                else
                    repeat
                        task.wait()
                        Attack.Kill(v1383, _G.AutoKilo)

                        if not _G.AutoKilo or not v1383.Parent then
                            break
                        end
                    until v1383.Humanoid.Health <= 0
                end
            end)
            break
        end

        while true do
            if not wait(0.2) then
                break
            end

            if not _G.AutoKilo then
                continue
            end

            pcall(function()
                local v1384 = GetConnectionEnemies("Kilo Admiral")

                if not v1384 then
                    _tp(CFrame.new(2764.2233886719, 432.46154785156, -7144.4580078125))
                else
                    repeat
                        task.wait()
                        Attack.Kill(v1384, _G.AutoKilo)

                        if not _G.AutoKilo or not v1384.Parent then
                            break
                        end
                    until v1384.Humanoid.Health <= 0
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait() then
                break
            end

            if not _G.Tp_MasterA then
                continue
            end

            pcall(function()
                for v1385, child55 in pairs(replicated.NPCs:GetChildren()) do
                    if child55.Name == "Barista Cousin" then
                        _tp(child55.HumanoidRootPart.CFrame)
                    end
                end
            end)
        end
    end)
    spawn(function()
        pcall(function()
            while true do
                if not wait(0.1) then
                    break
                end

                if not _G.Auto_Rainbow_Haki then
                    continue
                end

                if plr.PlayerGui.Main.Quest.Visible == false then
                    if not _G.GetQFast then
                        Rainbow1 = CFrame.new(-11892.0703125, 930.57672119141, -8760.1591796875)

                        if plr.Character.HumanoidRootPart.CFrame ~= Rainbow1 then
                            _tp(Rainbow1)
                            continue
                        end

                        if not (plr.Character.HumanoidRootPart.CFrame == Rainbow1) then
                            continue
                        end

                        wait(1)
                    elseif plr.PlayerGui.Main.Quest.Visible ~= false then
                        continue
                    end

                    replicated.Remotes.CommF_:InvokeServer("HornedMan", "Bet")
                    continue
                end

                local v1387
                local v1388
                local v1389
                local v1390
                local v1391
                local v1392
                local v1393
                local v1394
                local v1395
                local v1396
                local v1397
                local v1398
                local v1399
                local v1400

                if plr.PlayerGui.Main.Quest.Visible == true and string.find(plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text, "Stone") then
                    local v1401 = GetConnectionEnemies("Stone")

                    if v1401 then
                        while true do
                            wait()
                            Attack.Kill(v1401, _G.Auto_Rainbow_Haki)

                            if _G.Auto_Rainbow_Haki == false or v1401.Humanoid.Health <= 0 or not v1401.Parent then
                                break
                            end

                            if not (plr.PlayerGui.Main.Quest.Visible == false) then
                                continue
                            end

                            break
                        end

                        continue
                    end

                    v1387 = _tp
                    v1388 = CFrame.new
                    v1389 = -1086.11621
                    v1390 = 38.8425903
                    v1391 = 6768.71436
                    v1392 = 0.0231462717
                    v1393 = -0.592676699
                    v1394 = 0.805107772
                    v1395 = 2.03251839e-05
                    v1396 = 0.805323839
                    v1397 = 0.592835128
                    v1398 = -0.999732077
                    v1399 = -0.0137055516
                    v1400 = 0.0186523199
                else
                    local v1402

                    if plr.PlayerGui.Main.Quest.Visible == true and string.find(plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text, "Hydra Leader") then
                        v1402 = GetConnectionEnemies("Hydra Leader")

                        if not v1402 then
                            replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(5643.45263671875, 1013.0858154296875, -340.51025390625))
                            local v1403 = Vector3.new(5643.45263671875, 1013.0858154296875, -340.51025390625)
                            local v1404 = CFrame.new(5821.89794921875, 1019.0950927734375, -73.71923065185547)

                            if not (plr.Character.HumanoidRootPart.CFrame.Position == v1403) then
                                continue
                            end

                            _tp(v1404)
                            continue
                        end

                        while true do
                            task.wait()
                            Attack.Kill(v1402, _G.Auto_Rainbow_Haki)

                            if _G.Auto_Rainbow_Haki == false or v1402.Humanoid.Health <= 0 or not v1402.Parent then
                                break
                            end

                            if not (plr.PlayerGui.Main.Quest.Visible == false) then
                                continue
                            end

                            break
                        end

                        continue
                    end

                    if not (plr.PlayerGui.Main.Quest.Visible == true and string.find(plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text, "Kilo Admiral")) then
                        if plr.PlayerGui.Main.Quest.Visible == true and string.find(plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text, "Captain Elephant") then
                            v1402 = GetConnectionEnemies("Captain Elephant")

                            if not v1402 then
                                local v1405 = Vector3.new(-12471.169921875, 374.94024658203, -7551.677734375)
                                local v1406 = CFrame.new(-13376.7578125, 433.28689575195, -8071.392578125)

                                if plr.Character.HumanoidRootPart.CFrame.Position ~= v1405 then
                                    replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-12471.169921875, 374.94024658203, -7551.677734375))
                                    continue
                                end

                                if not (plr.Character.HumanoidRootPart.CFrame.Position == v1405) then
                                    continue
                                end

                                _tp(v1406)
                                continue
                            end

                            while true do
                                task.wait()
                                Attack.Kill(v1402, _G.Auto_Rainbow_Haki)

                                if _G.Auto_Rainbow_Haki == false or v1402.Humanoid.Health <= 0 or not v1402.Parent then
                                    break
                                end

                                if not (plr.PlayerGui.Main.Quest.Visible == false) then
                                    continue
                                end

                                break
                            end

                            continue
                        end

                        if not (plr.PlayerGui.Main.Quest.Visible == true and string.find(plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text, "Beautiful Pirate")) then
                            continue
                        end

                        local v1407 = GetConnectionEnemies("Captain Elephant")

                        if not v1407 then
                            replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(5314.54638671875, 22.562219619750977, -127.06755065917969))
                            continue
                        end

                        repeat
                            task.wait()
                            Attack.Kill(v1407, _G.Auto_Rainbow_Haki)
                        until _G.Auto_Rainbow_Haki == false or v1407.Humanoid.Health <= 0 or not v1407.Parent or plr.PlayerGui.Main.Quest.Visible == false

                        continue
                    end

                    v1402 = GetConnectionEnemies("Kilo Admiral")

                    if v1402 then
                        while true do
                            task.wait()
                            Attack.Kill(v1402, _G.Auto_Rainbow_Haki)

                            if _G.Auto_Rainbow_Haki == false or v1402.Humanoid.Health <= 0 or not v1402.Parent then
                                break
                            end

                            if not (plr.PlayerGui.Main.Quest.Visible == false) then
                                continue
                            end

                            break
                        end

                        continue
                    end

                    v1387 = _tp
                    v1388 = CFrame.new
                    v1389 = 2877.61743
                    v1390 = 423.558685
                    v1391 = -7207.31006
                    v1392 = -0.989591599
                    v1393 = 0
                    v1394 = -0.143904909
                    v1395 = 0
                    v1396 = 1.00000012
                    v1397 = 0
                    v1398 = 0.143904924
                    v1399 = 0
                    v1400 = -0.989591479
                end

                v1387(v1388(v1389, v1390, v1391, v1392, v1393, v1394, v1395, v1396, v1397, v1398, v1399, v1400))
            end
        end)
    end)
    spawn(function()
        while true do
            if not wait(0.2) then
                break
            end

            pcall(function()
                if _G.obsFarm then
                    replicated.Remotes.CommE:FireServer("Ken", true)

                    if plr:GetAttribute("KenDodgesLeft") == 0 then
                        KenTest = false
                    elseif 0 < plr:GetAttribute("KenDodgesLeft") then
                        replicated.Remotes.CommE:FireServer("Ken", true)
                        KenTest = true
                    end
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.2) then
                break
            end

            pcall(function()
                local v1408 = _G.obsFarm
                local v1409 = false
                local v1410
                local v1411
                local v1412
                local v1413
                local v1414

                repeat
                    if v1408 then
                        if not World1 then
                            if not World2 then
                                if World3 then
                                    if not workspace.Enemies:FindFirstChild("Venomous Assailant") then
                                        v1410 = _tp
                                        v1411 = CFrame.new
                                        v1412 = 4530.3540039063
                                        v1413 = 656.75695800781
                                        v1414 = -131.60952758789
                                        v1409 = true
                                        break
                                    end

                                    if not KenTest then
                                        repeat
                                            wait()
                                            _tp(workspace.Enemies:FindFirstChild("Venomous Assailant").HumanoidRootPart.CFrame * CFrame.new(0, 50, 0))

                                            if _G.obsFarm == false then
                                                break
                                            end
                                        until KenTest
                                    else
                                        while true do
                                            wait()
                                            _tp(workspace.Enemies:FindFirstChild("Venomous Assailant").HumanoidRootPart.CFrame * CFrame.new(3, 0, 0))

                                            if _G.obsFarm == false then
                                                break
                                            end

                                            if not (KenTest == false) then
                                                continue
                                            end

                                            break
                                        end
                                    end
                                end
                            else
                                if not workspace.Enemies:FindFirstChild("Lava Pirate") then
                                    v1410 = _tp
                                    v1411 = CFrame.new
                                    v1412 = -5478.39209
                                    v1413 = 15.9775667
                                    v1414 = -5246.9126
                                    v1409 = true
                                    break
                                end

                                if not KenTest then
                                    repeat
                                        wait()
                                        plr.Character.HumanoidRootPart.CFrame = workspace.Enemies:FindFirstChild("Lava Pirate").HumanoidRootPart.CFrame * CFrame.new(0, 50, 0)

                                        if _G.obsFarm == false then
                                            break
                                        end
                                    until KenTest
                                else
                                    while true do
                                        wait()
                                        plr.Character.HumanoidRootPart.CFrame = workspace.Enemies:FindFirstChild("Lava Pirate").HumanoidRootPart.CFrame * CFrame.new(3, 0, 0)

                                        if _G.obsFarm == false then
                                            break
                                        end

                                        if not (KenTest == false) then
                                            continue
                                        end

                                        break
                                    end
                                end
                            end
                        else
                            if not workspace.Enemies:FindFirstChild("Galley Captain") then
                                v1410 = _tp
                                v1411 = CFrame.new
                                v1412 = 5533.29785
                                v1413 = 88.1079102
                                v1414 = 4852.3916
                                v1409 = true
                                break
                            end

                            if not KenTest then
                                repeat
                                    wait()
                                    plr.Character.HumanoidRootPart.CFrame = workspace.Enemies:FindFirstChild("Galley Captain").HumanoidRootPart.CFrame * CFrame.new(0, 50, 0)

                                    if _G.obsFarm == false then
                                        break
                                    end
                                until KenTest
                            else
                                while true do
                                    wait()
                                    plr.Character.HumanoidRootPart.CFrame = workspace.Enemies:FindFirstChild("Galley Captain").HumanoidRootPart.CFrame * CFrame.new(3, 0, 0)

                                    if _G.obsFarm == false then
                                        break
                                    end

                                    if not (KenTest == false) then
                                        continue
                                    end

                                    break
                                end
                            end
                        end
                    end
                until true

                if v1409 then
                    v1410(v1411(v1412, v1413, v1414))
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                return 
            end

            if not _G.AutoKenVTWO then
                continue
            end

            pcall(function()
                do
                    local v1415 = CFrame.new(-12444.78515625, 332.40396118164, -7673.1806640625)
                    local v1416 = CFrame.new(-10920.125, 624.20275878906, -10266.995117188)
                    local v1417 = CFrame.new(-13277.568359375, 370.34185791016, -7821.1572265625)
                    local v1418 = CFrame.new(-13493.12890625, 318.89553833008, -8373.7919921875)
                    local v1419

                    if plr.PlayerGui.Main.Quest.Visible == true and string.find(plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text, "Defeat 50 Forest Pirates") then
                        v1419 = GetConnectionEnemies("Forest Pirate")

                        if not v1419 then
                            _tp(v1417)
                        else
                            repeat
                                wait()
                                Attack.Kill(v1419, _G.AutoKenVTWO)

                                if not _G.AutoKenVTWO or v1419.Humanoid.Health <= 0 then
                                    break
                                end
                            until plr.PlayerGui.Main.Quest.Visible == false
                        end
                    elseif plr.PlayerGui.Main.Quest.Visible == true then
                        v1419 = GetConnectionEnemies("Captain Elephant")

                        if not v1419 then
                            _tp(v1418)
                        else
                            repeat
                                wait()
                                Attack.Kill(v1419, _G.AutoKenVTWO)

                                if not _G.AutoKenVTWO or v1419.Humanoid.Health <= 0 then
                                    break
                                end
                            until plr.PlayerGui.Main.Quest.Visible == false
                        end
                    elseif plr.PlayerGui.Main.Quest.Visible == false then
                        replicated.Remotes.CommF_:InvokeServer("CitizenQuestProgress", "Citizen")
                        wait(0.1)
                        replicated.Remotes.CommF_:InvokeServer("StartQuest", "CitizenQuest", 1)
                    end

                    if replicated.Remotes.CommF_:InvokeServer("CitizenQuestProgress", "Citizen") == 2 then
                        _tp(CFrame.new(-12513.51953125, 340.1137390136719, -9873.048828125))
                    end

                    if not plr.Backpack:FindFirstChild("Fruit Bowl") or not plr.Character.FindFirstChild(plr.Character, "Fruit Bowl") then
                        if not GetBP("Fruit Bowl") then
                            if not GetBP("Apple") then
                                replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-12471.169921875, 374.94024658203, -7551.677734375))

                                for v1420, descendant9 in pairs(workspace:GetDescendants()) do
                                    if descendant9.Name == "Apple" then
                                        descendant9.Handle.CFrame = plr.Character.HumanoidRootPart.CFrame * CFrame.new(0, 1, 10)
                                        wait()
                                        firetouchinterest(plr.Character.HumanoidRootPart, descendant9.Handle, 0)
                                        wait()
                                        continue
                                    end
                                end
                            elseif not GetBP("Banana") then
                                _tp(CFrame.new(2286.0078125, 73.13391876220703, -7159.80908203125))

                                for v1422, descendant10 in pairs(workspace:GetDescendants()) do
                                    if descendant10.Name == "Banana" then
                                        descendant10.Handle.CFrame = plr.Character.HumanoidRootPart.CFrame * CFrame.new(0, 1, 10)
                                        wait()
                                        firetouchinterest(plr.Character.HumanoidRootPart, descendant10.Handle, 0)
                                        wait()
                                        continue
                                    end
                                end
                            elseif not GetBP("Pineapple") then
                                _tp(CFrame.new(-712.8272705078125, 98.5770492553711, 5711.9541015625))

                                for v1424, descendant11 in pairs(workspace:GetDescendants()) do
                                    if descendant11.Name == "Pineapple" then
                                        descendant11.Handle.CFrame = plr.Character.HumanoidRootPart.CFrame * CFrame.new(0, 1, 10)
                                        wait()
                                        firetouchinterest(plr.Character.HumanoidRootPart, descendant11.Handle, 0)
                                        wait()
                                        continue
                                    end
                                end
                            end
                        end

                        if not ((not plr.Backpack:FindFirstChild("Banana") or not plr.Backpack.FindFirstChild(plr.Backpack, "Apple") or not plr.Backpack.FindFirstChild(plr.Backpack, "Pineapple")) and (not plr:FindFirstChild("Banana") or (not plr:FindFirstChild("Apple") or not plr:FindFirstChild("Pineapple")))) then
                            while true do
                                wait()
                                _tp(v1415)

                                if not _G.AutoKenVTWO then
                                    if plr.Character.HumanoidRootPart.CFrame == v1415 then
                                        break
                                    end
                                else
                                    break
                                end
                            end

                            replicated.Remotes.CommF_:InvokeServer("CitizenQuestProgress", "Citizen")
                        end

                        if not (not plr.Backpack:FindFirstChild("Fruit Bowl") and not plr.Character.FindFirstChild(plr.Character, "Fruit Bowl")) then
                            if plr.Character.HumanoidRootPart.CFrame ~= v1416 then
                                _tp(v1416)
                            elseif plr.Character.HumanoidRootPart.CFrame == v1416 then
                                replicated.Remotes.CommF_:InvokeServer("KenTalk2", "Start")
                                wait(0.1)
                                replicated.Remotes.CommF_:InvokeServer("KenTalk2", "Buy")
                            end
                        end
                    end
                end
            end)
            break
        end

        while true do
            if not wait(0.1) then
                break
            end

            if not _G.AutoKenVTWO then
                continue
            end

            pcall(function()
                do
                    local v1426 = CFrame.new(-12444.78515625, 332.40396118164, -7673.1806640625)
                    local v1427 = CFrame.new(-10920.125, 624.20275878906, -10266.995117188)
                    local v1428 = CFrame.new(-13277.568359375, 370.34185791016, -7821.1572265625)
                    local v1429 = CFrame.new(-13493.12890625, 318.89553833008, -8373.7919921875)
                    local v1430

                    if plr.PlayerGui.Main.Quest.Visible == true and string.find(plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text, "Defeat 50 Forest Pirates") then
                        v1430 = GetConnectionEnemies("Forest Pirate")

                        if not v1430 then
                            _tp(v1428)
                        else
                            repeat
                                wait()
                                Attack.Kill(v1430, _G.AutoKenVTWO)

                                if not _G.AutoKenVTWO or v1430.Humanoid.Health <= 0 then
                                    break
                                end
                            until plr.PlayerGui.Main.Quest.Visible == false
                        end
                    elseif plr.PlayerGui.Main.Quest.Visible == true then
                        v1430 = GetConnectionEnemies("Captain Elephant")

                        if not v1430 then
                            _tp(v1429)
                        else
                            repeat
                                wait()
                                Attack.Kill(v1430, _G.AutoKenVTWO)

                                if not _G.AutoKenVTWO or v1430.Humanoid.Health <= 0 then
                                    break
                                end
                            until plr.PlayerGui.Main.Quest.Visible == false
                        end
                    elseif plr.PlayerGui.Main.Quest.Visible == false then
                        replicated.Remotes.CommF_:InvokeServer("CitizenQuestProgress", "Citizen")
                        wait(0.1)
                        replicated.Remotes.CommF_:InvokeServer("StartQuest", "CitizenQuest", 1)
                    end

                    if replicated.Remotes.CommF_:InvokeServer("CitizenQuestProgress", "Citizen") == 2 then
                        _tp(CFrame.new(-12513.51953125, 340.1137390136719, -9873.048828125))
                    end

                    if not plr.Backpack:FindFirstChild("Fruit Bowl") or not plr.Character.FindFirstChild(plr.Character, "Fruit Bowl") then
                        if not GetBP("Fruit Bowl") then
                            if not GetBP("Apple") then
                                replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-12471.169921875, 374.94024658203, -7551.677734375))

                                for v1431, descendant12 in pairs(workspace:GetDescendants()) do
                                    if descendant12.Name == "Apple" then
                                        descendant12.Handle.CFrame = plr.Character.HumanoidRootPart.CFrame * CFrame.new(0, 1, 10)
                                        wait()
                                        firetouchinterest(plr.Character.HumanoidRootPart, descendant12.Handle, 0)
                                        wait()
                                        continue
                                    end
                                end
                            elseif not GetBP("Banana") then
                                _tp(CFrame.new(2286.0078125, 73.13391876220703, -7159.80908203125))

                                for v1433, descendant13 in pairs(workspace:GetDescendants()) do
                                    if descendant13.Name == "Banana" then
                                        descendant13.Handle.CFrame = plr.Character.HumanoidRootPart.CFrame * CFrame.new(0, 1, 10)
                                        wait()
                                        firetouchinterest(plr.Character.HumanoidRootPart, descendant13.Handle, 0)
                                        wait()
                                        continue
                                    end
                                end
                            elseif not GetBP("Pineapple") then
                                _tp(CFrame.new(-712.8272705078125, 98.5770492553711, 5711.9541015625))

                                for v1435, descendant14 in pairs(workspace:GetDescendants()) do
                                    if descendant14.Name == "Pineapple" then
                                        descendant14.Handle.CFrame = plr.Character.HumanoidRootPart.CFrame * CFrame.new(0, 1, 10)
                                        wait()
                                        firetouchinterest(plr.Character.HumanoidRootPart, descendant14.Handle, 0)
                                        wait()
                                        continue
                                    end
                                end
                            end
                        end

                        if not ((not plr.Backpack:FindFirstChild("Banana") or not plr.Backpack.FindFirstChild(plr.Backpack, "Apple") or not plr.Backpack.FindFirstChild(plr.Backpack, "Pineapple")) and (not plr:FindFirstChild("Banana") or (not plr:FindFirstChild("Apple") or not plr:FindFirstChild("Pineapple")))) then
                            while true do
                                wait()
                                _tp(v1426)

                                if not _G.AutoKenVTWO then
                                    if plr.Character.HumanoidRootPart.CFrame == v1426 then
                                        break
                                    end
                                else
                                    break
                                end
                            end

                            replicated.Remotes.CommF_:InvokeServer("CitizenQuestProgress", "Citizen")
                        end

                        if not (not plr.Backpack:FindFirstChild("Fruit Bowl") and not plr.Character.FindFirstChild(plr.Character, "Fruit Bowl")) then
                            if plr.Character.HumanoidRootPart.CFrame ~= v1427 then
                                _tp(v1427)
                            elseif plr.Character.HumanoidRootPart.CFrame == v1427 then
                                replicated.Remotes.CommF_:InvokeServer("KenTalk2", "Start")
                                wait(0.1)
                                replicated.Remotes.CommF_:InvokeServer("KenTalk2", "Buy")
                            end
                        end
                    end
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            pcall(function()
                local BartiloQuest = _G.Bartilo_Quest
                local v1438 = false
                local v1439
                local v1440
                local v1441
                local v1442
                local v1443
                local v1444
                local v1445
                local v1446
                local v1447
                local v1448
                local v1449
                local v1450
                local v1451
                local v1452

                repeat
                    if not (not BartiloQuest or not (850 <= Lv)) then
                        local Quest5 = plr.PlayerGui.Main.Quest

                        if replicated.Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") == 0 then
                            _G.Level = false

                            if Quest5.Visible == true then
                                if not GetConnectionEnemies("Swan Pirate") then
                                    v1439 = _tp
                                    v1440 = CFrame.new
                                    v1441 = 970.369446
                                    v1442 = 142.653198
                                    v1443 = 1217.3667
                                    v1444 = 0.162079468
                                    v1445 = -4.85452638e-08
                                    v1446 = -0.986777723
                                    v1447 = 1.03357589e-08
                                    v1448 = 1
                                    v1449 = -4.74980872e-08
                                    v1450 = 0.986777723
                                    v1451 = -2.50063148e-09
                                    v1452 = 0.162079468
                                    _tp(v1440(970.369446, 142.653198, 1217.3667, 0.162079468, v1445, v1446, 1.03357589e-08, 1, v1449, 0.986777723, v1451, 0.162079468))
                                else
                                    local v1454 = GetConnectionEnemies(BartMon)

                                    if v1454 then
                                        repeat
                                            task.wait()
                                            local v1455
                                            local InvokeServer6
                                            local v1457

                                            if not string.find(plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text, "Swan Pirate") then
                                                local CommF14 = replicated.Remotes.CommF_
                                                v1455 = CommF14
                                                InvokeServer6 = CommF14.InvokeServer
                                                v1457 = "AbandonQuest"
                                            else
                                                InvokeServer6 = Attack.Kill
                                                v1455 = v1454
                                                v1457 = _G.Bartilo_Quest
                                            end

                                            InvokeServer6(v1455, v1457)
                                        until _G.Bartilo_Quest == false or not v1454.Parent or v1454.Humanoid.Health <= 0 or (Quest5.Visible == false or not v1454:FindFirstChild("HumanoidRootPart"))
                                    end
                                end
                            else
                                while true do
                                    wait()
                                    _tp(CFrame.new(-461.533203, 72.3478546, 300.311096, 0.050853312, 0, -0.998706102, 0, 1, 0, 0.998706102, 0, 0.050853312))

                                    if (CFrame.new(-461.533203, 72.3478546, 300.311096, 0.050853312, 0, -0.998706102, 0, 1, 0, 0.998706102, 0, 0.050853312).Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 20 then
                                        break
                                    end

                                    if not (_G.Bartilo_Quest == false) then
                                        continue
                                    end

                                    break
                                end

                                if (CFrame.new(-461.533203, 72.3478546, 300.311096, 0.050853312, 0, -0.998706102, 0, 1, 0, 0.998706102, 0, 0.050853312).Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 1 then
                                    replicated.Remotes.CommF_:InvokeServer("StartQuest", "BartiloQuest", 1)
                                end
                            end
                        elseif replicated.Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") == 1 then
                            _G.Level = false
                            local v1459 = GetConnectionEnemies("Jeremy")

                            if not v1459 then
                                v1439 = _tp
                                v1440 = CFrame.new
                                v1441 = 2158.97412
                                v1442 = 449.056244
                                v1443 = 705.411682
                                v1444 = -0.754199564
                                v1445 = -4.17389057e-09
                                v1446 = -0.656645238
                                v1447 = -4.47752875e-08
                                v1448 = 1
                                v1449 = 4.50709301e-08
                                v1450 = 0.656645238
                                v1451 = 6.3393955e-08
                                v1452 = -0.754199564
                                v1438 = true
                                break
                            end

                            while true do
                                task.wait()
                                Attack.Kill(v1459, _G.Bartilo_Quest)

                                if _G.Bartilo_Quest == false or not v1459.Parent or v1459.Humanoid.Health <= 0 then
                                    break
                                end

                                if not (Quest5.Visible == false or not v1459:FindFirstChild("HumanoidRootPart")) then
                                    continue
                                end

                                break
                            end
                        elseif replicated.Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") == 2 then
                            while true do
                                wait()
                                _tp(CFrame.new(-1830.83972, 10.5578213, 1680.60229, 0.979988456, -2.02152783e-08, -0.199054286, 2.20792113e-08, 1, 7.1442483e-09, 0.199054286, -1.13962431e-08, 0.979988456))

                                if (CFrame.new(-1830.83972, 10.5578213, 1680.60229, 0.979988456, -2.02152783e-08, -0.199054286, 2.20792113e-08, 1, 7.1442483e-09, 0.199054286, -1.13962431e-08, 0.979988456).Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 1 then
                                    break
                                end

                                if not (_G.Bartilo_Quest == false) then
                                    continue
                                end

                                break
                            end

                            wait(0.5)
                            plr.Character.HumanoidRootPart.CFrame = workspace.Map.Dressrosa.BartiloPlates.Plate1.CFrame
                            wait(0.5)
                            plr.Character.HumanoidRootPart.CFrame = workspace.Map.Dressrosa.BartiloPlates.Plate2.CFrame
                            wait(0.5)
                            plr.Character.HumanoidRootPart.CFrame = workspace.Map.Dressrosa.BartiloPlates.Plate3.CFrame
                            wait(0.5)
                            plr.Character.HumanoidRootPart.CFrame = workspace.Map.Dressrosa.BartiloPlates.Plate4.CFrame
                            wait(0.5)
                            plr.Character.HumanoidRootPart.CFrame = workspace.Map.Dressrosa.BartiloPlates.Plate5.CFrame
                            wait(0.5)
                            plr.Character.HumanoidRootPart.CFrame = workspace.Map.Dressrosa.BartiloPlates.Plate6.CFrame
                            wait(0.5)
                            plr.Character.HumanoidRootPart.CFrame = workspace.Map.Dressrosa.BartiloPlates.Plate7.CFrame
                            wait(0.5)
                            plr.Character.HumanoidRootPart.CFrame = workspace.Map.Dressrosa.BartiloPlates.Plate8.CFrame
                            wait(2.5)
                        end
                    end
                until true

                if v1438 then
                    v1439(v1440(v1441, v1442, v1443, v1444, v1445, v1446, v1447, v1448, v1449, v1450, v1451, v1452))
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            pcall(function()
                local CitizenQuest = _G.CitizenQuest
                local v1461 = false
                local v1462
                local v1463
                local v1464
                local v1465
                local v1466

                repeat
                    if CitizenQuest then
                        if 1800 <= Lv and replicated.Remotes.CommF_.InvokeServer(replicated.Remotes.CommF_, "CitizenQuestProgress").KilledBandits == false then
                            if not string.find(plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text, "Forest Pirate") or (not string.find(plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text, "50") or plr.PlayerGui.Main.Quest.Visible ~= true) then
                                _tp(CFrame.new(-12443.8671875, 332.40396118164, -7675.4892578125))

                                if (Vector3.new(-12443.8671875, 332.40396118164, -7675.4892578125) - plr.Character.HumanoidRootPart.Position).Magnitude <= 30 then
                                    wait(1.5)
                                    replicated.Remotes.CommF_:InvokeServer("StartQuest", "CitizenQuest", 1)
                                end
                            else
                                local v1467 = GetConnectionEnemies("Forest Pirate")

                                if not v1467 then
                                    v1462 = _tp
                                    v1463 = CFrame.new
                                    v1464 = -13206.452148438
                                    v1465 = 425.89199829102
                                    v1466 = -7964.5537109375
                                    _tp(v1463(v1464, 425.89199829102, v1466))
                                else
                                    repeat
                                        task.wait()
                                        Attack.Kill(v1467, _G.CitizenQuest)
                                    until _G.CitizenQuest == false or not v1467.Parent or v1467.Humanoid.Health <= 0 or plr.PlayerGui.Main.Quest.Visible == false
                                end
                            end
                        elseif 1800 <= Lv and replicated.Remotes.CommF_.InvokeServer(replicated.Remotes.CommF_, "CitizenQuestProgress").KilledBoss == false then
                            local v1468 = GetConnectionEnemies("Captain Elephant")

                            if not plr.PlayerGui.Main.Quest.Visible or not string.find(plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text, "Captain Elephant") or plr.PlayerGui.Main.Quest.Visible ~= true then
                                _tp(CFrame.new(-12443.8671875, 332.40396118164, -7675.4892578125))

                                if (CFrame.new(-12443.8671875, 332.40396118164, -7675.4892578125).Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 4 then
                                    wait(1.5)
                                    replicated.Remotes.CommF_:InvokeServer("CitizenQuestProgress", "Citizen")
                                end
                            else
                                if not v1468 then
                                    v1462 = _tp
                                    v1463 = CFrame.new
                                    v1464 = -13374.889648438
                                    v1465 = 421.27752685547
                                    v1466 = -8225.208984375
                                    v1461 = true
                                    break
                                end

                                while true do
                                    task.wait()
                                    Attack.Kill(v1468, _G.CitizenQuest)

                                    if _G.CitizenQuest == false or v1468.Humanoid.Health <= 0 or not v1468.Parent then
                                        break
                                    end

                                    if not (plr.PlayerGui.Main.Quest.Visible == false) then
                                        continue
                                    end

                                    break
                                end
                            end
                        elseif 1800 <= Lv and replicated.Remotes.CommF_.InvokeServer(replicated.Remotes.CommF_, "CitizenQuestProgress", "Citizen") == 2 then
                            _tp(CFrame.new(-12512.138671875, 340.39279174805, -9872.8203125))
                        end
                    end
                until true

                if v1461 then
                    v1462(v1463(v1464, v1465, v1466))
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            if not _G.DummyMan then
                continue
            end

            pcall(function()
                if plr.PlayerGui.Main.Quest.Visible == false then
                    replicated:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("ArenaTrainer")
                else
                    local v1469 = GetConnectionEnemies("Training Dummy")

                    if not v1469 then
                        _tp(CFrame.new(3688.005126953125, 12.746943473815918, 170.20953369140625))
                    else
                        repeat
                            wait()
                            Attack.Kill(v1469, _G.DummyMan)

                            if not _G.DummyMan or not v1469.Parent then
                                break
                            end
                        until v1469.Humanoid.Health <= 0
                    end
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            pcall(function()
                local AutoSuperHuman = _G.Auto_SuperHuman
                local v1471 = false
                local v1472 = false
                local v1473 = false
                local v1474 = false
                local v1475 = false
                local v1476 = false
                local v1477 = false
                local Value3
                local Value4

                repeat
                    if AutoSuperHuman then
                        Value3 = plr.Data.Beli.Value
                        Value4 = plr.Data.Fragments.Value

                        if not (not plr:FindFirstChild("WeaponAssetCache") or GetBP("Superhuman")) then
                            if not GetBP("Black Leg") then
                                if not (150000 <= Value3) then
                                    v1471 = true
                                    break
                                end

                                replicated.Remotes.CommF_:InvokeServer("BuyBlackLeg")
                                v1471 = true
                                break
                            end

                            if not GetBP("Black Leg") or not (GetBP("Black Leg").Level.Value < 299) then
                                if not GetBP("Black Leg") or not (300 <= GetBP("Black Leg").Level.Value) then
                                    v1471 = true
                                    break
                                end

                                _G.Level = false

                                if not GetBP("Electro") then
                                    if 500000 <= Value3 then
                                        replicated.Remotes.CommF_:InvokeServer("BuyElectro")
                                    end
                                elseif not GetBP("Electro") or not (GetBP("Electro").Level.Value < 299) then
                                    if not (not GetBP("Electro") or not (300 <= GetBP("Electro").Level.Value)) then
                                        _G.Level = false
                                    end
                                else
                                    _G.Level = true
                                end

                                v1472 = true
                                break
                            end

                            _G.Level = true
                            v1471 = true
                        end
                    end
                until true

                if v1471 then
                    if not GetBP("Electro") then
                        if 500000 <= Value3 then
                            replicated.Remotes.CommF_:InvokeServer("BuyElectro")
                        end
                    elseif not GetBP("Electro") or not (GetBP("Electro").Level.Value < 299) then
                        if not (not GetBP("Electro") or not (300 <= GetBP("Electro").Level.Value)) then
                            _G.Level = false
                        end
                    else
                        _G.Level = true
                    end

                    v1473 = true
                end

                if v1472 then
                    if not GetBP("Fishman Karate") then
                        if 750000 <= Value3 then
                            replicated.Remotes.CommF_:InvokeServer("BuyFishmanKarate")
                        end
                    elseif not GetBP("Fishman Karate") or not (GetBP("Fishman Karate").Level.Value < 299) then
                        if not (not GetBP("Fishman Karate") or not (300 <= GetBP("Fishman Karate").Level.Value)) then
                            _G.Level = false
                        end
                    else
                        _G.Level = true
                    end

                    v1474 = true
                end

                if v1473 then
                    if not GetBP("Fishman Karate") then
                        if 750000 <= Value3 then
                            replicated.Remotes.CommF_:InvokeServer("BuyFishmanKarate")
                        end
                    elseif not GetBP("Fishman Karate") or not (GetBP("Fishman Karate").Level.Value < 299) then
                        if not (not GetBP("Fishman Karate") or not (300 <= GetBP("Fishman Karate").Level.Value)) then
                            _G.Level = false
                        end
                    else
                        _G.Level = true
                    end

                    v1475 = true
                end

                if v1474 then
                    if not GetBP("Dragon Claw") then
                        if 1500 <= Value4 then
                            replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "DragonClaw", "2")
                        end
                    elseif not GetBP("Dragon Claw") or not (GetBP("Dragon Claw").Level.Value < 299) then
                        if not (not GetBP("Dragon Claw") or not (300 <= GetBP("Dragon Claw").Level.Value)) then
                            _G.Level = false
                        end
                    else
                        _G.Level = true
                    end

                    v1476 = true
                end

                if v1475 then
                    if not GetBP("Dragon Claw") then
                        if 1500 <= Value4 then
                            replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "DragonClaw", "2")
                        end
                    elseif not GetBP("Dragon Claw") or not (GetBP("Dragon Claw").Level.Value < 299) then
                        if not (not GetBP("Dragon Claw") or not (300 <= GetBP("Dragon Claw").Level.Value)) then
                            _G.Level = false
                        end
                    else
                        _G.Level = true
                    end

                    v1477 = true
                end

                if v1476 then
                    replicated.Remotes.CommF_:InvokeServer("BuySuperhuman")
                end

                if v1477 then
                    replicated.Remotes.CommF_:InvokeServer("BuySuperhuman")
                end

                while true do
                    return 
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            if not _G.AutoDeathStep then
                continue
            end

            repeat
                pcall(function()
                    local v1480 = false

                    if not (not plr:FindFirstChild("WeaponAssetCache") or GetBP("Death Step")) then
                        if not GetBP("Black Leg") then
                            replicated.Remotes.CommF_:InvokeServer("BuyBlackLeg")
                        end

                        if not GetBP("Black Leg") or not (400 <= GetBP("Black Leg").Level.Value) then
                            if not (not GetBP("Black Leg") or not (GetBP("Black Leg").Level.Value < 399)) then
                                _G.Level = true
                            end
                        else
                            replicated.Remotes.CommF_:InvokeServer("BuyDeathStep")
                            _G.Level = false
                        end

                        v1480 = true
                    end

                    if v1480 and not (not GetBP("Black Leg") and not (400 <= GetBP("Black Leg").Level.Value) or not (workspace.Map.IceCastle.Hall.LibraryDoor.PhoeyuDoor.Transparency == 0)) then
                        if not GetBP("Library Key") then
                            if not GetBP("Library Key") then
                                local v1481 = GetConnectionEnemies("Awakened Ice Admiral")

                                if not v1481 then
                                    _tp(CFrame.new(5668.9780273438, 28.519989013672, -6483.3520507813))
                                else
                                    repeat
                                        wait()
                                        Attack.Kill(v1481, _G.AutoDeathStep)

                                        if not v1481.Parent or v1481.Humanoid.Health <= 0 or _G.AutoDeathStep == false then
                                            break
                                        end
                                    until not (not GetBP("Library Key") and not GetBP("Death Step"))
                                end
                            end
                        else
                            while true do
                                wait()
                                _tp(CFrame.new(6371.2001953125, 296.63433837890625, -6841.18115234375))

                                if not _G.AutoDeathStep then
                                    break
                                end

                                if not (Root.Position == CFrame.new(6371.2001953125, 296.63433837890625, -6841.18115234375).Position) then
                                    continue
                                end

                                break
                            end

                            if Root.CFrame == CFrame.new(6371.2001953125, 296.63433837890625, -6841.18115234375) then
                                replicated.Remotes.CommF_:InvokeServer("BuyDeathStep")
                            end
                        end
                    end
                end)
                local v1482 = false

                while true do
                    if not wait(0.1) then
                        break
                    end

                    if _G.AutoDeathStep then
                        v1482 = true
                        break
                    end
                end
            until not v1482

            return 
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            if not _G.Auto_SharkMan_Karate then
                continue
            end

            pcall(function()
                local v1483 = false

                if not (not plr:FindFirstChild("WeaponAssetCache") or GetBP("Sharkman Karate")) then
                    if not GetBP("Fishman Karate") then
                        replicated.Remotes.CommF_:InvokeServer("BuyFishmanKarate")
                    end

                    if not GetBP("Fishman Karate") or not (400 <= GetBP("Fishman Karate").Level.Value) then
                        if not (not GetBP("Fishman Karate") or not (GetBP("Fishman Karate").Level.Value < 399)) then
                            _G.Level = true
                        end
                    else
                        replicated.Remotes.CommF_:InvokeServer("BuySharkmanKarate")
                        _G.Level = false
                    end

                    v1483 = true
                end

                if v1483 and not (not GetBP("Fishman Karate") and not (400 <= GetBP("Fishman Karate").Level.Value)) then
                    if not GetBP("Water Key") then
                        if not GetBP("Water Key") then
                            local v1484 = GetConnectionEnemies("Tide Keeper")

                            if not v1484 then
                                _tp(CFrame.new(-3053.9814453125, 237.18954467773, -10145.0390625))
                            else
                                repeat
                                    wait()
                                    Attack.Kill(v1484, _G.Auto_SharkMan_Karate)

                                    if not v1484.Parent or v1484.Humanoid.Health <= 0 or _G.Auto_SharkMan_Karate == false then
                                        break
                                    end
                                until not (not GetBP("Water Key") and not GetBP("Sharkman Karate"))
                            end
                        end
                    elseif not (not string.find(replicated.Remotes.CommF_:InvokeServer("BuySharkmanKarate"), "keys") or not GetBP("Water Key")) then
                        while true do
                            wait()
                            _tp(CFrame.new(-2604.6958, 239.432526, -10315.1982, 0.0425701365, 0, -0.999093413, 0, 1, 0, 0.999093413, 0, 0.0425701365))

                            if not _G.Auto_SharkMan_Karate then
                                break
                            end

                            if not (Root.Position == CFrame.new(-2604.6958, 239.432526, -10315.1982, 0.0425701365, 0, -0.999093413, 0, 1, 0, 0.999093413, 0, 0.0425701365).Position) then
                                continue
                            end

                            break
                        end

                        replicated.Remotes.CommF_:InvokeServer("BuySharkmanKarate")
                    end
                end
            end)
        end
    end)
    spawn(function()
        repeat
            if not wait(0.1) then
                return 
            end
        until _G.Auto_Electric_Claw

        local v1485 = 1

        repeat
            pcall(function()
                if plr:FindFirstChild("WeaponAssetCache") then
                    if not GetBP("Electro") then
                        replicated.Remotes.CommF_:InvokeServer("BuyElectro")
                    end

                    if not GetBP("Electro") or not (400 <= GetBP("Electro").Level.Value) then
                        if GetBP("Electro") and GetBP("Electro").Level.Value < 400 then
                            repeat
                                _G.AutoFarm_Bone = true
                                wait()

                                if not _G.Auto_Electric_Claw then
                                    break
                                end
                            until GetBP("Electric Claw")

                            _G.AutoFarm_Bone = false
                        end
                    else
                        if replicated.Remotes.CommF_:InvokeServer("BuyElectricClaw", "Start") == nil then
                            notween(CFrame.new(-12548, 337, -7481))
                        end

                        replicated.Remotes.CommF_:InvokeServer("BuyElectricClaw")
                    end
                end
            end)

            while true do
                if wait(0.1) then
                    if _G.Auto_Electric_Claw then
                        v1485 = 1
                        break
                    end
                else
                    v1485 = -1
                    break
                end
            end
        until not (v1485 == 1)
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            if not _G.AutoDragonTalon then
                continue
            end

            pcall(function()
                local WeaponAssetCache = plr:FindFirstChild("WeaponAssetCache")
                local v1487 = false
                local v1488 = false
                local v1489 = false

                repeat
                    if WeaponAssetCache then
                        if GetBP("Dragon Claw") then
                            if not GetBP("Dragon Claw") or not (400 <= GetBP("Dragon Claw").Level.Value) then
                                v1487 = true
                                break
                            end

                            v1488 = true
                            break
                        end

                        while true do
                            replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "DragonClaw", "2")

                            if not GetBP("Dragon Claw") or not (400 <= GetBP("Dragon Claw").Level.Value) then
                                break
                            end

                            replicated.Remotes.CommF_:InvokeServer("Bones", "Buy", 1, 1)
                            replicated.Remotes.CommF_:InvokeServer("BuyDragonTalon")
                            return 
                        end

                        if not (not GetBP("Dragon Claw") or not (GetBP("Dragon Claw").Level.Value < 400)) then
                            repeat
                                _G.AutoFarm_Bone = true
                                wait()

                                if not _G.AutoDragonTalon then
                                    break
                                end
                            until GetBP("Dragon Talon")

                            _G.AutoFarm_Bone = false
                        end
                    end
                until true

                if v1487 and not (not GetBP("Dragon Claw") or not (GetBP("Dragon Claw").Level.Value < 400)) then
                    repeat
                        _G.AutoFarm_Bone = true
                        wait()

                        if not _G.AutoDragonTalon then
                            break
                        end
                    until GetBP("Dragon Talon")

                    v1489 = true
                end

                if v1488 then
                    replicated.Remotes.CommF_:InvokeServer("Bones", "Buy", 1, 1)
                    replicated.Remotes.CommF_:InvokeServer("BuyDragonTalon")
                end

                if v1489 then
                    _G.AutoFarm_Bone = false
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait() then
                break
            end

            pcall(function()
                local AutoGodHuman = _G.Auto_God_Human
                local v1491 = false
                local v1492 = false
                local v1493 = false
                local v1494 = false
                local v1495
                local InvokeServer7
                local v1497

                repeat
                    if AutoGodHuman then
                        if replicated.Remotes.CommF_:InvokeServer("BuyGodhuman", true) == "Bring me 20 Fish Tails, 20 Magma Ore, 10 Dragon Scales and 10 Mystic Droplets." then
                            if GetM("Dragon Scale") == false or GetM("Dragon Scale") < 10 then
                                if World3 then
                                    Lv = 1575
                                    v1492 = true
                                    break
                                end

                                local CommF15 = replicated.Remotes.CommF_
                                v1495 = CommF15
                                InvokeServer7 = CommF15.InvokeServer
                                v1497 = "TravelZou"
                                v1491 = true
                                break
                            end

                            if GetM("Fish Tail") == false or GetM("Fish Tail") < 20 then
                                if World3 then
                                    Lv = 1775
                                    v1492 = true
                                    break
                                end

                                v1493 = true
                                break
                            end

                            if GetM("Mystic Droplet") == false or GetM("Mystic Droplet") < 10 then
                                if World2 then
                                    Lv = 1425
                                    v1492 = true
                                    break
                                end

                                local CommF16 = replicated.Remotes.CommF_
                                v1495 = CommF16
                                InvokeServer7 = CommF16.InvokeServer
                                v1497 = "TravelDressrosa"
                                v1491 = true
                                break
                            end

                            if GetM("Magma Ore") == false or GetM("Magma Ore") < 20 then
                                if World2 then
                                    Lv = 1175
                                    v1492 = true
                                    break
                                end

                                v1494 = true
                            end
                        else
                            if replicated.Remotes.CommF_:InvokeServer("BuyGodhuman", true) == 3 then
                                return nil
                            end

                            do
                                local CommF17 = replicated.Remotes.CommF_
                                v1495 = CommF17
                                InvokeServer7 = CommF17.InvokeServer
                                v1497 = "BuyGodhuman"
                                v1491 = true
                                break
                            end
                        end
                    end
                until true

                if v1493 then
                    local CommF18 = replicated.Remotes.CommF_
                    v1495 = CommF18
                    InvokeServer7 = CommF18.InvokeServer
                    v1497 = "TravelZou"
                end

                if v1494 then
                    local CommF19 = replicated.Remotes.CommF_
                    v1495 = CommF19
                    InvokeServer7 = CommF19.InvokeServer
                    v1497 = "TravelDressrosa"
                end

                if v1491 or v1493 or v1494 then
                    InvokeServer7(v1495, v1497)
                end

                if v1492 then
                    _G.Level = true
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                return 
            end

            if not _G.Snaguine then
                continue
            end

            pcall(function()
                if not GetBP("Sanguine Art") then
                    replicated.Remotes.CommF_:InvokeServer("Sanguine Art")
                end

                local v1503 = false
                local v1504 = false
                local v1505 = false
                local v1506 = false
                local v1507
                local InvokeServer8
                local v1509

                if not GetBP("Sanguine Art") then
                    if 1 <= GetM("Leviathan Heart") then
                        print("Completed!!")
                    elseif not World3 then
                        _G.SailBoats = false
                    else
                        _G.DangerSc = "Lv Infinite"
                        _G.SailBoats = true
                    end

                    v1503 = true
                else
                    local CommF20 = replicated.Remotes.CommF_
                    v1507 = CommF20
                    InvokeServer8 = CommF20.InvokeServer
                    v1509 = "BuySanguineArt"
                end

                if v1503 then
                    if not (GetM("Vampire Fang") <= 19) then
                        v1504 = true
                    else
                        if not World2 then
                            replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
                        else
                            local v1511 = GetConnectionEnemies("Vampire")

                            if not v1511 then
                                _tp(CFrame.new(-6041.29248046875, 6.402710914611816, -1304.63330078125))
                            else
                                while true do
                                    task.wait()
                                    Attack.Kill(v1511, _G.Snaguine)

                                    if not _G.Snaguine or v1511.Humanoid.Health <= 0 then
                                        break
                                    end

                                    if v1511.Parent then
                                        continue
                                    end

                                    break
                                end
                            end
                        end

                        v1504 = true
                    end
                end

                if v1504 then
                    if not (20 <= GetM("Vampire Fang") and GetM("Demonic Wisp") <= 19) then
                        v1505 = true
                    else
                        if not World3 then
                            replicated.Remotes.CommF_:InvokeServer("TravelZou")
                        else
                            local v1512 = GetConnectionEnemies("Demonic Soul")

                            if not v1512 then
                                _tp(CFrame.new(-9495.6806640625, 453.58624267578125, 5977.3486328125))
                            else
                                while true do
                                    task.wait()
                                    Attack.Kill(v1512, _G.Snaguine)

                                    if not _G.Snaguine or v1512.Humanoid.Health <= 0 then
                                        break
                                    end

                                    if v1512.Parent then
                                        continue
                                    end

                                    break
                                end
                            end
                        end

                        v1505 = true
                    end
                end

                if v1505 then
                    if not (20 <= GetM("Vampire Fang") and (20 <= GetM("Demonic Wisp") and GetM("Dark Fragment") <= 1)) then
                        v1506 = true
                    elseif World2 then
                        local v1513 = GetConnectionEnemies("Darkbeard")

                        if not v1513 then
                            _tp(CFrame.new(3798.4575195313, 13.826690673828, -3399.806640625))
                        else
                            while true do
                                task.wait()
                                Attack.Kill(v1513, _G.Snaguine)

                                if not _G.Snaguine or v1513.Humanoid.Health <= 0 then
                                    break
                                end

                                if v1513.Parent then
                                    continue
                                end

                                break
                            end
                        end

                        v1506 = true
                    else
                        local CommF21 = replicated.Remotes.CommF_
                        v1507 = CommF21
                        InvokeServer8 = CommF21.InvokeServer
                        v1509 = "TravelDressrosa"
                    end
                end

                if v1506 then
                    return 
                end

                InvokeServer8(v1507, v1509)
            end)
            break
        end

        while true do
            if not wait(0.1) then
                break
            end

            if not _G.Snaguine then
                continue
            end

            pcall(function()
                if not GetBP("Sanguine Art") then
                    replicated.Remotes.CommF_:InvokeServer("Sanguine Art")
                end

                local v1515 = false
                local v1516 = false
                local v1517 = false
                local v1518 = false
                local v1519
                local InvokeServer9
                local v1521

                if not GetBP("Sanguine Art") then
                    if 1 <= GetM("Leviathan Heart") then
                        print("Completed!!")
                    elseif not World3 then
                        _G.SailBoats = false
                    else
                        _G.DangerSc = "Lv Infinite"
                        _G.SailBoats = true
                    end

                    v1515 = true
                else
                    local CommF22 = replicated.Remotes.CommF_
                    v1519 = CommF22
                    InvokeServer9 = CommF22.InvokeServer
                    v1521 = "BuySanguineArt"
                end

                if v1515 then
                    if not (GetM("Vampire Fang") <= 19) then
                        v1516 = true
                    else
                        if not World2 then
                            replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
                        else
                            local v1523 = GetConnectionEnemies("Vampire")

                            if not v1523 then
                                _tp(CFrame.new(-6041.29248046875, 6.402710914611816, -1304.63330078125))
                            else
                                while true do
                                    task.wait()
                                    Attack.Kill(v1523, _G.Snaguine)

                                    if not _G.Snaguine or v1523.Humanoid.Health <= 0 then
                                        break
                                    end

                                    if v1523.Parent then
                                        continue
                                    end

                                    break
                                end
                            end
                        end

                        v1516 = true
                    end
                end

                if v1516 then
                    if not (20 <= GetM("Vampire Fang") and GetM("Demonic Wisp") <= 19) then
                        v1517 = true
                    else
                        if not World3 then
                            replicated.Remotes.CommF_:InvokeServer("TravelZou")
                        else
                            local v1524 = GetConnectionEnemies("Demonic Soul")

                            if not v1524 then
                                _tp(CFrame.new(-9495.6806640625, 453.58624267578125, 5977.3486328125))
                            else
                                while true do
                                    task.wait()
                                    Attack.Kill(v1524, _G.Snaguine)

                                    if not _G.Snaguine or v1524.Humanoid.Health <= 0 then
                                        break
                                    end

                                    if v1524.Parent then
                                        continue
                                    end

                                    break
                                end
                            end
                        end

                        v1517 = true
                    end
                end

                if v1517 then
                    if not (20 <= GetM("Vampire Fang") and (20 <= GetM("Demonic Wisp") and GetM("Dark Fragment") <= 1)) then
                        v1518 = true
                    elseif World2 then
                        local v1525 = GetConnectionEnemies("Darkbeard")

                        if not v1525 then
                            _tp(CFrame.new(3798.4575195313, 13.826690673828, -3399.806640625))
                        else
                            while true do
                                task.wait()
                                Attack.Kill(v1525, _G.Snaguine)

                                if not _G.Snaguine or v1525.Humanoid.Health <= 0 then
                                    break
                                end

                                if v1525.Parent then
                                    continue
                                end

                                break
                            end
                        end

                        v1518 = true
                    else
                        local CommF23 = replicated.Remotes.CommF_
                        v1519 = CommF23
                        InvokeServer9 = CommF23.InvokeServer
                        v1521 = "TravelDressrosa"
                    end
                end

                if v1518 then
                    return 
                end

                InvokeServer9(v1519, v1521)
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait() then
                break
            end

            if not _G.FindMirage then
                continue
            end

            repeat
                pcall(function()
                    if not workspace._WorldOrigin.Locations:FindFirstChild("Mirage Island", true) then
                        local v1527 = CheckBoat()

                        if not v1527 then
                            local v1528 = CFrame.new(-16927.451, 9.086, 433.864)
                            TeleportToTarget(v1528)

                            if (v1528.Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 10 then
                                replicated.Remotes.CommF_:InvokeServer("BuyBoat", _G.SelectedBoat)
                            end
                        elseif plr.Character.Humanoid.Sit == false then
                            _tp(v1527.VehicleSeat.CFrame * CFrame.new(0, 1, 0))
                        else
                            local v1529
                            local v1530
                            local v1531
                            local v1532

                            repeat
                                wait()
                                local v1533 = CFrame.new(-10000000, 31, 37016.25)
                                local v1534 = false

                                if not CheckEnemiesBoat() then
                                    if not CheckTerrorShark() and not CheckPirateGrandBrigade() then
                                        v1531 = _tp
                                        v1529 = CFrame.new
                                        v1532 = -10000000
                                        v1530 = 31
                                    else
                                        v1531 = _tp
                                        v1529 = CFrame.new
                                        v1532 = -10000000
                                        v1530 = 150
                                    end
                                else
                                    v1534 = true
                                end

                                if v1534 then
                                    v1531 = _tp
                                    v1529 = CFrame.new
                                    v1532 = -10000000
                                    v1530 = 150
                                end

                                v1531(v1529(v1532, v1530, 37016.25))
                            until not _G.FindMirage or (v1533.Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 10 or workspace._WorldOrigin.Locations.FindFirstChild(workspace._WorldOrigin.Locations, "Mirage Island") or plr.Character.Humanoid.Sit == false

                            plr.Character.Humanoid.Sit = false
                        end
                    else
                        _tp(workspace.Map:FindFirstChild("MysticIsland").Center.CFrame * CFrame.new(0, 300, 0))
                    end
                end)
                local v1535 = false

                while true do
                    if not wait() then
                        break
                    end

                    if _G.FindMirage then
                        v1535 = true
                        break
                    end
                end
            until not v1535

            return 
        end
    end)
    spawn(function()
        while true do
            if not task.wait(0.1) then
                break
            end

            pcall(function()
                if _G.AutoMysticIsland then
                    for v1536, child56 in pairs(game:GetService("Workspace")._WorldOrigin.Locations:GetChildren()) do
                        if child56.Name == "Mirage Island" then
                            topos(child56.CFrame * CFrame.new(0, 333, 0))
                        end
                    end
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            if not _G.HighestMirage then
                continue
            end

            pcall(function()
                if workspace._WorldOrigin.Locations:FindFirstChild("Mirage Island", true) then
                    _tp(workspace.Map:FindFirstChild("MysticIsland").Center.CFrame * CFrame.new(0, 400, 0))
                end
            end)
        end
    end)
    spawn(function()
        pcall(function()
            while true do
                if not wait(0.1) then
                    break
                end

                if not _G.TPGEAR then
                    continue
                end

                for v1538, child57 in pairs(workspace.Map:FindFirstChild("MysticIsland"):GetChildren()) do
                    if child57.Name == "Part" and child57.ClassName == "MeshPart" then
                        _tp(child57.CFrame)
                    end
                end
            end
        end)
    end)
    spawn(function()
        pcall(function()
            while true do
                if not wait(0.1) then
                    return 
                elseif not _G.can then
                    continue
                end

                for v1540, child58 in pairs(workspace.Map:FindFirstChild("MysticIsland"):GetChildren()) do
                    if child58.Name == "Part" then
                        if child58.ClassName == "MeshPart" then
                            child58.Transparency = 0
                        else
                            child58.Transparency = 1
                        end
                    end
                end
            end
        end)
    end)
    spawn(function()
        while true do
            if not wait() then
                return 
            end

            if not _G.Addealer then
                continue
            end

            pcall(function()
                for v1542, child59 in pairs(replicated.NPCs:GetChildren()) do
                    if child59.Name == "Advanced Fruit Dealer" then
                        _tp(child59.HumanoidRootPart.CFrame)
                        continue
                    end
                end
            end)
            break
        end

        while true do
            if not wait() then
                break
            end

            if not _G.Addealer then
                continue
            end

            pcall(function()
                for v1544, child60 in pairs(replicated.NPCs:GetChildren()) do
                    if child60.Name == "Advanced Fruit Dealer" then
                        _tp(child60.HumanoidRootPart.CFrame)
                        continue
                    end
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.2) then
                break
            end

            if _G.FarmChestM then
                pcall(function()
                    local v1546 = false
                    local v1547 = false

                    if not workspace.Map:FindFirstChild("MysticIsland").Chests:FindFirstChild("DiamondChest") and not workspace.Map:FindFirstChild("MysticIsland").Chests:FindFirstChild("FragChest") then
                        v1546 = true
                    end

                    if v1546 then
                        v1547 = true
                    end

                    if v1547 then
                        return 
                    end

                    local CollectionService4 = game:GetService("CollectionService")
                    local LocalPlayer12 = game:GetService("Players").LocalPlayer
                    local v1550 = LocalPlayer12.Character or LocalPlayer12.CharacterAdded:Wait()

                    repeat
                        if v1550 then
                            local Position10 = v1550:GetPivot().Position
                            local v1552 = "_ChestTagged"
                            local v1553 = CollectionService4:GetTagged("_ChestTagged")
                            local v1554 = math.huge
                            local v1555 = 0

                            for i8 = 1, # v1553, 1 do
                                local v1557
                                local Magnitude13

                                if v1555 == 0 then
                                    v1557 = v1553[i8]
                                    Magnitude13 = (v1557:GetPivot().Position - Position10).Magnitude

                                    if not ((not SelectedIsland or v1557:IsDescendantOf(SelectedIsland)) and not v1557:GetAttribute("IsDisabled") and Magnitude13 < v1554) then
                                        continue
                                    end
                                else
                                    v1557 = v1553[i8]
                                    Magnitude13 = (v1557:GetPivot().Position - Position10).Magnitude

                                    if not ((not SelectedIsland or v1557:IsDescendantOf(SelectedIsland)) and not v1557:GetAttribute("IsDisabled") and Magnitude13 < v1554) then
                                        v1555 = 1
                                        continue
                                    end
                                end

                                v1554 = Magnitude13
                                v1552 = v1557
                                v1555 = 1
                            end

                            if not (v1555 == 0) then
                                if not v1552 then
                                    break
                                end

                                _tp(v1552:GetPivot())
                                break
                            end
                        end
                    until true
                end)
            end
        end
    end)

    function MoveCamtoMoon()
        workspace.CurrentCamera.CFrame = CFrame.new(workspace.CurrentCamera.CFrame.Position, Lighting:GetMoonDirection() + workspace.CurrentCamera.CFrame.Position)
        plr.Character.HumanoidRootPart.CFrame = CFrame.new(plr.Character.HumanoidRootPart.Position, Lighting:GetMoonDirection() + plr.Character.HumanoidRootPart.CFrame.Position)
    end

    task.spawn(function()
        while true do
            if not task.wait() then
                break
            end

            if not LookM then
                continue
            end

            MoveCamtoMoon()
            wait(0.1)
            replicated.Remotes.CommE:FireServer("ActivateAbility")
        end
    end)

    function MoveCamtoMoon()
        local v1559 = Lighting:GetMoonDirection()
        workspace.CurrentCamera.CFrame = CFrame.new(workspace.CurrentCamera.CFrame.Position, workspace.CurrentCamera.CFrame.Position + v1559)
        plr.Character.HumanoidRootPart.CFrame = CFrame.new(plr.Character.HumanoidRootPart.Position, plr.Character.HumanoidRootPart.Position + v1559)
    end

    task.spawn(function()
        while true do
            if not task.wait(0.1) then
                break
            end

            if not LookMV3 then
                continue
            end

            MoveCamtoMoon()
            replicated.Remotes.CommE:FireServer("ActivateAbility")
            UserInputService:SendKeyEvent(true, "T", false, game)
            wait(0.5)
            UserInputService:SendKeyEvent(false, "T", false, game)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            pcall(function()
                local AutoMink = _G.Auto_Mink
                local v1561 = false
                local v1562 = false
                local v1563 = false
                local v1564
                local InvokeServer10
                local v1566
                local v1567
                local v1568
                local Flower1

                repeat
                    if AutoMink then
                        if replicated.Remotes.CommF_:InvokeServer("Alchemist", "1") == 2 then
                            if replicated.Remotes.CommF_:InvokeServer("Wenlocktoad", "1") == 0 then
                                local CommF24 = replicated.Remotes.CommF_
                                v1564 = CommF24
                                InvokeServer10 = CommF24.InvokeServer
                                v1566 = "Wenlocktoad"
                                v1567 = "2"
                                InvokeServer10(CommF24, "Wenlocktoad", "2")
                            elseif replicated.Remotes.CommF_:InvokeServer("Wenlocktoad", "1") == 1 then
                                _G.AutoFarmChest = true
                            else
                                _G.AutoFarmChest = false
                            end
                        else
                            if replicated.Remotes.CommF_:InvokeServer("Alchemist", "1") == 0 then
                                local CommF25 = replicated.Remotes.CommF_
                                v1564 = CommF25
                                InvokeServer10 = CommF25.InvokeServer
                                v1566 = "Alchemist"
                                v1561 = true
                                break
                            end

                            if replicated.Remotes.CommF_:InvokeServer("Alchemist", "1") == 1 then
                                if not plr.Backpack:FindFirstChild("Flower 1") and not plr.Character.FindFirstChild(plr.Character, "Flower 1") then
                                    v1568 = _tp
                                    Flower1 = workspace.Flower1
                                    _tp(Flower1.CFrame)
                                else
                                    if not plr.Backpack:FindFirstChild("Flower 2") and not plr.Character.FindFirstChild(plr.Character, "Flower 2") then
                                        v1568 = _tp
                                        Flower1 = workspace.Flower2
                                        v1562 = true
                                        break
                                    end

                                    if not plr.Backpack:FindFirstChild("Flower 3") and not plr.Character.FindFirstChild(plr.Character, "Flower 3") then
                                        local v1572 = GetConnectionEnemies("Swan Pirate")

                                        if not v1572 then
                                            _tp(CFrame.new(980.0985107421875, 121.331298828125, 1287.2093505859375))
                                        else
                                            while true do
                                                wait()
                                                Attack.Kill(v1572, _G.Auto_Mink)

                                                if not (not GetBP("Flower 3") and v1572.Parent and not (v1572.Humanoid.Health <= 0)) then
                                                    break
                                                end

                                                if not (_G.Auto_Mink == false) then
                                                    continue
                                                end

                                                break
                                            end
                                        end
                                    end
                                end
                            elseif replicated.Remotes.CommF_:InvokeServer("Alchemist", "1") == 2 then
                                local CommF26 = replicated.Remotes.CommF_
                                v1564 = CommF26
                                InvokeServer10 = CommF26.InvokeServer
                                v1566 = "Alchemist"
                                v1567 = "3"
                                v1563 = true
                            end
                        end
                    end
                until true

                if v1561 then
                    v1567 = "2"
                end

                if v1561 or v1563 then
                    InvokeServer10(v1564, v1566, v1567)
                end

                if v1562 then
                    v1568(Flower1.CFrame)
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            pcall(function()
                local AutoHuman = _G.Auto_Human
                local v1575 = false
                local v1576 = false
                local v1577 = false
                local v1578 = false
                local v1579 = false
                local v1580
                local InvokeServer11
                local v1582
                local v1583
                local v1584
                local Flower12

                repeat
                    if AutoHuman then
                        if replicated.Remotes.CommF_:InvokeServer("Alchemist", "1") == -2 then
                            if replicated.Remotes.CommF_:InvokeServer("Wenlocktoad", "1") == 0 then
                                local CommF27 = replicated.Remotes.CommF_
                                v1580 = CommF27
                                InvokeServer11 = CommF27.InvokeServer
                                v1582 = "Wenlocktoad"
                                v1583 = "2"
                                InvokeServer11(CommF27, "Wenlocktoad", "2")
                            elseif replicated.Remotes.CommF_:InvokeServer("Wenlocktoad", "1") == 1 then
                                local v1587 = GetConnectionEnemies(Human_v3_Mob[1])

                                if not v1587 then
                                    _tp(CFrame.new(-2172.7399902344, 103.32216644287, -4015.025390625))
                                else
                                    while true do
                                        wait()
                                        Attack.Kill(v1587, _G.Auto_Human)

                                        if not (not (v1587.Humanoid.Health <= 0) and v1587.Parent) then
                                            break
                                        end

                                        if _G.Auto_Human then
                                            continue
                                        end

                                        break
                                    end
                                end

                                v1575 = true
                            end
                        else
                            if replicated.Remotes.CommF_:InvokeServer("Alchemist", "1") == 0 then
                                local CommF28 = replicated.Remotes.CommF_
                                v1580 = CommF28
                                InvokeServer11 = CommF28.InvokeServer
                                v1582 = "Alchemist"
                                v1576 = true
                                break
                            end

                            if replicated.Remotes.CommF_:InvokeServer("Alchemist", "1") == 1 then
                                if not plr.Backpack:FindFirstChild("Flower 1") and not plr.Character.FindFirstChild(plr.Character, "Flower 1") then
                                    v1584 = _tp
                                    Flower12 = workspace.Flower1
                                    _tp(Flower12.CFrame)
                                else
                                    if not plr.Backpack:FindFirstChild("Flower 2") and not plr.Character.FindFirstChild(plr.Character, "Flower 2") then
                                        v1584 = _tp
                                        Flower12 = workspace.Flower2
                                        v1577 = true
                                        break
                                    end

                                    if not plr.Backpack:FindFirstChild("Flower 3") and not plr.Character.FindFirstChild(plr.Character, "Flower 3") then
                                        local v1589 = GetConnectionEnemies("Swan Pirate")

                                        if not v1589 then
                                            _tp(CFrame.new(980.0985107421875, 121.331298828125, 1287.2093505859375))
                                        else
                                            while true do
                                                wait()
                                                Attack.Kill(v1589, _G.Auto_Human)

                                                if not (not plr.Backpack:FindFirstChild("Flower 3") and v1589.Parent and not (v1589.Humanoid.Health <= 0)) then
                                                    break
                                                end

                                                if not (_G.Auto_Human == false) then
                                                    continue
                                                end

                                                break
                                            end
                                        end
                                    end
                                end
                            elseif replicated.Remotes.CommF_:InvokeServer("Alchemist", "1") == 2 then
                                local CommF29 = replicated.Remotes.CommF_
                                v1580 = CommF29
                                InvokeServer11 = CommF29.InvokeServer
                                v1582 = "Alchemist"
                                v1583 = "3"
                                v1578 = true
                            end
                        end
                    end
                until true

                if v1575 then
                    local v1591 = GetConnectionEnemies(Human_v3_Mob[2])

                    if not v1591 then
                        _tp(CFrame.new(2006.9261474609, 448.95666503906, 853.98284912109))
                    else
                        while true do
                            wait()
                            Attack.Kill(v1591, _G.Auto_Human)

                            if not (not (v1591.Humanoid.Health <= 0) and v1591.Parent) then
                                break
                            end

                            if _G.Auto_Human then
                                continue
                            end

                            break
                        end
                    end

                    v1579 = true
                end

                if v1579 then
                    local v1592 = GetConnectionEnemies(Human_v3_Mob[3])

                    if not v1592 then
                        _tp(CFrame.new(-1576.7166748047, 198.59265136719, 13.724286079407))
                    else
                        while true do
                            wait()
                            Attack.Kill(v1592, _G.Auto_Human)

                            if not (not (v1592.Humanoid.Health <= 0) and v1592.Parent) then
                                break
                            end

                            if _G.Auto_Human then
                                continue
                            end

                            break
                        end
                    end
                end

                if v1576 then
                    v1583 = "2"
                end

                if v1576 or v1578 then
                    InvokeServer11(v1580, v1582, v1583)
                end

                if v1577 then
                    v1584(Flower12.CFrame)
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            pcall(function()
                local AutoSkypiea = _G.Auto_Skypiea
                local v1594 = false
                local v1595 = false
                local v1596 = false
                local v1597
                local InvokeServer12
                local v1599
                local v1600
                local v1601
                local Flower13

                repeat
                    if AutoSkypiea then
                        if replicated.Remotes.CommF_:InvokeServer("Alchemist", "1") == -2 then
                            if replicated.Remotes.CommF_:InvokeServer("Wenlocktoad", "1") == 0 then
                                local CommF30 = replicated.Remotes.CommF_
                                v1597 = CommF30
                                InvokeServer12 = CommF30.InvokeServer
                                v1599 = "Wenlocktoad"
                                v1600 = "2"
                                InvokeServer12(CommF30, "Wenlocktoad", "2")
                            elseif replicated.Remotes.CommF_:InvokeServer("Wenlocktoad", "1") == 1 then
                                for v1604, child61 in pairs(game.Players:GetChildren()) do
                                    if child61.Name ~= plr.Name and tostring(child61.Data.Race.Value) == "Skypiea" then
                                        while true do
                                            task.wait()
                                            _tp(child61.HumanoidRootPart.CFrame * CFrame.new(0, 8, 0) * CFrame.Angles(math.rad(-45), 0, 0))

                                            if child61.Humanoid.Health <= 0 then
                                                break
                                            end

                                            if not (_G.Auto_Skypiea == false) then
                                                continue
                                            end

                                            break
                                        end
                                    end
                                end
                            end
                        else
                            if replicated.Remotes.CommF_:InvokeServer("Alchemist", "1") == 0 then
                                local CommF31 = replicated.Remotes.CommF_
                                v1597 = CommF31
                                InvokeServer12 = CommF31.InvokeServer
                                v1599 = "Alchemist"
                                v1594 = true
                                break
                            end

                            if replicated.Remotes.CommF_:InvokeServer("Alchemist", "1") == 1 then
                                if not plr.Backpack:FindFirstChild("Flower 1") then
                                    if not plr.Character:FindFirstChild("Flower 1") then
                                        v1601 = _tp
                                        Flower13 = workspace.Flower1
                                        _tp(Flower13.CFrame)
                                    else
                                        if not plr.Backpack:FindFirstChild("Flower 2") and not plr.Character.FindFirstChild(plr.Character, "Flower 2") then
                                            v1601 = _tp
                                            Flower13 = workspace.Flower2
                                            v1595 = true
                                            break
                                        end

                                        if not plr.Backpack:FindFirstChild("Flower 3") and not plr.Character.FindFirstChild(plr.Character, "Flower 3") then
                                            local v1607 = GetConnectionEnemies("Swan Pirate")

                                            if not v1607 then
                                                _tp(CFrame.new(980.0985107421875, 121.331298828125, 1287.2093505859375))
                                            else
                                                while true do
                                                    wait()
                                                    Attack.Kill(v1607, _G.Auto_Skypiea)

                                                    if not (not plr.Backpack:FindFirstChild("Flower 3") and v1607.Parent and not (v1607.Humanoid.Health <= 0)) then
                                                        break
                                                    end

                                                    if not (_G.Auto_Skypiea == false) then
                                                        continue
                                                    end

                                                    break
                                                end
                                            end
                                        end
                                    end
                                elseif not plr.Backpack:FindFirstChild("Flower 2") and not plr.Character.FindFirstChild(plr.Character, "Flower 2") then
                                    _tp(workspace.Flower2.CFrame)
                                elseif not plr.Backpack:FindFirstChild("Flower 3") and not plr.Character.FindFirstChild(plr.Character, "Flower 3") then
                                    local v1608 = GetConnectionEnemies("Swan Pirate")

                                    if not v1608 then
                                        _tp(CFrame.new(980.0985107421875, 121.331298828125, 1287.2093505859375))
                                    else
                                        while true do
                                            wait()
                                            Attack.Kill(v1608, _G.Auto_Skypiea)

                                            if not (not plr.Backpack:FindFirstChild("Flower 3") and v1608.Parent and not (v1608.Humanoid.Health <= 0)) then
                                                break
                                            end

                                            if not (_G.Auto_Skypiea == false) then
                                                continue
                                            end

                                            break
                                        end
                                    end
                                end
                            elseif replicated.Remotes.CommF_:InvokeServer("Alchemist", "1") == 2 then
                                local CommF32 = replicated.Remotes.CommF_
                                v1597 = CommF32
                                InvokeServer12 = CommF32.InvokeServer
                                v1599 = "Alchemist"
                                v1600 = "3"
                                v1596 = true
                            end
                        end
                    end
                until true

                if v1594 then
                    v1600 = "2"
                end

                if v1594 or v1596 then
                    InvokeServer12(v1597, v1599, v1600)
                end

                if v1595 then
                    v1601(Flower13.CFrame)
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            pcall(function()
                local AutoFish = _G.Auto_Fish
                local v1611 = false
                local v1612 = false
                local v1613 = false
                local v1614 = false
                local v1615
                local InvokeServer13
                local v1617
                local v1618
                local v1619
                local v1620
                local Flower14

                repeat
                    if AutoFish then
                        if replicated.Remotes.CommF_:InvokeServer("Alchemist", "1") == -2 then
                            if replicated.Remotes.CommF_:InvokeServer("Wenlocktoad", "1") == 0 then
                                local CommF33 = replicated.Remotes.CommF_
                                v1615 = CommF33
                                InvokeServer13 = CommF33.InvokeServer
                                v1617 = "Wenlocktoad"
                                v1618 = "2"
                                InvokeServer13(CommF33, "Wenlocktoad", "2")
                            elseif replicated.Remotes.CommF_:InvokeServer("Wenlocktoad", "1") == 1 then
                                v1619 = warn
                                v1620 = "Sea Beast Soon"
                                warn("Sea Beast Soon")
                            end
                        else
                            if replicated.Remotes.CommF_:InvokeServer("Alchemist", "1") == 0 then
                                local CommF34 = replicated.Remotes.CommF_
                                v1615 = CommF34
                                InvokeServer13 = CommF34.InvokeServer
                                v1617 = "Alchemist"
                                v1611 = true
                                break
                            end

                            if replicated.Remotes.CommF_:InvokeServer("Alchemist", "1") == 1 then
                                if not plr.Backpack:FindFirstChild("Flower 1") and not plr.Character.FindFirstChild(plr.Character, "Flower 1") then
                                    v1619 = _tp
                                    Flower14 = workspace.Flower1
                                    v1620 = Flower14.CFrame
                                    v1612 = true
                                    break
                                end

                                if not plr.Backpack:FindFirstChild("Flower 2") and not plr.Character.FindFirstChild(plr.Character, "Flower 2") then
                                    v1619 = _tp
                                    Flower14 = workspace.Flower2
                                    v1613 = true
                                    break
                                end

                                if not plr.Backpack:FindFirstChild("Flower 3") and not plr.Character.FindFirstChild(plr.Character, "Flower 3") then
                                    local v1624 = GetConnectionEnemies("Swan Pirate")

                                    if not v1624 then
                                        _tp(CFrame.new(980.0985107421875, 121.331298828125, 1287.2093505859375))
                                    else
                                        while true do
                                            wait()
                                            Attack.Kill(v1624, _G.Auto_Fish)

                                            if not (not plr.Backpack:FindFirstChild("Flower 3") and v1624.Parent and not (v1624.Humanoid.Health <= 0)) then
                                                break
                                            end

                                            if not (_G.Auto_Fish == false) then
                                                continue
                                            end

                                            break
                                        end
                                    end
                                end
                            elseif replicated.Remotes.CommF_:InvokeServer("Alchemist", "1") == 2 then
                                local CommF35 = replicated.Remotes.CommF_
                                v1615 = CommF35
                                InvokeServer13 = CommF35.InvokeServer
                                v1617 = "Alchemist"
                                v1618 = "3"
                                v1614 = true
                            end
                        end
                    end
                until true

                if v1611 then
                    v1618 = "2"
                end

                if v1613 then
                    v1620 = Flower14.CFrame
                end

                if v1611 or v1614 then
                    InvokeServer13(v1615, v1617, v1618)
                end

                if v1612 or v1613 then
                    v1619(v1620)
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            if not _G.Lver then
                continue
            end

            pcall(function()
                for v1626, descendant15 in pairs(workspace.Map["Temple of Time"]:GetDescendants()) do
                    if descendant15.Name == "ProximityPrompt" then
                        fireproximityprompt(descendant15, math.huge)
                    end
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            pcall(function()
                if _G.AcientOne then
                    local v1628 = {"Reborn Skeleton", "Living Zombie", "Demonic Soul", "Posessed Mummy"}

                    for i9 = 1, # v1628 do
                        if plr.Character:FindFirstChild("RaceEnergy").Value == 1 then
                            vim1:SendKeyEvent(true, "Y", false, game)
                            replicated.Remotes.CommF_:InvokeServer("UpgradeRace", "Buy")
                            _tp(CFrame.new(-8987.041015625, 215.862060546875, 5886.71044921875))
                            continue
                        end

                        local Value5 = plr.Character:FindFirstChild("RaceTransformed").Value

                        if Value5 == false then
                            Value5 = GetConnectionEnemies(v1628)

                            if not Value5 then
                                _tp(CFrame.new(-9495.6806640625, 453.58624267578125, 5977.3486328125))
                                continue
                            end

                            repeat
                                wait()
                                Attack.Kill(Value5, _G.AcientOne)

                                if _G.AcientOne == false or Value5.Humanoid.Health <= 0 then
                                    break
                                end
                            until not Value5.Parent
                        end
                    end
                end
            end)
        end
    end)
    spawn(function()
        if not wait(0.1) then
            return 
        end

        repeat
            do
                pcall(function()
                    local TPDoor = _G.TPDoor
                    local v1632 = false
                    local v1633 = false
                    local v1634
                    local v1635
                    local v1636
                    local v1637
                    local v1638
                    local Value6

                    repeat
                        if TPDoor then
                            if tostring(plr.Data.Race.Value) == "Mink" then
                                v1634 = _tp
                                v1635 = CFrame.new
                                v1636 = 29020.66015625
                                v1637 = 14889.4267578125
                                v1638 = -379.2682800292969
                                v1632 = true
                                break
                            end

                            Value6 = plr.Data.Race.Value

                            if tostring(Value6) == "Fishman" then
                                v1634 = _tp
                                v1635 = CFrame.new
                                v1636 = 28224.056640625
                                v1637 = 14889.4267578125
                                v1638 = -210.5872039794922
                                v1632 = true
                                break
                            end

                            if tostring(plr.Data.Race.Value) == "Cyborg" then
                                v1634 = _tp
                                v1635 = CFrame.new
                                v1636 = 28492.4140625
                                v1637 = 14894.4267578125
                                v1638 = -422.1100158691406
                                v1632 = true
                                break
                            end

                            if tostring(plr.Data.Race.Value) == "Skypiea" then
                                v1634 = _tp
                                Value6 = CFrame
                                v1633 = true
                                break
                            end

                            if tostring(plr.Data.Race.Value) == "Ghoul" then
                                v1634 = _tp
                                v1635 = CFrame.new
                                v1636 = 28672.720703125
                                v1637 = 14889.1279296875
                                v1638 = 454.5961608886719
                                v1632 = true
                                break
                            end

                            if tostring(plr.Data.Race.Value) == "Human" then
                                v1634 = _tp
                                v1635 = CFrame.new
                                v1636 = 29237.294921875
                                v1637 = 14889.4267578125
                                v1638 = -206.94955444335938
                                v1632 = true
                            end
                        end
                    until true

                    if v1633 then
                        v1635 = Value6.new
                        v1636 = 28967.408203125
                        v1637 = 14918.0751953125
                        v1638 = 234.31198120117188
                    end

                    if v1632 or v1633 then
                        v1634(v1635(v1636, v1637, v1638))
                    end
                end)
            end
        until not wait(0.1)
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            pcall(function()
                if not (not _G.Complete_Trials or not (tostring(plr.Data.Race.Value) == "Mink")) then
                    notween(workspace.Map.MinkTrial.Ceiling.CFrame * CFrame.new(0, -20, 0))
                end
            end)
        end
    end)

    function GetSeaBeastTrial()
        if not workspace.Map:FindFirstChild("FishmanTrial") then
            return nil
        end

        if workspace._WorldOrigin.Locations:FindFirstChild("Trial of Water") then
            FishmanTrial = workspace._WorldOrigin.Locations:FindFirstChild("Trial of Water")
        end

        if FishmanTrial then
            local v1640, v1641 = workspace.SeaBeasts:GetChildren()

            for v1642, v1643 in next, v1640, v1641 do
                if not (not v1643:FindFirstChild("HumanoidRootPart") or not ((v1643.HumanoidRootPart.Position - FishmanTrial.Position).Magnitude <= 1500) or not (0 < v1643.Health.Value)) then
                    return v1643
                end
            end
        end
    end

    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            pcall(function()
                if not _G.Complete_Trials or tostring(plr.Data.Race.Value) ~= "Fishman" or not GetSeaBeastTrial() then
                    return 
                end

                repeat
                    task.wait()
                    spawn(function()
                        _tp(CFrame.new(GetSeaBeastTrial().HumanoidRootPart.Position.X, game:GetService("Workspace").Map["WaterBase-Plane"].Position.Y + 300, GetSeaBeastTrial().HumanoidRootPart.Position.Z))
                    end)
                    MousePos = GetSeaBeastTrial().HumanoidRootPart.Position
                    Useskills("Melee", "Z")
                    Useskills("Melee", "X")
                    Useskills("Melee", "C")
                    wait(0.1)
                    Useskills("Sword", "Z")
                    Useskills("Sword", "X")
                    wait(0.1)
                    Useskills("Blox Fruit", "Z")
                    Useskills("Blox Fruit", "X")
                    Useskills("Blox Fruit", "C")
                    wait(0.1)
                    Useskills("Gun", "Z")
                    Useskills("Gun", "X")
                until _G.Complete_Trials == false or not GetSeaBeastTrial()
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            pcall(function()
                if not (not _G.Complete_Trials or not (tostring(plr.Data.Race.Value) == "Cyborg")) then
                    _tp(workspace.Map.CyborgTrial.Floor.CFrame * CFrame.new(0, 500, 0))
                end
            end)
        end
    end)
    spawn(function()
        if not wait(0.1) then
            return 
        end

        repeat
            pcall(function()
                if not (not _G.Complete_Trials or not (tostring(plr.Data.Race.Value) == "Skypiea")) then
                    notween(workspace.Map.SkyTrial.Model.FinishPart.CFrame)
                end
            end)
            local v1644 = false

            while true do
                if not wait(0.1) then
                    break
                end

                v1644 = true
                break
            end
        until not v1644
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            pcall(function()
                if not (not _G.Complete_Trials or not (tostring(plr.Data.Race.Value) == "Human" or tostring(plr.Data.Race.Value) == "Ghoul")) then
                    local v1645 = GetConnectionEnemies({"Ancient Vampire", "Ancient Zombie"})

                    if v1645 then
                        repeat
                            wait()
                            Attack.Kill(v1645, _G.Complete_Trials)
                        until _G.Complete_Trials == false or not v1645.Parent or v1645.Humanoid.Health <= 0
                    end
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not task.wait(0.1) then
                break
            end

            pcall(function()
                if _G.Defeating then
                    for v1646, child62 in pairs(workspace.Characters:GetChildren()) do
                        if child62.Name ~= plr.Name and 0 < child62.Humanoid.Health and child62:FindFirstChild("HumanoidRootPart") and not (not child62.Parent or not ((Root.Position - child62.HumanoidRootPart.Position).Magnitude <= 250)) then
                            while true do
                                task.wait()
                                EquipWeapon(_G.SelectWeapon)
                                _tp(child62.HumanoidRootPart.CFrame * CFrame.new(0, 0, 15))
                                sethiddenproperty(plr, "SimulationRadius", math.huge)

                                if _G.Defeating == false or not (not (child62.Humanoid.Health <= 0) and child62.Parent) then
                                    break
                                end

                                if not (not child62:FindFirstChild("HumanoidRootPart") or not child62:FindFirstChild("Humanoid")) then
                                    continue
                                end

                                break
                            end
                        end
                    end
                end
            end)
        end
    end)

    function printBeltName(v1648)
        if type(v1648) == "table" and v1648.Quest.BeltName then
            return v1648.Quest.BeltName
        end
    end

    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            if not _G.Dojoo then
                continue
            end

            pcall(function()
                local v1649 = {{NPC = "Dojo Trainer", Command = "RequestQuest"}}
                local response4 = replicated.Modules.Net:FindFirstChild("RF/InteractDragonQuest"):InvokeServer(unpack(v1649))
                local v1651 = printBeltName(response4)
                local v1652 = debug
                local v1653 = false

                repeat
                    if v1652 == false and not response4 and not v1651 then
                        _tp(CFrame.new(5865.0234375, 1208.3154296875, 871.15185546875))
                        debug = true
                    elseif debug == true and (CFrame.new(5865.0234375, 1208.3154296875, 871.15185546875).Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 50 then
                        if v1651 == "White" then
                            local v1654 = GetConnectionEnemies("Skull Slayer")

                            if not v1654 then
                                _tp(CFrame.new(-16759.58984375, 71.28376770019531, 1595.3399658203125))
                            else
                                while true do
                                    task.wait()
                                    Attack.Kill(v1654, _G.Dojoo)
                                    response4 = replicated.Modules.Net:FindFirstChild("RF/InteractDragonQuest"):InvokeServer(unpack(v1649))

                                    if not response4 or not _G.Dojoo then
                                        break
                                    end

                                    if Attack.Alive(v1654) then
                                        continue
                                    end

                                    break
                                end
                            end
                        else
                            if v1651 == "Yellow" then
                                while true do
                                    task.wait(1)
                                    _G.SeaBeast1 = true
                                    _G.TerrorShark = true
                                    _G.Shark = true
                                    _G.Piranha = true
                                    _G.MobCrew = true
                                    _G.FishBoat = true
                                    _G.SailBoats = true
                                    response4 = replicated.Modules.Net:FindFirstChild("RF/InteractDragonQuest"):InvokeServer(unpack(v1649))

                                    if not _G.Dojoo then
                                        break
                                    end

                                    if response4 then
                                        continue
                                    end

                                    break
                                end

                                _G.SeaBeast1 = false
                                _G.TerrorShark = false
                                _G.Shark = false
                                _G.Piranha = false
                                _G.MobCrew = false
                                _G.FishBoat = false
                                v1653 = true
                                break
                            end

                            if v1651 == "Green" then
                                while true do
                                    task.wait(1)
                                    _G.SailBoats = true
                                    response4 = replicated.Modules.Net:FindFirstChild("RF/InteractDragonQuest"):InvokeServer(unpack(v1649))

                                    if not _G.Dojoo then
                                        break
                                    end

                                    if response4 then
                                        continue
                                    end

                                    break
                                end

                                v1653 = true
                                break
                            end

                            if v1651 == "Purple" then
                                repeat
                                    task.wait(1)
                                    _G.FarmEliteHunt = true
                                    response4 = replicated.Modules.Net:FindFirstChild("RF/InteractDragonQuest"):InvokeServer(unpack(v1649))
                                until not _G.Dojoo or not response4

                                _G.FarmEliteHunt = false
                            elseif v1651 == "Red" then
                                while true do
                                    task.wait(1)
                                    _G.SailBoats = true
                                    _G.FishBoat = true
                                    response4 = replicated.Modules.Net:FindFirstChild("RF/InteractDragonQuest"):InvokeServer(unpack(v1649))

                                    if not _G.Dojoo then
                                        break
                                    end

                                    if response4 then
                                        continue
                                    end

                                    break
                                end

                                _G.SailBoats = false
                                _G.FishBoat = false
                            elseif v1651 == "Black" then
                                repeat
                                    task.wait(1)
                                    local PrehistoricIsland = workspace.Map:FindFirstChild("PrehistoricIsland")

                                    if not PrehistoricIsland and not workspace._WorldOrigin.Locations.FindFirstChild(workspace._WorldOrigin.Locations, "Prehistoric Island") then
                                        _G.Prehis_Find = true
                                        _G.Prehis_Skills = false
                                    else
                                        _G.Prehis_Find = true

                                        if not PrehistoricIsland or (not PrehistoricIsland:FindFirstChild("Core") or not PrehistoricIsland.Core.FindFirstChild(PrehistoricIsland.Core, "ActivationPrompt")) or not PrehistoricIsland.Core.ActivationPrompt.FindFirstChild(PrehistoricIsland.Core.ActivationPrompt, "ProximityPrompt", true) then
                                            _G.Prehis_Skills = true
                                            _G.Prehis_Find = false
                                        else
                                            _G.Prehis_Skills = false
                                            _G.Prehis_Find = true
                                        end
                                    end

                                    response4 = replicated.Modules.Net:FindFirstChild("RF/InteractDragonQuest"):InvokeServer(unpack(v1649))
                                until not _G.Dojoo or not response4

                                _G.Prehis_Find = PrehisUser.Find
                                _G.Prehis_Skills = PrehisUser.Skills
                            elseif v1651 == "Orange" or v1651 == "Blue" then
                                return nil
                            end
                        end
                    end
                until true

                if v1653 then
                    _G.SailBoats = false
                end

                if not response4 then
                    debug = false
                    replicated.Modules.Net:FindFirstChild("RF/InteractDragonQuest"):InvokeServer({NPC = "Dojo Trainer", Command = "ClaimQuest"})
                end
            end)
        end
    end)

    function checkQuesta()
        local v1656 = {{Context = "Check"}}
        pcall(function()
            game:GetService("ReplicatedStorage"):WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RF/DragonHunter"):InvokeServer({Context = "RequestQuest"})
        end)
        local response5
        local ok13, result13 = pcall(function()
            response5 = game:GetService("ReplicatedStorage"):WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RF/DragonHunter"):InvokeServer(unpack(v1656))
        end)
        local v1660 = false
        local v1661
        local v1662
        local v1663

        if response5 and response5.Text then
            v1660 = true
            local Text2 = response5.Text

            if not string.find(tostring(Text2), "Defeat") then
                if string.find(tostring(Text2), "Destroy") then
                    v1662 = 10
                    v1661 = 2
                    v1663 = nil
                end
            else
                v1661 = 1
                v1662 = tonumber(string.sub(tostring(Text2), 8, 9))

                for key27, value52 in pairs({"Hydra Enforcer", "Venomous Assailant"}) do
                    if string.find(Text2, value52) then
                        v1663 = value52
                        break
                    end
                end
            end
        end

        return v1660, v1663, v1662, v1661
    end

    function BackTODoJo()
        for v1667, child63 in pairs(game:GetService("Players").LocalPlayer.PlayerGui.Notifications:GetChildren()) do
            if child63.Name == "NotificationTemplate" and string.find(child63.Text, "Head back to the Dojo to complete more tasks") then
                return true
            end
        end

        return false
    end

    function DragonMobClear(v1669, v1670, v1671)
        if not workspace.Enemies:FindFirstChild(v1670) then
            _tp(v1671)
        else
            for v1672, child64 in pairs(workspace.Enemies:GetChildren()) do
                if child64.Name == v1670 and Attack.Alive(child64) and v1669 then
                    Attack.Kill(child64, v1669)
                end
            end
        end
    end

    function GetQuestDracoLevel()
        return replicated.Modules.Net:FindFirstChild("RF/InteractDragonQuest"):InvokeServer({NPC = "Dragon Wizard", Command = "Upgrade"})
    end

    spawn(function()
        while true do
            if not wait() then
                return 
            end

            if not _G.FarmBlazeEM then
                continue
            end

            pcall(function()
                local v1674, v1675, v1676, v1677 = checkQuesta()

                if v1674 == true and not BackTODoJo() then
                    if v1677 == 1 then
                        if v1675 == "Hydra Enforcer" or v1675 == "Venomous Assailant" then
                            while true do
                                wait()
                                DragonMobClear(true, v1675, CFrame.new(4620.61572265625, 1002.2954711914062, 399.0868835449219))

                                if not _G.FarmBlazeEM then
                                    break
                                end

                                if not (not v1674 or BackTODoJo()) then
                                    continue
                                end

                                break
                            end
                        end
                    elseif v1677 == 2 then
                        if workspace.Map.Waterfall.IslandModel:FindFirstChild("Meshes/bambootree", true) then
                            repeat
                                wait()
                                spawn(function()
                                    _tp(workspace.Map.Waterfall.IslandModel:FindFirstChild("Meshes/bambootree", true).CFrame * CFrame.new(4, 0, 0))
                                end)

                                if (workspace.Map.Waterfall.IslandModel:FindFirstChild("Meshes/bambootree", true).Position - Root.Position).Magnitude <= 200 then
                                    MousePos = workspace.Map.Waterfall.IslandModel:FindFirstChild("Meshes/bambootree", true).Position
                                    Useskills("Melee", "Z")
                                    Useskills("Melee", "X")
                                    Useskills("Melee", "C")
                                    wait(0.5)
                                    Useskills("Sword", "Z")
                                    Useskills("Sword", "X")
                                    wait(0.5)
                                    Useskills("Blox Fruit", "Z")
                                    Useskills("Blox Fruit", "X")
                                    Useskills("Blox Fruit", "C")
                                    wait(0.5)
                                    Useskills("Gun", "Z")
                                    Useskills("Gun", "X")
                                end
                            until not _G.FarmBlazeEM or not v1674 or BackTODoJo()
                        end

                        return 
                    end
                else
                    _tp(CFrame.new(5813, 1208, 884))
                    DragonMobClear(false, nil, nil)
                end
            end)
            break
        end

        while true do
            if not wait() then
                break
            end

            if not _G.FarmBlazeEM then
                continue
            end

            pcall(function()
                local v1678, v1679, v1680, v1681 = checkQuesta()

                if v1678 == true and not BackTODoJo() then
                    if v1681 == 1 then
                        if v1679 == "Hydra Enforcer" or v1679 == "Venomous Assailant" then
                            while true do
                                wait()
                                DragonMobClear(true, v1679, CFrame.new(4620.61572265625, 1002.2954711914062, 399.0868835449219))

                                if not _G.FarmBlazeEM then
                                    break
                                end

                                if not (not v1678 or BackTODoJo()) then
                                    continue
                                end

                                break
                            end
                        end
                    elseif v1681 == 2 then
                        if workspace.Map.Waterfall.IslandModel:FindFirstChild("Meshes/bambootree", true) then
                            repeat
                                wait()
                                spawn(function()
                                    _tp(workspace.Map.Waterfall.IslandModel:FindFirstChild("Meshes/bambootree", true).CFrame * CFrame.new(4, 0, 0))
                                end)

                                if (workspace.Map.Waterfall.IslandModel:FindFirstChild("Meshes/bambootree", true).Position - Root.Position).Magnitude <= 200 then
                                    MousePos = workspace.Map.Waterfall.IslandModel:FindFirstChild("Meshes/bambootree", true).Position
                                    Useskills("Melee", "Z")
                                    Useskills("Melee", "X")
                                    Useskills("Melee", "C")
                                    wait(0.5)
                                    Useskills("Sword", "Z")
                                    Useskills("Sword", "X")
                                    wait(0.5)
                                    Useskills("Blox Fruit", "Z")
                                    Useskills("Blox Fruit", "X")
                                    Useskills("Blox Fruit", "C")
                                    wait(0.5)
                                    Useskills("Gun", "Z")
                                    Useskills("Gun", "X")
                                end
                            until not _G.FarmBlazeEM or not v1678 or BackTODoJo()
                        end

                        return 
                    end
                else
                    _tp(CFrame.new(5813, 1208, 884))
                    DragonMobClear(false, nil, nil)
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            if not _G.FarmBlazeEM then
                continue
            end

            pcall(function()
                if workspace.EmberTemplate:FindFirstChild("Part") then
                    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = workspace.EmberTemplate.Part.CFrame
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            while true do
                pcall(function()
                    if _G.UPGDrago then
                        if GetQuestDracoLevel() == false then
                            return nil
                        end

                        if GetQuestDracoLevel() == true then
                            if 300 <= (CFrame.new(5814.42724609375, 1208.3267822265625, 884.5785522460938).Position - Root.Position).Magnitude then
                                _tp(CFrame.new(5814.42724609375, 1208.3267822265625, 884.5785522460938))
                            else
                                _tp(CFrame.new(5814.42724609375, 1208.3267822265625, 884.5785522460938))
                                replicated.Modules.Net:FindFirstChild("RF/InteractDragonQuest"):InvokeServer({NPC = "Dragon Wizard", Command = "Upgrade"})
                            end
                        end
                    end
                end)

                if wait(0.1) then
                    continue
                end

                return 
            end
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            pcall(function()
                if not (not _G.DragoV1 or not (GetM("Dragon Egg") <= 0)) then
                    while true do
                        wait()
                        _G.Prehis_Find = true
                        _G.Prehis_Skills = true
                        _G.Prehis_DE = true

                        if not _G.DragoV1 then
                            break
                        end

                        if not (1 <= GetM("Dragon Egg")) then
                            continue
                        end

                        break
                    end

                    _G.Prehis_Find = PrehisUser.Find
                    _G.Prehis_Skills = PrehisUser.Skills
                    _G.Prehis_DE = PrehisUser.DE
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            if not _G.AutoFireFlowers then
                continue
            end

            local FireFlowers = workspace:FindFirstChild("FireFlowers")
            local v1683 = GetConnectionEnemies("Forest Pirate")

            if not v1683 then
                _tp(CFrame.new(-13206.452148438, 425.89199829102, -7964.5537109375))
            else
                repeat
                    wait()
                    Attack.Kill(v1683, _G.AutoFireFlowers)

                    if not _G.AutoFireFlowers or not v1683.Parent or v1683.Humanoid.Health <= 0 then
                        break
                    end
                until FireFlowers
            end

            if not FireFlowers then
                continue
            end

            for v1684, child65 in pairs(FireFlowers:GetChildren()) do
                if not (not child65:IsA("Model") or not child65.PrimaryPart) then
                    local Position11 = child65.PrimaryPart.Position

                    if not ((Position11 - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 100) then
                        _tp(CFrame.new(Position11))
                    else
                        vim1:SendKeyEvent(true, "E", false, game)
                        wait(1.5)
                        vim1:SendKeyEvent(false, "E", false, game)
                    end
                end
            end
        end
    end)
    spawn(function()
        if not wait(0.1) then
            return 
        end

        repeat
            do
                pcall(function()
                    if _G.DragoV3 then
                        while true do
                            wait()
                            _G.DangerSc = "Lv Infinite"
                            _G.SailBoats = true
                            _G.TerrorShark = true

                            if _G.DragoV3 then
                                continue
                            end

                            _G.DangerSc = "Lv 1"
                            _G.SailBoats = false
                            _G.TerrorShark = false
                            return 
                        end
                    end
                end)
            end
        until not wait(0.1)
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                return 
            end

            if not _G.Relic123 then
                continue
            end

            pcall(function()
                if not workspace.Map:FindFirstChild("DracoTrial") then
                    local TrialTeleport = workspace.Map.PrehistoricIsland:FindFirstChild("TrialTeleport")

                    if not (not TrialTeleport or not TrialTeleport:IsA("Part")) then
                        _tp(CFrame.new(TrialTeleport.Position))
                    end
                else
                    replicated.Remotes.DracoTrial:InvokeServer()
                    wait(0.5)

                    while true do
                        wait()
                        _tp(CFrame.new(-39934.9765625, 10685.359375, 22999.34375))

                        if not _G.Relic123 then
                            break
                        end

                        if not (Root.Position == CFrame.new(-39934.9765625, 10685.359375, 22999.34375).Position) then
                            continue
                        end

                        break
                    end

                    while true do
                        wait()
                        _tp(CFrame.new(-40511.25390625, 9376.4013671875, 23458.37890625))

                        if not _G.Relic123 then
                            break
                        end

                        if not (Root.Position == CFrame.new(-40511.25390625, 9376.4013671875, 23458.37890625).Position) then
                            continue
                        end

                        break
                    end

                    wait(2.5)

                    while true do
                        wait()
                        _tp(CFrame.new(-39914.65625, 10685.384765625, 23000.177734375))

                        if not _G.Relic123 then
                            break
                        end

                        if not (Root.Position == CFrame.new(-39914.65625, 10685.384765625, 23000.177734375).Position) then
                            continue
                        end

                        break
                    end

                    while true do
                        wait()
                        _tp(CFrame.new(-40045.83203125, 9376.3984375, 22791.287109375))

                        if not _G.Relic123 then
                            break
                        end

                        if not (Root.Position == CFrame.new(-40045.83203125, 9376.3984375, 22791.287109375).Position) then
                            continue
                        end

                        break
                    end

                    wait(2.5)

                    while true do
                        wait()
                        _tp(CFrame.new(-39908.5, 10685.4052734375, 22990.04296875))

                        if not _G.Relic123 then
                            break
                        end

                        if not (Root.Position == CFrame.new(-39908.5, 10685.4052734375, 22990.04296875).Position) then
                            continue
                        end

                        break
                    end

                    while true do
                        wait()
                        _tp(CFrame.new(-39609.5, 9376.400390625, 23472.94335975))

                        if not _G.Relic123 then
                            break
                        end

                        if not (Root.Position == CFrame.new(-39609.5, 9376.400390625, 23472.94335975).Position) then
                            continue
                        end

                        break
                    end
                end
            end)
            break
        end

        while true do
            if not wait(0.1) then
                return 
            end

            if not _G.Relic123 then
                continue
            end

            pcall(function()
                if not workspace.Map:FindFirstChild("DracoTrial") then
                    local TrialTeleport2 = workspace.Map.PrehistoricIsland:FindFirstChild("TrialTeleport")

                    if not (not TrialTeleport2 or not TrialTeleport2:IsA("Part")) then
                        _tp(CFrame.new(TrialTeleport2.Position))
                    end
                else
                    replicated.Remotes.DracoTrial:InvokeServer()
                    wait(0.5)

                    while true do
                        wait()
                        _tp(CFrame.new(-39934.9765625, 10685.359375, 22999.34375))

                        if not _G.Relic123 then
                            break
                        end

                        if not (Root.Position == CFrame.new(-39934.9765625, 10685.359375, 22999.34375).Position) then
                            continue
                        end

                        break
                    end

                    while true do
                        wait()
                        _tp(CFrame.new(-40511.25390625, 9376.4013671875, 23458.37890625))

                        if not _G.Relic123 then
                            break
                        end

                        if not (Root.Position == CFrame.new(-40511.25390625, 9376.4013671875, 23458.37890625).Position) then
                            continue
                        end

                        break
                    end

                    wait(2.5)

                    while true do
                        wait()
                        _tp(CFrame.new(-39914.65625, 10685.384765625, 23000.177734375))

                        if not _G.Relic123 then
                            break
                        end

                        if not (Root.Position == CFrame.new(-39914.65625, 10685.384765625, 23000.177734375).Position) then
                            continue
                        end

                        break
                    end

                    while true do
                        wait()
                        _tp(CFrame.new(-40045.83203125, 9376.3984375, 22791.287109375))

                        if not _G.Relic123 then
                            break
                        end

                        if not (Root.Position == CFrame.new(-40045.83203125, 9376.3984375, 22791.287109375).Position) then
                            continue
                        end

                        break
                    end

                    wait(2.5)

                    while true do
                        wait()
                        _tp(CFrame.new(-39908.5, 10685.4052734375, 22990.04296875))

                        if not _G.Relic123 then
                            break
                        end

                        if not (Root.Position == CFrame.new(-39908.5, 10685.4052734375, 22990.04296875).Position) then
                            continue
                        end

                        break
                    end

                    while true do
                        wait()
                        _tp(CFrame.new(-39609.5, 9376.400390625, 23472.94335975))

                        if not _G.Relic123 then
                            break
                        end

                        if not (Root.Position == CFrame.new(-39609.5, 9376.400390625, 23472.94335975).Position) then
                            continue
                        end

                        break
                    end
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            pcall(function()
                if _G.TrainDrago then
                    local v1689 = {"Venomous Assailant", "Hydra Enforcer"}

                    for i10 = 1, # v1689, 1 do
                        if plr.Character:FindFirstChild("RaceEnergy").Value == 1 then
                            vim1:SendKeyEvent(true, "Y", false, game)
                            replicated.Remotes.CommF_:InvokeServer("UpgradeRace", "Buy", 2)
                            _tp(CFrame.new(4620.61572265625, 1002.2954711914062, 399.0868835449219))
                        elseif plr.Character:FindFirstChild("RaceTransformed").Value == false then
                            local v1691 = GetConnectionEnemies(v1689)

                            if not v1691 then
                                _tp(CFrame.new(4620.61572265625, 1002.2954711914062, 399.0868835449219))
                            else
                                while true do
                                    wait()
                                    Attack.Kill(v1691, _G.TrainDrago)

                                    if _G.TrainDrago == false or v1691.Humanoid.Health <= 0 then
                                        break
                                    end

                                    if v1691.Parent then
                                        continue
                                    end

                                    break
                                end
                            end
                        end
                    end
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            if not _G.TpDrago_Prehis then
                continue
            end

            local TrialTeleport3 = workspace.Map.PrehistoricIsland:FindFirstChild("TrialTeleport")

            if not TrialTeleport3 or not TrialTeleport3:IsA("Part") then
                continue
            end

            _tp(CFrame.new(TrialTeleport3.Position))
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            if not _G.BuyDrago then
                continue
            end

            pcall(function()
                if 300 <= (CFrame.new(5814.42724609375, 1208.3267822265625, 884.5785522460938).Position - Root.Position).Magnitude then
                    _tp(CFrame.new(5814.42724609375, 1208.3267822265625, 884.5785522460938))
                else
                    _tp(CFrame.new(5814.42724609375, 1208.3267822265625, 884.5785522460938))
                    replicated.Modules.Net:FindFirstChild("RF/InteractDragonQuest"):InvokeServer({NPC = "Dragon Wizard", Command = "DragonRace"})
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            if not _G.DT_Uzoth then
                continue
            end

            local v1693 = CFrame.new(5661.89014, 1211.31909, 864.836731, 0.811413169, -1.36805838e-08, -0.584473014, 4.75227395e-08, 1, 4.25682458e-08, 0.584473014, -6.23161966e-08, 0.811413169)
            _tp(v1693)

            if not ((v1693.Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 25) then
                continue
            end

            replicated.Modules.Net["RF/InteractDragonQuest"]:InvokeServer({NPC = "Uzoth", Command = "Upgrade"})
        end
    end)
    task.spawn(function()
        local v1694 = game:GetService("ReplicatedStorage").Modules.Net["RF/Craft"]

        repeat
            if not task.wait(0.3) then
                return 
            end
        until getgenv().AutoCraftVolcanic

        while true do
            pcall(function()
                v1694:InvokeServer("PossibleHardcode", "Volcanic Magnet")
            end)
            getgenv().AutoCraftVolcanic = false

            repeat
                if not task.wait(0.3) then
                    return 
                end
            until getgenv().AutoCraftVolcanic
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            pcall(function()
                local PrehisFind = _G.Prehis_Find

                repeat
                    if not PrehisFind then
                        break
                    end

                    local Character20 = plr.Character

                    if Character20 then
                        local HumanoidRootPart16 = Character20:FindFirstChild("HumanoidRootPart")
                        local Humanoid15 = Character20:FindFirstChild("Humanoid")

                        if not (not HumanoidRootPart16 or not Humanoid15 or Humanoid15.Health <= 0) then
                            local PrehistoricIsland2 = workspace._WorldOrigin.Locations:FindFirstChild("Prehistoric Island", true)

                            if PrehistoricIsland2 then
                                local v1700 = PrehistoricIsland2:FindFirstChild("HeadTeleport", true) or PrehistoricIsland2:FindFirstChild("Teleport_Head", true) or PrehistoricIsland2:FindFirstChild("Head", true)

                                if not v1700 then
                                    local Position12 = PrehistoricIsland2.CFrame.Position
                                    _tp(CFrame.new(Position12 - (Position12 - HumanoidRootPart16.Position).Unit * 250 + Vector3.new(0, 60, 0)))
                                else
                                    local CFrame3 = v1700.CFrame
                                    local v1703 = CFrame3.Position - CFrame3.LookVector * 40 + Vector3.new(0, 20, 0)

                                    if 30 < (v1703 - HumanoidRootPart16.Position).Magnitude then
                                        _tp(CFrame.new(v1703))
                                    end
                                end

                                break
                            end

                            local v1704 = CheckBoat()

                            if not v1704 then
                                local v1705 = CFrame.new(-16927.451, 9.086, 433.864)
                                TeleportToTarget(v1705)

                                if (v1705.Position - HumanoidRootPart16.Position).Magnitude <= 10 then
                                    replicated.Remotes.CommF_:InvokeServer("BuyBoat", _G.SelectedBoat or "Guardian")
                                end
                            else
                                if not (Humanoid15.Sit == false) then
                                    local v1706 = CFrame.new(-10000000, 31, 37016.25)
                                    targetDestination = v1706

                                    if not CheckEnemiesBoat() and not CheckTerrorShark() and not CheckPirateGrandBrigade() then
                                        _tp(v1706)
                                    else
                                        _tp(CFrame.new(-10000000, 150, 37016.25))
                                    end

                                    break
                                end

                                _tp(v1704.VehicleSeat.CFrame * CFrame.new(0, 1, 0))
                            end
                        end
                    end
                until true
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait() then
                break
            end

            if not _G.AutoStartPrehistoric then
                continue
            end

            pcall(function()
                if workspace._WorldOrigin.Locations:FindFirstChild("Prehistoric Island", true) then
                    local PrehistoricIsland3 = workspace.Map:FindFirstChild("PrehistoricIsland", true)

                    if not (not PrehistoricIsland3 or not PrehistoricIsland3:FindFirstChild("Core")) then
                        local ActivationPrompt = PrehistoricIsland3.Core:FindFirstChild("ActivationPrompt", true)

                        if not (not ActivationPrompt or not ActivationPrompt:FindFirstChild("ProximityPrompt")) then
                            if plr:DistanceFromCharacter(ActivationPrompt.CFrame.Position) <= 150 then
                                fireproximityprompt(ActivationPrompt.ProximityPrompt, math.huge)
                                vim1:SendKeyEvent(true, "E", false, game)
                                wait(1.5)
                                vim1:SendKeyEvent(false, "E", false, game)
                            end

                            _tp(ActivationPrompt.CFrame)
                        end
                    end
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.3) then
                break
            end

            if not _G.Prehis_Skills then
                continue
            end

            pcall(function()
                local PrehistoricIsland4 = workspace.Map:FindFirstChild("PrehistoricIsland")
                local v1710 = false

                repeat
                    if PrehistoricIsland4 then
                        for v1711, descendant16 in pairs(PrehistoricIsland4:GetDescendants()) do
                            if not (not descendant16:IsA("BasePart") and not descendant16:IsA("MeshPart")) and descendant16.Name:lower():find("lava") then
                                descendant16:Destroy()
                            end
                        end

                        local Core2 = PrehistoricIsland4:FindFirstChild("Core")

                        if not Core2 then
                            v1710 = true
                            break
                        end

                        local InteriorLava = Core2:FindFirstChild("InteriorLava")

                        if InteriorLava then
                            InteriorLava:Destroy()
                        end

                        v1710 = true
                    end
                until true

                if v1710 then
                    local TrialTeleport4 = PrehistoricIsland4:FindFirstChild("TrialTeleport")

                    for v1716, descendant17 in pairs(PrehistoricIsland4:GetDescendants()) do
                        if descendant17.Name == "TouchInterest" and (not TrialTeleport4 or not descendant17:IsDescendantOf(TrialTeleport4)) then
                            descendant17.Parent:Destroy()
                        end
                    end
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            if not _G.Prehis_Skills then
                continue
            end

            pcall(function()
                local v1718 = GetConnectionEnemies("Lava Golem")

                if not (not v1718 or not v1718:FindFirstChild("Humanoid")) then
                    repeat
                        wait(0.1)
                        Attack.Kill(v1718, true)
                        v1718.Humanoid:ChangeState(15)

                        if not _G.Prehis_Skills or not v1718.Parent then
                            break
                        end
                    until v1718.Humanoid.Health <= 0
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            if not _G.Prehis_Skills then
                continue
            end

            pcall(function()
                local PrehistoricIsland5 = workspace.Map:FindFirstChild("PrehistoricIsland")

                if PrehistoricIsland5 then
                    local Core3 = PrehistoricIsland5:FindFirstChild("Core")

                    if Core3 then
                        local VolcanoRocks = Core3:FindFirstChild("VolcanoRocks")

                        if VolcanoRocks then
                            for v1722, child66 in pairs(VolcanoRocks:GetChildren()) do
                                local VFXLayer = child66:FindFirstChild("VFXLayer")
                                local v1725 = VFXLayer and VFXLayer:FindFirstChild("At0")
                                local v1726 = v1725 and v1725:FindFirstChild("Glow")

                                if v1726 then
                                    while true do
                                        if not v1726.Enabled then
                                            break
                                        end

                                        wait(0.1)
                                        _tp(VFXLayer.CFrame)

                                        if plr:DistanceFromCharacter(VFXLayer.CFrame.Position) <= 150 then
                                            MousePos = VFXLayer.CFrame.Position
                                            Useskills("Melee", "Z")
                                            wait(0.4)
                                            Useskills("Melee", "X")
                                            wait(0.4)
                                            Useskills("Melee", "C")
                                            wait(0.4)
                                            Useskills("Blox Fruit", "Z")
                                            wait(0.4)
                                            Useskills("Blox Fruit", "X")
                                            wait(0.4)
                                            Useskills("Blox Fruit", "C")
                                        end

                                        if _G.Prehis_Skills then
                                            continue
                                        end

                                        break
                                    end
                                end
                            end
                        end
                    end
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not task.wait(0.1) then
                break
            end

            if not _G.KillAuraFull then
                continue
            end

            pcall(function()
                local LocalPlayer13 = game.Players.LocalPlayer
                local Character21 = LocalPlayer13.Character
                local v1729 = Character21 and Character21:FindFirstChild("HumanoidRootPart")

                if v1729 then
                    sethiddenproperty(LocalPlayer13, "SimulationRadius", math.huge)

                    for v1730, child67 in pairs(workspace.Enemies:GetChildren()) do
                        if not (not child67:FindFirstChild("Humanoid") or not child67:FindFirstChild("HumanoidRootPart")) and not (not ((child67.HumanoidRootPart.Position - v1729.Position).Magnitude <= (Range or 100)) or not (0 < child67.Humanoid.Health)) then
                            child67.Humanoid.Health = 0
                            child67.HumanoidRootPart.CanCollide = false
                            child67:BreakJoints()
                        end
                    end
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            pcall(function()
                if not (not _G.Prehis_DB or not workspace:FindFirstChild("DinoBone")) then
                    for v1732, child68 in pairs(workspace:GetChildren()) do
                        if child68.Name == "DinoBone" then
                            _tp(child68.CFrame)
                        end
                    end
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            pcall(function()
                if _G.Prehis_DE then
                    local PrehistoricIsland6 = workspace.Map:FindFirstChild("PrehistoricIsland")

                    if not (not PrehistoricIsland6 or not PrehistoricIsland6:FindFirstChild("Core") or not PrehistoricIsland6.Core.FindFirstChild(PrehistoricIsland6.Core, "SpawnedDragonEggs")) then
                        local DragonEgg = PrehistoricIsland6.Core.SpawnedDragonEggs:FindFirstChild("DragonEgg")

                        if not (not DragonEgg or not DragonEgg:FindFirstChild("Molten") or not DragonEgg.Molten.FindFirstChild(DragonEgg.Molten, "ProximityPrompt")) then
                            _tp(DragonEgg.Molten.CFrame)
                            fireproximityprompt(DragonEgg.Molten.ProximityPrompt, 30)
                        end
                    end
                end
            end)
        end
    end)
    spawn(function()
        if not wait(0.1) then
            return 
        end

        repeat
            pcall(function()
                if _G.ResetPH then
                    local TrialTeleport5 = workspace.Map.PrehistoricIsland:FindFirstChild("TrialTeleport")

                    if not TrialTeleport5 or not TrialTeleport5:FindFirstChild("TouchInterest") then
                        if workspace:FindFirstChild("DinoBone") then
                            for v1737, child69 in pairs(workspace:GetChildren()) do
                                if child69.Name == "DinoBone" then
                                    _tp(child69.CFrame)
                                end
                            end
                        end
                    elseif 10 < tick() - (getgenv().LastPHReset or 0) then
                        getgenv().LastPHReset = tick()
                        plr.Character.Humanoid.Health = 0
                    end
                end
            end)
            local v1739 = false

            while true do
                if not wait(0.1) then
                    break
                end

                v1739 = true
                break
            end
        until not v1739
    end)
    ListSeaBoat = {"Guardian", "PirateGrandBrigade", "MarineGrandBrigade", "PirateBrigade", "MarineBrigade", "PirateSloop", "MarineSloop", "Beast Hunter"}
    v507 = table.create(7)
    v508 = "Lv 1"
end

local LocalPlayer14
local v1741
local v1742

do
    v507[1] = v508
    v507[2] = "Lv 2"
    v507[3] = "Lv 3"
    v507[4] = "Lv 4"
    v507[5] = "Lv 5"
    v507[6] = "Lv 6"
    v507[7] = "Lv Infinite"
    ListSeaZone = v507
    spawn(function()
        while true do
            if not wait() then
                break
            end

            pcall(function()
                if getgenv().AutoPressW and game.Players.LocalPlayer.Character:WaitForChild("Humanoid").Sit == true then
                    game:GetService("VirtualInputManager"):SendKeyEvent(true, "W", false, game)
                end
            end)
        end
    end)
    spawn(function()
        if not wait() then
            return 
        end

        repeat
            pcall(function()
                for v1743, child70 in pairs(game:GetService("Workspace").Boats:GetChildren()) do
                    for v1745, descendant18 in pairs(child70:GetDescendants()) do
                        if descendant18:IsA("BasePart") then
                            if not getgenv().NoClipShip and not getgenv().FindPrehistoric then
                                descendant18.CanCollide = true
                            else
                                descendant18.CanCollide = false
                            end
                        end
                    end
                end
            end)
            local v1747 = false

            while true do
                if not wait() then
                    break
                end

                v1747 = true
                break
            end
        until not v1747
    end)
    spawn(function()
        while true do
            if not wait() then
                break
            end

            if not _G.SailBoats then
                continue
            end

            pcall(function()
                local v1748 = CheckBoat()
                local v1749 = false
                local v1750
                local v1751
                local v1752
                local v1753

                repeat
                    if not v1748 and (not CheckShark() or not _G.Shark) and (not CheckTerrorShark() or not _G.TerrorShark) and (not CheckFishCrew() or not _G.MobCrew) and ((not CheckPiranha() or not _G.Piranha) and (not CheckEnemiesBoat() or not _G.FishBoat) and (not CheckSeaBeast() or not _G.SeaBeast1)) and ((not _G.PGB or not CheckPirateGrandBrigade()) and (not _G.HCM or not CheckHauntedCrew()) and (not _G.Leviathan1 or not CheckLeviathan())) then
                        local v1754 = CFrame.new(-16927.451, 9.086, 433.864)
                        TeleportToTarget(v1754)

                        if (v1754.Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 10 then
                            replicated.Remotes.CommF_:InvokeServer("BuyBoat", _G.SelectedBoat)
                        end
                    elseif not (not v1748 or not (not CheckShark() or not _G.Shark) or not ((not CheckTerrorShark() or not _G.TerrorShark) and ((not CheckFishCrew() or not _G.MobCrew) and (not CheckPiranha() or not _G.Piranha)) and (not CheckEnemiesBoat() or not _G.FishBoat) and ((not CheckSeaBeast() or not _G.SeaBeast1) and (not _G.PGB or not CheckPirateGrandBrigade()) and (not _G.HCM or not CheckHauntedCrew())) and (not _G.Leviathan1 or not CheckLeviathan()))) then
                        if plr.Character.Humanoid.Sit == false then
                            _tp(v1748.VehicleSeat.CFrame * CFrame.new(0, 1, 0))
                        elseif _G.DangerSc == "Lv 1" then
                            CFrameSelectedZone = CFrame.new(-21998.375, 30.0006084, -682.309143)

                            repeat
                                wait()
                                local v1755
                                local v1756

                                if not _G.FishBoat and CheckEnemiesBoat() or not _G.PGB and CheckPirateGrandBrigade() or not _G.TerrorShark and CheckTerrorShark() then
                                    v1755 = _tp
                                    v1756 = CFrameSelectedZone * CFrame.new(0, 150, 0)
                                else
                                    v1755 = _tp
                                    v1756 = CFrameSelectedZone
                                end

                                v1755(v1756)
                            until _G.SailBoats == false or not (not CheckShark() or not _G.Shark) or not (not CheckTerrorShark() or not _G.TerrorShark) or not (not CheckFishCrew() or not _G.MobCrew) or not ((not CheckPiranha() or not _G.Piranha) and (not CheckSeaBeast() or not _G.SeaBeast1) and (not CheckEnemiesBoat() or not _G.FishBoat)) or not ((not _G.Leviathan1 or not CheckLeviathan()) and (not _G.HCM or not CheckHauntedCrew()) and ((not _G.PGB or not CheckPirateGrandBrigade()) and not (plr.Character.WaitForChild(plr.Character, "Humanoid").Sit == false)))

                            plr.Character.Humanoid.Sit = false
                        else
                            if _G.DangerSc == "Lv 2" then
                                v1750 = CFrame.new
                                v1751 = -26779.5215
                                v1752 = 30.0005474
                                v1753 = -822.858032
                                v1749 = true
                                break
                            end

                            if _G.DangerSc == "Lv 3" then
                                v1750 = CFrame.new
                                v1751 = -31171.957
                                v1752 = 30.0001011
                                v1753 = -2256.93774
                                v1749 = true
                                break
                            end

                            if _G.DangerSc == "Lv 4" then
                                v1750 = CFrame.new
                                v1751 = -34054.6875
                                v1752 = 30.2187767
                                v1753 = -2560.12012
                                v1749 = true
                                break
                            end

                            if _G.DangerSc == "Lv 5" then
                                v1750 = CFrame.new
                                v1751 = -38887.5547
                                v1752 = 30.0004578
                                v1753 = -2162.99023
                                v1749 = true
                                break
                            end

                            if _G.DangerSc == "Lv 6" then
                                v1750 = CFrame.new
                                v1751 = -44541.7617
                                v1752 = 30.0003204
                                v1753 = -1244.8584
                                v1749 = true
                                break
                            end

                            if _G.DangerSc == "Lv Infinite" then
                                v1750 = CFrame.new
                                v1751 = -10000000
                                v1752 = 31
                                v1753 = 37016.25
                                v1749 = true
                                break
                            end

                            repeat
                                wait()
                                local v1757
                                local v1758

                                if not _G.FishBoat and CheckEnemiesBoat() or not _G.PGB and CheckPirateGrandBrigade() or not _G.TerrorShark and CheckTerrorShark() then
                                    v1757 = _tp
                                    v1758 = CFrameSelectedZone * CFrame.new(0, 150, 0)
                                else
                                    v1757 = _tp
                                    v1758 = CFrameSelectedZone
                                end

                                v1757(v1758)
                            until _G.SailBoats == false or not (not CheckShark() or not _G.Shark) or not (not CheckTerrorShark() or not _G.TerrorShark) or not (not CheckFishCrew() or not _G.MobCrew) or not ((not CheckPiranha() or not _G.Piranha) and (not CheckSeaBeast() or not _G.SeaBeast1) and (not CheckEnemiesBoat() or not _G.FishBoat)) or not ((not _G.Leviathan1 or not CheckLeviathan()) and (not _G.HCM or not CheckHauntedCrew()) and ((not _G.PGB or not CheckPirateGrandBrigade()) and not (plr.Character.WaitForChild(plr.Character, "Humanoid").Sit == false)))

                            plr.Character.Humanoid.Sit = false
                        end
                    end
                until true

                if v1749 then
                    CFrameSelectedZone = v1750(v1751, v1752, v1753)

                    repeat
                        wait()
                        local v1759
                        local v1760

                        if not _G.FishBoat and CheckEnemiesBoat() or not _G.PGB and CheckPirateGrandBrigade() or not _G.TerrorShark and CheckTerrorShark() then
                            v1759 = _tp
                            v1760 = CFrameSelectedZone * CFrame.new(0, 150, 0)
                        else
                            v1759 = _tp
                            v1760 = CFrameSelectedZone
                        end

                        v1759(v1760)
                    until _G.SailBoats == false or not (not CheckShark() or not _G.Shark) or not (not CheckTerrorShark() or not _G.TerrorShark) or not (not CheckFishCrew() or not _G.MobCrew) or not ((not CheckPiranha() or not _G.Piranha) and (not CheckSeaBeast() or not _G.SeaBeast1) and (not CheckEnemiesBoat() or not _G.FishBoat)) or not ((not _G.Leviathan1 or not CheckLeviathan()) and (not _G.HCM or not CheckHauntedCrew()) and ((not _G.PGB or not CheckPirateGrandBrigade()) and not (plr.Character.WaitForChild(plr.Character, "Humanoid").Sit == false)))

                    plr.Character.Humanoid.Sit = false
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            pcall(function()
                for v1761, child71 in pairs(workspace.Boats:GetChildren()) do
                    for v1763, descendant19 in pairs(workspace.Boats[child71.Name]:GetDescendants()) do
                        if descendant19:IsA("BasePart") then
                            if not _G.SailBoats and not _G.Prehis_Find and not _G.FindMirage and (not _G.SailBoat_Hydra and not _G.AutofindKitIs) then
                                descendant19.CanCollide = true
                            else
                                descendant19.CanCollide = false
                            end
                        end
                    end
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait() then
                break
            end

            pcall(function()
                do
                    local v1765

                    if _G.Shark then
                        v1765 = {"Shark"}

                        if CheckShark() then
                            for v1766, child72 in pairs(workspace.Enemies:GetChildren()) do
                                if not table.find(v1765, child72.Name) then
                                    continue
                                end

                                if Attack.Alive(child72) then
                                    while true do
                                        task.wait()
                                        Attack.Kill(child72, _G.Shark)

                                        if _G.Shark == false then
                                            break
                                        end

                                        if not child72.Parent then
                                            break
                                        end

                                        if not (child72.Humanoid.Health <= 0) then
                                            continue
                                        end

                                        break
                                    end
                                end
                            end
                        end
                    end

                    if _G.TerrorShark then
                        v1765 = {"Terrorshark"}

                        if CheckTerrorShark() then
                            for v1768, child73 in pairs(workspace.Enemies:GetChildren()) do
                                if not table.find(v1765, child73.Name) then
                                    continue
                                end

                                if Attack.Alive(child73) then
                                    while true do
                                        task.wait()
                                        Attack.KillSea(child73, _G.TerrorShark)

                                        if _G.TerrorShark == false then
                                            break
                                        end

                                        if not child73.Parent then
                                            break
                                        end

                                        if not (child73.Humanoid.Health <= 0) then
                                            continue
                                        end

                                        break
                                    end
                                end
                            end
                        end
                    end

                    if _G.Piranha then
                        v1765 = {"Piranha"}

                        if CheckPiranha() then
                            for v1770, child74 in pairs(workspace.Enemies:GetChildren()) do
                                if not table.find(v1765, child74.Name) then
                                    continue
                                end

                                if Attack.Alive(child74) then
                                    while true do
                                        task.wait()
                                        Attack.Kill(child74, _G.Piranha)

                                        if _G.Piranha == false then
                                            break
                                        end

                                        if not child74.Parent then
                                            break
                                        end

                                        if not (child74.Humanoid.Health <= 0) then
                                            continue
                                        end

                                        break
                                    end
                                end
                            end
                        end
                    end

                    if _G.MobCrew then
                        v1765 = {"Fish Crew Member"}

                        if CheckFishCrew() then
                            for v1772, child75 in pairs(workspace.Enemies:GetChildren()) do
                                if not table.find(v1765, child75.Name) then
                                    continue
                                end

                                if Attack.Alive(child75) then
                                    while true do
                                        task.wait()
                                        Attack.Kill(child75, _G.MobCrew)

                                        if _G.MobCrew == false then
                                            break
                                        end

                                        if not child75.Parent then
                                            break
                                        end

                                        if not (child75.Humanoid.Health <= 0) then
                                            continue
                                        end

                                        break
                                    end
                                end
                            end
                        end
                    end

                    if _G.HCM then
                        v1765 = {"Haunted Crew Member"}

                        if CheckHauntedCrew() then
                            for v1774, child76 in pairs(workspace.Enemies:GetChildren()) do
                                if not table.find(v1765, child76.Name) then
                                    continue
                                end

                                if Attack.Alive(child76) then
                                    while true do
                                        task.wait()
                                        Attack.Kill(child76, _G.HCM)

                                        if _G.HCM == false then
                                            break
                                        end

                                        if not child76.Parent then
                                            break
                                        end

                                        if not (child76.Humanoid.Health <= 0) then
                                            continue
                                        end

                                        break
                                    end
                                end
                            end
                        end
                    end

                    local v1776
                    local v1777
                    local v1778
                    local v1779

                    if _G.SeaBeast1 and workspace.SeaBeasts:FindFirstChild("SeaBeast1") then
                        for v1780, child77 in pairs(workspace.SeaBeasts:GetChildren()) do
                            v1776 = child77

                            if not child77:FindFirstChild("HumanoidRootPart") then
                                continue
                            end

                            if child77:FindFirstChild("Health") and 0 < child77.Health.Value then
                                repeat
                                    task.wait()
                                    spawn(function()
                                        _tp(CFrame.new(v1776.HumanoidRootPart.Position.X, game:GetService("Workspace").Map["WaterBase-Plane"].Position.Y + 200, v1776.HumanoidRootPart.Position.Z))
                                    end)

                                    if plr:DistanceFromCharacter(child77.HumanoidRootPart.CFrame.Position) <= 500 then
                                        AitSeaSkill_Custom = child77.HumanoidRootPart.CFrame
                                        MousePos = AitSeaSkill_Custom.Position

                                        if not CheckF() then
                                            Useskills("Melee", "Z")
                                            Useskills("Melee", "X")
                                            Useskills("Melee", "C")
                                            wait(0.1)
                                            Useskills("Sword", "Z")
                                            Useskills("Sword", "X")
                                            wait(0.1)
                                            Useskills("Blox Fruit", "Z")
                                            Useskills("Blox Fruit", "X")
                                            Useskills("Blox Fruit", "C")
                                            wait(0.1)
                                            Useskills("Gun", "Z")
                                            v1778 = Useskills
                                            v1779 = "Gun"
                                            v1777 = "X"
                                        else
                                            weaponSc("Blox Fruit")
                                            Useskills("Blox Fruit", "Z")
                                            Useskills("Blox Fruit", "X")
                                            v1778 = Useskills
                                            v1779 = "Blox Fruit"
                                            v1777 = "C"
                                        end

                                        v1778(v1779, v1777)
                                    end

                                    if _G.SeaBeast1 == false then
                                        break
                                    end

                                    if not child77:FindFirstChild("HumanoidRootPart") then
                                        break
                                    end

                                    if not child77.Parent then
                                        break
                                    end
                                until child77.Health.Value <= 0

                                continue
                            end
                        end
                    end

                    local Leviathan1 = _G.Leviathan1

                    if Leviathan1 then
                        v1776 = "Leviathan"
                        Leviathan1 = workspace.SeaBeasts:FindFirstChild("Leviathan")

                        if Leviathan1 then
                            Leviathan1 = pairs
                            local SeaBeasts = workspace.SeaBeasts
                            v1776 = SeaBeasts
                            local v1784
                            Leviathan1, v1784, v1776 = Leviathan1(SeaBeasts:GetChildren())

                            for v1785, v1786 in Leviathan1, v1784, v1776 do
                                v1776 = v1786

                                if not v1786:FindFirstChild("HumanoidRootPart") then
                                    continue
                                end

                                if v1786:FindFirstChild("Leviathan Segment") then
                                    if not v1786:FindFirstChild("Health") then
                                        continue
                                    end

                                    if 0 < v1786.Health.Value then
                                        repeat
                                            task.wait()
                                            spawn(function()
                                                _tp(CFrame.new(v1776.HumanoidRootPart.Position.X, game:GetService("Workspace").Map["WaterBase-Plane"].Position.Y + 200, v1776.HumanoidRootPart.Position.Z))
                                            end)

                                            if plr:DistanceFromCharacter(v1786.HumanoidRootPart.CFrame.Position) <= 500 then
                                                MousePos = v1786:FindFirstChild("Leviathan Segment").Position

                                                if not CheckF() then
                                                    Useskills("Melee", "Z")
                                                    Useskills("Melee", "X")
                                                    Useskills("Melee", "C")
                                                    wait(0.1)
                                                    Useskills("Sword", "Z")
                                                    Useskills("Sword", "X")
                                                    wait(0.1)
                                                    Useskills("Blox Fruit", "Z")
                                                    Useskills("Blox Fruit", "X")
                                                    Useskills("Blox Fruit", "C")
                                                    wait(0.1)
                                                    Useskills("Gun", "Z")
                                                    v1778 = Useskills
                                                    v1779 = "Gun"
                                                    v1777 = "X"
                                                else
                                                    weaponSc("Blox Fruit")
                                                    Useskills("Blox Fruit", "Z")
                                                    Useskills("Blox Fruit", "X")
                                                    v1778 = Useskills
                                                    v1779 = "Blox Fruit"
                                                    v1777 = "C"
                                                end

                                                v1778(v1779, v1777)
                                            end

                                            if _G.Leviathan1 == false then
                                                break
                                            end

                                            if not v1786:FindFirstChild("HumanoidRootPart") then
                                                break
                                            end

                                            if not v1786.Parent then
                                                break
                                            end
                                        until v1786.Health.Value <= 0
                                    end
                                end
                            end
                        end
                    end

                    Leviathan1 = nil
                    local v1787

                    if _G.FishBoat and CheckEnemiesBoat() then
                        local Enemies4 = workspace.Enemies
                        v1776 = Enemies4.GetChildren
                        local v1789
                        local v1790
                        local v1791
                        v1789, v1776, v1790 = pairs(v1776(Enemies4))

                        for v1792, v1793 in v1789, v1776, v1790 do
                            v1776 = v1792
                            v1787 = v1793

                            if not v1793:FindFirstChild("Health") then
                                continue
                            end

                            if 0 < v1793.Health.Value then
                                if not v1793:FindFirstChild("VehicleSeat") then
                                    continue
                                end

                                while true do
                                    task.wait()
                                    spawn(function()
                                        Leviathan1 = 24912651

                                        if v1787.Name == "FishBoat" then
                                            _tp(v1787.Engine.CFrame * CFrame.new(0, -50, -25))
                                        end
                                    end)

                                    if plr:DistanceFromCharacter(v1793.Engine.CFrame.Position) <= 150 then
                                        AitSeaSkill_Custom = v1793.Engine.CFrame
                                        MousePos = AitSeaSkill_Custom.Position

                                        if not CheckF() then
                                            Useskills("Melee", "Z")
                                            Useskills("Melee", "X")
                                            Useskills("Melee", "C")
                                            wait(0.1)
                                            Useskills("Sword", "Z")
                                            Useskills("Sword", "X")
                                            wait(0.1)
                                            Useskills("Blox Fruit", "Z")
                                            Useskills("Blox Fruit", "X")
                                            Useskills("Blox Fruit", "C")
                                            wait(0.1)
                                            Useskills("Gun", "Z")
                                            v1779 = Useskills
                                            v1777 = "Gun"
                                            v1791 = "X"
                                        else
                                            weaponSc("Blox Fruit")
                                            Useskills("Blox Fruit", "Z")
                                            Useskills("Blox Fruit", "X")
                                            v1779 = Useskills
                                            v1777 = "Blox Fruit"
                                            v1791 = "C"
                                        end

                                        v1779(v1777, v1791)
                                    end

                                    if _G.FishBoat == false then
                                        break
                                    end

                                    if not v1793:FindFirstChild("VehicleSeat") then
                                        break
                                    end

                                    if not (v1793.Health.Value <= 0) then
                                        continue
                                    end

                                    break
                                end
                            end
                        end
                    end

                    v1776 = _G.PGB

                    if not v1776 then
                        return 
                    end

                    v1776 = CheckPirateGrandBrigade()

                    if not v1776 then
                        return 
                    end

                    v1776 = pairs
                    local Enemies5 = workspace.Enemies
                    v1787 = Enemies5.GetChildren
                    local v1795
                    local v1796
                    v1776, v1787, v1795 = pairs(v1787(Enemies5))

                    for v1797, v1798 in v1776, v1787, v1795 do
                        v1787 = v1797
                        v1796 = v1798

                        if not v1798:FindFirstChild("Health") then
                            continue
                        end

                        if 0 < v1798.Health.Value then
                            if not v1798:FindFirstChild("VehicleSeat") then
                                continue
                            end

                            while true do
                                task.wait()
                                spawn(function()
                                    local v1799 = false
                                    local v1800
                                    local CFrame4
                                    local v1802
                                    local v1803
                                    local v1804
                                    local v1805

                                    if v1796.Name == "PirateBrigade" then
                                        v1800 = _tp
                                        CFrame4 = v1796.Engine.CFrame
                                        v1802 = CFrame.new
                                        v1803 = 0
                                        v1804 = -30
                                        v1805 = -10
                                        _tp(CFrame4 * v1802(0, v1804, v1805))
                                    elseif v1796.Name == "PirateGrandBrigade" then
                                        v1800 = _tp
                                        CFrame4 = v1796.Engine.CFrame
                                        v1802 = CFrame.new
                                        v1803 = 0
                                        v1804 = -50
                                        v1805 = -50
                                        v1799 = true
                                    end

                                    if v1799 then
                                        v1800(CFrame4 * v1802(v1803, v1804, v1805))
                                    end
                                end)

                                if not (plr:DistanceFromCharacter(v1798.Engine.CFrame.Position) <= 150) then
                                    if _G.PGB == false then
                                        break
                                    end

                                    if not v1798:FindFirstChild("VehicleSeat") then
                                        break
                                    end

                                    if not (v1798.Health.Value <= 0) then
                                        continue
                                    end

                                    break
                                end

                                AitSeaSkill_Custom = v1798.Engine.CFrame
                                MousePos = AitSeaSkill_Custom.Position

                                if not CheckF() then
                                    Useskills("Melee", "Z")
                                    Useskills("Melee", "X")
                                    Useskills("Melee", "C")
                                    wait(0.1)
                                    Useskills("Sword", "Z")
                                    Useskills("Sword", "X")
                                    wait(0.1)
                                    Useskills("Blox Fruit", "Z")
                                    Useskills("Blox Fruit", "X")
                                    Useskills("Blox Fruit", "C")
                                    wait(0.1)
                                    Useskills("Gun", "Z")
                                    Useskills("Gun", "X")

                                    if _G.PGB == false then
                                        break
                                    end

                                    if not v1798:FindFirstChild("VehicleSeat") then
                                        break
                                    end

                                    if v1798.Health.Value <= 0 then
                                        break
                                    end
                                else
                                    weaponSc("Blox Fruit")
                                    Useskills("Blox Fruit", "Z")
                                    Useskills("Blox Fruit", "X")
                                    Useskills("Blox Fruit", "C")

                                    if _G.PGB == false then
                                        break
                                    end

                                    if not v1798:FindFirstChild("VehicleSeat") then
                                        break
                                    end

                                    if not (v1798.Health.Value <= 0) then
                                        continue
                                    end

                                    break
                                end
                            end
                        end
                    end
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait() then
                return 
            end

            if not _G.AutofindKitIs then
                continue
            end

            pcall(function()
                if not workspace._WorldOrigin.Locations:FindFirstChild("Kitsune Island", true) then
                    local v1806 = CheckBoat()

                    if not v1806 then
                        local v1807 = CFrame.new(-16927.451, 9.086, 433.864)
                        TeleportToTarget(v1807)

                        if (v1807.Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 10 then
                            replicated.Remotes.CommF_:InvokeServer("BuyBoat", _G.SelectedBoat)
                        end
                    elseif plr.Character.Humanoid.Sit == false then
                        _tp(v1806.VehicleSeat.CFrame * CFrame.new(0, 1, 0))
                    else
                        local v1808 = CFrame.new(-10000000, 31, 37016.25)

                        repeat
                            wait()
                            local v1809
                            local v1810
                            local v1811
                            local v1812

                            if not CheckEnemiesBoat() and not CheckTerrorShark() and not CheckPirateGrandBrigade() then
                                v1809 = _tp
                                v1810 = CFrame.new
                                v1811 = -10000000
                                v1812 = 31
                            else
                                v1809 = _tp
                                v1810 = CFrame.new
                                v1811 = -10000000
                                v1812 = 150
                            end

                            v1809(v1810(v1811, v1812, 37016.25))
                        until not _G.AutofindKitIs or (v1808.Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 10 or workspace._WorldOrigin.Locations.FindFirstChild(workspace._WorldOrigin.Locations, "Kitsune Island") or plr.Character.Humanoid.Sit == false

                        plr.Character.Humanoid.Sit = false
                    end
                else
                    _tp(workspace._WorldOrigin.Locations:FindFirstChild("Kitsune Island").CFrame * CFrame.new(0, 500, 0))
                end
            end)
            break
        end

        while true do
            if not wait() then
                break
            end

            if not _G.AutofindKitIs then
                continue
            end

            pcall(function()
                if not workspace._WorldOrigin.Locations:FindFirstChild("Kitsune Island", true) then
                    local v1813 = CheckBoat()

                    if not v1813 then
                        local v1814 = CFrame.new(-16927.451, 9.086, 433.864)
                        TeleportToTarget(v1814)

                        if (v1814.Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 10 then
                            replicated.Remotes.CommF_:InvokeServer("BuyBoat", _G.SelectedBoat)
                        end
                    elseif plr.Character.Humanoid.Sit == false then
                        _tp(v1813.VehicleSeat.CFrame * CFrame.new(0, 1, 0))
                    else
                        local v1815 = CFrame.new(-10000000, 31, 37016.25)

                        repeat
                            wait()
                            local v1816
                            local v1817
                            local v1818
                            local v1819

                            if not CheckEnemiesBoat() and not CheckTerrorShark() and not CheckPirateGrandBrigade() then
                                v1816 = _tp
                                v1817 = CFrame.new
                                v1818 = -10000000
                                v1819 = 31
                            else
                                v1816 = _tp
                                v1817 = CFrame.new
                                v1818 = -10000000
                                v1819 = 150
                            end

                            v1816(v1817(v1818, v1819, 37016.25))
                        until not _G.AutofindKitIs or (v1815.Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 10 or workspace._WorldOrigin.Locations.FindFirstChild(workspace._WorldOrigin.Locations, "Kitsune Island") or plr.Character.Humanoid.Sit == false

                        plr.Character.Humanoid.Sit = false
                    end
                else
                    _tp(workspace._WorldOrigin.Locations:FindFirstChild("Kitsune Island").CFrame * CFrame.new(0, 500, 0))
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                return 
            end

            if not _G.tweenShrine then
                continue
            end

            pcall(function()
                local v1820 = workspace.Map:FindFirstChild("KitsuneIsland") or game.Workspace._WorldOrigin.Locations:FindFirstChild("Kitsune Island")
                local ShrineActive = v1820:FindFirstChild("ShrineActive")

                if not ShrineActive then
                    _tp(workspace._WorldOrigin.Locations:FindFirstChild("Kitsune Island").CFrame * CFrame.new(0, 500, 0))
                else
                    local v1822, v1823 = ShrineActive:GetDescendants()

                    for v1824, v1825 in next, v1822, v1823 do
                        if not v1825:IsA("BasePart") or not v1825.Name.find(v1825.Name, "NeonShrinePart") then
                            continue
                        end

                        replicated.Modules.Net:FindFirstChild("RE/TouchKitsuneStatue"):FireServer()

                        while true do
                            wait()
                            _tp(v1825.CFrame * CFrame.new(0, 2, 0))

                            if _G.tweenShrine == false then
                                break
                            end

                            if v1820 then
                                continue
                            end

                            break
                        end
                    end
                end
            end)
            break
        end

        local v1826

        repeat
            if not wait(0.1) then
                return 
            end

            v1826 = _G.tweenShrine
        until v1826

        repeat
            pcall(function()
                local v1827 = workspace.Map:FindFirstChild("KitsuneIsland") or game.Workspace._WorldOrigin.Locations:FindFirstChild("Kitsune Island")
                local ShrineActive2 = v1827:FindFirstChild("ShrineActive")

                if not ShrineActive2 then
                    _tp(workspace._WorldOrigin.Locations:FindFirstChild("Kitsune Island").CFrame * CFrame.new(0, 500, 0))
                else
                    local v1829, v1830 = ShrineActive2:GetDescendants()

                    for v1831, v1832 in next, v1829, v1830 do
                        if not v1832:IsA("BasePart") or not v1832.Name.find(v1832.Name, "NeonShrinePart") then
                            continue
                        end

                        replicated.Modules.Net:FindFirstChild("RE/TouchKitsuneStatue"):FireServer()

                        while true do
                            wait()
                            _tp(v1832.CFrame * CFrame.new(0, 2, 0))

                            if _G.tweenShrine == false then
                                break
                            end

                            if v1827 then
                                continue
                            end

                            break
                        end
                    end
                end
            end)
            local v1833 = false

            repeat
                if not wait(0.1) then
                    v1833 = true
                    break
                end
            until _G.tweenShrine
        until v1833
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                return 
            end

            if not _G.Collect_Ember then
                continue
            end

            pcall(function()
                do
                    local v1834
                    local InvokeServer14

                    if not workspace:WaitForChild("AttachedAzureEmber") and not workspace:WaitForChild("EmberTemplate") then
                        _tp(workspace._WorldOrigin.Locations:FindFirstChild("Kitsune Island").CFrame * CFrame.new(0, 500, 0))
                        local v1836 = replicated.Modules.Net["RF/KitsuneStatuePray"]
                        v1834 = v1836
                        InvokeServer14 = v1836.InvokeServer
                    else
                        InvokeServer14 = notween
                        v1834 = workspace:WaitForChild("EmberTemplate"):FindFirstChild("Part").CFrame
                    end

                    InvokeServer14(v1834)
                end
            end)
            break
        end

        while true do
            if not wait(0.1) then
                return 
            end

            if not _G.Collect_Ember then
                continue
            end

            pcall(function()
                do
                    local v1837
                    local InvokeServer15

                    if not workspace:WaitForChild("AttachedAzureEmber") and not workspace:WaitForChild("EmberTemplate") then
                        _tp(workspace._WorldOrigin.Locations:FindFirstChild("Kitsune Island").CFrame * CFrame.new(0, 500, 0))
                        local v1839 = replicated.Modules.Net["RF/KitsuneStatuePray"]
                        v1837 = v1839
                        InvokeServer15 = v1839.InvokeServer
                    else
                        InvokeServer15 = notween
                        v1837 = workspace:WaitForChild("EmberTemplate"):FindFirstChild("Part").CFrame
                    end

                    InvokeServer15(v1837)
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            if not _G.Trade_Ember then
                continue
            end

            pcall(function()
                if workspace._WorldOrigin.Locations:FindFirstChild("Kitsune Island", true) then
                    replicated.Modules.Net:FindFirstChild("RF/KitsuneStatuePray"):InvokeServer()
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                return 
            end

            if not _G.FrozenTP then
                continue
            end

            pcall(function()
                if workspace.Map:FindFirstChild("LeviathanGate") then
                    _tp(workspace.Map.LeviathanGate.CFrame)
                    replicated:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("OpenLeviathanGate")
                end
            end)
            break
        end

        while true do
            if not wait(0.1) then
                break
            end

            if not _G.FrozenTP then
                continue
            end

            pcall(function()
                if workspace.Map:FindFirstChild("LeviathanGate") then
                    _tp(workspace.Map.LeviathanGate.CFrame)
                    replicated:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("OpenLeviathanGate")
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait() then
                return 
            end

            if not _G.SailBoat_Hydra then
                continue
            end

            pcall(function()
                local v1840 = CheckBoat()

                if not v1840 then
                    local v1841 = CFrame.new(-16927.451, 9.086, 433.864)
                    TeleportToTarget(v1841)

                    if (v1841.Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 10 then
                        replicated.Remotes.CommF_:InvokeServer("BuyBoat", _G.SelectedBoat)
                    end
                elseif v1840 then
                    if plr.Character.Humanoid.Sit == false then
                        _tp(v1840.VehicleSeat.CFrame * CFrame.new(0, 1, 0))
                    else
                        repeat
                            wait()
                            local v1842
                            local v1843
                            local v1844
                            local v1845

                            if not CheckEnemiesBoat() and not CheckPirateGrandBrigade() and not CheckTerrorShark() then
                                v1842 = _tp
                                v1843 = CFrame.new
                                v1844 = 5433
                                v1845 = 35
                            else
                                v1842 = _tp
                                v1843 = CFrame.new
                                v1844 = 5433
                                v1845 = 150
                            end

                            v1842(v1843(v1844, v1845, 290))
                        until _G.SailBoat_Hydra == false or plr.Character.WaitForChild(plr.Character, "Humanoid").Sit == false

                        plr.Character.Humanoid.Sit = false
                    end
                end
            end)
            break
        end

        while true do
            if not wait() then
                break
            end

            if not _G.SailBoat_Hydra then
                continue
            end

            pcall(function()
                local v1846 = CheckBoat()

                if not v1846 then
                    local v1847 = CFrame.new(-16927.451, 9.086, 433.864)
                    TeleportToTarget(v1847)

                    if (v1847.Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 10 then
                        replicated.Remotes.CommF_:InvokeServer("BuyBoat", _G.SelectedBoat)
                    end
                elseif v1846 then
                    if plr.Character.Humanoid.Sit == false then
                        _tp(v1846.VehicleSeat.CFrame * CFrame.new(0, 1, 0))
                    else
                        repeat
                            wait()
                            local v1848
                            local v1849
                            local v1850
                            local v1851

                            if not CheckEnemiesBoat() and not CheckPirateGrandBrigade() and not CheckTerrorShark() then
                                v1848 = _tp
                                v1849 = CFrame.new
                                v1850 = 5433
                                v1851 = 35
                            else
                                v1848 = _tp
                                v1849 = CFrame.new
                                v1850 = 5433
                                v1851 = 150
                            end

                            v1848(v1849(v1850, v1851, 290))
                        until _G.SailBoat_Hydra == false or plr.Character.WaitForChild(plr.Character, "Humanoid").Sit == false

                        plr.Character.Humanoid.Sit = false
                    end
                end
            end)
        end
    end)

    function isnil(v1852)
        return v1852 == nil
    end

    function round(v1853)
        return math.floor(tonumber(v1853) + 0.5)
    end

    function formatNumber(v1854)
        local v1855 = tostring(v1854)

        repeat
            local v1856, v1857 = v1855:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
            v1855 = v1856
        until v1857 == 0

        return v1855
    end

    function getFruitStock()
        local v1858 = "Advance Fruit Stock\n"
        local ok14, result14 = pcall(function()
            return game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("GetFruits", true)
        end)

        if not ok14 or not result14 then
            v1858 = "Advance Fruit Stock\n" .. "- Error while retrieving data.\n"
        else
            local v1861, v1862, v1863 = pairs(result14)
            local v1864 = 0

            for v1865, v1866 in v1861, v1862, v1863 do
                if v1864 == 0 then
                    if not v1866.OnSale then
                        continue
                    end
                elseif not v1866.OnSale then
                    v1864 = 1
                    continue
                end

                v1858 = v1858 .. v1866.Name .. " - $" .. formatNumber(v1866.Price) .. "\n"
                v1864 = 1
            end

            if v1864 == 0 then
                v1858 = v1858 .. "- No fruit.\n"
            end
        end

        v1858 = v1858 .. "\nNormal Fruit Stock\n"
        local ok15, result15 = pcall(function()
            return game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("GetFruits")
        end)

        if not ok15 or not result15 then
            v1858 = v1858 .. "- Error while retrieving data.\n"
        else
            local v1869, v1870, v1871 = pairs(result15)
            local v1872 = 0

            for v1873, v1874 in v1869, v1870, v1871 do
                if v1872 == 0 then
                    if not v1874.OnSale then
                        continue
                    end
                elseif not v1874.OnSale then
                    v1872 = 1
                    continue
                end

                v1858 = v1858 .. v1874.Name .. " - $" .. formatNumber(v1874.Price) .. "\n"
                v1872 = 1
            end

            if v1872 == 0 then
                v1858 = v1858 .. "- No fruit.\n"
            end
        end

        return v1858
    end

    spawn(function()
        while true do
            if not wait(5) then
                break
            end

            pcall(function()
                local RandomAuto = _G.Random_Auto
                local v1876 = false
                local v1877 = false
                local v1878 = false
                local v1879 = false
                local v1880
                local v1881
                local v1882
                local v1883
                local v1884
                local v1885

                repeat
                    if RandomAuto then
                        local SpinnerWindow = plr.PlayerGui:FindFirstChild("SpinnerWindow")

                        if SpinnerWindow then
                            v1880 = SpinnerWindow:FindFirstChild("AboveSpinner") and SpinnerWindow.AboveSpinner:FindFirstChild("Navigation") and SpinnerWindow.AboveSpinner.Navigation:FindFirstChild("CloseButton")

                            if not v1880 then
                                local Value7 = plr.Data.Level.Value
                                local v1888 = false
                                local v1889 = false
                                local v1890 = false

                                repeat
                                    if not (Value7 < 50) then
                                        if not RandomFruitCooldown then
                                            v1888 = true
                                            break
                                        end

                                        if not (tick() < RandomFruitCooldown) then
                                            v1888 = true
                                            break
                                        end

                                        return 
                                    end
                                until true

                                if v1888 then
                                    repeat
                                        v1880 = require(replicated.Controllers.GachaClient)
                                        v1881, v1882, v1883 = pcall(function()
                                            return v1880.PurchaseGachaAsync("ZiolesGacha")
                                        end)

                                        if not (not v1881 or not (type(v1883) == "table")) then
                                            if not v1883.Cooldown or not v1883.Cooldown.TimeEnds then
                                                v1889 = true
                                                break
                                            end

                                            v1884 = v1883.Cooldown.TimeEnds - os.time()

                                            if not (0 < v1884) then
                                                v1889 = true
                                                break
                                            end

                                            RandomFruitCooldown = tick() + v1884
                                        end
                                    until true
                                end

                                if v1889 then
                                    if v1883.RequirementsMet == false then
                                        v1885 = tick() + 600
                                        RandomFruitCooldown = v1885
                                    elseif v1882 == true then
                                        v1885 = tick() + 7200
                                        v1890 = true
                                    end
                                end

                                if not v1890 then
                                    v1876 = true
                                    break
                                end

                                RandomFruitCooldown = v1885
                                v1876 = true
                                break
                            end

                            if not v1880.Visible then
                                v1877 = true
                                break
                            end

                            pcall(function()
                                for key28, value53 in pairs(getconnections(v1880.Activated)) do
                                    if not value53.Function then
                                        if value53.Fire then
                                            value53:Fire()
                                        end
                                    else
                                        value53.Function()
                                    end
                                end
                            end)
                        end

                        if v1876 or v1877 then
                            break
                        end

                        v1880 = plr.Data.Level.Value
                        local v1893 = false
                        local v1894 = false
                        local v1895 = false
                        local v1896 = false
                        local v1897 = false
                        local v1898 = false
                        local v1899 = false
                        local v1900 = false
                        local v1901 = false

                        repeat
                            if not (v1880 < 50) then
                                v1880 = RandomFruitCooldown

                                if v1880 then
                                    v1880 = tick()

                                    if v1880 < RandomFruitCooldown then
                                        v1876 = true
                                        break
                                    end
                                end

                                if not v1876 then
                                    v1893 = true
                                end
                            end
                        until true

                        if v1893 then
                            v1880 = require(replicated.Controllers.GachaClient)
                            v1881, v1882, v1883 = pcall(function()
                                return v1880.PurchaseGachaAsync("ZiolesGacha")
                            end)

                            if not (not v1881 or not (type(v1883) == "table")) then
                                v1894 = true
                            end
                        end

                        if v1894 then
                            if not (not v1883.Cooldown or not v1883.Cooldown.TimeEnds) then
                                v1896 = true
                            else
                                v1895 = true
                            end
                        end

                        if v1895 then
                            if not (v1883.RequirementsMet == false) then
                                v1898 = true
                            else
                                v1897 = true
                            end
                        end

                        if v1896 then
                            v1884 = v1883.Cooldown.TimeEnds - os.time()
                            v1899 = true
                        end

                        if v1898 and v1882 == true then
                            v1900 = true
                        end

                        if v1899 and 0 < v1884 then
                            v1901 = true
                        end

                        if v1897 then
                            v1885 = tick() + 600
                        end

                        if v1900 then
                            v1885 = tick() + 7200
                        end

                        if v1897 or v1900 then
                            RandomFruitCooldown = v1885
                        end

                        if v1901 then
                            RandomFruitCooldown = tick() + v1884
                        end

                        if not v1876 then
                            v1876 = true
                        end
                    end
                until true

                if v1876 then
                    return 
                end

                if v1877 and not (plr.Data.Level.Value < 50) then
                    v1878 = true
                end

                if v1878 then
                    repeat
                        local v1902 = false

                        if RandomFruitCooldown then
                            v1902 = true
                        end

                        if v1902 and tick() < RandomFruitCooldown then
                            break
                        end

                        do
                            v1879 = true
                        end
                    until true
                end

                if v1879 then
                    do
                        v1880 = require(replicated.Controllers.GachaClient)
                        v1881, v1882, v1883 = pcall(function()
                            return v1880.PurchaseGachaAsync("ZiolesGacha")
                        end)
                        local v1903 = false
                        local v1904 = false
                        local v1905 = false
                        local v1906 = false
                        local v1907 = false
                        local v1908 = false
                        local v1909 = false
                        local v1910 = false

                        if not (not v1881 or not (type(v1883) == "table")) then
                            v1903 = true
                        end

                        if v1903 then
                            if not (not v1883.Cooldown or not v1883.Cooldown.TimeEnds) then
                                v1905 = true
                            else
                                v1904 = true
                            end
                        end

                        if v1904 then
                            if not (v1883.RequirementsMet == false) then
                                v1907 = true
                            else
                                v1906 = true
                            end
                        end

                        if v1905 then
                            v1884 = v1883.Cooldown.TimeEnds - os.time()
                            v1908 = true
                        end

                        if v1907 and v1882 == true then
                            v1909 = true
                        end

                        if v1908 and 0 < v1884 then
                            v1910 = true
                        end

                        if v1906 then
                            v1885 = tick() + 600
                        end

                        if v1909 then
                            v1885 = tick() + 7200
                        end

                        if v1906 or v1909 then
                            RandomFruitCooldown = v1885
                        end

                        if v1910 then
                            RandomFruitCooldown = tick() + v1884
                        end
                    end
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            if not _G.DropFruit then
                continue
            end

            pcall(function()
                DropFruits()
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            if not _G.StoreF then
                continue
            end

            pcall(function()
                UpdStFruit()
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                return 
            end

            if not _G.TwFruits then
                continue
            end

            pcall(function()
                local v1911 = GetNearestFruit()

                if v1911 then
                    _tp(v1911.CFrame)
                end
            end)
            break
        end

        while true do
            if not wait(0.1) then
                return 
            end

            if not _G.TwFruits then
                continue
            end

            pcall(function()
                local v1912 = GetNearestFruit()

                if v1912 then
                    _tp(v1912.CFrame)
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            if not _G.InstanceF then
                continue
            end

            pcall(function()
                collectFruits(_G.InstanceF)
            end)
        end
    end)
    spawn(function()
        pcall(function()
            while true do
                if not wait() then
                    break
                end

                if not getgenv().AutoBuyFruitSniper then
                    continue
                end

                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("GetFruits")
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("PurchaseRawFruit", getgenv().SelectFruit)
            end
        end)
    end)
    spawn(function()
        while true do
            if not wait() then
                break
            end

            pcall(function()
                if getgenv().AutoGetFruit then
                    for index26, value54 in ipairs({"Rocket-Rocket", "Spin-Spin", "Chop-Chop", "Spring-Spring", "Bomb-Bomb", "Smoke-Smoke", "Spike-Spike", "Flame-Flame", "Falcon-Falcon", "Ice-Ice", "Sand-Sand", "Dark-Dark", "Ghost-Ghost", "Diamond-Diamond", "Light-Light", "Rubber-Rubber", "Barrier-Barrier"}) do
                        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("LoadFruit", value54)
                    end
                end
            end)
        end
    end)
    task.spawn(function()
        while true do
            if not task.wait(1) then
                break
            end

            if not _G.AutoChipBeli then
                continue
            end

            while true do
                pcall(function()
                    if not GetBP("Special Microchip") then
                        replicated.Remotes.CommF_:InvokeServer("RaidsNpc", "Select", _G.SelectChip)
                    end
                end)
                local v1915 = false

                while true do
                    if not task.wait(1) then
                        break
                    end

                    if _G.AutoChipBeli then
                        v1915 = true
                        break
                    end
                end

                if v1915 then
                    continue
                end

                return 
            end
        end
    end)
    task.spawn(function()
        while true do
            if not task.wait(1) then
                break
            end

            if not _G.AutoChipFruit then
                continue
            end

            while true do
                pcall(function()
                    if not GetBP("Special Microchip") then
                        for key29, value55 in pairs((replicated.Remotes.CommF_:InvokeServer("GetFruits"))) do
                            if value55.Price <= 490000 then
                                local Name6 = value55.Name

                                if not Name6 then
                                    break
                                end

                                replicated.Remotes.CommF_:InvokeServer("LoadFruit", tostring(Name6))
                                replicated.Remotes.CommF_:InvokeServer("RaidsNpc", "Select", _G.SelectChip)
                                break
                            end
                        end
                    end
                end)
                local v1919 = false

                while true do
                    if not task.wait(1) then
                        break
                    end

                    if _G.AutoChipFruit then
                        v1919 = true
                        break
                    end
                end

                if v1919 then
                    continue
                end

                return 
            end
        end
    end)

    function IsRaidActive()
        while true do
            local ok16, result16 = pcall(function()
                while true do
                    if not plr.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
                        local v1920 = plr:GetAttribute("IslandRaiding")
                        local v1921 = v1920 ~= nil

                        if not v1921 then
                            return v1921
                        end

                        local v1922 = v1920 ~= false

                        if not v1922 then
                            return v1922
                        end

                        return v1920 ~= ""
                    end

                    return true
                end
            end)

            if not ok16 then
                return ok16
            end

            return result16 == true
        end
    end

    task.spawn(function()
        local v1925 = 0

        while true do
            if not task.wait(0.5) then
                break
            end

            if not _G.Auto_StartRaid then
                continue
            end

            pcall(function()
                local v1926 = IsRaidActive()
                local v1927 = false

                repeat
                    if not v1926 and not (tick() - v1925 < 25) and GetBP("Special Microchip") then
                        local v1928
                        local v1929
                        local v1930
                        local v1931

                        if not World2 then
                            if not World3 then
                                break
                            end

                            v1928 = CFrame.new
                            v1929 = -5046
                            v1930 = 314
                            v1931 = -2960
                        else
                            v1928 = CFrame.new
                            v1929 = -6438.73535
                            v1930 = 250.645355
                            v1931 = -4501.50684
                        end

                        local v1932 = v1928(v1929, v1930, v1931)

                        if v1932 then
                            local v1933 = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")

                            if v1933 then
                                if not (30 < (v1933.Position - v1932.Position).Magnitude) then
                                    if not World2 then
                                        local Main3 = workspace.Map["Boat Castle"].RaidSummon2.Button.Main

                                        if not (not Main3 or not Main3:FindFirstChild("ClickDetector")) then
                                            fireclickdetector(Main3.ClickDetector)
                                        end
                                    else
                                        fireclickdetector(workspace.Map.CircleIsland.RaidSummon2.Button.Main.ClickDetector)
                                    end

                                    v1927 = true
                                    break
                                end

                                _tp(v1932)
                            end
                        end
                    end
                until true

                if v1927 then
                    v1925 = tick()
                end
            end)
        end
    end)
    spawn(function()
        local Locations = workspace._WorldOrigin.Locations
        local v1936 = 1
        local v1937 = false
        local v1938 = 0

        function findIsland(v1939, v1940)
            local v1941, v1942, v1943 = ipairs(Locations:GetChildren())
            local v1944 = 0
            local v1945
            local v1946

            for v1947, v1948 in v1941, v1942, v1943 do
                local Magnitude14

                if v1944 == 0 then
                    if not (v1948.Name == "Island " .. v1939) then
                        continue
                    end

                    Magnitude14 = (v1948.Position - v1940).Magnitude
                else
                    if not (v1948.Name == "Island " .. v1939) then
                        v1944 = 1
                        continue
                    end

                    Magnitude14 = (v1948.Position - v1940).Magnitude

                    if not (not v1945 or Magnitude14 < v1945) then
                        v1944 = 1
                        continue
                    end
                end

                v1946 = v1948
                v1945 = Magnitude14
                v1944 = 1
            end

            return v1946
        end

        local v1950

        while true do
            if not task.wait(0.3) then
                break
            end

            if not _G.Raiding then
                v1937 = false
                v1950 = nil
                continue
            end

            pcall(function()
                local v1951 = IsRaidActive()
                local v1952 = false

                repeat
                    if not v1951 then
                        v1937 = false
                        v1950 = nil
                    else
                        local Character22 = plr.Character
                        local v1954 = Character22 and Character22:FindFirstChild("HumanoidRootPart")
                        local v1955 = Character22 and Character22:FindFirstChildOfClass("Humanoid")

                        if not v1954 then
                            v1952 = true
                            break
                        end

                        if not v1955 or v1955.Health <= 0 or v1955.Sit or not (not v1955.PlatformStand and not v1954.Anchored) then
                            return 
                        end

                        if not v1937 then
                            v1937 = true
                            v1950 = nil
                            v1938 = 0
                            v1936 = 1
                            local v1956 = 1500

                            for i11 = 1, 5, 1 do
                                local v1958 = findIsland(i11, v1954.Position)

                                if v1958 then
                                    local Magnitude15 = (v1954.Position - v1958.Position).Magnitude

                                    if Magnitude15 < v1956 then
                                        v1956 = Magnitude15
                                        v1936 = i11
                                    end
                                end
                            end
                        end

                        local v1960 = findIsland(v1936, v1950 or v1954.Position)

                        if not v1960 then
                            return 
                        end

                        if not v1950 and (v1954.Position - v1960.Position).Magnitude <= 600 then
                            v1950 = v1960.Position
                        end

                        if not (not _G.KillAuraRaid or not (v1936 == 4 or v1936 == 5)) then
                            sethiddenproperty(plr, "SimulationRadius", math.huge)

                            for index27, value56 in ipairs(workspace.Enemies:GetChildren()) do
                                if not (not value56:FindFirstChild("Humanoid") or not value56:FindFirstChild("HumanoidRootPart") or not ((value56.HumanoidRootPart.Position - v1954.Position).Magnitude <= 500) or not (0 < value56.Humanoid.Health)) then
                                    value56.Humanoid.Health = 0
                                    value56.HumanoidRootPart.CanCollide = false
                                    value56:BreakJoints()
                                end
                            end
                        end

                        if 600 < (v1954.Position - v1960.Position).Magnitude then
                            v1938 = 0
                            _tp(v1960.CFrame * CFrame.new(0, 60, 0))
                            return 
                        end

                        local v1963 = false

                        for index28, value57 in ipairs(workspace.Enemies:GetChildren()) do
                            local Humanoid16 = value57:FindFirstChild("Humanoid")
                            local HumanoidRootPart17 = value57:FindFirstChild("HumanoidRootPart")

                            if not (not Humanoid16 or not HumanoidRootPart17 or not (0 < Humanoid16.Health) or not ((HumanoidRootPart17.Position - v1960.Position).Magnitude < 800)) then
                                v1963 = true
                                local v1968 = tick() + 25

                                while true do
                                    task.wait()
                                    Attack.Kill(value57, _G.Raiding)

                                    if not _G.Raiding or not value57.Parent or Humanoid16.Health <= 0 then
                                        break
                                    end

                                    if not (not IsRaidActive() or v1968 < tick()) then
                                        continue
                                    end

                                    break
                                end

                                if not _G.Raiding or not IsRaidActive() then
                                    return 
                                end
                            end
                        end

                        if not v1963 then
                            v1938 = v1938 + 1

                            if not (15 < v1938) then
                                v1952 = true
                                break
                            end

                            local v1969 = findIsland(v1936 + 1, v1950 or v1960.Position)
                            local v1970
                            local CFrame5

                            if not v1969 then
                                v1970 = _tp
                                CFrame5 = v1960.CFrame
                            else
                                v1936 = v1936 + 1
                                v1938 = 0
                                v1970 = _tp
                                CFrame5 = v1969.CFrame
                            end

                            v1970(CFrame5 * CFrame.new(0, 60, 0))
                            v1952 = true
                        end
                    end
                until true

                if v1952 then
                    return 
                end

                v1938 = 0
            end)
        end
    end)
    spawn(function()
        while true do
            if not task.wait() then
                return 
            end

            if not _G.TpPly or not _G.PlayersList then
                continue
            end

            pcall(function()
                local v1972 = game:GetService("Players"):FindFirstChild(_G.PlayersList)

                if not (not v1972 or not v1972.Character or not v1972.Character.FindFirstChild(v1972.Character, "HumanoidRootPart")) then
                    _tp(v1972.Character.HumanoidRootPart.CFrame)
                end
            end)
            break
        end

        local TpPly

        repeat
            if not task.wait() then
                return 
            end

            TpPly = _G.TpPly
        until not (not TpPly or not _G.PlayersList)

        repeat
            pcall(function()
                local v1974 = game:GetService("Players"):FindFirstChild(_G.PlayersList)

                if not (not v1974 or not v1974.Character or not v1974.Character.FindFirstChild(v1974.Character, "HumanoidRootPart")) then
                    _tp(v1974.Character.HumanoidRootPart.CFrame)
                end
            end)
            local v1975 = false

            repeat
                if not task.wait() then
                    v1975 = true
                    break
                end
            until not (not _G.TpPly or not _G.PlayersList)
        until v1975
    end)
    spawn(function()
        while true do
            if not task.wait(0.1) then
                return 
            end

            if not SpectatePlys or not _G.PlayersList then
                continue
            end

            pcall(function()
                do
                    local v1976 = game:GetService("Players"):FindFirstChild(_G.PlayersList)

                    if not (not v1976 or not v1976.Character or not v1976.Character.FindFirstChild(v1976.Character, "Humanoid")) then
                        workspace.Camera.CameraSubject = v1976.Character.Humanoid
                    end
                end
            end)
            break
        end

        while true do
            if not task.wait(0.1) then
                return 
            end

            if not SpectatePlys or not _G.PlayersList then
                continue
            end

            pcall(function()
                do
                    local v1977 = game:GetService("Players"):FindFirstChild(_G.PlayersList)

                    if not (not v1977 or not v1977.Character or not v1977.Character.FindFirstChild(v1977.Character, "Humanoid")) then
                        workspace.Camera.CameraSubject = v1977.Character.Humanoid
                    end
                end
            end)
        end
    end)

    function ListServers(v1978)
        local HttpService2 = game:GetService("HttpService")
        local v1980 = "https://games.roblox.com/v1/games/" .. tostring(game.PlaceId) .. "/servers/Public?sortOrder=Asc&limit=100" .. (v1978 and "&cursor=" .. v1978 or "")
        local ok17, result17 = pcall(function()
            return game:HttpGet(v1980)
        end)

        if not (not ok17 or not result17) then
            local ok18, result18 = pcall(function()
                return HttpService2:JSONDecode(result17)
            end)

            if ok18 then
                return result18
            end
        end

        return {data = {}}
    end

    function fetchServersData(v1985, v1986)
        local v1987 = string.format("https://games.roblox.com/v1/games/%d/servers/Public?limit=%d", v1985, v1986 or 100)
        local ok19, result19 = pcall(function()
            return game:GetService("HttpService"):JSONDecode(game:HttpGet(v1987))
        end)
        local v1990

        repeat
            if not ok19 or not result19 or not result19.data then
                v1990 = nil
            else
                v1990 = result19.data
            end
        until true

        return v1990
    end

    function IsEntityAlive(v1991)
        if not v1991 then
            return false
        end

        local Humanoid17 = v1991:FindFirstChild("Humanoid")
        return Humanoid17 and Humanoid17.Health > 0
    end

    function GetEnemiesInRange(v1993, v1994)
        local v1995 = {}
        local Position13 = v1993:GetPivot().Position
        local players = game:GetService("Players"):GetPlayers()

        for index29, value58 in ipairs((game:GetService("Workspace").Enemies:GetChildren())) do
            local HumanoidRootPart18 = value58:FindFirstChild("HumanoidRootPart")

            if not (not HumanoidRootPart18 or not IsEntityAlive(value58) or not ((HumanoidRootPart18.Position - Position13).Magnitude <= v1994)) then
                table.insert(v1995, value58)
            end
        end

        for index30, value59 in ipairs(players) do
            if value59 ~= plr and value59.Character then
                local HumanoidRootPart19 = value59.Character:FindFirstChild("HumanoidRootPart")

                if not (not HumanoidRootPart19 or (not IsEntityAlive(value59.Character) or not ((HumanoidRootPart19.Position - Position13).Magnitude <= v1994))) then
                    table.insert(v1995, value59.Character)
                end
            end
        end

        return v1995
    end

    function AttackNoCoolDown()
        local Character23 = plr.Character

        if Character23 then
            local v2005
            local v2006

            for index31, value60 in ipairs(Character23:GetChildren()) do
                if value60:IsA("Tool") then
                    if not value60 then
                        break
                    end

                    local v2009 = GetEnemiesInRange(Character23, 60)

                    if # v2009 == 0 then
                        break
                    end

                    local ReplicatedStorage2 = game:GetService("ReplicatedStorage")
                    local Modules2 = ReplicatedStorage2:FindFirstChild("Modules")

                    if not Modules2 then
                        break
                    end

                    local RERegisterAttack = ReplicatedStorage2:WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RE/RegisterAttack")
                    local v2013 = "RE/RegisterHit"
                    local RERegisterHit = ReplicatedStorage2:WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RE/RegisterHit")

                    if not RERegisterAttack or not RERegisterHit then
                        break
                    end

                    local v2015 = {}
                    local v2016, v2017, v2018 = ipairs(v2009)
                    local v2019 = 0

                    for v2020, v2021 in v2016, v2017, v2018 do
                        local v2022

                        if v2019 == 0 then
                            if v2021:GetAttribute("IsBoat") then
                                continue
                            end

                            local v2023 = {"RightLowerArm", "RightUpperArm", "LeftLowerArm", "LeftUpperArm", "RightHand", "LeftHand"}
                            v2022 = v2021:FindFirstChild(v2023[math.random(# v2023)]) or v2021.PrimaryPart

                            if not v2022 then
                                continue
                            end
                        else
                            if v2021:GetAttribute("IsBoat") then
                                v2019 = 1
                                continue
                            end

                            local v2024 = {"RightLowerArm", "RightUpperArm", "LeftLowerArm", "LeftUpperArm", "RightHand", "LeftHand"}
                            v2022 = v2021:FindFirstChild(v2024[math.random(# v2024)]) or v2021.PrimaryPart

                            if not v2022 then
                                v2019 = 1
                                continue
                            end
                        end

                        table.insert(v2015, {v2021, v2022})
                        v2013 = v2022
                        v2019 = 1
                    end

                    if v2019 == 0 or not v2013 then
                        break
                    end

                    RERegisterAttack:FireServer(0)
                    local PlayerScripts = plr:FindFirstChild("PlayerScripts")

                    if not PlayerScripts then
                        break
                    end

                    local LocalScript = PlayerScripts:FindFirstChildOfClass("LocalScript")

                    while not LocalScript do
                        PlayerScripts.ChildAdded:Wait()
                        LocalScript = PlayerScripts:FindFirstChildOfClass("LocalScript")
                    end

                    local v2027 = false
                    local v2028 = false
                    local v2029 = false

                    if not getsenv then
                        v2005, v2006 = pcall(function()
                            return require(Modules2.Flags).COMBAT_REMOTE_THREAD or false
                        end)

                        if not (not v2005 or v2006) then
                            RERegisterHit:FireServer(v2013, v2015)
                        end
                    else
                        local ok20, result20 = pcall(getsenv, LocalScript)

                        if not ok20 or not result20 then
                            v2027 = true
                        else
                            local SendHitsToServer = result20._G.SendHitsToServer
                            v2005, v2006 = pcall(function()
                                return require(Modules2.Flags).COMBAT_REMOTE_THREAD or false
                            end)

                            if not v2005 or (not v2006 or not SendHitsToServer) then
                                v2028 = true
                            else
                                SendHitsToServer(v2013, v2015)
                            end
                        end
                    end

                    if v2027 then
                        v2005, v2006 = pcall(function()
                            return require(Modules2.Flags).COMBAT_REMOTE_THREAD or false
                        end)
                        v2028 = true
                    end

                    if v2028 and not (not v2005 or v2006) then
                        v2029 = true
                    end

                    if v2029 then
                        RERegisterHit:FireServer(v2013, v2015)
                    end

                    return 
                end
            end
        end
    end

    CameraShakerR = require(game.ReplicatedStorage.Util.CameraShaker)
    CameraShakerR:Stop()

    function get_Monster()
        for v2033, child78 in pairs(workspace.Enemies:GetChildren()) do
            local v2035 = child78:FindFirstChild("UpperTorso") or child78:FindFirstChild("Head")

            if not (not child78:FindFirstChild("HumanoidRootPart", true) or not v2035 or not ((child78.Head.Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 50)) then
                return true, v2035.Position
            end
        end

        for v2036, child79 in pairs(workspace.SeaBeasts:GetChildren()) do
            if not (not child79:FindFirstChild("HumanoidRootPart") or not child79:FindFirstChild("Health") or not (0 < child79.Health.Value)) then
                return true, child79.HumanoidRootPart.Position
            end
        end

        for v2038, child80 in pairs(workspace.Enemies:GetChildren()) do
            if not (not child80:FindFirstChild("Health") or not (0 < child80.Health.Value) or not child80:FindFirstChild("VehicleSeat")) then
                return true, child80.Engine.Position
            end
        end
    end

    function Actived()
        local v2040, v2041 = getconnections(game.Players.LocalPlayer.Character:FindFirstChildOfClass("Tool").Activated)

        for v2042, v2043 in next, v2040, v2041 do
            if typeof(v2043.Function) == "function" then
                getupvalues(v2043.Function)
            end
        end
    end

    task.spawn(function()
        RunSer.Heartbeat:Connect(function()
            pcall(function()
                if _G.Seriality then
                    AttackNoCoolDown()
                    local Tool6 = game.Players.LocalPlayer.Character:FindFirstChildOfClass("Tool")
                    local ToolTip = Tool6.ToolTip
                    local v2046, v2047 = get_Monster()

                    if ToolTip == "Blox Fruit" and v2046 then
                        local LeftClickRemote = Tool6:FindFirstChild("LeftClickRemote")

                        if LeftClickRemote then
                            Actived()
                            LeftClickRemote:FireServer(Vector3.new(0.01, -500, 0.01), 1, true)
                            LeftClickRemote:FireServer(false)
                        end
                    end
                end
            end)
        end)
    end)
    local v2049 = {}
    local v2050 = {}
    local Players2 = game:GetService("Players")
    local RunService2 = game:GetService("RunService")
    local ReplicatedStorage3 = game:GetService("ReplicatedStorage")
    local Workspace = game:GetService("Workspace")
    local LocalPlayer15 = Players2.LocalPlayer

    if not LocalPlayer15.Character then
        LocalPlayer15.CharacterAdded:Wait()
    end

    function SafeWaitForChild(v2056, v2057)
        local ok21, result21 = pcall(function()
            return v2056:WaitForChild(v2057)
        end)
        return result21
    end

    local v2060 = SafeWaitForChild(Workspace, "Enemies")
    local v2061 = SafeWaitForChild(Workspace, "Characters")
    local v2062 = SafeWaitForChild(ReplicatedStorage3, "Modules")
    local v2063 = SafeWaitForChild(v2062, "Net")
    v2049.Rate = 2e-09
    v2049.Enabled = true

    v2049.IsAlive = function(v2064)
        local Humanoid18 = v2064:FindFirstChild("Humanoid")

        if not Humanoid18 or not (0 < Humanoid18.Health) then
            return false
        end

        return true
    end

    v2049.GetNearbyTargets = function(v2066, v2067)
        local v2068 = {}
        local Position14 = v2066:GetPivot().Position
        local children2 = v2067:GetChildren()

        for i12 = 1, # children2, 1 do
            do
                local v2072 = children2[i12]
                local Humanoid19 = v2072:FindFirstChild("Humanoid")
                local HumanoidRootPart20 = v2072:FindFirstChild("HumanoidRootPart")

                if not Humanoid19 or not HumanoidRootPart20 or not (0 < Humanoid19.Health) or not ((HumanoidRootPart20.Position - Position14).Magnitude <= 60) then
                    continue
                end

                table.insert(v2068, v2072)
            end
        end

        return v2068
    end

    v2049.GetTargetParts = function(v2075)
        local v2076 = {}

        for i13 = 1, # v2075, 1 do
            local v2078 = v2075[i13]
            local v2079 = v2078:FindFirstChild("Head") or v2078.PrimaryPart

            if v2079 then
                table.insert(v2076, {v2078, v2079})
            end
        end

        return v2076
    end

    v2049.GetAllTargets = function(v2080)
        local v2081 = {}
        local v2082 = v2049.GetNearbyTargets(v2080, v2060)
        local v2083 = v2049.GetNearbyTargets(v2080, v2061)

        for i14 = 1, # v2082, 1 do
            table.insert(v2081, v2082[i14])
        end

        for i15 = 1, # v2083, 1 do
            table.insert(v2081, v2083[i15])
        end

        return v2081
    end

    v2049.ExecuteFastAttack = function()
        local Character24 = LocalPlayer15.Character

        if not (not Character24 or not Character24:FindFirstChildOfClass("Tool")) then
            local v2087 = v2049.GetAllTargets(Character24)

            if not (# v2087 < 1) then
                local v2088 = v2049.GetTargetParts(v2087)

                if not (# v2088 < 1) then
                    local v2089 = v2063["RE/RegisterAttack"]
                    local v2090 = v2063["RE/RegisterHit"]
                    v2089:FireServer(v2049.Rate)
                    v2090:FireServer(v2088[1][2], v2088)
                end
            end
        end
    end

    local v2091
    local v2092

    function InitializeHitRegistration()
        for index32, value61 in ipairs({ReplicatedStorage3.Util, ReplicatedStorage3.Common, ReplicatedStorage3.Remotes, ReplicatedStorage3.Assets, ReplicatedStorage3.FX}) do
            for index33, value62 in ipairs((value61:GetChildren())) do
                if not (not value62:IsA("RemoteEvent") or not value62:GetAttribute("Id")) then
                    v2092 = value62
                    v2091 = value62:GetAttribute("Id")
                end
            end

            value61.ChildAdded:Connect(function(v2097)
                if not (not v2097:IsA("RemoteEvent") or not v2097:GetAttribute("Id")) then
                    v2092 = v2097
                    v2091 = v2097:GetAttribute("Id")
                end
            end)
        end
    end

    InitializeHitRegistration()

    v2050.Execute = function()
        local Character25 = LocalPlayer15.Character

        repeat
            if Character25 then
                local HumanoidRootPart21 = Character25:FindFirstChild("HumanoidRootPart")

                if HumanoidRootPart21 then
                    local v2100 = {}

                    function ScanFolder(v2101)
                        local children3 = v2101:GetChildren()

                        for i16 = 1, # children3, 1 do
                            local v2104 = children3[i16]
                            local Humanoid20 = v2104:FindFirstChild("Humanoid")
                            local HumanoidRootPart22 = v2104:FindFirstChild("HumanoidRootPart")

                            if not (not Humanoid20 or not HumanoidRootPart22 or not (0 < Humanoid20.Health) or not (v2104 ~= Character25 and (HumanoidRootPart22.Position - HumanoidRootPart21.Position).Magnitude <= 60)) then
                                for index34, value63 in ipairs((v2104:GetChildren())) do
                                    if value63:IsA("BasePart") then
                                        table.insert(v2100, {v2104, value63})
                                    end
                                end
                            end
                        end
                    end

                    ScanFolder(v2060)
                    ScanFolder(v2061)
                    local Tool7 = Character25:FindFirstChildOfClass("Tool")

                    if not (0 < # v2100 and Tool7 and (Tool7:GetAttribute("WeaponType") == "Melee" or Tool7:GetAttribute("WeaponType") == "Sword")) then
                        break
                    end

                    local response6 = v2062.Net.seed:InvokeServer()
                    local v2111 = v2063["RE/RegisterAttack"]
                    local v2112 = v2063["RE/RegisterHit"]
                    v2111:FireServer()
                    local Head = v2100[1][1]:FindFirstChild("Head")

                    do
                        local v2114 = false
                        local v2115 = false

                        if Head then
                            v2114 = true
                        end

                        if v2114 then
                            v2112:FireServer(Head, v2100, {})

                            if v2092 then
                                v2115 = true
                            end
                        end

                        if not v2115 then
                            break
                        end

                        local v2116 = math.floor(Workspace:GetServerTimeNow() / 10 % 10) + 1
                        local v2118 = string.gsub("RE/RegisterHit", ".", function(v2117)
                            return string.char(bit32.bxor(string.byte(v2117), v2116))
                        end)
                        local v2119 = bit32.bxor(v2091 + 909090, response6 * 2)
                        cloneref(v2092):FireServer(v2118, v2119, Head, v2100)
                        break
                    end
                end
            end
        until true
    end

    function DisableCameraShake()
        require(ReplicatedStorage3.Util.CameraShaker):Stop()
    end

    function StartMainLoops()
        task.spawn(function()
            while true do
                if task.wait(v2049.Rate) then
                    v2049.ExecuteFastAttack()
                    continue
                end

                break
            end
        end)
        RunService2.Heartbeat:Connect(function()
            pcall(v2050.Execute)
        end)
    end

    StartMainLoops()
    task.spawn(function()
        while true do
            if not task.wait(0.1) then
                break
            end

            if not _G.Level then
                teleporting = false
                alreadyTeleported = false
                continue
            end

            pcall(function()
                local HumanoidRootPart23 = (plr.Character or plr.CharacterAdded:Wait()):WaitForChild("HumanoidRootPart")
                local v2121 = false
                local v2122 = false
                local v2123 = false
                local v2124
                local v2125
                local v2126
                local v2127
                local v2128
                local v2129
                local v2130
                local v2131

                repeat
                    if HumanoidRootPart23 then
                        local Value8 = plr.Data.Level.Value
                        local v2133 = IsInSubmergedIsland()
                        GuiShown("Quest")
                        QuestText()

                        if not World3 or not (2600 <= Value8) or v2133 then
                            v2124 = QuestNeta()

                            if not v2124 or not v2124[1] then
                                task.wait(1)
                            else
                                local v2134 = GuiShown("Quest") and CheckHasQuest(v2124[5] or v2124[1])

                                if not GuiShown("Quest") or v2134 then
                                    if not v2134 then
                                        local v2135 = v2124[6]

                                        if not v2135 then
                                            v2125 = BFAcceptQuest
                                            v2126 = v2124[3]
                                            v2127 = v2124[2]
                                            v2128 = v2124[5] or v2124[1]
                                            BFAcceptQuest(v2126, v2127, v2128)
                                        else
                                            _tp(v2135)
                                            task.wait(2)

                                            if (HumanoidRootPart23.Position - v2135.Position).Magnitude <= 10 then
                                                v2121 = true
                                            end
                                        end
                                    else
                                        local v2136 = v2124[1]

                                        for v2137, child81 in pairs(workspace.Enemies:GetChildren()) do
                                            if not (not MatchesMobName(child81.Name, v2136) or not IsFarmableMob(child81)) then
                                                local HumanoidRootPart24 = child81:FindFirstChild("HumanoidRootPart")

                                                if HumanoidRootPart24 then
                                                    while true do
                                                        task.wait(0.1)

                                                        if not Attack.Alive(child81) or not HumanoidRootPart24.Parent then
                                                            break
                                                        end

                                                        _tp(HumanoidRootPart24.CFrame * CFrame.new(0, 20, 0))
                                                        Attack.Kill(child81, _G.Level)

                                                        if not (not GuiShown("Quest") or (not _G.Level or not child81.Parent) or not Attack.Alive(child81)) then
                                                            continue
                                                        end

                                                        break
                                                    end

                                                    return 
                                                end
                                            end
                                        end

                                        for v2140, child82 in pairs(replicated:GetChildren()) do
                                            if not (not MatchesMobName(child82.Name, v2136) or not IsFarmableMob(child82)) then
                                                local HumanoidRootPart25 = child82:FindFirstChild("HumanoidRootPart")

                                                if HumanoidRootPart25 then
                                                    _tp(HumanoidRootPart25.CFrame * CFrame.new(0, 20, 0))
                                                    return 
                                                end
                                            end
                                        end

                                        local WorldOrigin3 = workspace:FindFirstChild("_WorldOrigin")
                                        local v2144 = WorldOrigin3 and WorldOrigin3:FindFirstChild("EnemySpawns")

                                        if v2144 then
                                            for v2145, child83 in pairs(v2144:GetChildren()) do
                                                if MatchesMobName(child83.Name, v2136) then
                                                    _tp(child83.CFrame * CFrame.new(0, 20, 0))
                                                    return 
                                                end
                                            end
                                        end

                                        local EnemySpawns = workspace:FindFirstChild("EnemySpawns")
                                        local v2148 = string.gsub(string.match(v2136, "^(.-) %[Lv%.") or v2136, "%s", "")
                                        local v2149 = EnemySpawns and EnemySpawns:FindFirstChild(v2148)

                                        if not v2149 or not v2149:IsA("BasePart") then
                                            if not v2124[6] then
                                                if PosMon then
                                                    v2129 = _tp
                                                    v2130 = CFrame.new(PosMon)
                                                    v2131 = CFrame
                                                    _tp(v2130 * CFrame.new(0, 20, 0))
                                                end
                                            else
                                                v2129 = _tp
                                                v2130 = v2124[6]
                                                v2131 = CFrame
                                                v2122 = true
                                                break
                                            end
                                        else
                                            _tp(v2149.CFrame * CFrame.new(0, 20, 0))
                                        end
                                    end
                                else
                                    replicated.Remotes.CommF_:InvokeServer("AbandonQuest")
                                    task.wait(0.2)
                                end
                            end
                        else
                            if not (15 < (HumanoidRootPart23.Position - v26.Position).Magnitude) then
                                pcall(function()
                                    local Net2 = game:GetService("ReplicatedStorage").Modules.Net
                                    Net2:FindFirstChild("RF/SubmarineWorkerSpeak"):InvokeServer("AskKilledTikiBoss")
                                    task.wait(0.5)
                                    Net2:FindFirstChild("RF/SubmarineWorkerSpeak"):InvokeServer("TravelToSubmergedIsland")
                                end)
                                local v2151 = tick()

                                while true do
                                    task.wait(0.5)

                                    if not _G.Level or IsInSubmergedIsland() then
                                        break
                                    end

                                    if not (10 < tick() - v2151) then
                                        continue
                                    end

                                    break
                                end

                                return 
                            end

                            _tp(v26)
                        end
                    end
                until true

                if v2121 then
                    do
                        v2125 = BFAcceptQuest
                        v2126 = v2124[3]
                        v2127 = v2124[2]
                        v2128 = v2124[5]
                        local v2152 = false

                        if not v2128 then
                            v2152 = true
                        end

                        if not v2152 then
                            v2123 = true
                        else
                            v2128 = v2124[1]
                            v2123 = true
                        end
                    end
                end

                if v2122 then
                    v2129(v2130 * v2131.new(0, 20, 0))
                end

                if v2123 then
                    v2125(v2126, v2127, v2128)
                end
            end)
        end
    end)
    game:GetService("Players")
    local ReplicatedStorage4 = game:GetService("ReplicatedStorage")
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            pcall(function()
                if _G.Auto_Awakener then
                    ReplicatedStorage4.Remotes.CommF_:InvokeServer("Awakener", "Check")
                    ReplicatedStorage4.Remotes.CommF_:InvokeServer("Awakener", "Awaken")
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not task.wait(1) then
                break
            end

            if not getgenv().AutoBuyMicrochipLaw then
                continue
            end

            pcall(function()
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BlackbeardReward", "Microchip", "2")
            end)
        end
    end)
    spawn(function()
        while true do
            if not task.wait(1) then
                break
            end

            if not getgenv().AutoStartLawRaids then
                continue
            end

            pcall(function()
                fireclickdetector(workspace.Map.CircleIsland.RaidSummon.Button.Main.ClickDetector)
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                return 
            end

            if not _G.AutoLawKak then
                continue
            end

            pcall(function()
                local v2154 = GetConnectionEnemies("Order")

                if not v2154 then
                    _tp(CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875))
                else
                    repeat
                        task.wait()
                        Attack.Kill(v2154, _G.AutoLawKak)

                        if _G.AutoLawKak == false or not v2154.Parent then
                            break
                        end
                    until v2154.Humanoid.Health <= 0
                end
            end)
            break
        end

        while true do
            if not wait(0.1) then
                break
            end

            if not _G.AutoLawKak then
                continue
            end

            pcall(function()
                local v2155 = GetConnectionEnemies("Order")

                if not v2155 then
                    _tp(CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875))
                else
                    repeat
                        task.wait()
                        Attack.Kill(v2155, _G.AutoLawKak)

                        if _G.AutoLawKak == false or not v2155.Parent then
                            break
                        end
                    until v2155.Humanoid.Health <= 0
                end
            end)
        end
    end)
    LocalPlayer14 = game.Players.LocalPlayer

    function GetHRP()
        local Character26 = LocalPlayer14.Character
        return Character26 and Character26:FindFirstChild("HumanoidRootPart")
    end

    spawn(function()
        while true do
            if not task.wait(0.15) then
                break
            end

            if not _G.AutoFarmDungeon then
                continue
            end

            pcall(function()
                local Character27 = game.Players.LocalPlayer.Character
                local v2158 = Character27 and Character27:FindFirstChild("HumanoidRootPart")
                local v2159 = Character27 and Character27:FindFirstChildOfClass("Humanoid")

                if not (not v2158 or not v2159 or v2159.Health <= 0) then
                    for v2160, child84 in pairs(workspace.Enemies:GetChildren()) do
                        local AutoFarmDungeon = _G.AutoFarmDungeon

                        if AutoFarmDungeon then
                            AutoFarmDungeon = child84:FindFirstChild("Humanoid")
                            local HumanoidRootPart26 = child84:FindFirstChild("HumanoidRootPart")

                            if AutoFarmDungeon and not (not HumanoidRootPart26 or not (0 < AutoFarmDungeon.Health) or not ((HumanoidRootPart26.Position - v2158.Position).Magnitude <= FARM_RANGE)) then
                                while true do
                                    task.wait()
                                    Attack.Kill(child84, true)

                                    if not (not _G.AutoFarmDungeon or not child84.Parent) then
                                        if AutoFarmDungeon.Health <= 0 then
                                            break
                                        end
                                    else
                                        break
                                    end
                                end

                                continue
                            end
                        else
                            break
                        end
                    end
                end
            end)
        end
    end)

    function GetCurrentFloor()
        local v2164 = GetHRP()

        if v2164 then
            for v2165, child85 in pairs(workspace.Map.Dungeon:GetChildren()) do
                local ExitTeleporter = child85:FindFirstChild("ExitTeleporter")

                if not (not ExitTeleporter or not ExitTeleporter:FindFirstChild("Root") or not ((v2164.Position - ExitTeleporter.Root.Position).Magnitude < 200)) then
                    return ExitTeleporter.Root
                end
            end
        end
    end

    task.spawn(function()
        while true do
            if not task.wait(0.3) then
                break
            end

            if not _G.TPFloor1 then
                tp1Done = false
                continue
            end

            if tp1Done then
                continue
            end

            local v2168 = GetCurrentFloor()

            if not v2168 then
                continue
            end

            GetHRP().CFrame = v2168.CFrame * CFrame.new(0, 3, 0)
            tp1Done = true
        end
    end)
    task.spawn(function()
        while true do
            if not task.wait(0.3) then
                break
            end

            if not _G.TPFloor2 then
                tp2Done = false
                continue
            end

            if tp2Done then
                continue
            end

            local v2169 = GetHRP()

            if not v2169 then
                continue
            end

            for v2170, child86 in pairs(workspace.Map.Dungeon:GetChildren()) do
                local EntranceTeleporter = child86:FindFirstChild("EntranceTeleporter")
                local ExitTeleporter2 = child86:FindFirstChild("ExitTeleporter")

                if not (not EntranceTeleporter or not ExitTeleporter2 or not EntranceTeleporter:FindFirstChild("Root") or (not ExitTeleporter2:FindFirstChild("Root") or not ((v2169.Position - EntranceTeleporter.Root.Position).Magnitude < 100))) then
                    v2169.CFrame = ExitTeleporter2.Root.CFrame * CFrame.new(0, 3, 0)
                    tp2Done = true
                    break
                end
            end
        end
    end)

    function GetHighestFloor()
        local v2174, v2175, v2176 = pairs(workspace.Map.Dungeon:GetChildren())
        local v2177 = 0
        local v2178

        for v2179, v2180 in v2174, v2175, v2176 do
            if v2177 == 0 then
                if not tonumber(v2180.Name) then
                    continue
                end
            else
                local v2181 = tonumber(v2180.Name)

                if not v2181 or not (not v2178 or tonumber(v2178.Name) < v2181) then
                    v2177 = 1
                    continue
                end
            end

            v2178 = v2180
            v2177 = 1
        end

        return v2178
    end

    task.spawn(function()
        while true do
            if not task.wait(0.3) then
                break
            end

            if not _G.TPFloor3 then
                tp3Done = false
                continue
            end

            if tp3Done then
                continue
            end

            local v2182 = GetHighestFloor()

            if not v2182 or not v2182:FindFirstChild("ExitTeleporter") or not v2182.ExitTeleporter.FindFirstChild(v2182.ExitTeleporter, "Root") then
                continue
            end

            GetHRP().CFrame = v2182.ExitTeleporter.Root.CFrame * CFrame.new(0, 3, 0)
            tp3Done = true
        end
    end)

    function GetNearestExit()
        local v2183 = GetHRP()

        if v2183 then
            local v2184 = math.huge
            local Root2

            for v2186, child87 in pairs(workspace.Map.Dungeon:GetChildren()) do
                local ExitTeleporter3 = child87:FindFirstChild("ExitTeleporter")

                if not (not ExitTeleporter3 or not ExitTeleporter3:FindFirstChild("Root")) then
                    local Magnitude16 = (v2183.Position - ExitTeleporter3.Root.Position).Magnitude

                    if Magnitude16 < v2184 then
                        v2184 = Magnitude16
                        Root2 = ExitTeleporter3.Root
                    end
                end
            end

            return Root2
        end
    end

    task.spawn(function()
        while true do
            if not task.wait(0.3) then
                break
            end

            if not _G.TPFloor4 then
                tp4Done = false
                continue
            end

            if tp4Done then
                continue
            end

            local v2190 = GetNearestExit()

            if not v2190 then
                continue
            end

            GetHRP().CFrame = v2190.CFrame * CFrame.new(0, 3, 0)
            tp4Done = true
        end
    end)
    spawn(function()
        if wait() then
            while true do
                pcall(function()
                    if not (not _G.AimMethod or not (ABmethod == "Aim Player")) then
                        local v2191 = Players2:FindFirstChild(getgenv().PlayersList)

                        if not (not v2191 or (not v2191.Character or not v2191.Character.FindFirstChild(v2191.Character, "HumanoidRootPart")) or not (v2191.Team ~= LocalPlayer14.Team)) then
                            MousePos = v2191.Character.HumanoidRootPart.Position
                        end
                    end
                end)

                if wait() then
                    continue
                end

                return 
            end
        end
    end)
    spawn(function()
        while true do
            if not wait() then
                return 
            end

            pcall(function()
                if not (not _G.AimMethod or not (ABmethod == "Nearest Aim")) then
                    local v2192 = math.huge

                    for v2193, player3 in pairs(Players2:GetPlayers()) do
                        if player3 ~= LocalPlayer14 and player3.Team ~= LocalPlayer14.Team and player3.Character and player3.Character.FindFirstChild(player3.Character, "HumanoidRootPart") then
                            local Magnitude17 = (player3.Character.HumanoidRootPart.Position - LocalPlayer14.Character.HumanoidRootPart.Position).Magnitude

                            if Magnitude17 < v2192 then
                                v2192 = Magnitude17
                                MousePos = player3.Character.HumanoidRootPart.Position
                            end
                        end
                    end
                end
            end)
        end
    end)
    task.spawn(function()
        while true do
            if not task.wait(0.1) then
                break
            end

            pcall(function()
                if _G.AimCam then
                    local CurrentCamera = workspace.CurrentCamera

                    function closestplayer()
                        local v2197 = math.huge
                        local v2198, v2199 = ply:GetPlayers()
                        local v2200

                        for v2201, v2202 in next, v2198, v2199 do
                            if v2202 ~= LocalPlayer14 and v2202.Character and v2202.Character.FindFirstChild(v2202.Character, "Head") and not (not _G.AimCam or not (0 < v2202.Character.Humanoid.Health)) then
                                local Magnitude18 = (v2202.Character.Head.Position - LocalPlayer14.Character.Head.Position).Magnitude

                                if Magnitude18 < v2197 then
                                    v2197 = Magnitude18
                                    v2200 = v2202
                                end
                            end
                        end

                        return v2200
                    end

                    while true do
                        task.wait()
                        CurrentCamera.CFrame = CFrame.new(CurrentCamera.CFrame.Position, closestplayer().Character.HumanoidRootPart.Position)

                        if not (_G.AimCam == false or dist < Mag) then
                            continue
                        end

                        return 
                    end
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not task.wait(1) then
                return 
            end

            if not _G.AutoReceivePlayerQuest then
                continue
            end

            pcall(function()
                if game.Players.LocalPlayer.PlayerGui.Main.Quest.Visible == false then
                    game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("PlayerHunter")
                end
            end)
            break
        end

        local AutoReceivePlayerQuest

        repeat
            if not task.wait(1) then
                return 
            end

            AutoReceivePlayerQuest = _G.AutoReceivePlayerQuest
        until AutoReceivePlayerQuest

        while true do
            pcall(function()
                if game.Players.LocalPlayer.PlayerGui.Main.Quest.Visible == false then
                    game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("PlayerHunter")
                end
            end)

            repeat
                if not task.wait(1) then
                    return 
                end

                AutoReceivePlayerQuest = _G.AutoReceivePlayerQuest
            until AutoReceivePlayerQuest
        end
    end)
    spawn(function()
        local v2205 = 0

        while true do
            if not task.wait() then
                break
            end

            if not _G.AutoPlayerHunter then
                continue
            end

            pcall(function()
                local Main4 = game.Players.LocalPlayer.PlayerGui.Main

                if Main4.Quest.Visible == false then
                    task.wait(0.5)

                    if _G.AutoPlayerHunter then
                        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("PlayerHunter")
                    end
                else
                    local Text3 = Main4.Quest.Container.QuestTitle.Title.Text

                    for v2208, child88 in pairs(game:GetService("Workspace").Characters:GetChildren()) do
                        if not _G.AutoPlayerHunter then
                            break
                        end

                        if child88 ~= game.Players.LocalPlayer.Character and string.find(Text3, child88.Name, 1, true) then
                            local v2210 = false

                            while true do
                                task.wait()
                                local HumanoidRootPart27 = child88:FindFirstChild("HumanoidRootPart")
                                local Humanoid21 = child88:FindFirstChild("Humanoid")

                                if not child88.Parent or (not HumanoidRootPart27 or not Humanoid21) or Humanoid21.Health <= 0 then
                                    break
                                end

                                if AutoHaki then
                                    AutoHaki()
                                end

                                if EquipWeapon then
                                    EquipWeapon(_G.SelectWeapon)
                                end

                                Useskill = true
                                _tp(HumanoidRootPart27.CFrame * CFrame.new(1, 7, 3))
                                HumanoidRootPart27.Size = Vector3.new(60, 60, 60)
                                game:GetService("VirtualUser"):CaptureController()
                                game:GetService("VirtualUser"):Button1Down(Vector2.new(1280, 672))

                                if not (_G.AutoPlayerHunter == false) then
                                    continue
                                end

                                Useskill = false
                                v2210 = true
                                break
                            end

                            if v2210 then
                                continue
                            end

                            Useskill = false

                            if not (not _G.AutoPlayerHunter or not (5 < tick() - v2205)) then
                                v2205 = tick()
                                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("AbandonQuest")
                            end
                        end
                    end
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not task.wait(0.5) then
                break
            end

            if not _G.AutoPvP then
                continue
            end

            local PlayerGui = game.Players.LocalPlayer.PlayerGui

            if not PlayerGui or not PlayerGui.Main or not PlayerGui.Main.FindFirstChild(PlayerGui.Main, "PvpDisabled") then
                continue
            end

            if not PlayerGui.Main.PvpDisabled.Visible then
                continue
            end

            pcall(function()
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("EnablePvp")
            end)
        end
    end)
    spawn(function()
        while true do
            if not task.wait(0.1) then
                break
            end

            if not _G.SafeMode then
                continue
            end

            local Character28 = game.Players.LocalPlayer.Character
            local v2215 = Character28 and Character28:FindFirstChild("HumanoidRootPart")

            if not v2215 then
                continue
            end

            _tp(v2215.CFrame * CFrame.new(0, 1000, 0))
        end
    end)
    local Players3 = game:GetService("Players")
    local UserInputService2 = game:GetService("UserInputService")
    local RunService3 = game:GetService("RunService")
    local LocalPlayer16 = Players3.LocalPlayer
    local v2220 = false
    local v2221 = 50
    local v2222 = {f = 0, b = 0, l = 0, r = 0}

    function updateControlsFromJoystick()
        local Character29 = LocalPlayer16.Character
        local v2224 = Character29 and Character29:FindFirstChildOfClass("Humanoid")
        local v2225 = false
        local v2226 = false
        local v2227 = false
        local v2228
        local v2229

        repeat
            if v2224 then
                local MoveDirection = v2224.MoveDirection
                local v2231 = workspace.CurrentCamera and workspace.CurrentCamera.CFrame

                if not (not v2231 or not (0.05 < MoveDirection.Magnitude)) then
                    v2228 = v2231:VectorToObjectSpace(MoveDirection)
                    v2229 = v2228.Z < -0.1 and 1 or (not (v2228.Z > 0.1) and 0 or -1)
                    v2225 = true
                    break
                end

                v2222.f = 0
                v2222.b = 0
                v2222.l = 0
                v2222.r = 0
            end
        until true

        local v2232

        if v2225 then
            v2222.f = v2229
            v2222.b = 0
            v2232 = not (v2228.X < -0.1) and 0 or -1
            v2226 = true
        end

        local v2233

        if v2226 then
            v2222.l = v2232
            v2233 = v2228.X > 0.1 and 1 or 0
            v2227 = true
        end

        if v2227 then
            v2222.r = v2233
        end
    end

    UserInputService2.InputBegan:Connect(function(v2234, v2235)
        if not v2235 and v2220 then
            if v2234.KeyCode == Enum.KeyCode.W then
                v2222.f = 1
            elseif v2234.KeyCode == Enum.KeyCode.S then
                v2222.b = -1
            elseif v2234.KeyCode == Enum.KeyCode.A then
                v2222.l = -1
            elseif v2234.KeyCode == Enum.KeyCode.D then
                v2222.r = 1
            end
        end
    end)
    UserInputService2.InputEnded:Connect(function(v2236)
        if v2220 then
            if v2236.KeyCode == Enum.KeyCode.W and v2222.f == 1 then
                v2222.f = 0
            elseif v2236.KeyCode == Enum.KeyCode.S and v2222.b == -1 then
                v2222.b = 0
            elseif v2236.KeyCode == Enum.KeyCode.A and v2222.l == -1 then
                v2222.l = 0
            elseif v2236.KeyCode == Enum.KeyCode.D and v2222.r == 1 then
                v2222.r = 0
            end
        end
    end)

    function setupMobileControls()
        local connection
        connection = RunService3.Heartbeat:Connect(function()
            if not v2220 then
                if connection then
                    connection:Disconnect()
                end
            else
                updateControlsFromJoystick()
            end
        end)
    end

    local v2238
    local v2239
    local v2240

    function toggleFly(v2241)
        v2220 = v2241
        local v2242 = v2220
        local v2243 = false

        repeat
            if not v2242 then
                if v2238 then
                    v2238:Disconnect()
                    v2238 = nil
                end

                local Character30 = LocalPlayer16.Character
                local v2245 = false

                repeat
                    if Character30 then
                        local Humanoid22 = LocalPlayer16.Character:FindFirstChildOfClass("Humanoid")

                        if not Humanoid22 then
                            v2245 = true
                            break
                        end

                        Humanoid22.PlatformStand = false
                        v2245 = true
                    end
                until true

                if not v2245 then
                    v2243 = true
                    break
                end

                for index35, value64 in ipairs(LocalPlayer16.Character:GetDescendants()) do
                    if value64:IsA("BasePart") then
                        value64.CanCollide = true
                        value64.Massless = false
                    end
                end

                if v2239 then
                    v2239:Destroy()
                end

                if not v2240 then
                    v2243 = true
                    break
                end

                v2240:Destroy()
                v2243 = true
                break
            end

            if LocalPlayer16.Character then
                local Humanoid23 = LocalPlayer16.Character:FindFirstChildOfClass("Humanoid")
                local UpperTorso

                if not LocalPlayer16.Character:FindFirstChild("Torso") then
                    UpperTorso = LocalPlayer16.Character.UpperTorso
                else
                    UpperTorso = LocalPlayer16.Character.Torso
                end

                if not (not Humanoid23 or not UpperTorso) then
                    for index36, value65 in ipairs(LocalPlayer16.Character:GetDescendants()) do
                        if value65:IsA("BasePart") then
                            value65.CanCollide = false
                            value65.Massless = true
                        end
                    end

                    LocalPlayer16.Character.DescendantAdded:Connect(function(v2253)
                        if not (not v2220 or not v2253:IsA("BasePart")) then
                            v2253.CanCollide = false
                            v2253.Massless = true
                        end
                    end)
                    v2239 = Instance.new("BodyGyro", UpperTorso)
                    v2239.P = 90000
                    v2239.maxTorque = Vector3.new(9000000000, 9000000000, 9000000000)
                    v2239.cframe = UpperTorso.CFrame
                    v2240 = Instance.new("BodyVelocity", UpperTorso)
                    v2240.velocity = Vector3.new(0, 0, 0)
                    v2240.maxForce = Vector3.new(9000000000, 9000000000, 9000000000)
                    Humanoid23.PlatformStand = true
                    setupMobileControls()
                    v2238 = RunService3.Heartbeat:Connect(function()
                        if not (not v2220 or not LocalPlayer16.Character) then
                            for index37, value66 in ipairs(LocalPlayer16.Character:GetDescendants()) do
                                if not (not value66:IsA("BasePart") or not value66.CanCollide) then
                                    value66.CanCollide = false
                                end
                            end

                            local v2256

                            if v2222.l + v2222.r == 0 and v2222.f + v2222.b == 0 then
                                v2256 = Vector3.new(0, 0, 0)
                            else
                                v2256 = (workspace.CurrentCamera.CoordinateFrame.lookVector * (v2222.f + v2222.b) + (workspace.CurrentCamera.CoordinateFrame * CFrame.new(v2222.l + v2222.r, (v2222.f + v2222.b) * 0.2, 0).p - workspace.CurrentCamera.CoordinateFrame.p)) * v2221
                            end

                            v2240.velocity = v2256
                            v2239.cframe = workspace.CurrentCamera.CoordinateFrame
                        end
                    end)
                    return 
                end
            end
        until true

        if v2243 then
            v2222 = {f = 0, b = 0, l = 0, r = 0}
        end
    end

    _G.toggleFly = toggleFly

    function updateFlySpeed(v2257)
        v2221 = v2257
    end

    _G.updateFlySpeed = updateFlySpeed

    function NoCooldown()
        do
            local Dodge = game.Players.LocalPlayer.Character:WaitForChild("Dodge")
            local v2259, v2260 = getgc()

            for v2261, v2262 in next, v2259, v2260 do
                if typeof(v2262) == "function" and getfenv(v2262).script == Dodge then
                    local v2263, v2264 = getupvalues(v2262)

                    for v2265, v2266 in next, v2263, v2264 do
                        if tostring(v2266) == "0.4" then
                            setupvalue(v2262, v2265, 0)
                            continue
                        end
                    end

                    continue
                end
            end
        end
    end

    spawn(function()
        while true do
            if not wait(0.2) then
                break
            end

            pcall(function()
                if not InfAblities then
                    local Agility = LocalPlayer14.Character.HumanoidRootPart:FindFirstChild("Agility")

                    if Agility then
                        Agility:Destroy()
                    end
                elseif not LocalPlayer14.Character.HumanoidRootPart:FindFirstChild("Agility") then
                    local clone = ReplicatedStorage4.FX.Agility:Clone()
                    clone.Name = "Agility"
                    clone.Parent = LocalPlayer14.Character.HumanoidRootPart
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            if not _G.AcceptAlly then
                continue
            end

            pcall(function()
                for v2269, child89 in pairs(ply:GetChildren()) do
                    if child89.Name ~= LocalPlayer14.Name and child89:FindFirstChild("Humanoid") and child89:FindFirstChild("HumanoidRootPart") then
                        ReplicatedStorage4:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("AcceptAlly", child89.Name)
                    end
                end
            end)
        end
    end)
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            if not _G.TPNpc then
                continue
            end

            pcall(function()
                for v2271, child90 in pairs(ReplicatedStorage4.NPCs:GetChildren()) do
                    if child90.Name == NPClist then
                        _tp(child90.HumanoidRootPart.CFrame)
                    end
                end
            end)
        end
    end)
    local ReplicatedStorage5 = game:GetService("ReplicatedStorage")
    spawn(function()
        while true do
            if not wait(0.1) then
                break
            end

            pcall(function()
                if _G.PortalUnLock then
                    if not Attack.Pos(CstlePos_Miti, 8) then
                        if not Attack.Pos(Man3Pos_Miti, 8) then
                            if not Attack.Pos(HydraPos_Miti, 8) then
                                if Attack.Pos(HydratoCastle, 8) then
                                    ReplicatedStorage5.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-5072.08984375, 314.5412902832, -3151.1098632812))
                                end
                            else
                                ReplicatedStorage5.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(5748.7587890625, 610.44982910156, -267.81704711914))
                            end
                        else
                            ReplicatedStorage5.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-5072.08984375, 314.5412902832, -3151.1098632812))
                        end
                    else
                        ReplicatedStorage5.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-12471.169921875, 374.94024658203, -7551.677734375))
                    end
                end
            end)
        end
    end)
    task.spawn(function()
        while true do
            if not task.wait() then
                break
            end

            if not _G.daylightN then
                continue
            end

            if _G.SelectDN == "Day" then
                Lighting.ClockTime = 12
                continue
            end

            if not (_G.SelectDN == "Night") then
                continue
            end

            Lighting.ClockTime = 0
        end
    end)
    spawn(function()
        while true do
            if not task.wait() then
                break
            end

            if not _G.WalkWater then
                continue
            end

            pcall(function()
                local Character31 = LocalPlayer14.Character

                repeat
                    if Character31 and LocalPlayer14.Character:FindFirstChild("LeftFoot") then
                        local clone2 = ReplicatedStorage5.Assets.Models.IceSpikes4:Clone()
                        clone2.Parent = workspace
                        clone2.Size = Vector3.new(3 + math.random(10, 12), 1.7, 3 + math.random(10, 12))
                        clone2.Color = Color3.fromRGB(128, 187, 219)
                        clone2.CFrame = CFrame.new(LocalPlayer14.Character.Head.Position.X, -3.8, LocalPlayer14.Character.Head.Position.Z) * CFrame.Angles((math.random() - 0.5) * 0.06, math.random() * 7, (math.random() - 0.5) * 0.07)
                        local v2276 = {Size = Vector3.new(0, 0.3, 0)}
                        local v2277 = TW:Create(clone2, TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), v2276)
                        v2277.Completed:Connect(function()
                            clone2:Destroy()
                        end)
                        v2277:Play()
                        return 
                    end
                until true
            end)
        end
    end)
    Number = Number or math.random(1, 1000000)
    local Team = LocalPlayer14.Team

    function EspPly()
        local v2279, v2280 = game.Players:GetChildren()

        for v2281, v2282 in next, v2279, v2280 do
            pcall(function()
                if not isnil(v2282.Character) then
                    if not PlayerEsp then
                        if v2282.Character.Head:FindFirstChild("NameEsp" .. Number) then
                            v2282.Character.Head:FindFirstChild("NameEsp" .. Number):Destroy()
                        end
                    elseif not isnil(v2282.Character.Head) and not v2282.Character.Head.FindFirstChild(v2282.Character.Head, "NameEsp" .. Number) then
                        local v2283 = Instance.new("BillboardGui", v2282.Character.Head)
                        v2283.Name = "NameEsp" .. Number
                        v2283.ExtentsOffset = Vector3.new(0, 1, 0)
                        v2283.Size = UDim2.new(1, 200, 1, 30)
                        v2283.Adornee = v2282.Character.Head
                        v2283.AlwaysOnTop = true
                        local v2284 = Instance.new("TextLabel", v2283)
                        v2284.Font = Enum.Font.Code
                        v2284.FontSize = "Size14"
                        v2284.TextWrapped = true
                        v2284.Text = v2282.Name .. " \n" .. round((LocalPlayer14.Character.Head.Position - v2282.Character.Head.Position).Magnitude / 3) .. " M"
                        v2284.Size = UDim2.new(1, 0, 1, 0)
                        v2284.TextYAlignment = "Top"
                        v2284.BackgroundTransparency = 1
                        v2284.TextStrokeTransparency = 0.5
                        local v2285
                        local v2286
                        local v2287
                        local v2288

                        if v2282.Team == Team then
                            v2285 = Color3.new
                            v2286 = 0
                            v2287 = 0
                            v2288 = 254
                        else
                            v2285 = Color3.new
                            v2286 = 255
                            v2287 = 0
                            v2288 = 0
                        end

                        v2284.TextColor3 = v2285(v2286, v2287, v2288)
                    elseif v2282.Character.Head:FindFirstChild("NameEsp" .. Number) then
                        v2282.Character.Head["NameEsp" .. Number].TextLabel.Text = v2282.Name .. " | " .. round((LocalPlayer14.Character.Head.Position - v2282.Character.Head.Position).Magnitude / 3) .. " M\nHealth : " .. round(v2282.Character.Humanoid.Health * 100 / v2282.Character.Humanoid.MaxHealth) .. "%"
                    end
                end
            end)
        end
    end

    function LocationEsp()
        local v2289, v2290 = workspace._WorldOrigin.Locations:GetChildren()

        for v2291, v2292 in next, v2289, v2290 do
            pcall(function()
                if not IslandESP then
                    if v2292:FindFirstChild("NameEsp") then
                        v2292:FindFirstChild("NameEsp"):Destroy()
                    end
                elseif v2292.Name ~= "Sea" then
                    if not v2292:FindFirstChild("NameEsp") then
                        local v2293 = Instance.new("BillboardGui", v2292)
                        v2293.Name = "NameEsp"
                        v2293.ExtentsOffset = Vector3.new(0, 1, 0)
                        v2293.Size = UDim2.new(1, 200, 1, 30)
                        v2293.Adornee = v2292
                        v2293.AlwaysOnTop = true
                        local v2294 = Instance.new("TextLabel", v2293)
                        v2294.Font = Enum.Font.Code
                        v2294.FontSize = "Size14"
                        v2294.TextWrapped = true
                        v2294.Size = UDim2.new(1, 0, 1, 0)
                        v2294.TextYAlignment = "Top"
                        v2294.BackgroundTransparency = 1
                        v2294.TextStrokeTransparency = 0.5
                        v2294.TextColor3 = Color3.fromRGB(98, 252, 252)
                        v2294.Text = v2292.Name .. "   \n" .. round((LocalPlayer14.Character.Head.Position - v2292.Position).Magnitude / 3) .. " M"
                    else
                        v2292.NameEsp.TextLabel.Text = v2292.Name .. "   \n" .. round((LocalPlayer14.Character.Head.Position - v2292.Position).Magnitude / 3) .. " M"
                    end
                end
            end)
        end
    end

    function DevEsp()
        do
            local v2295, v2296 = workspace:GetChildren()

            for v2297, v2298 in next, v2295, v2296 do
                pcall(function()
                    if not DevilFruitESP then
                        if not (not v2298:FindFirstChild("Handle") or not v2298.Handle.FindFirstChild(v2298.Handle, "NameEsp" .. Number)) then
                            v2298.Handle:FindFirstChild("NameEsp" .. Number):Destroy()
                        end
                    elseif string.find(v2298.Name, "Fruit") then
                        if not v2298.Handle:FindFirstChild("NameEsp" .. Number) then
                            local v2299 = Instance.new("BillboardGui", v2298.Handle)
                            v2299.Name = "NameEsp" .. Number
                            v2299.ExtentsOffset = Vector3.new(0, 1, 0)
                            v2299.Size = UDim2.new(1, 200, 1, 30)
                            v2299.Adornee = v2298.Handle
                            v2299.AlwaysOnTop = true
                            local v2300 = Instance.new("TextLabel", v2299)
                            v2300.Font = Enum.Font.Code
                            v2300.FontSize = "Size14"
                            v2300.TextWrapped = true
                            v2300.Size = UDim2.new(1, 0, 1, 0)
                            v2300.TextYAlignment = "Top"
                            v2300.BackgroundTransparency = 1
                            v2300.TextStrokeTransparency = 0.5
                            v2300.TextColor3 = Color3.fromRGB(255, 255, 255)
                            v2300.Text = v2298.Name .. " \n" .. round((LocalPlayer14.Character.Head.Position - v2298.Handle.Position).Magnitude / 3) .. " M"
                        else
                            v2298.Handle["NameEsp" .. Number].TextLabel.Text = "[" .. v2298.Name .. "]" .. "   \n" .. round((LocalPlayer14.Character.Head.Position - v2298.Handle.Position).Magnitude / 3) .. " M"
                        end
                    end
                end)
            end
        end
    end

    function flowerEsp()
        for v2301, child91 in pairs(workspace:GetChildren()) do
            pcall(function()
                local v2303 = false
                local v2304
                local v2305

                if child91.Name == "Flower2" or child91.Name == "Flower1" then
                    if not FlowerESP then
                        if child91:FindFirstChild("NameEsp" .. Number) then
                            child91:FindFirstChild("NameEsp" .. Number):Destroy()
                        end
                    elseif not child91:FindFirstChild("NameEsp" .. Number) then
                        local v2306 = Instance.new("BillboardGui", child91)
                        v2306.Name = "NameEsp" .. Number
                        v2306.ExtentsOffset = Vector3.new(0, 1, 0)
                        v2306.Size = UDim2.new(1, 200, 1, 30)
                        v2306.Adornee = child91
                        v2306.AlwaysOnTop = true
                        v2304 = Instance.new("TextLabel", v2306)
                        v2304.Font = Enum.Font.Code
                        v2304.FontSize = "Size14"
                        v2304.TextWrapped = true
                        v2304.Size = UDim2.new(1, 0, 1, 0)
                        v2304.TextYAlignment = "Top"
                        v2304.BackgroundTransparency = 1
                        v2304.TextStrokeTransparency = 0.5
                        v2304.TextColor3 = Color3.fromRGB(88, 214, 252)

                        if child91.Name == "Flower1" then
                            v2305 = "Blue Flower" .. " \n" .. round((LocalPlayer14.Character.Head.Position - child91.Position).Magnitude / 3) .. " M"
                            v2304.Text = v2305
                        elseif child91.Name == "Flower2" then
                            v2305 = "Red Flower" .. " \n" .. round((LocalPlayer14.Character.Head.Position - child91.Position).Magnitude / 3) .. " M"
                            v2303 = true
                        end
                    else
                        child91["NameEsp" .. Number].TextLabel.Text = child91.Name .. "   \n" .. round((LocalPlayer14.Character.Head.Position - child91.Position).Magnitude / 3) .. " M"
                    end
                end

                if v2303 then
                    v2304.Text = v2305
                end
            end)
        end
    end

    function EventIslandEsp()
        for v2307, child92 in pairs(workspace._WorldOrigin.Locations:GetChildren()) do
            pcall(function()
                if not EspEventIsland then
                    if child92:FindFirstChild("NameEsp") then
                        child92:FindFirstChild("NameEsp"):Destroy()
                    end
                elseif child92.Name == "Mirage Island" or child92.Name == "Prehistoric Island" or child92.Name == "Kitsune Island" then
                    if not child92:FindFirstChild("NameEsp") then
                        local v2309 = Instance.new("BillboardGui", child92)
                        v2309.Name = "NameEsp"
                        v2309.ExtentsOffset = Vector3.new(0, 1, 0)
                        v2309.Size = UDim2.new(1, 200, 1, 30)
                        v2309.Adornee = child92
                        v2309.AlwaysOnTop = true
                        local v2310 = Instance.new("TextLabel", v2309)
                        v2310.Font = "Code"
                        v2310.FontSize = "Size14"
                        v2310.TextWrapped = true
                        v2310.Size = UDim2.new(1, 0, 1, 0)
                        v2310.TextYAlignment = "Top"
                        v2310.BackgroundTransparency = 1
                        v2310.TextStrokeTransparency = 0.5
                        v2310.TextColor3 = Color3.fromRGB(80, 245, 245)
                        v2310.Text = child92.Name .. "   \n" .. round((LocalPlayer14.Character.Head.Position - child92.Position).Magnitude / 3) .. " M"
                    else
                        child92.NameEsp.TextLabel.Text = child92.Name .. "   \n" .. round((LocalPlayer14.Character.Head.Position - child92.Position).Magnitude / 3) .. " M"
                    end
                end
            end)
        end
    end

    function gearEsp()
        do
            local MysticIsland = workspace.Map:FindFirstChild("MysticIsland")

            if MysticIsland then
                local v2312, v2313, v2314 = pairs(MysticIsland:GetDescendants())
                local v2320 = coroutine.wrap(function(v2315, v2316, v2317)
                    coroutine.yield()

                    for v2318, v2319 in v2315, v2316, v2317 do
                        coroutine.yield(true, v2318, v2319)
                    end
                end)
                v2320(v2312, v2313, v2314)
                local v2321
                local v2322
                local v2323
                v2321, v2322, v2323 = v2320()

                if v2321 then
                    local v2324 = v2323
                    local v2325
                    local v2326

                    while true do
                        pcall(function()
                            if not ESPGear then
                                if v2324:FindFirstChild("NameEsp") then
                                    v2324:FindFirstChild("NameEsp"):Destroy()
                                end
                            elseif v2324.Name == "Part" and v2324.Material == Enum.Material.Neon then
                                if not v2324:FindFirstChild("NameEsp") then
                                    local v2327 = Instance.new("BillboardGui", v2324)
                                    v2327.Name = "NameEsp"
                                    v2327.ExtentsOffset = Vector3.new(0, 1, 0)
                                    v2327.Size = UDim2.new(1, 200, 1, 30)
                                    v2327.Adornee = v2324
                                    v2327.AlwaysOnTop = true
                                    local v2328 = Instance.new("TextLabel", v2327)
                                    v2328.Font = "Code"
                                    v2328.FontSize = "Size14"
                                    v2328.TextWrapped = true
                                    v2328.Size = UDim2.new(1, 0, 1, 0)
                                    v2328.TextYAlignment = "Top"
                                    v2328.BackgroundTransparency = 1
                                    v2328.TextStrokeTransparency = 0.5
                                    v2328.TextColor3 = Color3.fromRGB(80, 245, 245)
                                    v2328.Text = "Gear" .. "   \n" .. round((LocalPlayer14.Character.Head.Position - v2324.Position).Magnitude / 3) .. " M"
                                else
                                    v2324.NameEsp.TextLabel.Text = "Gear" .. "   \n" .. round((LocalPlayer14.Character.Head.Position - v2324.Position).Magnitude / 3) .. " M"
                                end
                            end
                        end)
                        local v2329
                        v2329, v2325, v2326 = v2320()

                        if v2329 then
                            v2324 = v2326
                            continue
                        end

                        break
                    end
                end
            end
        end
    end

    function AdvanFruitEsp()
        if not advanEsp then
            if workspace:FindFirstChild("Adv") then
                workspace:FindFirstChild("Adv"):Destroy()
            end
        else
            for v2330, child93 in pairs(ReplicatedStorage5.NPCs:GetChildren()) do
                if child93.Name == "Advanced Fruit Dealer" then
                    if not workspace:FindFirstChild("Adv") then
                        Adv = Instance.new("Part")
                        Adv.Name = "Adv"
                        Adv.Transparency = 1
                        Adv.Size = Vector3.new(1, 1, 1)
                        Adv.Anchored = true
                        Adv.CanCollide = false
                        Adv.Parent = workspace
                        Adv.CFrame = child93.HumanoidRootPart.CFrame
                    elseif workspace:FindFirstChild("Adv") then
                        if not Adv:FindFirstChild("NameEsp") then
                            local v2332 = Instance.new("BillboardGui", Adv)
                            v2332.Name = "NameEsp"
                            v2332.ExtentsOffset = Vector3.new(0, 1, 0)
                            v2332.Size = UDim2.new(1, 200, 1, 30)
                            v2332.Adornee = Adv
                            v2332.AlwaysOnTop = true
                            local v2333 = Instance.new("TextLabel", v2332)
                            v2333.Font = "Code"
                            v2333.FontSize = "Size14"
                            v2333.TextWrapped = true
                            v2333.Size = UDim2.new(1, 0, 1, 0)
                            v2333.TextYAlignment = "Top"
                            v2333.BackgroundTransparency = 1
                            v2333.TextStrokeTransparency = 0.5
                            v2333.TextColor3 = Color3.fromRGB(80, 245, 245)
                            v2333.Text = child93.Name .. "   \n" .. round((LocalPlayer14.Character.Head.Position - child93.HumanoidRootPart.Position).Magnitude / 3) .. " M"
                        else
                            Adv.NameEsp.TextLabel.Text = child93.Name .. "   \n" .. round((LocalPlayer14.Character.Head.Position - child93.HumanoidRootPart.Position).Magnitude / 3) .. " M"
                        end
                    end
                end
            end
        end
    end

    function HakiClorEsp()
        if not ColorEsp then
            if workspace:FindFirstChild("Gay") then
                workspace:FindFirstChild("Gay"):Destroy()
            end
        else
            for v2334, child94 in pairs(ReplicatedStorage5.NPCs:GetChildren()) do
                if child94.Name == "Barista Cousin" then
                    if not workspace:FindFirstChild("Gay") then
                        Gay = Instance.new("Part")
                        Gay.Name = "Gay"
                        Gay.Transparency = 1
                        Gay.Size = Vector3.new(1, 1, 1)
                        Gay.Anchored = true
                        Gay.CanCollide = false
                        Gay.Parent = workspace
                        Gay.CFrame = child94.HumanoidRootPart.CFrame
                        continue
                    end

                    if workspace:FindFirstChild("Gay") then
                        if not Gay:FindFirstChild("NameEsp") then
                            local v2336 = Instance.new("BillboardGui", Gay)
                            v2336.Name = "NameEsp"
                            v2336.ExtentsOffset = Vector3.new(0, 1, 0)
                            v2336.Size = UDim2.new(1, 200, 1, 30)
                            v2336.Adornee = Gay
                            v2336.AlwaysOnTop = true
                            local v2337 = Instance.new("TextLabel", v2336)
                            v2337.Font = "Code"
                            v2337.FontSize = "Size14"
                            v2337.TextWrapped = true
                            v2337.Size = UDim2.new(1, 0, 1, 0)
                            v2337.TextYAlignment = "Top"
                            v2337.BackgroundTransparency = 1
                            v2337.TextStrokeTransparency = 0.5
                            v2337.TextColor3 = Color3.fromRGB(80, 245, 245)
                            v2337.Text = child94.Name .. "   \n" .. round((LocalPlayer14.Character.Head.Position - child94.HumanoidRootPart.Position).Magnitude / 3) .. " M"
                            continue
                        end

                        Gay.NameEsp.TextLabel.Text = child94.Name .. "   \n" .. round((LocalPlayer14.Character.Head.Position - child94.HumanoidRootPart.Position).Magnitude / 3) .. " M"
                    end
                end
            end
        end
    end

    function LegenSword()
        if not LegenS then
            if workspace:FindFirstChild("Lgd") then
                workspace:FindFirstChild("Lgd"):Destroy()
            end
        else
            for v2338, child95 in pairs(ReplicatedStorage5.NPCs:GetChildren()) do
                if child95.Name == "Legendary Sword Dealer" then
                    if not workspace:FindFirstChild("Lgd") then
                        Lgd = Instance.new("Part")
                        Lgd.Name = "Lgd"
                        Lgd.Transparency = 1
                        Lgd.Size = Vector3.new(1, 1, 1)
                        Lgd.Anchored = true
                        Lgd.CanCollide = false
                        Lgd.Parent = workspace
                        Lgd.CFrame = child95.HumanoidRootPart.CFrame
                    elseif workspace:FindFirstChild("Lgd") then
                        if not Lgd:FindFirstChild("NameEsp") then
                            local v2340 = Instance.new("BillboardGui", Lgd)
                            v2340.Name = "NameEsp"
                            v2340.ExtentsOffset = Vector3.new(0, 1, 0)
                            v2340.Size = UDim2.new(1, 200, 1, 30)
                            v2340.Adornee = Lgd
                            v2340.AlwaysOnTop = true
                            local v2341 = Instance.new("TextLabel", v2340)
                            v2341.Font = "Code"
                            v2341.FontSize = "Size14"
                            v2341.TextWrapped = true
                            v2341.Size = UDim2.new(1, 0, 1, 0)
                            v2341.TextYAlignment = "Top"
                            v2341.BackgroundTransparency = 1
                            v2341.TextStrokeTransparency = 0.5
                            v2341.TextColor3 = Color3.fromRGB(80, 245, 245)
                            v2341.Text = child95.Name .. "   \n" .. round((LocalPlayer14.Character.Head.Position - child95.HumanoidRootPart.Position).Magnitude / 3) .. " M"
                        else
                            Lgd.NameEsp.TextLabel.Text = child95.Name .. "   \n" .. round((LocalPlayer14.Character.Head.Position - child95.HumanoidRootPart.Position).Magnitude / 3) .. " M"
                        end
                    end
                end
            end
        end
    end

    function ChestEsp()
        if not ChestESP then
            for index38, value67 in ipairs(game:GetService("CollectionService"):GetTagged("_ChestTagged")) do
                local ChestEspAttachment = value67:FindFirstChild("ChestEspAttachment")

                if ChestEspAttachment then
                    ChestEspAttachment:Destroy()
                end
            end
        else
            for index39, value68 in ipairs((game:GetService("CollectionService"):GetTagged("_ChestTagged"))) do
                pcall(function()
                    local Magnitude19 = (value68:GetPivot().Position - LocalPlayer14.Character.Head.Position).Magnitude
                    value68:GetFullName():gsub("[^%w_]", "_")
                    local ChestEspAttachment2 = value68:FindFirstChild("ChestEspAttachment")

                    if not ChestEspAttachment2 then
                        local v2349 = Instance.new("Attachment")
                        v2349.Name = "ChestEspAttachment"
                        v2349.Parent = value68
                        v2349.Position = Vector3.new(0, 3, 0)
                        local v2350 = Instance.new("BillboardGui")
                        v2350.Name = "NameEsp"
                        v2350.Size = UDim2.new(0, 200, 0, 30)
                        v2350.Adornee = v2349
                        v2350.ExtentsOffset = Vector3.new(0, 1, 0)
                        v2350.AlwaysOnTop = true
                        v2350.Parent = v2349
                        local v2351 = Instance.new("TextLabel")
                        v2351.Font = Enum.Font.Code
                        v2351.TextSize = 14
                        v2351.TextWrapped = true
                        v2351.Size = UDim2.new(1, 0, 1, 0)
                        v2351.TextYAlignment = Enum.TextYAlignment.Top
                        v2351.BackgroundTransparency = 1
                        v2351.TextStrokeTransparency = 0.5
                        v2351.TextColor3 = Color3.fromRGB(80, 245, 245)
                        v2351.Parent = v2350
                    end

                    local v2352 = ChestEspAttachment2 and ChestEspAttachment2:FindFirstChild("NameEsp")

                    if v2352 then
                        local v2353 = math.floor(Magnitude19 / 3)
                        v2352.TextLabel.Text = string.format("[%s] %d M", value68.Name:gsub("Label", ""), v2353)
                    end
                end)
            end
        end
    end

    function berriesEsp()
        if not BerryEsp then
            for index40, value69 in ipairs(workspace:GetChildren()) do
                if value69:IsA("Part") and value69.Name:match("BerryEspPart_.*") then
                    value69:Destroy()
                end
            end
        else
            for index41, value70 in ipairs((game:GetService("CollectionService"):GetTagged("BerryBush"))) do
                pcall(function()
                    local Position15 = value70.Parent:GetPivot().Position

                    for key30, value71 in pairs(value70:GetAttributes()) do
                        if value71 then
                            local v2361 = "BerryEspPart_" .. value71 .. "_" .. tostring(Position15)
                            local v2362 = workspace:FindFirstChild(v2361)

                            if not v2362 then
                                local v2363 = Instance.new("Part")
                                v2362 = v2363
                                v2363.Name = v2361
                                v2363.Transparency = 1
                                v2363.Size = Vector3.new(1, 1, 1)
                                v2363.Anchored = true
                                v2363.CanCollide = false
                                v2363.Parent = workspace
                                v2363.CFrame = CFrame.new(Position15)
                            end

                            if not v2362:FindFirstChild("NameEsp") then
                                local v2364 = Instance.new("BillboardGui", v2362)
                                v2364.Name = "NameEsp"
                                v2364.ExtentsOffset = Vector3.new(0, 1, 0)
                                v2364.Size = UDim2.new(0, 200, 0, 30)
                                v2364.Adornee = v2362
                                v2364.AlwaysOnTop = true
                                local v2365 = Instance.new("TextLabel", v2364)
                                v2365.Font = Enum.Font.Code
                                v2365.TextSize = 14
                                v2365.TextWrapped = true
                                v2365.Size = UDim2.new(1, 0, 1, 0)
                                v2365.TextYAlignment = Enum.TextYAlignment.Top
                                v2365.BackgroundTransparency = 1
                                v2365.TextStrokeTransparency = 0.5
                                v2365.TextColor3 = Color3.fromRGB(80, 245, 245)
                            end

                            local NameEsp = v2362:FindFirstChild("NameEsp")
                            local v2367 = (LocalPlayer14.Character.Head.Position - Position15).Magnitude / 3

                            if NameEsp then
                                NameEsp.TextLabel.Text = "[" .. value71 .. "]" .. " " .. math.round(v2367) .. " M"
                                continue
                            end
                        end
                    end
                end)
            end
        end
    end

    Core.EspPly = EspPly
    Core.LocationEsp = LocationEsp
    Core.DevEsp = DevEsp
    Core.flowerEsp = flowerEsp
    Core.EventIslandEsp = EventIslandEsp
    Core.gearEsp = gearEsp
    Core.AdvanFruitEsp = AdvanFruitEsp
    Core.HakiClorEsp = HakiClorEsp
    Core.LegenSword = LegenSword
    Core.ChestEsp = ChestEsp
    Core.berriesEsp = berriesEsp

    if Core.Halloween then
        Core.Halloween:Destroy()
    end

    v1741 = {Enabled = {}, Status = "Idle"}
    v1742 = {}
end

local LocalPlayer17
local ReplicatedStorage6
local CollectionService5
local Remotes2
local HalloweenEvent
local HalloweenFunction
local v2374
local v2375
local v2376
local v2377
local v2378
local v2379
local v2380

do
    v1741.Connections = v1742
    v1741.Live = true
    v1741.Errors = 0
    v1741.NextAction = 0
    v1741.NextSummon = 0
    v1741.NextGacha = 0
    Core.Halloween = v1741
    LocalPlayer17 = game:GetService("Players").LocalPlayer
    ReplicatedStorage6 = game:GetService("ReplicatedStorage")
    CollectionService5 = game:GetService("CollectionService")
    Remotes2 = ReplicatedStorage6:WaitForChild("Remotes")
    HalloweenEvent = Remotes2:FindFirstChild("HalloweenEvent")
    HalloweenFunction = Remotes2:FindFirstChild("HalloweenFunction")
    local module5 = require(ReplicatedStorage6.Global)
    local v2382 = setmetatable({}, {__mode = "k"})

    v1741.StopMovement = function(v2383)
        local v2384 = false

        if v2383.Moving then
            if not Core.HalloweenStopTween then
                local v2385 = v2383:Root()

                if v2385 then
                    _tp(v2385.CFrame)
                end
            else
                Core.HalloweenStopTween()
            end

            v2384 = true
        end

        if v2384 then
            v2383.Moving = false
        end
    end

    v1741.Destroy = function(v2386)
        v2386.Live = false
        v2386:StopMovement()

        for index42, value72 in ipairs(v2386.Connections) do
            value72:Disconnect()
        end
    end

    v1741.SetEnabled = function(v2389, v2390, v2391)
        v2389.Enabled[v2390] = v2391 == true
        v2389:StopMovement()
        v2389.Status = v2391 and "Starting " .. v2390 or "Idle"
    end

    v1741.Root = function()
        local Character32 = LocalPlayer17.Character
        local v2393 = Character32 and Character32:FindFirstChildOfClass("Humanoid")
        return v2393 and v2393.Health > 0 and Character32:FindFirstChild("HumanoidRootPart") or nil
    end

    v1741.Position = function(v2394, v2395)
        if not v2395:IsA("BasePart") then
            if not v2395:IsA("Model") then
                local BasePart = v2395:FindFirstChildWhichIsA("BasePart", true)
                return BasePart and BasePart.CFrame
            end

            return v2395:GetPivot()
        end

        return v2395.CFrame
    end

    v1741.Move = function(v2397, v2398, v2399)
        local v2400 = v2397:Root()

        if not v2400 or not v2398 then
            return false
        end

        local v2401

        if not ((v2400.Position - v2398.Position).Magnitude <= (v2399 or 8)) then
            v2397.Moving = true
            _tp(v2398)
            v2401 = false
        else
            v2397:StopMovement()
            v2401 = true
        end

        return v2401
    end

    v1741.Nearest = function(v2402, v2403, v2404)
        local v2405 = v2402:Root()

        if v2405 then
            local v2406, v2407, v2408 = ipairs(v2403)
            local v2409 = 0
            local v2410
            local v2411

            for v2412, v2413 in v2406, v2407, v2408 do
                local Magnitude20

                if v2409 == 0 then
                    if not v2413.Parent or not (not v2404 or v2404(v2413)) then
                        continue
                    end

                    local v2415 = v2402:Position(v2413)

                    if not v2415 then
                        continue
                    end

                    Magnitude20 = (v2415.Position - v2405.Position).Magnitude
                else
                    if not v2413.Parent or not (not v2404 or v2404(v2413)) then
                        v2409 = 1
                        continue
                    end

                    local v2416 = v2402:Position(v2413)

                    if not v2416 then
                        v2409 = 1
                        continue
                    end

                    Magnitude20 = (v2416.Position - v2405.Position).Magnitude

                    if not (not v2410 or Magnitude20 < v2410) then
                        v2409 = 1
                        continue
                    end
                end

                v2411 = v2413
                v2410 = Magnitude20
                v2409 = 1
            end

            return v2411
        end
    end

    v1741.Fight = function(v2417, v2418)
        v2417.Status = "Fighting " .. v2418.Name
        v2417.Moving = true
        Attack.Kill(v2418, true)
        local Character33 = LocalPlayer17.Character
        local v2420 = Character33 and Character33:FindFirstChildOfClass("Tool")

        if v2420 then
            v2417:Strike(v2420)
        end
    end

    v1741.Strike = function(v2421, v2422)
        local v2423 = getthreadidentity and getthreadidentity() or 8

        if setthreadidentity then
            setthreadidentity(2)
        end

        local ok22, result22 = pcall(function()
            require(ReplicatedStorage6.Controllers.CombatController):Attack(v2422)
        end)

        repeat
            if setthreadidentity then
                setthreadidentity(v2423)
            end
        until true

        if not ok22 then
            error(result22)
        end
    end

    v1741.Enemy = function(v2426, v2427)
        local Enemies6 = workspace:FindFirstChild("Enemies")

        if not Enemies6 then
            return Enemies6
        end

        return (v2426:Nearest(Enemies6:GetChildren(), function(v2429)
            local v2430 = v2429:GetAttribute("LocalEnemy")
            local Humanoid24 = v2429:FindFirstChildOfClass("Humanoid")
            return (not v2430 or v2430 == LocalPlayer17.Name) and Humanoid24 and Humanoid24.Health > 0 and v2429:FindFirstChild("HumanoidRootPart") and v2427(v2429)
        end))
    end

    v1741.Prompt = function(v2432, v2433)
        local ProximityPrompt = v2433:FindFirstChildWhichIsA("ProximityPrompt", true)

        if not ProximityPrompt or not ProximityPrompt.Enabled then
            return false
        end

        local Parent2 = ProximityPrompt.Parent

        if not (not v2432:Move(Parent2:IsA("Attachment") and Parent2.WorldCFrame or v2432:Position(Parent2), math.min(ProximityPrompt.MaxActivationDistance, 8)) or not (v2432.NextAction <= os.clock())) then
            v2432.NextAction = os.clock() + 2

            do
                local v2436
                local InputHoldEnd

                if not fireproximityprompt then
                    ProximityPrompt:InputHoldBegin()
                    task.wait(ProximityPrompt.HoldDuration)
                    v2436 = ProximityPrompt
                    InputHoldEnd = ProximityPrompt.InputHoldEnd
                else
                    InputHoldEnd = fireproximityprompt
                    v2436 = ProximityPrompt
                end

                InputHoldEnd(v2436)
            end
        end

        return true
    end

    v1741.DoorStep = function(v2438)
        if v2438.Door and not v2438.Door.Parent then
            v2438.Door = nil
        end

        local ALREADYINDOOR = module5.ALREADYINDOOR
        local v2440 = false
        local v2441 = false
        local v2442
        local EventIslands
        local v2444

        repeat
            if not ALREADYINDOOR and not v2438.Door then
                if not workspace:GetAttribute("HalloweenEventActive") then
                    v2438.Status = "Waiting for Trick Or Treat event"
                    return 
                end

                local Map = workspace:FindFirstChild("Map")
                v2442 = nil
                local v2447 = Map and v2438:Nearest(Map:QueryDescendants("#HalloweenDoor"), function(v2446)
                    return not v2446:GetAttribute("DoorOpen") and (tonumber(v2446:GetAttribute("CooldownUntil")) or 0) <= workspace:GetServerTimeNow() and (v2382[v2446] or 0) < os.clock()
                end)

                if not v2447 then
                    EventIslands = require(ReplicatedStorage6.Modules.Data.SharedEventData).Halloween2025.EventIslands
                    v2444 = World3 and "Sea3" or (World2 and "Sea2" or "Sea1")
                    v2440 = true
                    break
                end

                v2438.Status = "Moving to ready Halloween door"
                local v2448 = v2447:FindFirstChild("Part") or v2447:FindFirstChild("Proximity")
                local v2449 = v2448 and CFrame.lookAt(v2448.Position + v2448.CFrame.LookVector * 5, v2448.Position)

                do
                    if not v2448 or not v2438:Move(v2449, 3) or not (v2438.NextAction <= os.clock()) then
                        v2441 = true
                        break
                    end

                    v2438.NextAction = os.clock() + 3
                    v2382[v2447] = os.clock() + 20
                    local v2450 = os.clock()
                    v2438.Door = v2447
                    v2438.OpenedAt = v2450

                    if HalloweenFunction:InvokeServer(v2447) then
                        v2441 = true
                        break
                    end

                    v2438.Door = nil
                    v2441 = true
                    break
                end
            else
                local v2452 = v2438:Enemy(function(v2451)
                    return v2451:GetAttribute("LocalEnemy") == LocalPlayer17.Name
                end)

                if v2452 then
                    v2438:Fight(v2452)
                    v2441 = true
                    break
                end

                v2442 = v2438.Enabled
            end
        until true

        if v2440 then
            do
                local v2453 = EventIslands[v2444]
                local v2454 = false

                if LocalPlayer17:GetAttribute("CurrentLocation") == v2453 or LocalPlayer17:GetAttribute("ExactLocation") == v2453 then
                    v2454 = true
                elseif not ((v2438.EventTravelAt or 0) <= os.clock()) then
                    v2438.Status = "Waiting for a ready door"
                else
                    v2438:StopMovement()
                    v2438.EventTravelAt = os.clock() + 15
                    v2438.TravelUntil = os.clock() + 8
                    v2438.Status = "Traveling to Trick Or Treat event"
                    Remotes2.CommF_:InvokeServer("TeleportToSpawn", true)
                end

                if not v2454 then
                    v2441 = true
                else
                    v2438.Status = "Waiting for a ready door"
                    v2441 = true
                end
            end
        end

        if v2441 then
            return 
        end

        v2442 = v2442.Bosses
        local v2455 = false

        repeat
            if not v2442 then
                break
            end

            if not v2438.Door then
                break
            end

            if not v2438.Door:GetAttribute("BOSS_ACTIVE") then
                break
            end

            v2442 = v2438.Door:FindFirstChild("Part")

            if not v2442 then
                break
            end

            v2438.Status = "Entering Hellfire boss door"
            v2438:Move(v2442.CFrame * CFrame.new(0, 0, 4), 2)
            v2455 = true
        until true

        if v2455 then
            return 
        end

        v2438:StopMovement()
        v2438.Status = "Completing " .. (v2438.DoorEventName or "door challenge")
        v2438:Cards()
        v2438:Dialogue()
        local v2456 = false

        if v2438.Door and not module5.ALREADYINDOOR and 12 < os.clock() - v2438.OpenedAt then
            v2456 = true
        end

        if v2456 then
            v2438.Door = nil
        end
    end

    v1741.PumpkinStep = function(v2457)
        local PumpkinHunt = workspace:FindFirstChild("PumpkinHunt")
        local v2459 = PumpkinHunt
        local v2460 = false
        local v2461 = false

        repeat
            if not v2459 then
                v2457.Status = "Waiting for pumpkins"
                v2457:StopMovement()
                v2460 = true
            else
                v2459 = v2457:Nearest(PumpkinHunt:GetChildren(), function(v2462)
                    do
                        local v2463 = v2462:GetAttribute("PumpkinState")
                        return v2463 == nil or v2463 == "Idle" or v2463 == "Whole"
                    end
                end)

                if not v2459 then
                    v2461 = true
                    break
                end
            end
        until true

        if v2460 then
            return 
        end

        if v2461 then
            v2457.Status = "Waiting for pumpkins"
            v2457:StopMovement()
        end

        v2457.Status = "Breaking pumpkin"

        if v2457:Move(v2457:Position(v2459) * CFrame.new(0, 0, 4), 7) then
            EquipWeapon(_G.SelectWeapon)
            local Tool8 = LocalPlayer17.Character:FindFirstChildOfClass("Tool")

            if not Tool8 or not (Tool8.ToolTip == "Melee" or Tool8.ToolTip == "Sword") then
                v2457.Status = "Select a melee weapon or sword"
            else
                local v2465 = v2457:Root()
                local Position16 = v2459:GetPivot().Position
                v2465.CFrame = CFrame.lookAt(v2465.Position, Vector3.new(Position16.X, v2465.Position.Y, Position16.Z))
                v2457:Strike(Tool8)
            end
        end
    end

    v1741.SummonStep = function(v2467)
        local RitualPendingUntil = v2467.RitualPendingUntil
        local v2469 = false
        local v2470 = false
        local v2471 = false
        local v2472
        local v2473
        local v2474
        local EventIslands2
        local v2476

        repeat
            if not RitualPendingUntil or not (os.clock() < v2467.RitualPendingUntil) then
                if os.clock() < v2467.NextSummon then
                    return false
                end

                local DapperJackRitual = Remotes2:FindFirstChild("DapperJackRitual")

                if DapperJackRitual then
                    local v2479 = v2467:Nearest(CollectionService5:GetTagged("DapperJackCauldron"), function(v2478)
                        return v2478:IsDescendantOf(workspace)
                    end)
                    local v2480 = false

                    if not v2467.RitualStatus then
                        v2467.RitualStatus = DapperJackRitual:InvokeServer("Status")
                        v2467.RitualCheckAt = os.clock() + 5
                    elseif (v2467.RitualCheckAt or 0) <= os.clock() then
                        v2480 = true
                    end

                    if v2480 then
                        v2467.RitualStatus = DapperJackRitual:InvokeServer("Status")
                        v2467.RitualCheckAt = os.clock() + 5
                    end

                    local RitualStatus = v2467.RitualStatus
                    v2467.NextSummon = os.clock() + 5

                    if not (type(RitualStatus) == "table" and RitualStatus.Open) then
                        v2467.Status = "Waiting for Great Pumpkin ritual"
                        return false
                    end

                    if not RitualStatus.Active and not RitualStatus.Busy then
                        for index43, value73 in ipairs(RitualStatus.Costs or {}) do
                            if value73.Have < value73.Amount then
                                v2467.Status = "Need " .. value73.Amount .. " " .. value73.Name
                                return false
                            end
                        end

                        if not v2479 then
                            local WorldOrigin4 = workspace:FindFirstChild("_WorldOrigin")
                            v2474 = WorldOrigin4 and WorldOrigin4:FindFirstChild("Locations")
                            EventIslands2 = require(ReplicatedStorage6.Modules.Data.SharedEventData).Halloween2025.EventIslands
                            v2476 = World3 and "Sea3" or (World2 and "Sea2" or "Sea1")
                            v2469 = true
                            break
                        end

                        v2467.NextSummon = 0
                        v2467.Status = "Moving to Witch ritual"

                        if not v2467:Move(v2467:Position(v2479), 8) then
                            v2473 = true
                            v2470 = true
                            break
                        end

                        local response7 = DapperJackRitual:InvokeServer("Summon")
                        v2467.Status = "Ritual: " .. tostring(response7)

                        if response7 == "Started" or response7 == "Active" then
                            v2467.RitualPendingUntil = os.clock() + 30
                        end

                        v2467.RitualStatus = nil
                        v2467.NextSummon = os.clock() + 15
                        v2473 = true
                        v2470 = true
                        break
                    end

                    v2467.NextSummon = 0
                    v2467.Status = "Great Pumpkin ritual active"
                    local DapperJackGateway = workspace:FindFirstChild("DapperJackGateway")

                    if not DapperJackGateway then
                        v2467:StopMovement()
                    else
                        v2467:Prompt(DapperJackGateway)
                    end

                    return true
                end

                v2467.Status = "Great Pumpkin ritual unavailable in this sea"
                v2472 = false
            else
                local DapperJackGateway2 = workspace:FindFirstChild("DapperJackGateway")
                v2467.Status = "Waiting for Great Pumpkin gateway"

                if not DapperJackGateway2 then
                    v2467:StopMovement()
                else
                    v2467:Prompt(DapperJackGateway2)
                end

                v2472 = true
            end
        until true

        local v2488

        if v2469 then
            repeat
                local v2489 = EventIslands2[v2476]
                v2488 = v2474

                if not v2474 then
                    v2471 = true
                    break
                end

                if v2474:FindFirstChild(v2489) then
                    v2471 = true
                    break
                end

                v2488 = World2

                if not World2 then
                    v2471 = true
                    break
                end

                v2488 = v2474:FindFirstChild("Kingdom of Rose")
                v2471 = true
            until true
        end

        if v2470 then
            return v2473
        end

        if v2471 then
            v2467.Status = "Traveling to Witch cauldron"
            v2467.NextSummon = 0

            if v2488 then
                v2467:Move(v2467:Position(v2488), 10)
            end
        end

        return v2472
    end

    v1741.Dialogue = function(v2490)
        local DialogueGui = LocalPlayer17.PlayerGui:FindFirstChild("DialogueGui")
        local v2492 = false

        if not (not DialogueGui or not DialogueGui.Enabled or not require(ReplicatedStorage6.DialogueController).Active) then
            local v2493 = os.clock()
            local v2494 = v2490.NextClick or 0

            if v2494 <= v2493 then
                local v2495, v2496, v2497 = ipairs(DialogueGui:QueryDescendants("GuiButton"))
                local v2498 = 0

                for v2499, v2500 in v2495, v2496, v2497 do
                    local v2501

                    if v2498 == 0 then
                        v2501 = tonumber(v2500.Parent.Name:match("option(%d+)$"))

                        if v2500.Name == "advanceButton" or v2500.Name == "pageButton" then
                            v2501 = 100
                        elseif not v2501 then
                            continue
                        end

                        if not v2500.Visible or not v2500.Active or not v2500.Interactable then
                            continue
                        end
                    else
                        v2501 = tonumber(v2500.Parent.Name:match("option(%d+)$"))

                        if v2500.Name == "advanceButton" or v2500.Name == "pageButton" then
                            v2501 = 100
                        elseif not v2501 then
                            v2498 = 1
                            continue
                        end

                        if not v2500.Visible or not v2500.Active or not v2500.Interactable or not (not v2494 or v2501 < v2494) then
                            v2498 = 1
                            continue
                        end
                    end

                    v2493 = v2500
                    v2494 = v2501
                    v2498 = 1
                end

                if not (v2498 == 0 or not v2493) then
                    if firesignal then
                        local v2502
                        local Activated

                        if 0 < # getconnections(v2493.Activated) then
                            v2502 = firesignal
                            Activated = v2493.Activated
                        else
                            v2502 = firesignal
                            Activated = v2493.MouseButton1Click
                        end

                        v2502(Activated)
                    end

                    v2490.NextClick = os.clock() + 1
                    v2492 = true
                end
            end
        end

        if v2492 then
            return 
        end

        local Main5 = LocalPlayer17.PlayerGui:FindFirstChild("Main")
        local v2505 = Main5 and Main5:FindFirstChild("Dialogue")

        if not (not v2505 or not v2505.Visible) and not (os.clock() < (v2490.NextClick or 0)) then
            for index44, value74 in ipairs(v2505:QueryDescendants("TextButton, ImageButton")) do
                if not (not value74.Visible or not value74.Active) then
                    local v2508 = value74:IsA("TextButton") and value74.Text or ""
                    local TextLabel = value74:FindFirstChildWhichIsA("TextLabel", true)

                    if TextLabel then
                        v2508 = TextLabel.Text
                    end

                    local v2510 = v2508:lower()

                    if not (v2510 == "" or v2510:find("decline") or v2510:find("cancel") or not (not v2510:find("leave") and not v2510:find("robux"))) then
                        if firesignal then
                            firesignal(value74.Activated)
                            firesignal(value74.MouseButton1Click)
                        end

                        v2490.NextClick = os.clock() + 1
                        break
                    end
                end
            end
        end
    end

    v1741.Cards = function(v2511)
        local v2512 = false
        local v2513 = false
        local module6
        local v2515
        local v2516

        if not (os.clock() < (v2511.NextCard or 0)) then
            module6 = require(ReplicatedStorage6.Controllers.UI.ConcentrationGame)

            if not (not module6.IsInitialized or not module6._IsOpen or not module6._GameId) then
                local v2517 = module6._ServerBoard

                if not (not v2517 or not v2517.Cells) then
                    if v2511.CardGame ~= module6._GameId then
                        v2511.CardGame = module6._GameId
                        v2511.CardMemory = {}
                    end

                    v2515 = nil
                    local v2518 = {}
                    local v2519
                    local v2520

                    for index45, value75 in ipairs(v2517.Cells) do
                        if value75.Id then
                            v2511.CardMemory[index45] = value75.Id
                        end

                        if value75.State ~= "Matched" then
                            if value75.State == "Revealed" and not module6._HiddenCells[index45] then
                                v2515 = index45
                            end

                            local v2523 = v2511.CardMemory[index45]

                            if not v2523 or not v2518[v2523] then
                                if v2523 then
                                    v2518[v2523] = index45
                                end
                            else
                                v2520 = {v2518[v2523], index45}
                            end

                            if not v2523 and not v2519 then
                                v2519 = index45
                            end
                        end
                    end

                    if not module6._IsBusy then
                        if not v2515 then
                            if not v2520 then
                                v2516 = v2519
                            else
                                v2516 = v2520[1]
                            end
                        else
                            local v2524

                            for key31, value76 in pairs(v2511.CardMemory) do
                                if key31 ~= v2515 and value76 == v2511.CardMemory[v2515] and v2517.Cells[key31].State ~= "Matched" then
                                    v2524 = key31
                                    break
                                end
                            end

                            v2516 = v2524 or v2519
                        end

                        v2512 = true
                    end
                end
            end
        end

        local v2527
        local v2528

        if v2512 and v2516 then
            if not v2511.FlipCard and filtergc then
                v2511.FlipCard = filtergc("function", {Constants = {"Flip", "GameId", "CellIndex"}}, true)
            end

            if not v2511.FlipCard then
                v2511.Status = "Card solver unavailable in this executor"
            else
                local v2529 = getthreadidentity and getthreadidentity() or 8

                if setthreadidentity then
                    setthreadidentity(2)
                end

                local ok23, result23 = pcall(v2511.FlipCard, module6, v2516)

                if setthreadidentity then
                    setthreadidentity(v2529)
                end

                while true do
                    if not ok23 then
                        error(result23)
                    end

                    v2527 = os.clock()
                    v2528 = v2515

                    if v2515 then
                        v2528 = 2.2
                        v2513 = true
                        break
                    end

                    if v2528 then
                        v2513 = true
                        break
                    end

                    v2528 = 0.4
                    v2513 = true
                    break
                end
            end
        end

        if v2513 then
            v2511.NextCard = v2527 + v2528
        end
    end

    v1741.GachaStep = function(v2532)
        local v2533 = os.clock()
        local NextGacha = v2532.NextGacha
        local v2535 = false
        local module7
        local v2537
        local v2538

        repeat
            if not (v2533 < NextGacha) then
                v2532.NextGacha = os.clock() + 10
                module7 = require(ReplicatedStorage6.Controllers.GachaClient)
                v2537 = module7.CheckGachaAsync("Halloween26Gacha", "Blox Fruit Gacha")

                if type(v2537) == "table" then
                    local v2539 = v2537.Keys and v2537.Keys.Silver and v2537.Keys.Silver.RequirementMet
                    local v2540 = v2537.PaidRandomItemsRestricted and v2537.PaidRandomItemsRestricted.Value

                    if not ((not v2537.Level or v2537.Level.RequirementMet ~= false) and not v2540) then
                        v2535 = true
                        break
                    end

                    v2538 = v2539

                    if v2539 then
                        v2535 = true
                        break
                    end

                    if not (v2537.Cooldown and v2537.Cooldown.RequirementMet and v2537.Price) then
                        v2535 = true
                        break
                    end

                    v2538 = v2537.Price.RequirementMet
                    v2535 = true
                    break
                end

                v2532.GachaStatus = "Gacha unavailable"
            end
        until true

        if v2535 then
            if not v2538 then
                v2532.GachaStatus = v2537.ErrorMessage or "Waiting for key, 500 Candy Corn or cooldown"
            else
                local v2541 = module7.PurchaseGachaAsync("Halloween26Gacha")
                v2532.GachaStatus = "Spooky Gacha: " .. (type(v2541) == "table" and tostring(v2541.Type or v2541.Success or v2541.Message or "response received") or tostring(v2541))
                v2532.NextGacha = os.clock() + 15
            end

            v2532.Status = v2532.GachaStatus
        end
    end

    if HalloweenEvent then
        table.insert(v1741.Connections, HalloweenEvent.OnClientEvent:Connect(function(v2542, v2543, v2544, v2545)
            if v2542 == "DapperJackCard" and not (not v1741.Enabled.Bosses and not v1741.Enabled.Summon) then
                v1741.BossRewardAt = os.clock() + 2
            end

            if v2542 == "DoorOpened" and v2544 == LocalPlayer17 then
                local v2546 = os.clock()
                v1741.Door = v2543
                v1741.OpenedAt = v2546
                v1741.DoorEventName = type(v2545) == "table" and v2545.Event or nil
            end

            if v2542 == "EventFinished" and v1741.Door == v2543 then
                v1741.Door = nil
                v1741.DoorEventName = nil
            end

            if not (not v1741.Enabled.TrickOrTreat or not (v2542 == "PromptEventTeleport")) then
                v1741:StopMovement()
                v1741.TravelUntil = os.clock() + 8
                HalloweenEvent:FireServer("AcceptEventTeleport")
            end
        end))
    end

    v1741.Step = function(v2547)
        local Enabled = v2547.Enabled
        local v2549
        local DoorStep
        local v2551
        local v2552
        local v2553
        local v2554
        local v2555

        for key32, value77 in pairs(Enabled) do
            if value77 then
                local v2558 = false
                local v2559 = false
                local v2560 = false
                local v2561 = false
                local v2562 = false

                if not v2547:Root() then
                    v2547:StopMovement()
                    v2547.Status = "Waiting for respawn"
                else
                    local v2563 = false

                    if v2547.BossRewardAt and v2547.BossRewardAt <= os.clock() then
                        if not Enabled.Bosses then
                            if Enabled.Summon then
                                v2547.BossRewardAt = v2549
                                HalloweenEvent:FireServer("DapperJackCardClaim")
                            end
                        else
                            v2563 = true
                        end
                    end

                    if v2563 then
                        v2547.BossRewardAt = v2549
                        HalloweenEvent:FireServer("DapperJackCardClaim")
                    end

                    v2558 = true
                end

                if v2558 then
                    if v2547.TravelUntil and os.clock() < v2547.TravelUntil then
                        v2547:StopMovement()
                        v2547.Status = "Waiting for event teleport"
                        v2559 = true
                    end

                    if not v2559 then
                        local v2564

                        while true do
                            if Enabled.Gacha then
                                v2547:GachaStep()
                            end

                            local Enemy = v2547.Enemy

                            local function v2566(v2567)
                                local v2568 = v2567.Name:lower()
                                local v2569 = Enabled.Jack or Enabled.Pumpkins and (v2567:GetPivot().Position - v2547:Root().Position).Magnitude < 120
                                return Enabled.Bosses and (v2568:find("hellfire") or v2568:find("hellrider") or v2568:find("dapper jack") or v2568:find("great pumpkin")) or v2569 and not (Enabled.TrickOrTreat and workspace:GetAttribute("HalloweenEventActive")) and (v2568:find("jack o") or v2568:find("pumpkin snowman")) or Enabled.TrickOrTreat and v2567:GetAttribute("LocalEnemy") == LocalPlayer17.Name
                            end

                            local v2570 = Enemy(v2547, v2566)

                            if not v2570 then
                                local v2571 = false

                                if Enabled.Bosses then
                                    function v2564(v2572)
                                        return v2572:IsDescendantOf(workspace) and v2572:GetAttribute("BOSS_ACTIVE") == true
                                    end

                                    local v2573 = v2547:Nearest(CollectionService5:GetTagged("HellfireBossDoor"), v2564)
                                    v2566 = v2573

                                    if v2573 then
                                        v2564 = "Part"
                                        v2566 = v2573:FindFirstChild(v2564)
                                    end

                                    if v2566 then
                                        v2547.Status = "Entering spawned Hellfire boss"
                                        v2564 = v2547
                                        v2547.Move(v2564, v2566.CFrame * CFrame.new(0, 0, 4), 2)
                                        v2571 = true
                                    end
                                end

                                if v2571 then
                                    return 
                                end

                                local v2574 = false
                                local v2575 = false

                                if Enabled.TrickOrTreat then
                                    if not v2547.Door then
                                        if module5.ALREADYINDOOR then
                                            v2547:DoorStep()
                                            v2574 = true
                                        end
                                    else
                                        v2575 = true
                                    end
                                end

                                if v2574 then
                                    return 
                                end

                                if v2575 then
                                    v2547:DoorStep()
                                end

                                local v2576 = false

                                if Enabled.Summon and v2547:SummonStep() then
                                    v2576 = true
                                end

                                if v2576 then
                                    return 
                                end

                                if not Enabled.DogHouse then
                                    break
                                end

                                v2564 = workspace

                                if not workspace.GetAttribute(v2564, "DogHouseAdminAbuseActive") then
                                    break
                                end

                                local DogHouseAdminAbuseEnvironment = workspace:FindFirstChild("DogHouseAdminAbuseEnvironment")
                                v2564 = DogHouseAdminAbuseEnvironment and v2547:Position(DogHouseAdminAbuseEnvironment)
                                local v2579 = v2564 and v2547:Enemy(function(v2578)
                                    return (v2578:GetPivot().Position - v2564.Position).Magnitude < 1200
                                end)

                                if not v2579 then
                                    if not workspace:GetAttribute("DogHouseJoinable") then
                                        v2547.Status = "Waiting for Dog House wave"
                                        return 
                                    end

                                    if not ((v2547.NextDogHouse or 0) <= os.clock()) then
                                        v2547.Status = "Waiting for Dog House wave"
                                        return 
                                    end

                                    local v2580 = workspace.NPCs:FindFirstChild("Doghouse") or workspace.NPCs:FindFirstChild("Dog House")

                                    if not v2580 then
                                        v2547.NextDogHouse = os.clock() + 10
                                        Remotes2.CommF_:InvokeServer("DogHouse", "indra")
                                        v2547.Status = "Waiting for Dog House wave"
                                        return 
                                    end

                                    if not v2547:Move(v2547:Position(v2580), 8) then
                                        v2547.Status = "Moving to Dog House"
                                        return 
                                    end

                                    v2547.NextDogHouse = os.clock() + 10
                                    Remotes2.CommF_:InvokeServer("DogHouse", "indra")
                                    v2547.Status = "Waiting for Dog House wave"
                                    return 
                                end

                                v2547:Fight(v2579)
                                return 
                            end

                            v2547:Fight(v2570)
                            return 
                        end

                        if Enabled.TrickOrTreat then
                            v2564 = workspace

                            if workspace.GetAttribute(v2564, "HalloweenEventActive") then
                                v2564 = v2547
                                DoorStep = v2547.DoorStep
                                DoorStep(v2564)
                                v2560 = true
                            end
                        end

                        if not v2560 then
                            local v2581 = false
                            local v2582 = false
                            local v2583 = false
                            local v2584 = false
                            local v2585 = false

                            if not Enabled.Pumpkins then
                                v2564 = nil

                                if not Enabled.Candy then
                                    local v2586 = false

                                    if not Enabled.TrickOrTreat then
                                        if not Enabled.Bosses then
                                            if not Enabled.Jack then
                                                if Enabled.DogHouse then
                                                    v2547.Status = "Waiting for Dog House event"
                                                end
                                            else
                                                v2547.Status = "Waiting for Halloween enemies"
                                            end
                                        else
                                            v2586 = true
                                        end
                                    else
                                        v2547:DoorStep()
                                    end

                                    if v2586 then
                                        v2547.Status = "Waiting for Halloween enemies"
                                    end

                                    v2581 = true
                                else
                                    v2551 = World3 and (LocalPlayer17.Data.Level.Value >= 2600 or IsInSubmergedIsland())
                                    v2582 = true
                                end
                            else
                                v2564 = v2547
                                DoorStep = v2547.PumpkinStep
                                v2583 = true
                            end

                            if v2582 then
                                v2552 = World3
                                local v2587 = false
                                local v2588 = false
                                local v2589 = false
                                local v2590 = false
                                local v2591 = false

                                if not World3 then
                                    v2552 = World2 and {"Sea Soldier", "Water Fighter"}

                                    if not v2552 then
                                        local v2592 = table.create(2)
                                        v2552 = v2592
                                        v2592[1] = "Galley Pirate"
                                        v2592[2] = "Galley Captain"
                                    end
                                else
                                    v2552 = v2551

                                    if not v2551 then
                                        local v2593 = table.create(4)
                                        v2552 = v2593
                                        v2593[1] = "Isle Outlaw"
                                        v2593[2] = "Island Boy"
                                        v2593[3] = "Sun-kissed Warrior"
                                        v2593[4] = "Isle Champion"

                                        if not v2593 then
                                            v2552 = World2
                                            v2587 = true
                                        end
                                    else
                                        v2552 = {"Reef Bandit", "Coral Pirate", "Sea Chanter", "Ocean Prophet", "High Disciple", "Grand Devotee"}
                                        local v2594 = false

                                        if not v2552 then
                                            v2594 = true
                                        end

                                        if v2594 then
                                            local v2595 = table.create(4)
                                            v2552 = v2595
                                            v2595[1] = "Isle Outlaw"
                                            v2595[2] = "Island Boy"
                                            v2595[3] = "Sun-kissed Warrior"
                                            v2595[4] = "Isle Champion"
                                        end

                                        v2588 = true
                                    end
                                end

                                if v2587 then
                                    local v2596 = false

                                    if v2552 then
                                        v2596 = true
                                    end

                                    if v2596 then
                                        v2552 = {"Sea Soldier", "Water Fighter"}
                                    end

                                    v2589 = true
                                end

                                if v2588 and not v2552 then
                                    v2590 = true
                                end

                                if v2589 and not v2552 then
                                    v2591 = true
                                end

                                if v2590 then
                                    v2552 = World2
                                end

                                if v2591 then
                                    local v2597 = table.create(2)
                                    v2552 = v2597
                                    v2597[1] = "Galley Pirate"
                                    v2597[2] = "Galley Captain"
                                end

                                v2584 = true
                            end

                            if v2584 then
                                local v2599 = v2547:Enemy(function(v2598)
                                    return table.find(v2552, v2598.Name) ~= nil
                                end)

                                if not v2599 then
                                    local WorldOrigin5 = workspace:FindFirstChild("_WorldOrigin")
                                    local v2601 = WorldOrigin5 and WorldOrigin5:FindFirstChild("EnemySpawns")
                                    local v2605 = v2601 and v2547:Nearest(v2601:GetChildren(), function(v2602)
                                        v2564 = 1057589352

                                        for index46, value78 in ipairs(v2552) do
                                            if v2602.Name:find(value78, 1, true) then
                                                return true
                                            end
                                        end

                                        return false
                                    end)
                                    v2547.Status = "Moving to candy NPCs at the final island"

                                    if not v2605 then
                                        v2553 = WorldOrigin5 and WorldOrigin5:FindFirstChild("Locations")
                                        v2554 = World3

                                        if World3 then
                                            if not v2551 then
                                                v2554 = "Tiki Outpost"
                                                v2561 = true
                                            else
                                                v2554 = "Submerged Island"
                                                v2561 = true
                                            end
                                        end

                                        if not v2561 then
                                            if not v2554 then
                                                v2554 = World2 and "Forgotten Island" or "Fountain City"
                                            end

                                            v2585 = true
                                        end
                                    else
                                        v2547:Move(v2547:Position(v2605), 10)
                                    end
                                else
                                    v2547:Fight(v2599)
                                end
                            end

                            if v2585 then
                                v2555 = v2553 and v2553:FindFirstChild(v2554)

                                if not v2555 then
                                    v2547.Status = "Waiting for final-island enemy spawns"
                                    v2581 = true
                                else
                                    v2547:Move(v2547:Position(v2555), 10)
                                end
                            end

                            if v2581 then
                                v2552 = v2547
                                v2547:StopMovement()
                            end

                            if v2583 then
                                DoorStep(v2564)
                            end

                            if not v2561 then
                                v2560 = true
                            end
                        end
                    end
                end

                if v2560 then
                    return 
                end

                if v2561 then
                    v2555 = v2553
                    local v2606 = false

                    if v2553 then
                        v2606 = true
                    end

                    if v2606 then
                        v2555 = v2553:FindFirstChild(v2554)
                    end

                    v2562 = true
                end

                if v2562 then
                    local v2607 = false
                    local v2608 = false

                    if not v2555 then
                        v2607 = true
                    else
                        v2608 = true
                    end

                    if v2607 then
                        v2547.Status = "Waiting for final-island enemy spawns"
                    end

                    if v2607 then
                        v2552 = v2547
                        v2547:StopMovement()
                    end

                    if v2608 then
                        v2547:Move(v2547:Position(v2555), 10)
                    end
                end

                return 
            end
        end

        v2547:StopMovement()
        v2547.Status = "Idle"
    end

    task.spawn(function()
        while true do
            if not v1741.Live or not task.wait(0.25) then
                break
            end

            local ok24, result24 = pcall(v1741.Step, v1741)

            if ok24 then
                continue
            end

            v1741.Errors = v1741.Errors + 1
            v1741.LastError = tostring(result24)
            v1741:StopMovement()
            v1741.Status = "Halloween error: " .. v1741.LastError
            task.wait(2)
        end
    end)
    v1741 = nil
    LocalPlayer17 = nil
    ReplicatedStorage6 = nil
    CollectionService5 = nil
    Remotes2 = nil
    HalloweenEvent = nil
    HalloweenFunction = nil
    module5 = nil
    v2382 = nil
    v2374 = {URL = (function(v2611)
        local v2612 = string.byte(".\169\172", 1, 1) - string.unpack("<i8", "\191\0\0\0\0\0\0\0") + 22 <= 316

        if not v2612 then
            v2612 = string.unpack(">i8", "\0\0\0\0\0\0\1\183")
        else
            v2612 = 119
        end

        local v2613 = 1804942138 + (bit32.countlz(v2612) + 59)
        local v2614 = string.char
        local v2615 = string.byte
        local v2616 = table.create(15)
        local v2617 = table.create(15)
        v2617[0] = 0
        v2617[1] = 1
        v2617[2] = 2
        v2617[3] = 3
        v2617[4] = 4
        v2617[5] = 5
        v2617[6] = 6
        v2617[7] = 7
        v2617[8] = 8
        v2617[9] = 9
        v2617[10] = 10
        v2617[11] = 11
        v2617[12] = 12
        v2617[13] = 13
        v2617[14] = 14
        v2617[15] = 15
        v2616[0] = v2617
        local v2618 = table.create(15)
        v2618[0] = 1
        v2618[1] = 0
        v2618[2] = 3
        v2618[3] = 2
        v2618[4] = 5
        v2618[5] = 4
        v2618[6] = 7
        v2618[7] = 6
        v2618[8] = 9
        v2618[9] = 8
        v2618[10] = 11
        v2618[11] = 10
        v2618[12] = 13
        v2618[13] = 12
        v2618[14] = 15
        v2618[15] = 14
        local v2619 = table.create(15)
        v2619[0] = 2
        v2619[1] = 3
        v2619[2] = 0
        v2619[3] = 1
        v2619[4] = 6
        v2619[5] = 7
        v2619[6] = 4
        v2619[7] = 5
        v2619[8] = 10
        v2619[9] = 11
        v2619[10] = 8
        v2619[11] = 9
        v2619[12] = 14
        v2619[13] = 15
        v2619[14] = 12
        v2619[15] = 13
        local v2620 = table.create(15)
        v2620[0] = 3
        v2620[1] = 2
        v2620[2] = 1
        v2620[3] = 0
        v2620[4] = 7
        v2620[5] = 6
        v2620[6] = 5
        v2620[7] = 4
        v2620[8] = 11
        v2620[9] = 10
        v2620[10] = 9
        v2620[11] = 8
        v2620[12] = 15
        v2620[13] = 14
        v2620[14] = 13
        v2620[15] = 12
        local v2621 = table.create(15)
        v2621[0] = 4
        v2621[1] = 5
        v2621[2] = 6
        v2621[3] = 7
        v2621[4] = 0
        v2621[5] = 1
        v2621[6] = 2
        v2621[7] = 3
        v2621[8] = 12
        v2621[9] = 13
        v2621[10] = 14
        v2621[11] = 15
        v2621[12] = 8
        v2621[13] = 9
        v2621[14] = 10
        v2621[15] = 11
        local v2622 = table.create(15)
        v2622[0] = 5
        v2622[1] = 4
        v2622[2] = 7
        v2622[3] = 6
        v2622[4] = 1
        v2622[5] = 0
        v2622[6] = 3
        v2622[7] = 2
        v2622[8] = 13
        v2622[9] = 12
        v2622[10] = 15
        v2622[11] = 14
        v2622[12] = 9
        v2622[13] = 8
        v2622[14] = 11
        v2622[15] = 10
        local v2623 = table.create(15)
        v2623[0] = 6
        v2623[1] = 7
        v2623[2] = 4
        v2623[3] = 5
        v2623[4] = 2
        v2623[5] = 3
        v2623[6] = 0
        v2623[7] = 1
        v2623[8] = 14
        v2623[9] = 15
        v2623[10] = 12
        v2623[11] = 13
        v2623[12] = 10
        v2623[13] = 11
        v2623[14] = 8
        v2623[15] = 9
        local v2624 = table.create(15)
        v2624[0] = 7
        v2624[1] = 6
        v2624[2] = 5
        v2624[3] = 4
        v2624[4] = 3
        v2624[5] = 2
        v2624[6] = 1
        v2624[7] = 0
        v2624[8] = 15
        v2624[9] = 14
        v2624[10] = 13
        v2624[11] = 12
        v2624[12] = 11
        v2624[13] = 10
        v2624[14] = 9
        v2624[15] = 8
        local v2625 = table.create(15)
        v2625[0] = 8
        v2625[1] = 9
        v2625[2] = 10
        v2625[3] = 11
        v2625[4] = 12
        v2625[5] = 13
        v2625[6] = 14
        v2625[7] = 15
        v2625[8] = 0
        v2625[9] = 1
        v2625[10] = 2
        v2625[11] = 3
        v2625[12] = 4
        v2625[13] = 5
        v2625[14] = 6
        v2625[15] = 7
        local v2626 = table.create(15)
        v2626[0] = 9
        v2626[1] = 8
        v2626[2] = 11
        v2626[3] = 10
        v2626[4] = 13
        v2626[5] = 12
        v2626[6] = 15
        v2626[7] = 14
        v2626[8] = 1
        v2626[9] = 0
        v2626[10] = 3
        v2626[11] = 2
        v2626[12] = 5
        v2626[13] = 4
        v2626[14] = 7
        v2626[15] = 6
        local v2627 = table.create(15)
        v2627[0] = 10
        v2627[1] = 11
        v2627[2] = 8
        v2627[3] = 9
        v2627[4] = 14
        v2627[5] = 15
        v2627[6] = 12
        v2627[7] = 13
        v2627[8] = 2
        v2627[9] = 3
        v2627[10] = 0
        v2627[11] = 1
        v2627[12] = 6
        v2627[13] = 7
        v2627[14] = 4
        v2627[15] = 5
        local v2628 = table.create(15)
        v2628[0] = 11
        v2628[1] = 10
        v2628[2] = 9
        v2628[3] = 8
        v2628[4] = 15
        v2628[5] = 14
        v2628[6] = 13
        v2628[7] = 12
        v2628[8] = 3
        v2628[9] = 2
        v2628[10] = 1
        v2628[11] = 0
        v2628[12] = 7
        v2628[13] = 6
        v2628[14] = 5
        v2628[15] = 4
        local v2629 = table.create(15)
        v2629[0] = 12
        v2629[1] = 13
        v2629[2] = 14
        v2629[3] = 15
        v2629[4] = 8
        v2629[5] = 9
        v2629[6] = 10
        v2629[7] = 11
        v2629[8] = 4
        v2629[9] = 5
        v2629[10] = 6
        v2629[11] = 7
        v2629[12] = 0
        v2629[13] = 1
        v2629[14] = 2
        v2629[15] = 3
        local v2630 = table.create(15)
        v2630[0] = 13
        v2630[1] = 12
        v2630[2] = 15
        v2630[3] = 14
        v2630[4] = 9
        v2630[5] = 8
        v2630[6] = 11
        v2630[7] = 10
        v2630[8] = 5
        v2630[9] = 4
        v2630[10] = 7
        v2630[11] = 6
        v2630[12] = 1
        v2630[13] = 0
        v2630[14] = 3
        v2630[15] = 2
        local v2631 = table.create(15)
        v2631[0] = 14
        v2631[1] = 15
        v2631[2] = 12
        v2631[3] = 13
        v2631[4] = 10
        v2631[5] = 11
        v2631[6] = 8
        v2631[7] = 9
        v2631[8] = 6
        v2631[9] = 7
        v2631[10] = 4
        v2631[11] = 5
        v2631[12] = 2
        v2631[13] = 3
        v2631[14] = 0
        v2631[15] = 1
        local v2632 = table.create(15)
        v2632[0] = 15
        v2632[1] = 14
        v2632[2] = 13
        v2632[3] = 12
        v2632[4] = 11
        v2632[5] = 10
        v2632[6] = 9
        v2632[7] = 8
        v2632[8] = 7
        v2632[9] = 6
        v2632[10] = 5
        v2632[11] = 4
        v2632[12] = 3
        v2632[13] = 2
        v2632[14] = 1
        v2632[15] = 0
        v2616[1] = v2618
        v2616[2] = v2619
        v2616[3] = v2620
        v2616[4] = v2621
        v2616[5] = v2622
        v2616[6] = v2623
        v2616[7] = v2624
        v2616[8] = v2625
        v2616[9] = v2626
        v2616[10] = v2627
        v2616[11] = v2628
        v2616[12] = v2629
        v2616[13] = v2630
        v2616[14] = v2631
        v2616[15] = v2632

        local function v2633(v2634, v2635)
            local v2636 = 1
            local v2637 = 0

            while 0 < v2634 and 0 < v2635 do
                local v2638 = v2634 % 16
                local v2639 = v2635 % 16
                v2637 = v2637 + v2616[v2638][v2639] * v2636
                v2634 = (v2634 - v2638) / 16
                v2635 = (v2635 - v2639) / 16
                v2636 = v2636 * 16
            end

            return v2637 + v2634 * v2636 + v2635 * v2636
        end

        local v2640 = {nil, nil, nil, nil, v2615(v2611, 1, 4)}

        for i17 = 1, 4, 1 do
            v2640[i17] = v2613 % 256
            local v2642 = v2613 / 256
            v2613 = v2642 - v2642 % 1
        end

        local v2643 = v2640[3]
        local v2644 = 4 * (v2640[1] % 64) + 1
        local v2645 = 2 * (v2640[2] % 128) - 1
        local v2646 = {}
        local v2647 = {}

        for i18 = 0, 255, 1 do
            v2646[v2643] = v2614(v2643)
            v2647[v2643] = v2643
            v2643 = (v2644 * v2643 + v2645) % 256
        end

        local v2649 = 0

        for i19 = 0, 255, 1 do
            v2649 = (v2649 + v2647[i19] + v2640[i19 % 8 + 1]) % 256
            local v2651 = v2647[v2649]
            local v2652 = v2647[i19]
            v2647[i19] = v2651
            v2647[v2649] = v2652
        end

        local v2653 = 0
        local v2654 = 0
        local v2655 = ""

        for i20 = 5, # v2611, 1 do
            v2653 = (v2653 + 1) % 256
            v2654 = (v2654 + v2647[v2653]) % 256
            local v2657 = v2647[v2654]
            local v2658 = v2647[v2653]
            v2647[v2653] = v2657
            v2647[v2654] = v2658
            v2655 = v2655 .. v2646[v2633(v2615(v2611, i20), v2647[(v2647[v2653] + v2647[v2654]) % 256])]
        end

        return v2655
    end)("\244\204\232;j\246WV\225\203)\135w\157\210\21\139\195\\\205\216Bj5Q)\"^V?&\3\1\176\145V0k\136;\1771\165\129\188RU8\157\214kFW\141"), ID = (function(v2659)
        local v2660 = string.byte(".\169\172", 1, 1) - string.unpack("<i8", "\191\0\0\0\0\0\0\0") + 22 <= 316

        if not v2660 then
            v2660 = string.unpack(">i8", "\0\0\0\0\0\0\1\183")
        else
            v2660 = 119
        end

        local v2661 = 1804942138 + (bit32.countlz(v2660) + 59)
        local v2662 = string.char
        local v2663 = string.byte
        local v2664 = table.create(15)
        local v2665 = table.create(15)
        v2665[0] = 0
        v2665[1] = 1
        v2665[2] = 2
        v2665[3] = 3
        v2665[4] = 4
        v2665[5] = 5
        v2665[6] = 6
        v2665[7] = 7
        v2665[8] = 8
        v2665[9] = 9
        v2665[10] = 10
        v2665[11] = 11
        v2665[12] = 12
        v2665[13] = 13
        v2665[14] = 14
        v2665[15] = 15
        v2664[0] = v2665
        local v2666 = table.create(15)
        v2666[0] = 1
        v2666[1] = 0
        v2666[2] = 3
        v2666[3] = 2
        v2666[4] = 5
        v2666[5] = 4
        v2666[6] = 7
        v2666[7] = 6
        v2666[8] = 9
        v2666[9] = 8
        v2666[10] = 11
        v2666[11] = 10
        v2666[12] = 13
        v2666[13] = 12
        v2666[14] = 15
        v2666[15] = 14
        local v2667 = table.create(15)
        v2667[0] = 2
        v2667[1] = 3
        v2667[2] = 0
        v2667[3] = 1
        v2667[4] = 6
        v2667[5] = 7
        v2667[6] = 4
        v2667[7] = 5
        v2667[8] = 10
        v2667[9] = 11
        v2667[10] = 8
        v2667[11] = 9
        v2667[12] = 14
        v2667[13] = 15
        v2667[14] = 12
        v2667[15] = 13
        local v2668 = table.create(15)
        v2668[0] = 3
        v2668[1] = 2
        v2668[2] = 1
        v2668[3] = 0
        v2668[4] = 7
        v2668[5] = 6
        v2668[6] = 5
        v2668[7] = 4
        v2668[8] = 11
        v2668[9] = 10
        v2668[10] = 9
        v2668[11] = 8
        v2668[12] = 15
        v2668[13] = 14
        v2668[14] = 13
        v2668[15] = 12
        local v2669 = table.create(15)
        v2669[0] = 4
        v2669[1] = 5
        v2669[2] = 6
        v2669[3] = 7
        v2669[4] = 0
        v2669[5] = 1
        v2669[6] = 2
        v2669[7] = 3
        v2669[8] = 12
        v2669[9] = 13
        v2669[10] = 14
        v2669[11] = 15
        v2669[12] = 8
        v2669[13] = 9
        v2669[14] = 10
        v2669[15] = 11
        local v2670 = table.create(15)
        v2670[0] = 5
        v2670[1] = 4
        v2670[2] = 7
        v2670[3] = 6
        v2670[4] = 1
        v2670[5] = 0
        v2670[6] = 3
        v2670[7] = 2
        v2670[8] = 13
        v2670[9] = 12
        v2670[10] = 15
        v2670[11] = 14
        v2670[12] = 9
        v2670[13] = 8
        v2670[14] = 11
        v2670[15] = 10
        local v2671 = table.create(15)
        v2671[0] = 6
        v2671[1] = 7
        v2671[2] = 4
        v2671[3] = 5
        v2671[4] = 2
        v2671[5] = 3
        v2671[6] = 0
        v2671[7] = 1
        v2671[8] = 14
        v2671[9] = 15
        v2671[10] = 12
        v2671[11] = 13
        v2671[12] = 10
        v2671[13] = 11
        v2671[14] = 8
        v2671[15] = 9
        local v2672 = table.create(15)
        v2672[0] = 7
        v2672[1] = 6
        v2672[2] = 5
        v2672[3] = 4
        v2672[4] = 3
        v2672[5] = 2
        v2672[6] = 1
        v2672[7] = 0
        v2672[8] = 15
        v2672[9] = 14
        v2672[10] = 13
        v2672[11] = 12
        v2672[12] = 11
        v2672[13] = 10
        v2672[14] = 9
        v2672[15] = 8
        local v2673 = table.create(15)
        v2673[0] = 8
        v2673[1] = 9
        v2673[2] = 10
        v2673[3] = 11
        v2673[4] = 12
        v2673[5] = 13
        v2673[6] = 14
        v2673[7] = 15
        v2673[8] = 0
        v2673[9] = 1
        v2673[10] = 2
        v2673[11] = 3
        v2673[12] = 4
        v2673[13] = 5
        v2673[14] = 6
        v2673[15] = 7
        local v2674 = table.create(15)
        v2674[0] = 9
        v2674[1] = 8
        v2674[2] = 11
        v2674[3] = 10
        v2674[4] = 13
        v2674[5] = 12
        v2674[6] = 15
        v2674[7] = 14
        v2674[8] = 1
        v2674[9] = 0
        v2674[10] = 3
        v2674[11] = 2
        v2674[12] = 5
        v2674[13] = 4
        v2674[14] = 7
        v2674[15] = 6
        local v2675 = table.create(15)
        v2675[0] = 10
        v2675[1] = 11
        v2675[2] = 8
        v2675[3] = 9
        v2675[4] = 14
        v2675[5] = 15
        v2675[6] = 12
        v2675[7] = 13
        v2675[8] = 2
        v2675[9] = 3
        v2675[10] = 0
        v2675[11] = 1
        v2675[12] = 6
        v2675[13] = 7
        v2675[14] = 4
        v2675[15] = 5
        local v2676 = table.create(15)
        v2676[0] = 11
        v2676[1] = 10
        v2676[2] = 9
        v2676[3] = 8
        v2676[4] = 15
        v2676[5] = 14
        v2676[6] = 13
        v2676[7] = 12
        v2676[8] = 3
        v2676[9] = 2
        v2676[10] = 1
        v2676[11] = 0
        v2676[12] = 7
        v2676[13] = 6
        v2676[14] = 5
        v2676[15] = 4
        local v2677 = table.create(15)
        v2677[0] = 12
        v2677[1] = 13
        v2677[2] = 14
        v2677[3] = 15
        v2677[4] = 8
        v2677[5] = 9
        v2677[6] = 10
        v2677[7] = 11
        v2677[8] = 4
        v2677[9] = 5
        v2677[10] = 6
        v2677[11] = 7
        v2677[12] = 0
        v2677[13] = 1
        v2677[14] = 2
        v2677[15] = 3
        local v2678 = table.create(15)
        v2678[0] = 13
        v2678[1] = 12
        v2678[2] = 15
        v2678[3] = 14
        v2678[4] = 9
        v2678[5] = 8
        v2678[6] = 11
        v2678[7] = 10
        v2678[8] = 5
        v2678[9] = 4
        v2678[10] = 7
        v2678[11] = 6
        v2678[12] = 1
        v2678[13] = 0
        v2678[14] = 3
        v2678[15] = 2
        local v2679 = table.create(15)
        v2679[0] = 14
        v2679[1] = 15
        v2679[2] = 12
        v2679[3] = 13
        v2679[4] = 10
        v2679[5] = 11
        v2679[6] = 8
        v2679[7] = 9
        v2679[8] = 6
        v2679[9] = 7
        v2679[10] = 4
        v2679[11] = 5
        v2679[12] = 2
        v2679[13] = 3
        v2679[14] = 0
        v2679[15] = 1
        local v2680 = table.create(15)
        v2680[0] = 15
        v2680[1] = 14
        v2680[2] = 13
        v2680[3] = 12
        v2680[4] = 11
        v2680[5] = 10
        v2680[6] = 9
        v2680[7] = 8
        v2680[8] = 7
        v2680[9] = 6
        v2680[10] = 5
        v2680[11] = 4
        v2680[12] = 3
        v2680[13] = 2
        v2680[14] = 1
        v2680[15] = 0
        v2664[1] = v2666
        v2664[2] = v2667
        v2664[3] = v2668
        v2664[4] = v2669
        v2664[5] = v2670
        v2664[6] = v2671
        v2664[7] = v2672
        v2664[8] = v2673
        v2664[9] = v2674
        v2664[10] = v2675
        v2664[11] = v2676
        v2664[12] = v2677
        v2664[13] = v2678
        v2664[14] = v2679
        v2664[15] = v2680

        local function v2681(v2682, v2683)
            local v2684 = 1
            local v2685 = 0

            while 0 < v2682 and 0 < v2683 do
                local v2686 = v2682 % 16
                local v2687 = v2683 % 16
                v2685 = v2685 + v2664[v2686][v2687] * v2684
                v2682 = (v2682 - v2686) / 16
                v2683 = (v2683 - v2687) / 16
                v2684 = v2684 * 16
            end

            return v2685 + v2682 * v2684 + v2683 * v2684
        end

        local v2688 = {nil, nil, nil, nil, v2663(v2659, 1, 4)}

        for i21 = 1, 4, 1 do
            v2688[i21] = v2661 % 256
            local v2690 = v2661 / 256
            v2661 = v2690 - v2690 % 1
        end

        local v2691 = v2688[3]
        local v2692 = 4 * (v2688[1] % 64) + 1
        local v2693 = 2 * (v2688[2] % 128) - 1
        local v2694 = {}
        local v2695 = {}

        for i22 = 0, 255, 1 do
            v2694[v2691] = v2662(v2691)
            v2695[v2691] = v2691
            v2691 = (v2692 * v2691 + v2693) % 256
        end

        local v2697 = 0

        for i23 = 0, 255, 1 do
            v2697 = (v2697 + v2695[i23] + v2688[i23 % 8 + 1]) % 256
            local v2699 = v2695[v2697]
            local v2700 = v2695[i23]
            v2695[i23] = v2699
            v2695[v2697] = v2700
        end

        local v2701 = 0
        local v2702 = 0
        local v2703 = ""

        for i24 = 5, # v2659, 1 do
            v2701 = (v2701 + 1) % 256
            v2702 = (v2702 + v2695[v2701]) % 256
            local v2705 = v2695[v2702]
            local v2706 = v2695[v2701]
            v2695[v2701] = v2705
            v2695[v2702] = v2706
            v2703 = v2703 .. v2694[v2681(v2663(v2659, i24), v2695[(v2695[v2701] + v2695[v2702]) % 256])]
        end

        return v2703
    end)("hE\16\210\213#۲J\204J\172D\29\31"), SECRET = (function(v2707)
        local v2708 = string.byte(".\169\172", 1, 1) - string.unpack("<i8", "\191\0\0\0\0\0\0\0") + 22 <= 316

        if not v2708 then
            v2708 = string.unpack(">i8", "\0\0\0\0\0\0\1\183")
        else
            v2708 = 119
        end

        local v2709 = 1804942138 + (bit32.countlz(v2708) + 59)
        local v2710 = string.char
        local v2711 = string.byte
        local v2712 = table.create(15)
        local v2713 = table.create(15)
        v2713[0] = 0
        v2713[1] = 1
        v2713[2] = 2
        v2713[3] = 3
        v2713[4] = 4
        v2713[5] = 5
        v2713[6] = 6
        v2713[7] = 7
        v2713[8] = 8
        v2713[9] = 9
        v2713[10] = 10
        v2713[11] = 11
        v2713[12] = 12
        v2713[13] = 13
        v2713[14] = 14
        v2713[15] = 15
        v2712[0] = v2713
        local v2714 = table.create(15)
        v2714[0] = 1
        v2714[1] = 0
        v2714[2] = 3
        v2714[3] = 2
        v2714[4] = 5
        v2714[5] = 4
        v2714[6] = 7
        v2714[7] = 6
        v2714[8] = 9
        v2714[9] = 8
        v2714[10] = 11
        v2714[11] = 10
        v2714[12] = 13
        v2714[13] = 12
        v2714[14] = 15
        v2714[15] = 14
        local v2715 = table.create(15)
        v2715[0] = 2
        v2715[1] = 3
        v2715[2] = 0
        v2715[3] = 1
        v2715[4] = 6
        v2715[5] = 7
        v2715[6] = 4
        v2715[7] = 5
        v2715[8] = 10
        v2715[9] = 11
        v2715[10] = 8
        v2715[11] = 9
        v2715[12] = 14
        v2715[13] = 15
        v2715[14] = 12
        v2715[15] = 13
        local v2716 = table.create(15)
        v2716[0] = 3
        v2716[1] = 2
        v2716[2] = 1
        v2716[3] = 0
        v2716[4] = 7
        v2716[5] = 6
        v2716[6] = 5
        v2716[7] = 4
        v2716[8] = 11
        v2716[9] = 10
        v2716[10] = 9
        v2716[11] = 8
        v2716[12] = 15
        v2716[13] = 14
        v2716[14] = 13
        v2716[15] = 12
        local v2717 = table.create(15)
        v2717[0] = 4
        v2717[1] = 5
        v2717[2] = 6
        v2717[3] = 7
        v2717[4] = 0
        v2717[5] = 1
        v2717[6] = 2
        v2717[7] = 3
        v2717[8] = 12
        v2717[9] = 13
        v2717[10] = 14
        v2717[11] = 15
        v2717[12] = 8
        v2717[13] = 9
        v2717[14] = 10
        v2717[15] = 11
        local v2718 = table.create(15)
        v2718[0] = 5
        v2718[1] = 4
        v2718[2] = 7
        v2718[3] = 6
        v2718[4] = 1
        v2718[5] = 0
        v2718[6] = 3
        v2718[7] = 2
        v2718[8] = 13
        v2718[9] = 12
        v2718[10] = 15
        v2718[11] = 14
        v2718[12] = 9
        v2718[13] = 8
        v2718[14] = 11
        v2718[15] = 10
        local v2719 = table.create(15)
        v2719[0] = 6
        v2719[1] = 7
        v2719[2] = 4
        v2719[3] = 5
        v2719[4] = 2
        v2719[5] = 3
        v2719[6] = 0
        v2719[7] = 1
        v2719[8] = 14
        v2719[9] = 15
        v2719[10] = 12
        v2719[11] = 13
        v2719[12] = 10
        v2719[13] = 11
        v2719[14] = 8
        v2719[15] = 9
        local v2720 = table.create(15)
        v2720[0] = 7
        v2720[1] = 6
        v2720[2] = 5
        v2720[3] = 4
        v2720[4] = 3
        v2720[5] = 2
        v2720[6] = 1
        v2720[7] = 0
        v2720[8] = 15
        v2720[9] = 14
        v2720[10] = 13
        v2720[11] = 12
        v2720[12] = 11
        v2720[13] = 10
        v2720[14] = 9
        v2720[15] = 8
        local v2721 = table.create(15)
        v2721[0] = 8
        v2721[1] = 9
        v2721[2] = 10
        v2721[3] = 11
        v2721[4] = 12
        v2721[5] = 13
        v2721[6] = 14
        v2721[7] = 15
        v2721[8] = 0
        v2721[9] = 1
        v2721[10] = 2
        v2721[11] = 3
        v2721[12] = 4
        v2721[13] = 5
        v2721[14] = 6
        v2721[15] = 7
        local v2722 = table.create(15)
        v2722[0] = 9
        v2722[1] = 8
        v2722[2] = 11
        v2722[3] = 10
        v2722[4] = 13
        v2722[5] = 12
        v2722[6] = 15
        v2722[7] = 14
        v2722[8] = 1
        v2722[9] = 0
        v2722[10] = 3
        v2722[11] = 2
        v2722[12] = 5
        v2722[13] = 4
        v2722[14] = 7
        v2722[15] = 6
        local v2723 = table.create(15)
        v2723[0] = 10
        v2723[1] = 11
        v2723[2] = 8
        v2723[3] = 9
        v2723[4] = 14
        v2723[5] = 15
        v2723[6] = 12
        v2723[7] = 13
        v2723[8] = 2
        v2723[9] = 3
        v2723[10] = 0
        v2723[11] = 1
        v2723[12] = 6
        v2723[13] = 7
        v2723[14] = 4
        v2723[15] = 5
        local v2724 = table.create(15)
        v2724[0] = 11
        v2724[1] = 10
        v2724[2] = 9
        v2724[3] = 8
        v2724[4] = 15
        v2724[5] = 14
        v2724[6] = 13
        v2724[7] = 12
        v2724[8] = 3
        v2724[9] = 2
        v2724[10] = 1
        v2724[11] = 0
        v2724[12] = 7
        v2724[13] = 6
        v2724[14] = 5
        v2724[15] = 4
        local v2725 = table.create(15)
        v2725[0] = 12
        v2725[1] = 13
        v2725[2] = 14
        v2725[3] = 15
        v2725[4] = 8
        v2725[5] = 9
        v2725[6] = 10
        v2725[7] = 11
        v2725[8] = 4
        v2725[9] = 5
        v2725[10] = 6
        v2725[11] = 7
        v2725[12] = 0
        v2725[13] = 1
        v2725[14] = 2
        v2725[15] = 3
        local v2726 = table.create(15)
        v2726[0] = 13
        v2726[1] = 12
        v2726[2] = 15
        v2726[3] = 14
        v2726[4] = 9
        v2726[5] = 8
        v2726[6] = 11
        v2726[7] = 10
        v2726[8] = 5
        v2726[9] = 4
        v2726[10] = 7
        v2726[11] = 6
        v2726[12] = 1
        v2726[13] = 0
        v2726[14] = 3
        v2726[15] = 2
        local v2727 = table.create(15)
        v2727[0] = 14
        v2727[1] = 15
        v2727[2] = 12
        v2727[3] = 13
        v2727[4] = 10
        v2727[5] = 11
        v2727[6] = 8
        v2727[7] = 9
        v2727[8] = 6
        v2727[9] = 7
        v2727[10] = 4
        v2727[11] = 5
        v2727[12] = 2
        v2727[13] = 3
        v2727[14] = 0
        v2727[15] = 1
        local v2728 = table.create(15)
        v2728[0] = 15
        v2728[1] = 14
        v2728[2] = 13
        v2728[3] = 12
        v2728[4] = 11
        v2728[5] = 10
        v2728[6] = 9
        v2728[7] = 8
        v2728[8] = 7
        v2728[9] = 6
        v2728[10] = 5
        v2728[11] = 4
        v2728[12] = 3
        v2728[13] = 2
        v2728[14] = 1
        v2728[15] = 0
        v2712[1] = v2714
        v2712[2] = v2715
        v2712[3] = v2716
        v2712[4] = v2717
        v2712[5] = v2718
        v2712[6] = v2719
        v2712[7] = v2720
        v2712[8] = v2721
        v2712[9] = v2722
        v2712[10] = v2723
        v2712[11] = v2724
        v2712[12] = v2725
        v2712[13] = v2726
        v2712[14] = v2727
        v2712[15] = v2728

        local function v2729(v2730, v2731)
            local v2732 = 1
            local v2733 = 0

            while 0 < v2730 and 0 < v2731 do
                local v2734 = v2730 % 16
                local v2735 = v2731 % 16
                v2733 = v2733 + v2712[v2734][v2735] * v2732
                v2730 = (v2730 - v2734) / 16
                v2731 = (v2731 - v2735) / 16
                v2732 = v2732 * 16
            end

            return v2733 + v2730 * v2732 + v2731 * v2732
        end

        local v2736 = {nil, nil, nil, nil, v2711(v2707, 1, 4)}

        for i25 = 1, 4, 1 do
            v2736[i25] = v2709 % 256
            local v2738 = v2709 / 256
            v2709 = v2738 - v2738 % 1
        end

        local v2739 = v2736[3]
        local v2740 = 4 * (v2736[1] % 64) + 1
        local v2741 = 2 * (v2736[2] % 128) - 1
        local v2742 = {}
        local v2743 = {}

        for i26 = 0, 255, 1 do
            v2742[v2739] = v2710(v2739)
            v2743[v2739] = v2739
            v2739 = (v2740 * v2739 + v2741) % 256
        end

        local v2745 = 0

        for i27 = 0, 255, 1 do
            v2745 = (v2745 + v2743[i27] + v2736[i27 % 8 + 1]) % 256
            local v2747 = v2743[v2745]
            local v2748 = v2743[i27]
            v2743[i27] = v2747
            v2743[v2745] = v2748
        end

        local v2749 = 0
        local v2750 = 0
        local v2751 = ""

        for i28 = 5, # v2707, 1 do
            v2749 = (v2749 + 1) % 256
            v2750 = (v2750 + v2743[v2749]) % 256
            local v2753 = v2743[v2750]
            local v2754 = v2743[v2749]
            v2743[v2749] = v2753
            v2743[v2750] = v2754
            v2751 = v2751 .. v2742[v2729(v2711(v2707, i28), v2743[(v2743[v2749] + v2743[v2750]) % 256])]
        end

        return v2751
    end)("۰\230gJ\30]*\8\145T\140\236\\\149\226\2552 Ƒ*\165\0296\226V\28\178i\136\177\179\17KT\23\161\140F")}

    function v2375(v2755)
        local v2756 = {1116352408, 1899447441, 3049323471, 3921009573, 961987163, 1508970993, 2453635748, 2870763221, 3624381080, 310598401, 607225278, 1426881987, 1925078388, 2162078206, 2614888103, 3248222580, 3835390401, 4022224774, 264347078, 604807628, 770255983, 1249150122, 1555081692, 1996064986, 2554220882, 2821834349, 2952996808, 3210313671, 3336571891, 3584528711, 113926993, 338241895, 666307205, 773529912, 1294757372, 1396182291, 1695183700, 1986661051, 2177026350, 2456956037, 2730485921, 2820302411, 3259730800, 3345764771, 3516065817, 3600352804, 4094571909, 275423344, 430227734, 506948616, 659060556, 883997877, 958139571, 1322822218, 1537002063, 1747873779, 1955562222, 2024104815, 2227730452, 2361852424, 2428436474, 2756734187, 3204031479, 3329325298}
        local v2757 = {1779033703, 3144134277, 1013904242, 2773480762, 1359893119, 2600822924, 528734635, 1541459225}
        local v2758 = # v2755
        local v2759 = v2755 .. "\128" .. string.rep("\0", (55 - v2758) % 64) .. string.pack(">I8", v2758 * 8)
        local v2760 = table.create(64, 0)

        for i29 = 1, # v2759, 64 do
            for i30 = 0, 15, 1 do
                v2760[i30 + 1] = string.unpack(">I4", v2759, i29 + i30 * 4)
            end

            for i31 = 17, 64, 1 do
                local v2764 = v2760[i31 - 15]
                local v2765 = v2760[i31 - 2]
                v2760[i31] = (v2760[i31 - 16] + bit32.bxor(bit32.rrotate(v2764, 7), bit32.rrotate(v2764, 18), bit32.rshift(v2764, 3)) + v2760[i31 - 7] + bit32.bxor(bit32.rrotate(v2765, 17), bit32.rrotate(v2765, 19), bit32.rshift(v2765, 10))) % 4294967296
            end

            local v2766 = v2757[1]
            local v2767 = v2757[2]
            local v2768 = v2757[3]
            local v2769 = v2757[4]
            local v2770 = v2757[5]
            local v2771 = v2757[6]
            local v2772 = v2757[7]
            local v2773 = v2757[8]

            for i32 = 1, 64, 1 do
                local v2775 = v2773 + bit32.bxor(bit32.rrotate(v2770, 6), bit32.rrotate(v2770, 11), bit32.rrotate(v2770, 25)) + bit32.bxor(bit32.band(v2770, v2771), bit32.band(bit32.bnot(v2770), v2772)) + v2756[i32] + v2760[i32]
                local v2776 = bit32.bxor(bit32.rrotate(v2766, 2), bit32.rrotate(v2766, 13), bit32.rrotate(v2766, 22))
                local v2777 = bit32.bxor(bit32.band(v2766, v2767), bit32.band(v2766, v2768), bit32.band(v2767, v2768))
                v2773 = v2772
                v2772 = v2771
                v2771 = v2770
                v2770 = (v2769 + v2775) % 4294967296
                v2769 = v2768
                v2768 = v2767
                v2767 = v2766
                v2766 = (v2775 + v2776 + v2777) % 4294967296
            end

            do
                local v2778 = (v2757[1] + v2766) % 4294967296
                local v2779 = (v2757[2] + v2767) % 4294967296
                local v2780 = (v2757[3] + v2768) % 4294967296
                local v2781 = (v2757[4] + v2769) % 4294967296
                v2757[1] = v2778
                v2757[2] = v2779
                v2757[3] = v2780
                v2757[4] = v2781
            end

            local v2782 = (v2757[5] + v2770) % 4294967296
            local v2783 = (v2757[6] + v2771) % 4294967296
            local v2784 = (v2757[7] + v2772) % 4294967296
            local v2785 = (v2757[8] + v2773) % 4294967296
            v2757[5] = v2782
            v2757[6] = v2783
            v2757[7] = v2784
            v2757[8] = v2785
        end

        return string.format(string.rep("%08x", 8), table.unpack(v2757))
    end

    v2376, v2377 = pcall(function()
        return loadstring(game:HttpGet("https://raw.githubusercontent.com/Code4Zaaa/arvyn/refs/heads/main/Utility/ServerReporter.luau"))()
    end)
    v2378 = false
    v2379 = false
    v2380 = false
end

do
    local ReplicatedStorage7
    local Locations2
    local v2788
    local v2789
    local v2790
    local v2791
    local v2792

    repeat
        if v2376 then
            if not (type(v2377) == "table") then
                v2379 = true
                break
            end

            if Core.ServerReporter then
                pcall(Core.ServerReporter.Stop, Core.ServerReporter)
            end

            ReplicatedStorage7 = game:GetService("ReplicatedStorage")
            Locations2 = workspace:WaitForChild("_WorldOrigin"):WaitForChild("Locations")

            function v2788(v2793)
                for index47, value79 in ipairs({workspace.Enemies, ReplicatedStorage7}) do
                    for index48, value80 in ipairs(value79:GetChildren()) do
                        if value80:IsA("Model") and string.find(value80.Name, v2793, 1, true) then
                            local Humanoid25 = value80:FindFirstChildOfClass("Humanoid")

                            if not (not Humanoid25 or not (0 < Humanoid25.Health)) then
                                return true
                            end
                        end
                    end
                end

                return false
            end

            v2789 = {}

            function v2790(v2799)
                for index49, value81 in ipairs(v2799:GetDescendants()) do
                    if value81:IsA("MeshPart") or value81:IsA("SpecialMesh") then
                        local v2802 = value81:IsA("MeshPart") and value81.TextureID or value81.TextureId
                        local v2803 = v2802 ~= "" and v2789[v2802] or value81.MeshId ~= "" and v2789[value81.MeshId] or v2789[value81.MeshId:match("%d+") or ""]

                        if v2803 then
                            return v2803
                        end
                    end
                end

                return "Unknown Fruit"
            end

            v2791 = {{"The Gorilla King", "Bobby", "The Saw", "Yeti", "Mob Leader", "Vice Admiral", "Saber Expert", "Warden", "Chief Warden", "Swan", "Magma Admiral", "Fishman Lord", "Wysper", "Thunder God", "Cyborg", "Ice Admiral", "Greybeard"}, {"Diamond", "Jeremy", "Orbitus", "Don Swan", "Smoke Admiral", "Awakened Ice Admiral", "Tide Keeper", "Darkbeard", "Cursed Captain", "Order"}, {"Stone", "Hydra Leader", "Kilo Admiral", "Captain Elephant", "Beautiful Pirate", "Cake Queen", "Dough King", "Longma", "Soul Reaper", "rip_indra True Form", "Tyrant of the Skies", "Cake Prince"}}
            v2792 = World1 and v2791[1]

            if v2792 then
                v2378 = true
                break
            end

            v2792 = World2

            if not World2 then
                v2378 = true
                break
            end

            v2792 = v2791[2]
            v2378 = true
            break
        end

        warn("[Core] Server Finder unavailable: " .. tostring(v2377))
    until true

    if v2378 then
        if v2792 then
            v2380 = true
        else
            v2792 = World3

            if not World3 then
                v2380 = true
            else
                v2792 = v2791[3]
                v2380 = true
            end
        end
    end

    if v2380 then
        if not v2792 then
            v2792 = {}
        end

        local v2804 = {}
        v2804["rip_indra True Form"] = "Rip Indra"

        local function v2805()
            local v2806 = game:GetService("Lighting"):GetAttribute("MoonPhase")
            return type(v2806) == "number" and v2806 or 0
        end

        local function v2807(v2808)
            return # v2808 > 0 and v2808 or false
        end

        local v2809

        local function v2810()
            local v2811

            if not World2 then
                v2811 = false
            else
                if not workspace.Enemies:FindFirstChild("Core") then
                    local CORERespawnMarker = workspace._WorldOrigin:FindFirstChild("CORE Respawn Marker")
                    local v2813 = CORERespawnMarker and CORERespawnMarker:FindFirstChild("RespawnTimer")
                    local v2814 = v2813 and v2813:FindFirstChild("Frame") and v2813.Frame:FindFirstChild("Timer")
                    local v2815 = v2814 and v2814:IsA("TextLabel") and v2814.Text:gsub("<[^>]+>", ""):match("%[([%d:]+)%]")

                    if v2815 then
                        local v2816 = 0

                        for index50, value82 in ipairs(string.split(v2815, ":")) do
                            v2816 = v2816 * 60 + (tonumber(value82) or 0)
                        end

                        v2809 = workspace.DistributedGameTime + v2816
                    end

                    if not v2809 then
                        return false
                    end

                    while true do
                        if not (v2809 - workspace.DistributedGameTime < -300) then
                            break
                        end

                        v2809 = v2809 + 5400
                    end

                    local v2819 = v2809 - workspace.DistributedGameTime
                    return v2819 > 0 and v2819 <= 180 and "Starts in " .. math.ceil(v2819 / 60) .. "m"
                end

                v2811 = "Active"
            end

            return v2811
        end

        local v2820 = Vector3.new(-5542, 314, -2971)

        local function v2821()
            for index51, value83 in ipairs(workspace.Enemies:GetChildren()) do
                local HumanoidRootPart28 = value83:FindFirstChild("HumanoidRootPart")
                local Humanoid26 = value83:FindFirstChildOfClass("Humanoid")
                local v2826 = value83.Name:lower()

                if not (not HumanoidRootPart28 or not Humanoid26 or not (0 < Humanoid26.Health) or (not ((HumanoidRootPart28.Position - v2820).Magnitude <= 1200) or v2826:find("indra")) or not (not v2826:find("boss") and not (value83.Name == "Blank Buddy"))) then
                    return true
                end
            end

            return false
        end

        local v2827

        local function v2828()
            if not World3 then
                return false
            end

            if not v2821() then
                return v2827 ~= nil and os.clock() - v2827 < 90 and "Incoming"
            end

            v2827 = nil
            return "Active"
        end

        local CollectionService6 = game:GetService("CollectionService")
        local v2830 = {}
        pcall(function()
            CollectionService5 = 169038914
            Remotes2 = 821632905

            for index52, value84 in ipairs(ReplicatedStorage7.Assets.Models.Berries:GetChildren()) do
                table.insert(v2830, value84.Name)
            end

            table.sort(v2830)
        end)

        local function v2833()
            local v2834 = {}

            for index53, value85 in ipairs(CollectionService6:GetTagged("BerryBush")) do
                local Parent3 = value85.Parent

                if Parent3 then
                    for key33, value86 in pairs(Parent3:GetAttributes()) do
                        local v2840 = key33:sub(1, 12) == "_BerryCFrame" and value85:GetAttribute(key33)

                        if type(v2840) == "string" and v2840 ~= "" and not table.find(v2834, v2840) then
                            table.insert(v2834, v2840)
                        end
                    end
                end
            end

            return v2807(v2834)
        end

        local v2846 = v2377.new({Url = v2374.URL, Id = v2374.ID, Sign = function(v2841, v2842)
            return v2375(v2841 .. v2842 .. v2374.SECRET)
        end, Teleport = function(v2843)
            ReplicatedStorage7.__ServerBrowser:InvokeServer("teleport", v2843.job_id)
        end, OnNotify = function(v2844, v2845)
            pcall(function()
                game:GetService("StarterGui"):SetCore("SendNotification", {Title = v2844, Text = v2845, Duration = 5})
            end)
        end})
        v2846:AddEvents({{Key = "fullmoon", Name = "Full Moon", MaxAge = 5, Check = function()
            HalloweenEvent = 166000792
            HalloweenFunction = 26540256
            return v2805() == 5
        end}, {Key = "nearfullmoon", Name = "Near Full Moon", MaxAge = 5, Check = function()
            return v2805() == 4
        end}, {Key = "mirage", Name = "Mirage Island", MaxAge = 10, Check = function()
            return Locations2:FindFirstChild("Mirage Island") ~= nil
        end}, {Key = "kitsune", Name = "Kitsune Island", MaxAge = 10, Check = function()
            return workspace.Map:FindFirstChild("KitsuneIsland") ~= nil or Locations2:FindFirstChild("Kitsune Island") ~= nil
        end}, {Key = "prehistoric", Name = "Prehistoric Island", MaxAge = 10, Check = function()
            LocalPlayer17 = 196952782
            ReplicatedStorage6 = 36415648
            return Locations2:FindFirstChild("Prehistoric Island") ~= nil
        end}, {Key = "frozen", Name = "Frozen Dimension", MaxAge = 10, Check = function()
            return Locations2:FindFirstChild("Frozen Dimension") ~= nil
        end}, {Key = "elites", Name = "Elite Hunter", MaxAge = 10, Check = function()
            if World3 then
                for index54, value87 in ipairs({"Urban", "Deandre", "Diablo"}) do
                    if v2788(value87) then
                        return value87
                    end
                end
            end

            return false
        end}, {Key = "factory", Name = "Factory Raid", MaxAge = 5, Check = v2810}, {Key = "castleraid", Name = "Castle Raid", MaxAge = 5, Check = v2828}, {Key = "legendarysword", Name = "Legendary Sword", MaxAge = 10, Items = {"Shizu", "Oroshi", "Saishi"}, Check = function()
            if not World2 then
                return false
            end

            local response8 = ReplicatedStorage7.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "1")
            return type(response8) == "string" and response8 ~= "" and response8 or false
        end}, {Key = "hakicolor", Name = "Haki Color", MaxAge = 10, Check = function()
            local response9 = ReplicatedStorage7.Remotes.CommF_:InvokeServer("ColorsDealer", "1")
            local v2851

            if type(response9) == "string" and 3 <= # response9 and # response9 <= 30 and response9:match("^[%w' %-]+$") then
                v2851 = response9
            else
                v2851 = false
            end

            return v2851
        end}, {Key = "berry", Name = "Berry", MaxAge = 10, Items = v2830, Check = v2833}, {Key = "fourhours", Name = "4 Hours Server", MaxAge = 10, Check = function()
            v1741 = 487124973
            return workspace.DistributedGameTime >= 14400
        end}, {Key = "fruits", Name = "Spawned Fruit", MaxAge = 10, Check = function()
            local v2852 = {}

            for index55, value88 in ipairs(workspace:GetChildren()) do
                if not (not value88:IsA("Model") or not value88.Name.match(value88.Name, "^Fruit%s*$")) then
                    local v2855 = v2790(value88)

                    if not table.find(v2852, v2855) then
                        table.insert(v2852, v2855)
                    end
                end
            end

            return v2807(v2852)
        end}, {Key = "boss", Name = "Boss", MaxAge = 10, Check = function()
            local v2856 = {}

            for index56, value89 in ipairs(v2792) do
                if v2788(value89) then
                    table.insert(v2856, v2804[value89] or value89)
                end
            end

            return v2807(v2856)
        end}})
        local v2859 = {}
        local v2860 = {{"trouble has broken out at the tavern", "Tavern Brawl"}, {"curious smell is brewing from the chef", "Chef's Kiss"}, {"jungle is suddenly overflowing with bananas", "Banana Tree"}, {"begins to snow heavily over frozen village", "Snowman"}, {"a dark energy awakens", "Frozen Defense"}, {"pirate sails on the horizon", "Battle Plans"}, {"military weaponry has been unlocked", "Fortress Under Fire"}, {"roar of excitement echoes from the colosseum", "Crowd Favorite"}, {"secret cloud has appeared over the skylands", "The Clown's Jewels"}, {"enemies have invaded the skylands castle", "Unexpected Guest"}, {"storm brews in the upper skylands", "The Tyrant Awakens"}, {"bell shimmers in upper skylands", "Echoes Through the Clouds"}, {"a cell creaks open", "Lever Jailbreak"}, {"loud drilling is shaking the magma village", "Magma Ore Extraction"}, {"a rumbling echoes out to the sea", "One Last Eruption"}, {"the water is stirring", "Pearl of the Deep"}, {"junkyard has been magnetized", "Fountain Wire Repair"}}

        local function v2861(v2862)
            local v2863 = tostring(v2862 or ""):gsub("<[^>]->", ""):lower()

            if not World3 then
                for index57, value90 in ipairs(v2860) do
                    if v2863:find(value90[1], 1, true) then
                        v2859[value90[2]] = os.clock()
                        return 
                    end
                end
            elseif v2863:find("pirates have been spotted", 1, true) then
                if 60 < os.clock() - (v2827 or -60) then
                    v2827 = os.clock()
                    task.spawn(pcall, v2846.Step, v2846)
                end
            end
        end

        if not (not World1 and not World3) then
            task.spawn(function()
                local TextChannels = game:GetService("TextChatService"):WaitForChild("TextChannels", 30)
                local v2867 = TextChannels and TextChannels:WaitForChild("RBXGeneral", 30)

                if v2867 then
                    v2867.MessageReceived:Connect(function(v2868)
                        if v2868.TextSource == nil then
                            v2861(v2868.Text)
                        end
                    end)
                end
            end)
            task.spawn(function()
                local PlayerGui2 = LocalPlayer14:WaitForChild("PlayerGui", 30)
                local v2870 = PlayerGui2 and PlayerGui2:WaitForChild("Notifications", 30)
                local v2871 = v2870 and v2870:WaitForChild("NotificationStack", 30)

                if v2871 then
                    v2871.DescendantAdded:Connect(function(v2872)
                        while true do
                            if not v2872:IsA("TextLabel") then
                                break
                            end

                            task.defer(function()
                                v2861(v2872.Text)
                            end)
                            return 
                        end
                    end)
                end
            end)
        end

        local v2873 = {}

        for index58, value91 in ipairs(v2860) do
            table.insert(v2873, value91[2])
        end

        v2846:AddEvent({Key = "secret", Name = "Secret Quest", MaxAge = 10, Items = v2873, Witness = true, Check = function()
            if not World1 then
                return false
            end

            local v2876 = {}

            for key34, value92 in pairs(v2859) do
                if os.clock() - value92 < 600 then
                    table.insert(v2876, key34)
                end
            end

            return v2807(v2876)
        end})
        task.spawn(function()
            local v2879, v2880 = v2846:Request("GET", "/dictionary/fruits")

            if not (not v2879 or not (type(v2880) == "table")) then
                for index59, value93 in ipairs(v2880) do
                    if type(value93) == "table" and type(value93.mesh_id) == "string" and type(value93.name) == "string" then
                        v2789[value93.mesh_id] = value93.name
                        local v2883 = value93.mesh_id:match("%d+")

                        if v2883 then
                            v2789[v2883] = value93.name
                        end
                    end
                end
            end
        end)
        v2846.Thread = task.spawn(function()
            task.wait(math.random() * 5)

            while true do
                if not (Core.ServerReporter == v2846) then
                    break
                end

                v2846:SetEnabled(getgenv().ShareServerEvents ~= false)
                pcall(v2846.Step, v2846)
                task.wait(15)
            end
        end)
        Core.ServerReporter = v2846
        Core.ServerEvents = v2846.Events

        Core.ListEventServers = function(v2884)
            return v2846:ListServers(v2884 or 10)
        end

        Core.JoinEventServer = function(v2885, v2886, v2887)
            v2846:JoinEvent(v2885, v2886, v2887)
        end

        Core.JoinServerList = function(v2888, v2889)
            v2846:JoinServerList(v2888, v2889)
        end
    end

    if v2379 then
        warn("[Core] Server Finder unavailable: " .. tostring(v2377))
    end

    return 
end
