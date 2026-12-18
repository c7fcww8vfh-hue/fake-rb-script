

-- ROBUX VISUAL OVERLAY
-- Client-side display only

local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")

local player = Players.LocalPlayer
local parent = CoreGui

pcall(function()
    if gethui then
        parent = gethui()
    end
end)

pcall(function()
    local old = parent:FindFirstChild("RobuxVisualOverlay")
    if old then old:Destroy() end
end)

local gui = Instance.new("ScreenGui")
gui.Name = "RobuxVisualOverlay"
gui.ResetOnSpawn = false
gui.DisplayOrder = 999999
gui.IgnoreGuiInset = true
gui.Parent = parent

local fakeBalance = 1000000

local function make(class, props, target)
    local obj = Instance.new(class)
    for k, v in pairs(props) do
        obj[k] = v
    end
    obj.Parent = target
    return obj
end

local panel = make("Frame", {
    Size = UDim2.fromOffset(230, 115),
    Position = UDim2.new(1, -240, 0, 55),
    BackgroundColor3 = Color3.fromRGB(30, 32, 43),
    BorderSizePixel = 0
}, gui)

make("UICorner", {
    CornerRadius = UDim.new(0, 12)
}, panel)

make("TextLabel", {
    Size = UDim2.new(1, 0, 0, 30),
    BackgroundTransparency = 1,
    Text = "ROBux  •  VISUAL",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 16,
    Font = Enum.Font.GothamBold
}, panel)

local display = make("TextLabel", {
    Position = UDim2.fromOffset(5, 32),
    Size = UDim2.new(1, -10, 0, 30),
    BackgroundTransparency = 1,
    Text = "R$ " .. fakeBalance,
    TextColor3 = Color3.fromRGB(100, 255, 140),
    TextSize = 23,
    Font = Enum.Font.GothamBold
}, panel)

local input = make("TextBox", {
    Position = UDim2.fromOffset(10, 72),
    Size = UDim2.new(1, -65, 0, 30),
    BackgroundColor3 = Color3.fromRGB(55, 58, 75),
    Text = tostring(fakeBalance),
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 15,
    ClearTextOnFocus = false
}, panel)

local apply = make("TextButton", {
    Position = UDim2.new(1, -50, 0, 72),
    Size = UDim2.fromOffset(40, 30),
    BackgroundColor3 = Color3.fromRGB(0, 110, 255),
    Text = "OK",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 14
}, panel)

local reopen = make("TextButton", {
    Size = UDim2.fromOffset(48, 48),
    Position = UDim2.new(1, -58, 0, 110),
    BackgroundColor3 = Color3.fromRGB(0, 100, 255),
    Text = "★",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 28,
    Visible = false
}, gui)

make("UICorner", {
    CornerRadius = UDim.new(1, 0)
}, reopen)

apply.MouseButton1Click:Connect(function()
    local n = tonumber(input.Text)
    if n and n >= 0 then
        fakeBalance = math.floor(n)
        display.Text = "R$ " .. fakeBalance
    end
end)

local close = make("TextButton", {
    Position = UDim2.new(1, -27, 0, 3),
    Size = UDim2.fromOffset(24, 24),
    BackgroundTransparency = 1,
    Text = "×",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 20
}, panel)

close.MouseButton1Click:Connect(function()
    panel.Visible = false
    reopen.Visible = true
end)

reopen.MouseButton1Click:Connect(function()
    panel.Visible = true
    reopen.Visible = false
end)

print("Robux Visual Overlay loaded")
