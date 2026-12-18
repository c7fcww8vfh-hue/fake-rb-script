
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")

local function scan(root)
    for _, obj in ipairs(root:GetDescendants()) do
        if obj:IsA("TextLabel") or obj:IsA("TextButton") then
            local text = obj.Text
            if text ~= "" then
                print(
                    obj.ClassName,
                    obj:GetFullName(),
                    text
                )
            end
        end
    end
end

pcall(function()
    scan(game:GetService("CoreGui"))
end)

pcall(function()
    if gethui then scan(gethui()) end
end)

pcall(function()
    scan(Players.LocalPlayer.PlayerGui)
end)

print("GUI scan completed")
