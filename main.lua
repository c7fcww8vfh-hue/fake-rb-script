-- FAKE BLOX FRUITS SHOP

-- VIRTUAL SIMULATION ONLY

-- Delta-compatible Luau GUI concept

local Players = game:GetService("Players")

local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer

local balance = 0

local inventory = {}

local fruits = {

    {Name = "Dragon", Price = 2500},

    {Name = "Kitsune", Price = 4000},

    {Name = "Leopard", Price = 2000},

    {Name = "Dough", Price = 1800},

    {Name = "T-Rex", Price = 1700},

    {Name = "Mammoth", Price = 1500}

}

local gui = Instance.new("ScreenGui")

gui.Name = "FakeRobuxSimulator"

gui.ResetOnSpawn = false

gui.Parent = game:GetService("CoreGui")

local main = Instance.new("Frame")

main.Size = UDim2.fromOffset(320, 430)

main.Position = UDim2.new(0.5, -160, 0.5, -215)

main.BackgroundColor3 = Color3.fromRGB(20, 25, 38)

main.BorderSizePixel = 0

main.Parent = gui

Instance.new("UICorner", main).CornerRadius =

    UDim.new(0, 14)

local function make(class, props, parent)

    local obj = Instance.new(class)

    for k, v in pairs(props) do

        obj[k] = v

    end

    obj.Parent = parent

    return obj

end

local header = make("TextLabel", {

    Size = UDim2.new(1, 0, 0, 45),

    BackgroundColor3 = Color3.fromRGB(35, 45, 65),

    Text = "FAKE ROBUX SHOP",

    TextColor3 = Color3.fromRGB(255, 210, 70),

    TextSize = 19,

    Font = Enum.Font.GothamBold

}, main)

local close = make("TextButton", {

    Size = UDim2.fromOffset(35, 35),

    Position = UDim2.new(1, -40, 0, 5),

    BackgroundColor3 = Color3.fromRGB(180, 55, 55),

    Text = "X",

    TextColor3 = Color3.new(1, 1, 1),

    TextSize = 16

}, main)

close.MouseButton1Click:Connect(function()

    gui:Destroy()

end)

local balanceLabel = make("TextLabel", {

    Position = UDim2.fromOffset(10, 55),

    Size = UDim2.new(1, -20, 0, 35),

    BackgroundColor3 = Color3.fromRGB(40, 50, 70),

    Text = "VIRTUAL ROBUX: 0",

    TextColor3 = Color3.fromRGB(255, 220, 80),

    TextSize = 16,

    Font = Enum.Font.GothamBold

}, main)

local amount = make("TextBox", {

    Position = UDim2.fromOffset(10, 100),

    Size = UDim2.new(1, -20, 0, 35),

    BackgroundColor3 = Color3.fromRGB(45, 55, 75),

    PlaceholderText = "Enter virtual Robux...",

    Text = "",

    TextColor3 = Color3.new(1, 1, 1),

    TextSize = 14

}, main)

local function button(text, y, parent)

    local b = make("TextButton", {

        Position = UDim2.fromOffset(10, y),

        Size = UDim2.new(1, -20, 0, 34),

        BackgroundColor3 = Color3.fromRGB(55, 110, 190),

        Text = text,

        TextColor3 = Color3.new(1, 1, 1),

        TextSize = 13,

        Font = Enum.Font.GothamBold

    }, parent)

    Instance.new("UICorner", b).CornerRadius =

        UDim.new(0, 7)

    return b

end

local setButton = button("SET VIRTUAL ROBUX", 145, main)

local status = make("TextLabel", {

    Position = UDim2.fromOffset(10, 185),

    Size = UDim2.new(1, -20, 0, 25),

    BackgroundTransparency = 1,

    Text = "SIMULATION MODE",

    TextColor3 = Color3.fromRGB(100, 220, 150),

    TextSize = 12

}, main)

local shop = make("ScrollingFrame", {

    Position = UDim2.fromOffset(10, 215),

    Size = UDim2.new(1, -20, 0, 135),

    BackgroundColor3 = Color3.fromRGB(30, 38, 55),

    BorderSizePixel = 0,

    ScrollBarThickness = 4,

    CanvasSize = UDim2.new(0, 0, 0, #fruits * 40)

}, main)

local layout = make("UIListLayout", {

    Padding = UDim.new(0, 3)

}, shop)

local inventoryLabel = make("TextLabel", {

    Position = UDim2.fromOffset(10, 360),

    Size = UDim2.new(1, -20, 0, 55),

    BackgroundColor3 = Color3.fromRGB(40, 50, 70),

    Text = "VIRTUAL INVENTORY: EMPTY",

    TextColor3 = Color3.new(1, 1, 1),

    TextWrapped = true,

    TextSize = 12

}, main)

local function update()

    balanceLabel.Text =

        "VIRTUAL ROBUX: " .. balance

    inventoryLabel.Text =

        "VIRTUAL INVENTORY: " ..

        (#inventory > 0 and table.concat(inventory, ", ")

        or "EMPTY")

end

setButton.MouseButton1Click:Connect(function()

    local n = tonumber(amount.Text)

    if n and n >= 0 and n <= 1000000000

        and n == math.floor(n) then

        balance = n

        status.Text = "VIRTUAL BALANCE UPDATED"

        update()

    else

        status.Text = "INVALID AMOUNT"

    end

end)

for i, fruit in ipairs(fruits) do

    local b = make("TextButton", {

        Size = UDim2.new(1, -5, 0, 37),

        BackgroundColor3 = Color3.fromRGB(50, 65, 90),

        Text = fruit.Name .. " - " ..

            fruit.Price .. " R$ - BUY",

        TextColor3 = Color3.new(1, 1, 1),

        TextSize = 12,

        LayoutOrder = i

    }, shop)

    b.MouseButton1Click:Connect(function()

        if balance < fruit.Price then

            status.Text = "NOT ENOUGH VIRTUAL ROBUX"

            return

        end

        balance -= fruit.Price

        table.insert(inventory, fruit.Name)

        status.Text = "SIMULATED PURCHASE: " ..

            fruit.Name

        update()

    end)

end

-- Touch-friendly drag

local dragging = false

local dragStart

local startPos

header.InputBegan:Connect(function(input)

    if input.UserInputType == Enum.UserInputType.Touch

        or input.UserInputType == Enum.UserInputType.MouseButton1 then

        dragging = true

        dragStart = input.Position

        startPos = main.Position

    end

end)

UIS.InputChanged:Connect(function(input)

    if dragging and (

        input.UserInputType == Enum.UserInputType.Touch

        or input.UserInputType == Enum.UserInputType.MouseMovement

    ) then

        local delta = input.Position - dragStart

        main.Position = UDim2.new(

            startPos.X.Scale,

            startPos.X.Offset + delta.X,

            startPos.Y.Scale,

            startPos.Y.Offset + delta.Y

        )

    end

end)

UIS.InputEnded:Connect(function(input)

    if input.UserInputType == Enum.UserInputType.Touch

        or input.UserInputType == Enum.UserInputType.MouseButton1 then

        dragging = false

    end

end)

update()
