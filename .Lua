local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- Define allowed users for tool usage
local allowedUsernames = {
    ["Vynxz_16"] = true,
    ["Fionaisgori"] = true,
    ["Benizzzxl"] = true,
    ["Meliodyyz"] = true,
    ["GagSceipt_101"] = true
}

-- Function to create and place a part in the workspace
local function createPart(position)
    local part = Instance.new("Part")
    part.Size = Vector3.new(4, 1, 2)
    part.Position = position
    part.Anchored = false
    part.Parent = workspace
    part.BrickColor = BrickColor.new("Bright red")
end

-- Function to set up the tool for whitelisted players
local function setupToolForPlayer(player)
    if allowedUsernames[player.Name] then
        -- Create and configure the tool
        local tool = Instance.new("Tool")
        tool.Name = "PartPlacer"
        tool.RequiresHandle = false
        tool.Parent = player:WaitForChild("Backpack")

        -- Event handler for tool activation
        tool.Activated:Connect(function()
            local character = player.Character or player.CharacterAdded:Wait()
            local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")

            if humanoidRootPart then
                local frontPosition = (humanoidRootPart.CFrame * CFrame.new(0, 0, -5)).p
                createPart(frontPosition)
            else
                warn("HumanoidRootPart not found, ensure the character is correctly spawned!")
            end
        end)
    else
        warn(player.Name .. " is not authorized to use the tool.")
    end
end

-- Handle players that join the game
Players.PlayerAdded:Connect(setupToolForPlayer)

-- Setup tool for players already in game
for _, player in ipairs(Players:GetPlayers()) do
    setupToolForPlayer(player)
end

-- Function to create the loading screen GUI
local function createLoadingScreen(player)
    local loadingGui = Instance.new("ScreenGui")
    loadingGui.Name = "SpeedHub"
    loadingGui.Parent = player:WaitForChild("PlayerGui")

    -- Frame setup for the loading screen
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0.5, 0, 0.1, 0)
    frame.Position = UDim2.new(0.5, 0, 0.5, 0)
    frame.AnchorPoint = Vector2.new(0.5, 0.5)
    frame.BackgroundColor3 = Color3.fromRGB(128, 0, 0) -- Dark red color
    frame.Parent = loadingGui

    -- TextLabel to display the loading progress
    local progressText = Instance.new("TextLabel")
    progressText.Size = UDim2.new(1, 0, 1, 0)
    progressText.Text = "Script is configuring, please wait until fully loaded... 0%"
    progressText.TextColor3 = Color3.new(1, 1, 1) -- White text
    progressText.BackgroundTransparency = 1
    progressText.Parent = frame

    -- Coroutine to simulate loading with progress update
    coroutine.wrap(function()
        for progress = 1, 100 do
            progressText.Text = "Script is configuring, please wait until fully loaded... " .. progress .. "%"
            task.wait(3 * 60 / 100)  -- Approximate total loading time to about 3 minutes
        end
        loadingGui:Destroy()  -- Remove the loading screen once complete
    end)()
end

-- Initialize the loading screen on game start for each player
Players.PlayerAdded:Connect(createLoadingScreen)
for _, player in ipairs(Players:GetPlayers()) do
    createLoadingScreen(player)
end
