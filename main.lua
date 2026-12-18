

-- FAKE ROBUX OVERLAY
-- Client-side visual overlay only

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")

local old
local parent = CoreGui

pcall(function()
    if gethui then
        parent = gethui()
    end
    old = parent:FindFirstChild("FakeRobuxOverlay")
    if old then old:Destroy() end
end)

local gui = Instance.new("ScreenGui")
gui.Name = "FakeRobuxOverlay"
gui.ResetOnSpawn = false
gui.DisplayOrder = 999999
gui.Parent = parent

local robux = 1000000

local function create(class, props, p)
    local obj = Instance.new(class)
    for k,v in pairs(props) do
        obj[k] = v
    end
    obj.Parent = p
    return obj
end

local panel = create("Frame", {
    Size = UDim2.fromOffset(240,125),
    Position = UDim2.new(1,-255,0,65),
    BackgroundColor3 = Color3.fromRGB(30,32,45),
    BorderSizePixel = 0
}, gui)

create("UICorner", {
    CornerRadius = UDim.new(0,12)
}, panel)

create("TextLabel", {
    Size = UDim2.new(1,0,0,32),
    BackgroundTransparency = 1,
    Text = "◈ ROBUX",
    TextColor3 = Color3.new(1,1,1),
    TextSize = 19,
    Font = Enum.Font.GothamBold
}, panel)

local amount = create("TextLabel", {
    Position = UDim2.fromOffset(5,35),
    Size = UDim2.new(1,-10,0,30),
    BackgroundTransparency = 1,
    Text = "R$ "..robux,
    TextColor3 = Color3.fromRGB(80,220,120),
    TextSize = 22,
    Font = Enum.Font.GothamBold
}, panel)

local input = create("TextBox", {
    Position = UDim2.fromOffset(10,75),
    Size = UDim2.new(1,-70,0,32),
    BackgroundColor3 = Color3.fromRGB(55,58,75),
    Text = tostring(robux),
    TextColor3 = Color3.new(1,1,1),
    TextSize = 15,
    ClearTextOnFocus = false
}, panel)

local apply = create("TextButton", {
    Position = UDim2.new(1,-55,0,75),
    Size = UDim2.fromOffset(45,32),
    BackgroundColor3 = Color3.fromRGB(0,110,255),
    Text = "OK",
    TextColor3 = Color3.new(1,1,1),
    TextSize = 14
}, panel)

local toggle = create("TextButton", {
    Size = UDim2.fromOffset(48,48),
    Position = UDim2.new(1,-60,0,110),
    BackgroundColor3 = Color3.fromRGB(0,100,255),
    Text = "★",
    TextColor3 = Color3.new(1,1,1),
    TextSize = 27
}, gui)

create("UICorner", {
    CornerRadius = UDim.new(1,0)
}, toggle)

apply.MouseButton1Click:Connect(function()
    local n = tonumber(input.Text)
    if n and n >= 0 then
        robux = math.floor(n)
        amount.Text = "R$ "..robux
        input.Text = tostring(robux)
    end
end)

toggle.MouseButton1Click:Connect(function()
    panel.Visible = not panel.Visible
end)

print("Fake Robux Overlay loaded")
