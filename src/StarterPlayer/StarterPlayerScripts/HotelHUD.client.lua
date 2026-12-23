-- Starter HUD, shop and loft controls
-- Place in StarterPlayer > StarterPlayerScripts as HotelHUD.client.lua
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player = Players.LocalPlayer
local Config = require(ReplicatedStorage:WaitForChild("HotelGame"):WaitForChild("Config"))
local remotes = ReplicatedStorage:WaitForChild("HotelRemotes")
local notify = remotes:WaitForChild("Notify")
local shopRequest = remotes:WaitForChild("ShopRequest")

local gui = Instance.new("ScreenGui")
gui.Name = "HotelHUD"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local function rounded(instance, radius)
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, radius or 12)
	corner.Parent = instance
end
local function makeText(parent, text, size, pos, fontSize, color)
	local label = Instance.new("TextLabel")
	label.Size = size
	label.Position = pos
	label.BackgroundTransparency = 1
	label.Text = text
	label.TextColor3 = color or Color3.fromRGB(247, 239, 221)
	label.Font = Enum.Font.GothamBold
	label.TextSize = fontSize or 18
	label.TextWrapped = true
	label.Parent = parent
	return label
end
local panel = Instance.new("Frame")
panel.Size = UDim2.fromOffset(300, 100)
panel.Position = UDim2.new(0, 18, 0, 18)
panel.BackgroundColor3 = Color3.fromRGB(19, 28, 36)
panel.BackgroundTransparency = .08
panel.Parent = gui
rounded(panel, 14)
makeText(panel, "HOTEL: LAST FLOOR", UDim2.new(1, -20, 0, 34), UDim2.fromOffset(10, 7), 20, Color3.fromRGB(213, 177, 99))
local points = makeText(panel, "RAM  •  loading", UDim2.new(1, -20, 0, 26), UDim2.fromOffset(10, 44), 16)
local loft = makeText(panel, "LOFT LEVEL 1", UDim2.new(1, -20, 0, 20), UDim2.fromOffset(10, 72), 13, Color3.fromRGB(135, 205, 196))

local function refreshStats()
	local stats = player:FindFirstChild("leaderstats")
	if stats then
		local ram = stats:FindFirstChild("RAM")
		local level = stats:FindFirstChild("LoftLevel")
		if ram then points.Text = "RAM  •  " .. ram.Value end
		if level then loft.Text = "LOFT LEVEL " .. level.Value end
	end
end
task.spawn(function() while true do refreshStats(); task.wait(1) end end)

local shop = Instance.new("Frame")
shop.Name = "HotelShop"
shop.Size = UDim2.fromOffset(430, 390)
shop.Position = UDim2.new(.5, -215, .5, -195)
shop.BackgroundColor3 = Color3.fromRGB(20, 29, 37)
shop.Visible = false
shop.Parent = gui
rounded(shop, 16)
makeText(shop, "RAM EXCHANGE  /  HOTEL BOUTIQUE", UDim2.new(1, -55, 0, 42), UDim2.fromOffset(18, 8), 19, Color3.fromRGB(213, 177, 99))
local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(34, 34)
close.Position = UDim2.new(1, -43, 0, 10)
close.Text = "×"
close.TextSize = 26
close.TextColor3 = Color3.new(1, 1, 1)
close.BackgroundColor3 = Color3.fromRGB(65, 75, 83)
close.Parent = shop
rounded(close, 9)
close.MouseButton1Click:Connect(function() shop.Visible = false end)

local list = Instance.new("ScrollingFrame")
list.Position = UDim2.fromOffset(14, 58)
list.Size = UDim2.new(1, -28, 1, -72)
list.BackgroundTransparency = 1
list.BorderSizePixel = 0
list.ScrollBarThickness = 5
list.CanvasSize = UDim2.new(0, 0, 0, #Config.Shop * 72)
list.Parent = shop
for index, item in ipairs(Config.Shop) do
	local row = Instance.new("Frame")
	row.Size = UDim2.new(1, -8, 0, 64)
	row.Position = UDim2.fromOffset(0, (index - 1) * 70)
	row.BackgroundColor3 = Color3.fromRGB(35, 47, 56)
	row.Parent = list
	rounded(row, 10)
	makeText(row, item.Name .. "\n" .. item.Description .. "  •  " .. item.Price .. " RAM", UDim2.new(1, -115, 1, -8), UDim2.fromOffset(10, 4), 14)
	local buy = Instance.new("TextButton")
	buy.Size = UDim2.fromOffset(90, 38)
	buy.Position = UDim2.new(1, -100, .5, -19)
	buy.Text = "BUY"
	buy.TextColor3 = Color3.fromRGB(20, 29, 37)
	buy.Font = Enum.Font.GothamBold
	buy.TextSize = 15
	buy.BackgroundColor3 = Color3.fromRGB(213, 177, 99)
	buy.Parent = row
	rounded(buy, 9)
	buy.MouseButton1Click:Connect(function()
		local ok, message = shopRequest:InvokeServer(item.Id)
		if ok then message = "SUCCESS: " .. tostring(message) end
		toast.Text = tostring(message)
		toast.Visible = true
		refreshStats()
	end)
end

local toast = makeText(gui, "", UDim2.fromOffset(500, 44), UDim2.new(.5, -250, 0, 128), 18, Color3.fromRGB(255, 235, 190))
toast.BackgroundColor3 = Color3.fromRGB(19, 28, 36)
toast.BackgroundTransparency = .15
toast.Visible = false
rounded(toast, 12)
notify.OnClientEvent:Connect(function(message)
	if message == "SHOP_OPEN" then shop.Visible = true; return end
	if string.sub(message, 1, 8) == "MESSAGE:" then message = string.sub(message, 9) end
	toast.Text = message
	toast.Visible = true
	task.delay(3.5, function() toast.Visible = false end)
end)
