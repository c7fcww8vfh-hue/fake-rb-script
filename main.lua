
-- FAKE ROBUX SHOP v2
-- Visual simulation only. No real Robux or purchases.

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")

local oldGui
pcall(function()
    local h = gethui and gethui() or CoreGui
    oldGui = h:FindFirstChild("FakeRobuxShop")
    if oldGui then oldGui:Destroy() end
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

-- TÙY CHỈNH TẠI ĐÂY
local START_BALANCE = 1000000
local START_PRICE = 5000
local ITEM_NAME = "Rồng"

local balance = START_BALANCE
local price = START_PRICE

local function create(class, props, parentObj)
    local obj = Instance.new(class)
    for k, v in pairs(props) do
        obj[k] = v
    end
    obj.Parent = parentObj
    return obj
end

local function round(obj, radius)
    create("UICorner", {
        CornerRadius = UDim.new(0, radius)
    }, obj)
end

local main = create("Frame", {
    Name = "ShopWindow",
    Size = UDim2.fromOffset(330, 260),
    Position = UDim2.new(0.5, -165, 0.5, -130),
    BackgroundColor3 = Color3.fromRGB(25, 27, 39),
    BorderSizePixel = 0
}, gui)
round(main, 14)

create("TextLabel", {
    Size = UDim2.new(1, -55, 0, 42),
    Position = UDim2.fromOffset(14, 5),
    BackgroundTransparency = 1,
    Text = "Mua vật phẩm",
    TextColor3 = Color3.new(1,1,1),
    TextSize = 21,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left
}, main)

local close = create("TextButton", {
    Size = UDim2.fromOffset(34, 34),
    Position = UDim2.new(1, -42, 0, 7),
    BackgroundColor3 = Color3.fromRGB(60, 63, 78),
    Text = "×",
    TextColor3 = Color3.new(1,1,1),
    TextSize = 25
}, main)
round(close, 9)

create("TextLabel", {
    Position = UDim2.fromOffset(15, 53),
    Size = UDim2.fromOffset(100, 28),
    BackgroundTransparency = 1,
    Text = "Robux:",
    TextColor3 = Color3.fromRGB(210,210,220),
    TextSize = 14,
    Font = Enum.Font.Gotham
}, main)

local balanceBox = create("TextBox", {
    Position = UDim2.fromOffset(112, 51),
    Size = UDim2.new(1, -127, 0, 32),
    BackgroundColor3 = Color3.fromRGB(48, 51, 68),
    Text = tostring(balance),
    TextColor3 = Color3.new(1,1,1),
    TextSize = 15,
    Font = Enum.Font.GothamBold,
    ClearTextOnFocus = false
}, main)
round(balanceBox, 7)

create("TextLabel", {
    Position = UDim2.fromOffset(18, 98),
    Size = UDim2.fromOffset(60, 60),
    BackgroundColor3 = Color3.fromRGB(48, 52, 72),
    Text = "🐉",
    TextSize = 34
}, main)
round(main, 14)

create("TextLabel", {
    Position = UDim2.fromOffset(90, 98),
    Size = UDim2.new(1, -105, 0, 25),
    BackgroundTransparency = 1,
    Text = ITEM_NAME,
    TextColor3 = Color3.new(1,1,1),
    TextSize = 17,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left
}, main)

create("TextLabel", {
    Position = UDim2.fromOffset(90, 128),
    Size = UDim2.fromOffset(35, 25),
    BackgroundTransparency = 1,
    Text = "Giá:",
    TextColor3 = Color3.fromRGB(190,190,200),
    TextSize = 13
}, main)

local priceBox = create("TextBox", {
    Position = UDim2.fromOffset(125, 125),
    Size = UDim2.new(1, -140, 0, 30),
    BackgroundColor3 = Color3.fromRGB(48, 51, 68),
    Text = tostring(price),
    TextColor3 = Color3.new(1,1,1),
    TextSize = 15,
    Font = Enum.Font.GothamBold,
    ClearTextOnFocus = false
}, main)
round(priceBox, 7)

local message = create("TextLabel", {
    Position = UDim2.fromOffset(10, 161),
    Size = UDim2.new(1, -20, 0, 20),
    BackgroundTransparency = 1,
    Text = "",
    TextColor3 = Color3.fromRGB(100,255,150),
    TextSize = 12
}, main)

local buy = create("TextButton", {
    Position = UDim2.fromOffset(15, 190),
    Size = UDim2.new(1, -30, 0, 52),
    BackgroundColor3 = Color3.fromRGB(0, 95, 255),
    Text = "◈  Mua",
    TextColor3 = Color3.new(1,1,1),
    TextSize = 19,
    Font = Enum.Font.GothamBold
}, main)
round(buy, 10)

-- Nút nổi để mở lại
local reopen = create("TextButton", {
    Name = "ReopenButton",
    Size = UDim2.fromOffset(54, 54),
    Position = UDim2.new(0, 18, 0.5, -27),
    BackgroundColor3 = Color3.fromRGB(0, 100, 255),
    Text = "★",
    TextColor3 = Color3.new(1,1,1),
    TextSize = 30,
    Font = Enum.Font.GothamBold,
    Visible = false
}, gui)
round(reopen, 50)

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
        message.Text = "Số liệu không hợp lệ!"
        message.TextColor3 = Color3.fromRGB(255,90,90)
        return
    end

    if b < p then
        message.Text = "Không đủ Robux!"
        message.TextColor3 = Color3.fromRGB(255,90,90)
        return
    end

    balance = b - p
    balanceBox.Text = tostring(balance)
    message.Text = "Mua thành công! (Mô phỏng)"
    message.TextColor3 = Color3.fromRGB(100,255,150)
end)

print("Fake Robux Shop v2 loaded!")
