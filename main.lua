
-- FAKE ROBUX SHOP - VISUAL ONLY
-- No real Robux, purchases, or inventory changes.

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer

-- Clean old GUI
pcall(function()
    local old = CoreGui:FindFirstChild("FakeRobuxShop")
    if old then old:Destroy() end
end)

local gui = Instance.new("ScreenGui")
gui.Name = "FakeRobuxShop"
gui.ResetOnSpawn = false
gui.DisplayOrder = 999999
gui.IgnoreGuiInset = true

local parent = CoreGui
pcall(function()
    if gethui then parent = gethui() end
end)
gui.Parent = parent

local balance = 1000000
local price = 5000

local function make(class, props, parentObj)
    local obj = Instance.new(class)
    for k, v in pairs(props) do
        obj[k] = v
    end
    obj.Parent = parentObj
    return obj
end

local function corner(obj, radius)
    make("UICorner", {CornerRadius = UDim.new(0, radius)}, obj)
end

-- Main window
local main = make("Frame", {
    Name = "ShopWindow",
    Size = UDim2.fromOffset(340, 255),
    Position = UDim2.new(0.5, -170, 0.5, -127),
    BackgroundColor3 = Color3.fromRGB(28, 30, 42),
    BorderSizePixel = 0
}, gui)
corner(main, 14)

make("UISizeConstraint", {
    MinSize = Vector2.new(280, 230),
    MaxSize = Vector2.new(390, 300)
}, main)

-- Header
make("TextLabel", {
    Size = UDim2.new(1, -55, 0, 42),
    Position = UDim2.fromOffset(15, 5),
    BackgroundTransparency = 1,
    Text = "Mua vật phẩm",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 22,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left
}, main)

local close = make("TextButton", {
    Size = UDim2.fromOffset(35, 35),
    Position = UDim2.new(1, -42, 0, 7),
    BackgroundColor3 = Color3.fromRGB(60, 62, 76),
    Text = "×",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 27,
    Font = Enum.Font.GothamBold
}, main)
corner(close, 9)

-- Balance editor
make("TextLabel", {
    Position = UDim2.fromOffset(16, 55),
    Size = UDim2.fromOffset(105, 25),
    BackgroundTransparency = 1,
    Text = "Số dư Robux:",
    TextColor3 = Color3.fromRGB(190, 195, 210),
    TextSize = 13,
    Font = Enum.Font.Gotham
}, main)

local balanceBox = make("TextBox", {
    Position = UDim2.fromOffset(125, 52),
    Size = UDim2.new(1, -145, 0, 30),
    BackgroundColor3 = Color3.fromRGB(45, 48, 64),
    Text = tostring(balance),
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 15,
    Font = Enum.Font.GothamBold,
    ClearTextOnFocus = false
}, main)
corner(balanceBox, 7)

-- Item
make("TextLabel", {
    Position = UDim2.fromOffset(18, 96),
    Size = UDim2.fromOffset(58, 58),
    BackgroundColor3 = Color3.fromRGB(50, 55, 75),
    Text = "🐉",
    TextSize = 35
}, main)

make("TextLabel", {
    Position = UDim2.fromOffset(88, 98),
    Size = UDim2.new(1, -105, 0, 25),
    BackgroundTransparency = 1,
    Text = "Rồng",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 17,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left
}, main)

make("TextLabel", {
    Position = UDim2.fromOffset(88, 125),
    Size = UDim2.fromOffset(70, 22),
    BackgroundTransparency = 1,
    Text = "Giá:",
    TextColor3 = Color3.fromRGB(180, 185, 200),
    TextSize = 13
}, main)

local priceBox = make("TextBox", {
    Position = UDim2.fromOffset(125, 121),
    Size = UDim2.new(1, -145, 0, 30),
    BackgroundColor3 = Color3.fromRGB(45, 48, 64),
    Text = tostring(price),
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 15,
    Font = Enum.Font.GothamBold,
    ClearTextOnFocus = false
}, main)
corner(priceBox, 7)

-- Purchase button
local buy = make("TextButton", {
    Position = UDim2.fromOffset(15, 175),
    Size = UDim2.new(1, -30, 0, 52),
    BackgroundColor3 = Color3.fromRGB(0, 95, 255),
    Text = "◈  Mua",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 19,
    Font = Enum.Font.GothamBold
}, main)
corner(buy, 10)

local message = make("TextLabel", {
    Position = UDim2.fromOffset(10, 229),
    Size = UDim2.new(1, -20, 0, 20),
    BackgroundTransparency = 1,
    Text = "",
    TextColor3 = Color3.fromRGB(100, 255, 150),
    TextSize = 12,
    Font = Enum.Font.Gotham
}, main)

-- Floating reopen button
local reopen = make("TextButton", {
    Name = "ReopenButton",
    Size = UDim2.fromOffset(52, 52),
    Position = UDim2.new(0, 20, 0.5, -26),
    BackgroundColor3 = Color3.fromRGB(0, 100, 255),
    Text = "★",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 29,
    Font = Enum.Font.GothamBold,
    Visible = false
}, gui)
corner(reopen, 50)

close.MouseButton1Click:Connect(function()
    main.Visible = false
    reopen.Visible = true
end)

reopen.MouseButton1Click:Connect(function()
    main.Visible = true
    reopen.Visible = false
end)

buy.MouseButton1Click:Connect(function()
    local b = tonumber(balanceBox.Text)
    local p = tonumber(priceBox.Text)

    if not b or not p or b < 0 or p < 0 then
        message.Text = "Số Robux không hợp lệ!"
        message.TextColor3 = Color3.fromRGB(255, 100, 100)
        return
    end

    if b < p then
        message.Text = "Không đủ Robux!"
        message.TextColor3 = Color3.fromRGB(255, 100, 100)
        return
    end

    balance = b - p
    balanceBox.Text = tostring(balance)
    message.Text = "Mua thành công! (Mô phỏng)"
    message.TextColor3 = Color3.fromRGB(100, 255, 150)
end)

print("Fake Robux Shop loaded!")
 
