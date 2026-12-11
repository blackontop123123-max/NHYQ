--[[
    GLER INTRO
    GitHub Raw compatible Lua source
    Replace VIDEO_ID with your uploaded Roblox Video Asset ID.
]]

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")

local VIDEO_ID = "PUT_ROBLOX_VIDEO_ASSET_ID_HERE"

local player = Players.LocalPlayer
if not player then
    warn("[GlerIntro] LocalPlayer not available.")
    return
end

local parent
if gethui then
    parent = gethui()
else
    parent = CoreGui
end

local old = parent:FindFirstChild("GlerIntro")
if old then
    old:Destroy()
end

local gui = Instance.new("ScreenGui")
gui.Name = "GlerIntro"
gui.IgnoreGuiInset = true
gui.ResetOnSpawn = false
gui.DisplayOrder = 999999
gui.Parent = parent

local background = Instance.new("Frame")
background.Name = "Background"
background.Size = UDim2.fromScale(1, 1)
background.BackgroundColor3 = Color3.new(0, 0, 0)
background.BorderSizePixel = 0
background.Parent = gui

local video = Instance.new("VideoFrame")
video.Name = "IntroVideo"
video.AnchorPoint = Vector2.new(0.5, 0.5)
video.Position = UDim2.fromScale(0.5, 0.5)
video.Size = UDim2.fromScale(1, 1)
video.BackgroundTransparency = 1
video.BorderSizePixel = 0
video.ScaleType = Enum.ScaleType.Fit -- preserves full frame; no crop
video.Looped = false
video.Volume = 1
video.Video = "rbxassetid://" .. VIDEO_ID
video.Parent = background

local name = Instance.new("TextLabel")
name.Name = "GlerName"
name.AnchorPoint = Vector2.new(0.5, 0.5)
name.Position = UDim2.fromScale(0.5, 0.86)
name.Size = UDim2.fromScale(0.8, 0.12)
name.BackgroundTransparency = 1
name.Text = "گلر"
name.TextColor3 = Color3.new(1, 1, 1)
name.TextStrokeTransparency = 0.2
name.TextScaled = true
name.Font = Enum.Font.GothamBold
name.Parent = background

video.Ended:Connect(function()
    gui:Destroy()
end)

local ok, err = pcall(function()
    video:Play()
end)

if not ok then
    warn("[GlerIntro] Video could not start: " .. tostring(err))
end

-- Optional manual close: gui:Destroy()
