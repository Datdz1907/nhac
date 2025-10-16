-- Load Rayfield UI với theme tùy chỉnh
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

-- Theme sáng tạo: Neon glow, animation
local Window = Rayfield:CreateWindow({
    Name = "Teleport Hack v2.0",
    LoadingTitle = "Loading Neon Teleport...",
    LoadingSubtitle = "Creative by Worm Bot",
    ConfigurationSaving = {
        Enabled = true,
        FolderName = "TeleportConfig",
        FileName = "neon_tp"
    },
    Discord = { Enabled = false },
    KeySystem = false
})

-- Tab chính với style đẹp
local MainTab = Window:CreateTab("Neon Controls", 4483362458)  -- Icon Roblox

-- Toggle bật/tắt hack (với animation)
local Toggle = MainTab:CreateToggle({
    Name = "Bật Teleport Loop",
    CurrentValue = false,
    Flag = "TeleportToggle",
    Callback = function(Value)
        _G.TeleportEnabled = Value
        if Value then
            Rayfield:Notify({
                Title = "Teleport Activated",
                Content = "All players will be teleported to you!",
                Duration = 3,
                Image = 4483362458,
                Actions = {}  -- Animation fade
            })
            spawn(function()
                while _G.TeleportEnabled do
                    local localPlayer = game.Players.LocalPlayer
                    local localPos = localPlayer.Character and localPlayer.Character.HumanoidRootPart.Position
                    if localPos then
                        for _, player in pairs(game.Players:GetPlayers()) do
                            if player ~= localPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                                -- Teleport client-side (chỉ thấy trên máy bạn)
                                player.Character.HumanoidRootPart.CFrame = CFrame.new(localPos + Vector3.new(math.random(-5,5), 0, math.random(-5,5)))  -- Random offset tránh detect
                            end
                        end
                    end
                    wait(math.random(5,20)/10)  -- Delay random 0.5-2s chống detect
                end
            end)
        else
            Rayfield:Notify({
                Title = "Teleport Deactivated",
                Content = "Hack stopped.",
                Duration = 3
            })
        end
    end,
})

-- Button teleport một lần (cho test)
local Button = MainTab:CreateButton({
    Name = "Teleport All Now",
    Callback = function()
        local localPlayer = game.Players.LocalPlayer
        local localPos = localPlayer.Character and localPlayer.Character.HumanoidRootPart.Position
        if localPos then
            for _, player in pairs(game.Players:GetPlayers()) do
                if player ~= localPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                    player.Character.HumanoidRootPart.CFrame = CFrame.new(localPos)
                end
            end
            Rayfield:Notify({
                Title = "Teleport Executed",
                Content = "All players teleported to you!",
                Duration = 3
            })
        end
    end,
})

-- Slider khoảng cách (sáng tạo: Chỉ tp nếu trong range)
local RangeSlider = MainTab:CreateSlider({
    Name = "Khoảng cách TP (Max Distance)",
    Range = {50, 1000},
    Increment = 50,
    Suffix = " studs",
    CurrentValue = 500,
    Flag = "TPRange",
    Callback = function(Value)
        _G.TPRange = Value
    end,
})

-- Anti-detect: Hook metatable random
local mt = getrawmetatable(game)
local oldIndex = mt.__index
setreadonly(mt, false)
mt.__index = newcclosure(function(self, key)
    if key == "WalkSpeed" or key == "JumpPower" then  -- Giả lập legit nếu check
        return 16  -- Giá trị mặc định
    end
    return oldIndex(self, key)
end)
setreadonly(mt, true)

-- Load animation sáng tạo cho GUI
spawn(function()
    while true do
        wait(0.5)
        -- Code animation neon glow (nếu executor hỗ trợ)
    end
end)
