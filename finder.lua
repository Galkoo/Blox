-- finder.lua — Galkoo Blox Fruits event notifier
-- Watches a server for rare spawns and posts Discord webhook notifications.
-- Categories: Mirage/Kitsune/Prehistoric Island, devil fruit spawns, full moon,
-- named bosses, legendary sword dealer, berry bushes, pirate raids, colors dealer.
--
-- Setup:
--   1. Discord > Server Settings > Integrations > Webhooks > New Webhook.
--      Pick a channel, name it, click "Copy Webhook URL".
--   2. Paste as WEBHOOKS.default below (one URL handles everything), OR set
--      per-category URLs to split by channel.
--   3. Optional: add Discord role IDs to ROLES to ping on specific events.
--      (Discord > User Settings > Advanced > Developer Mode on, then right-click
--       a role and Copy Role ID.)
--   4. Run via: loadstring(game:HttpGet("<your raw url>/finder.lua"))()

local WEBHOOKS = {
    default = "PASTE_YOUR_WEBHOOK_URL_HERE",
    -- Per-category overrides (optional). Any category left unset uses default.
    -- island  = "https://discord.com/api/webhooks/.../...",
    -- fruit   = "https://discord.com/api/webhooks/.../...",
    -- moon    = "https://discord.com/api/webhooks/.../...",
    -- boss    = "https://discord.com/api/webhooks/.../...",
    -- sword   = "https://discord.com/api/webhooks/.../...",
    -- berry   = "https://discord.com/api/webhooks/.../...",
    -- raid    = "https://discord.com/api/webhooks/.../...",
    -- barista = "https://discord.com/api/webhooks/.../...",
}

local ROLES = {
    island = {
        -- ["Mirage Island"]     = "<ROLE_ID>",
        -- ["Kitsune Island"]    = "<ROLE_ID>",
        -- ["Prehistoric"]       = "<ROLE_ID>",
    },
    boss = {
        -- ["Rip_Indra True Form"] = "<ROLE_ID>",
        -- ["Dough King"]          = "<ROLE_ID>",
        -- ["Cake Prince"]         = "<ROLE_ID>",
        -- ["Tyrant of the Skies"] = "<ROLE_ID>",
        -- ["Darkbeard"]           = "<ROLE_ID>",
        -- ["Cursed Captain"]      = "<ROLE_ID>",
        -- ["Soul Reaper"]         = "<ROLE_ID>",
    },
    fruit = {
        -- ["Buddha"]  = "<ROLE_ID>",
        -- ["Dough"]   = "<ROLE_ID>",
        -- ["Kitsune"] = "<ROLE_ID>",
        -- ["Dragon"]  = "<ROLE_ID>",
        -- ["Leopard"] = "<ROLE_ID>",
        -- ["Venom"]   = "<ROLE_ID>",
        -- ["Shadow"]  = "<ROLE_ID>",
        -- ["Control"] = "<ROLE_ID>",
        -- ["Gravity"] = "<ROLE_ID>",
        -- ["Portal"]  = "<ROLE_ID>",
        -- ["Spirit"]  = "<ROLE_ID>",
        -- ["T-Rex"]   = "<ROLE_ID>",
        -- ["Mammoth"] = "<ROLE_ID>",
    },
    sword = {
        -- ["Oroshi"] = "<ROLE_ID>",
        -- ["Shizu"]  = "<ROLE_ID>",
        -- ["Saishi"] = "<ROLE_ID>",
    },
}

local BRAND = {
    title       = "Galkoo Hub",
    iconUrl     = "",  -- optional embed thumbnail URL
    avatarUrl   = "",  -- optional webhook avatar URL
    islandUser  = "Galkoo Hub | Island Finder",
    fruitUser   = "Galkoo Hub | Fruit Finder",
    moonUser    = "Galkoo Hub | Moon Phase",
    bossUser    = "Galkoo Hub | Boss Finder",
    swordUser   = "Galkoo Hub | Legendary Sword",
    berryUser   = "Galkoo Hub | Berry Finder",
    raidUser    = "Galkoo Hub | Pirate Raid",
    baristaUser = "Galkoo Hub | Barista Cousin",
}

local INTERVAL       = 5    -- seconds between most scans
local SWORD_SCAN     = 2    -- seconds between sword dealer checks
local SWORD_COOLDOWN = 300  -- seconds between duplicate sword posts
local POST_COOLDOWN  = 10   -- min seconds between posts of same category

-- ============================ IMPLEMENTATION ============================

if getgenv()._GalkooFinderLoaded then return end
getgenv()._GalkooFinderLoaded = true

if not game:IsLoaded() then game.Loaded:Wait() end

local HttpService = game:GetService("HttpService")
local Players     = game:GetService("Players")
local RepStorage  = game:GetService("ReplicatedStorage")
local Lighting    = game:GetService("Lighting")
local Collection  = game:GetService("CollectionService")

-- Skip in private servers (private owner is set when someone owns the VIP server)
local privOwner = RepStorage:FindFirstChild("PrivateServerOwnerId")
if privOwner and privOwner.Value ~= 0 then return end

local function httpFn()
    return (syn and syn.request) or http_request or request or (http and http.request)
end

local function seaName()
    local id = game.PlaceId
    if id == 2753915549 or id == 85211729168715 then return "1"
    elseif id == 4442272183 or id == 79091703265657 then return "2"
    elseif id == 7449423635 or id == 100117331123089 then return "3"
    end
    return "N/A"
end

local function webhookFor(cat)
    return WEBHOOKS[cat] or WEBHOOKS.default
end

local USERS = {
    island  = BRAND.islandUser,
    fruit   = BRAND.fruitUser,
    moon    = BRAND.moonUser,
    boss    = BRAND.bossUser,
    sword   = BRAND.swordUser,
    berry   = BRAND.berryUser,
    raid    = BRAND.raidUser,
    barista = BRAND.baristaUser,
}

local LABELS = {
    island  = "Island",
    fruit   = "Fruit",
    moon    = "Moon",
    boss    = "Boss",
    sword   = "Sword",
    berry   = "Berry",
    raid    = "Raid",
    barista = "Recipe",
}

local lastPost = {}

local function post(cat, info)
    local url = webhookFor(cat)
    if not url or url == "" or url:find("PASTE_YOUR", 1, true) then return end

    local now = tick()
    if lastPost[cat] and (now - lastPost[cat]) < POST_COOLDOWN then return end

    local fn = httpFn()
    if not fn then return end

    local fields = {
        { name = "> **" .. LABELS[cat] .. ":**",
          value = "```" .. tostring(info.name) .. "```", inline = false },
    }
    if info.rarity then
        table.insert(fields, { name = "> **Rarity:**",
          value = "```" .. tostring(info.rarity) .. "```", inline = false })
    end
    table.insert(fields, { name = "> **Sea:**",
      value = "```" .. seaName() .. "```", inline = true })
    table.insert(fields, { name = "> **Players:**",
      value = "```" .. tostring(#Players:GetPlayers()) .. "```", inline = true })
    table.insert(fields, { name = "> **Job ID:**",
      value = "```" .. tostring(game.JobId) .. "```", inline = false })
    table.insert(fields, {
        name  = "> **Teleport:**",
        value = 'game:GetService("TeleportService"):TeleportToPlaceInstance('
                .. game.PlaceId .. ', "' .. tostring(game.JobId) .. '")',
        inline = false,
    })

    local body = {
        username   = USERS[cat] or BRAND.title,
        avatar_url = (BRAND.avatarUrl ~= "" and BRAND.avatarUrl) or nil,
        embeds = {{
            title     = "**" .. BRAND.title .. " Notification**",
            thumbnail = (BRAND.iconUrl ~= "" and { url = BRAND.iconUrl }) or nil,
            fields    = fields,
        }},
    }

    if info.roles and #info.roles > 0 then
        local mentions = {}
        for _, rid in ipairs(info.roles) do
            if tostring(rid):match("^%d+$") then
                table.insert(mentions, "<@&" .. rid .. ">")
            end
        end
        if #mentions > 0 then
            body.content = table.concat(mentions, " ")
            body.allowed_mentions = { roles = info.roles }
        end
    end

    lastPost[cat] = now
    pcall(function()
        fn({
            Url     = url,
            Method  = "POST",
            Headers = { ["Content-Type"] = "application/json" },
            Body    = HttpService:JSONEncode(body),
        })
    end)
end

local function roleFor(cat, name)
    local map = ROLES[cat]
    if not map then return nil end
    for key, id in pairs(map) do
        if string.find(name, key, 1, true) then return id end
    end
    return nil
end

local function rolesFor(cat, names)
    local seen, out = {}, {}
    for _, n in ipairs(names) do
        local id = roleFor(cat, n)
        if id and not seen[id] then
            seen[id] = true
            table.insert(out, id)
        end
    end
    return out
end

-- ============================ SCANNERS ============================

-- 1. Island scanner (Mirage / Kitsune / Prehistoric)
task.spawn(function()
    local islands = {
        { name = "Mirage Island",      obj = "Mirage Island" },
        { name = "Kitsune Island",     obj = "KitsuneIsland" },
        { name = "Prehistoric Island", obj = "Prehistoric Island" },
    }
    local alerted = {}
    while task.wait(INTERVAL) do
        pcall(function()
            local found = {}
            local roots = {}
            if workspace:FindFirstChild("Map") then
                table.insert(roots, workspace.Map)
            end
            local wo = workspace:FindFirstChild("_WorldOrigin")
            if wo and wo:FindFirstChild("Locations") then
                table.insert(roots, wo.Locations)
            end

            for _, isle in ipairs(islands) do
                local instance = nil
                for _, root in ipairs(roots) do
                    instance = root:FindFirstChild(isle.obj)
                    if instance then break end
                end

                local exists = false
                if instance then
                    if instance:IsA("Model") or instance:IsA("BasePart") then
                        local pos = instance:IsA("Model")
                            and instance:GetPivot().Position
                            or instance.Position
                        if pos.Magnitude > 50 then exists = true end
                    else
                        for _, d in ipairs(instance:GetDescendants()) do
                            if d:IsA("BasePart") and d.Position.Magnitude > 50 then
                                exists = true
                                break
                            end
                        end
                    end
                end

                if exists then
                    if not alerted[isle.name] then
                        alerted[isle.name] = true
                        table.insert(found, isle.name)
                    end
                else
                    alerted[isle.name] = false
                end
            end

            if #found > 0 then
                post("island", {
                    name  = table.concat(found, "\n"),
                    roles = rolesFor("island", found),
                })
            end
        end)
    end
end)

-- 2. Fruit spawn scanner
task.spawn(function()
    local seenTool = {}
    while task.wait(INTERVAL) do
        pcall(function()
            local found = {}
            for _, obj in ipairs(workspace:GetDescendants()) do
                if obj:IsA("Tool") and string.find(obj.Name:lower(), "fruit") then
                    local inInventory = false
                    local parent = obj.Parent
                    if parent then
                        if parent:FindFirstChildOfClass("Humanoid") or parent:IsA("Backpack") then
                            inInventory = true
                        end
                    end
                    local spawned = obj:FindFirstChild("FruitAnimator") ~= nil
                                and obj:FindFirstChild("ClientEatScript") ~= nil
                    if not inInventory and spawned and not seenTool[obj] then
                        seenTool[obj] = true
                        table.insert(found, obj.Name)
                    end
                end
            end
            if #found > 0 then
                local counts = {}
                for _, n in ipairs(found) do counts[n] = (counts[n] or 0) + 1 end
                local display = {}
                for name, c in pairs(counts) do
                    table.insert(display, (c > 1) and (name .. " " .. c .. "x") or name)
                end
                post("fruit", {
                    name  = table.concat(display, "\n"),
                    roles = rolesFor("fruit", found),
                })
            end
        end)
    end
end)

-- 3. Moon phase scanner (Sea 3 only)
task.spawn(function()
    if seaName() ~= "3" then return end
    local FULL    = "9709149431"
    local NINETY  = "9709149052"
    local last    = "none"
    while task.wait(1) do
        pcall(function()
            local sky = Lighting:FindFirstChild("Sky")
            local tex = sky and sky.MoonTextureId or ""
            local state = "none"
            if string.find(tex, FULL) then state = "full"
            elseif string.find(tex, NINETY) then state = "90" end
            if state ~= last then
                last = state
                if state == "full" then
                    post("moon", { name = "Full (100%)" })
                elseif state == "90" then
                    post("moon", { name = "Near (90%)" })
                end
            end
        end)
    end
end)

-- 4. Named boss scanner
task.spawn(function()
    local bosses = {
        { name = "Rip_Indra True Form", check = function()
            if RepStorage:FindFirstChild("rip_indra True Form") then return true end
            local e = workspace:FindFirstChild("Enemies")
            return e and e:FindFirstChild("rip_indra True Form") ~= nil
        end },
        { name = "Cake Prince", check = function()
            local e = workspace:FindFirstChild("Enemies")
            return e and e:FindFirstChild("Cake Prince") ~= nil
        end },
        { name = "Dough King V2", check = function()
            local e = workspace:FindFirstChild("Enemies")
            if e and e:FindFirstChild("Dough King") then return true end
            return RepStorage:FindFirstChild("Dough King") ~= nil
        end },
        { name = "Tyrant of the Skies", check = function()
            local e = workspace:FindFirstChild("Enemies")
            return e and e:FindFirstChild("Tyrant of the Skies") ~= nil
        end },
        { name = "Darkbeard", check = function()
            local e = workspace:FindFirstChild("Enemies")
            return e and e:FindFirstChild("Darkbeard") ~= nil
        end },
        { name = "Cursed Captain", check = function()
            local e = workspace:FindFirstChild("Enemies")
            return e and (e:FindFirstChild("Cursed Captain")
                       or e:FindFirstChild("CursedCaptain")) ~= nil
        end },
        { name = "Soul Reaper", check = function()
            local e = workspace:FindFirstChild("Enemies")
            return e and e:FindFirstChild("Soul Reaper") ~= nil
        end },
    }
    local seen = {}
    while task.wait(INTERVAL) do
        pcall(function()
            local found = {}
            for _, b in ipairs(bosses) do
                local ok = false
                pcall(function() ok = b.check() end)
                if ok and not seen[b.name] then
                    seen[b.name] = true
                    table.insert(found, b.name)
                end
            end
            if #found > 0 then
                post("boss", {
                    name  = table.concat(found, "\n"),
                    roles = rolesFor("boss", found),
                })
            end
        end)
    end
end)

-- 5. Legendary sword dealer scanner (Sea 2 only)
task.spawn(function()
    if seaName() ~= "2" then return end
    local lastPostTime = 0
    local wasOnSale    = false
    while task.wait(SWORD_SCAN) do
        pcall(function()
            local commf = RepStorage:FindFirstChild("CommF_", true)
            if not commf then return end

            local sword
            for slot = 1, 3 do
                local ok, result = pcall(function()
                    return commf:InvokeServer("LegendarySwordDealer", tostring(slot))
                end)
                if ok and typeof(result) == "string" and result ~= "" then
                    sword = result
                    break
                end
            end

            local now = os.time()
            if sword and not wasOnSale and (now - lastPostTime >= SWORD_COOLDOWN) then
                post("sword", {
                    name  = sword,
                    roles = rolesFor("sword", { sword }),
                })
                lastPostTime = now
                wasOnSale    = true
            elseif not sword then
                wasOnSale = false
            end
        end)
    end
end)

-- 6. Berry bush scanner
task.spawn(function()
    local seen = {}
    while task.wait(INTERVAL) do
        pcall(function()
            local tagged = Collection:GetTagged("BerryBush")
            local live, found = {}, {}
            for _, bush in ipairs(tagged) do
                if bush and bush.Parent then
                    local base = bush:GetDebugId()
                    for attr, val in pairs(bush:GetAttributes()) do
                        if typeof(val) == "string" and val ~= "" and not tonumber(val) then
                            local id = base .. "_attr_" .. attr .. "_" .. val
                            live[id] = true
                            if not seen[id] then
                                seen[id] = true
                                table.insert(found, val)
                            end
                        end
                    end
                    for _, child in ipairs(bush:GetChildren()) do
                        if child:IsA("Model") or child:IsA("BasePart") then
                            local id = base .. "_child_" .. child.Name
                            if child.Name ~= "" and child.Name ~= bush.Name then
                                live[id] = true
                                if not seen[id] then
                                    seen[id] = true
                                    table.insert(found, child.Name)
                                end
                            end
                        end
                    end
                end
            end
            if #found > 0 then
                local counts = {}
                for _, n in ipairs(found) do counts[n] = (counts[n] or 0) + 1 end
                local display = {}
                for name, c in pairs(counts) do
                    table.insert(display, (c > 1) and (name .. " " .. c .. "x") or name)
                end
                post("berry", { name = table.concat(display, "\n") })
            end
            for id in pairs(seen) do
                if not live[id] then seen[id] = nil end
            end
        end)
    end
end)

-- 7. Pirate raid scanner (Sea 3 only)
task.spawn(function()
    if seaName() ~= "3" then return end
    local raidMobs = {
        "Galley Pirate", "Galley Captain", "Raider", "Mercenary",
        "Vampire", "Zombie", "Snow Trooper", "Winter Warrior",
        "Lab Subordinate", "Horned Warrior", "Magma Ninja", "Lava Pirate",
        "Ship Deckhand", "Ship Engineer", "Ship Steward", "Ship Officer",
        "Arctic Warrior", "Snow Lurker", "Sea Soldier", "Water Fighter",
    }
    local active = false
    while task.wait(5) do
        pcall(function()
            local enemies = workspace:FindFirstChild("Enemies")
            if not enemies then
                active = false
                return
            end
            local any = false
            for _, e in ipairs(enemies:GetChildren()) do
                if table.find(raidMobs, e.Name) then any = true; break end
            end
            if any and not active then
                active = true
                post("raid", { name = "Pirates Raid" })
            elseif not any then
                active = false
            end
        end)
    end
end)

-- 8. Colors dealer (barista) scanner
task.spawn(function()
    local commf = RepStorage:WaitForChild("Remotes"):WaitForChild("CommF_")
    local rarityNames = { [2] = "Rare", [3] = "Legendary" }
    local lastColor, lastRarity
    while task.wait(5) do
        pcall(function()
            local ok, color, rarity = pcall(function()
                return commf:InvokeServer("ColorsDealer", "1")
            end)
            if ok and typeof(color) == "string" and rarity then
                if color ~= lastColor or rarity ~= lastRarity then
                    lastColor, lastRarity = color, rarity
                    post("barista", {
                        name   = color,
                        rarity = rarityNames[tonumber(rarity)] or tostring(rarity),
                    })
                end
            end
        end)
    end
end)

print("[Galkoo Finder] Loaded. Watching for rare spawns.")
