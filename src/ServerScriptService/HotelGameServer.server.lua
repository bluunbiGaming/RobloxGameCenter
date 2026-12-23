-- HOTEL: LAST FLOOR | server-authoritative starter
-- Place in ServerScriptService as HotelGameServer.server.lua
local Players = game:GetService("Players")
local DataStoreService = game:GetService("DataStoreService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage:WaitForChild("HotelGame"):WaitForChild("Config"))
local Store = DataStoreService:GetDataStore(Config.DataStoreName)

local remotes = ReplicatedStorage:FindFirstChild("HotelRemotes") or Instance.new("Folder")
remotes.Name = "HotelRemotes"
remotes.Parent = ReplicatedStorage
local shopRemote = remotes:FindFirstChild("ShopRequest") or Instance.new("RemoteFunction")
shopRemote.Name = "ShopRequest"
shopRemote.Parent = remotes
local notifyRemote = remotes:FindFirstChild("Notify") or Instance.new("RemoteEvent")
notifyRemote.Name = "Notify"
notifyRemote.Parent = remotes

local sessionData = {}
local queues = { TopFloor = {}, DoomHallway = {}, JustGoHome = {} }

local function makePart(parent, name, size, cframe, color, material)
	local p = Instance.new("Part")
	p.Name = name
	p.Size = size
	p.CFrame = cframe
	p.Anchored = true
	p.Color = color
	p.Material = material or Enum.Material.SmoothPlastic
	p.TopSurface = Enum.SurfaceType.Smooth
	p.BottomSurface = Enum.SurfaceType.Smooth
	p.Parent = parent
	return p
end

local function makeLabel(part, title, subtitle, color)
	local gui = Instance.new("SurfaceGui")
	gui.Face = Enum.NormalId.Front
	gui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
	gui.PixelsPerStud = 45
	gui.Parent = part
	local frame = Instance.new("Frame")
	frame.Size = UDim2.fromScale(1, 1)
	frame.BackgroundColor3 = Color3.fromRGB(20, 27, 35)
	frame.Parent = gui
	local top = Instance.new("TextLabel")
	top.Size = UDim2.fromScale(1, .58)
	top.BackgroundTransparency = 1
	top.Text = title
	top.TextColor3 = color
	top.Font = Enum.Font.GothamBlack
	top.TextScaled = true
	top.Parent = frame
	local bottom = Instance.new("TextLabel")
	bottom.Position = UDim2.fromScale(0, .58)
	bottom.Size = UDim2.fromScale(1, .35)
	bottom.BackgroundTransparency = 1
	bottom.Text = subtitle
	bottom.TextColor3 = Color3.fromRGB(235, 235, 230)
	bottom.Font = Enum.Font.Gotham
	bottom.TextScaled = true
	bottom.Parent = frame
end

local function buildLobby()
	if Workspace:FindFirstChild("HotelLobbyGenerated") then return end
	local map = Instance.new("Folder")
	map.Name = "HotelLobbyGenerated"
	map.Parent = Workspace
	local cream = Color3.fromRGB(230, 220, 197)
	local gold = Color3.fromRGB(190, 151, 69)
	local teal = Color3.fromRGB(20, 54, 62)
	local dark = Color3.fromRGB(24, 31, 39)
	makePart(map, "Grand Marble Floor", Vector3.new(360, 2, 300), CFrame.new(0, -1, 0), cream, Enum.Material.Marble)
	makePart(map, "Rear Wall", Vector3.new(360, 80, 4), CFrame.new(0, 39, -148), teal, Enum.Material.Marble)
	makePart(map, "Left Wing", Vector3.new(4, 80, 300), CFrame.new(-178, 39, 0), teal, Enum.Material.Marble)
	makePart(map, "Right Wing", Vector3.new(4, 80, 300), CFrame.new(178, 39, 0), teal, Enum.Material.Marble)
	makePart(map, "Upper Balcony", Vector3.new(260, 3, 32), CFrame.new(0, 36, -72), gold, Enum.Material.Metal)
	for x = -140, 140, 35 do
		makePart(map, "Gold Column", Vector3.new(6, 68, 6), CFrame.new(x, 34, -110), gold, Enum.Material.Marble)
		makePart(map, "Column Base", Vector3.new(10, 3, 10), CFrame.new(x, 1, -110), cream, Enum.Material.Marble)
	end
	for x = -100, 100, 50 do
		local light = makePart(map, "Chandelier", Vector3.new(7, 1, 7), CFrame.new(x, 58, 5), gold, Enum.Material.Neon)
		local point = Instance.new("PointLight")
		point.Color = Color3.fromRGB(255, 224, 157)
		point.Brightness = 2.2
		point.Range = 48
		point.Parent = light
	end

	-- Second-floor grand balcony with guardrails, reached by a fully walkable staircase.
	makePart(map, "Second Floor Balcony", Vector3.new(260, 3, 32), CFrame.new(0, 36, -72), gold, Enum.Material.Marble)
	makePart(map, "Balcony Front Rail", Vector3.new(260, 5, 2), CFrame.new(0, 40, -55), gold, Enum.Material.Metal)
	makePart(map, "Balcony Left Rail", Vector3.new(2, 5, 32), CFrame.new(-129, 40, -72), gold, Enum.Material.Metal)
	makePart(map, "Balcony Right Rail", Vector3.new(2, 5, 32), CFrame.new(129, 40, -72), gold, Enum.Material.Metal)
	-- Wide stair flight climbs from the main lobby floor to the balcony along the left wing.
	local stairCount = 28
	local stairStartZ, stairEndZ = 38, -58
	local stairRise, stairTread = 1.25, 3.45
	for step = 1, stairCount do
		local y = step * stairRise
		local z = stairStartZ - (step - 1) * stairTread
		makePart(map, "Grand Stair Step " .. step, Vector3.new(24, 1.4, 4.2),
			CFrame.new(-112, y, z), cream, Enum.Material.Marble)
		makePart(map, "Gold Stair Nosing " .. step, Vector3.new(24, 0.25, 0.35),
			CFrame.new(-112, y + 0.72, z - 1.85), gold, Enum.Material.Metal)
	end
	makePart(map, "Stair Top Landing", Vector3.new(28, 2, 16), CFrame.new(-112, 35, -63), cream, Enum.Material.Marble)
	makePart(map, "Stair Left Handrail", Vector3.new(2, 3, 100), CFrame.new(-125, 18, -10), gold, Enum.Material.Metal)
	makePart(map, "Stair Right Handrail", Vector3.new(2, 3, 100), CFrame.new(-99, 18, -10), gold, Enum.Material.Metal)
	-- Raised ceiling roof keeps the expanded atrium feeling tall and enclosed.
	makePart(map, "High Grand Atrium Ceiling", Vector3.new(360, 4, 300), CFrame.new(0, 81, 0), dark, Enum.Material.Slate)

	local spawn = Instance.new("SpawnLocation")
	spawn.Name = "HotelSpawn"
	spawn.Size = Vector3.new(12, 1, 12)
	spawn.Position = Vector3.new(0, 1, 45)
	spawn.Anchored = true
	spawn.Neutral = true
	spawn.Color = gold
	spawn.Material = Enum.Material.Marble
	spawn.Parent = map

	local kiosk = makePart(map, "Hotel Boutique Kiosk", Vector3.new(16, 12, 10), CFrame.new(0, 6, 42), dark, Enum.Material.Metal)
	makeLabel(kiosk, "HOTEL BOUTIQUE", "SHOP • LOFT • STYLE", gold)
	local prompt = Instance.new("ProximityPrompt")
	prompt.ActionText = "Open Hotel Shop"
	prompt.ObjectText = "Hotel Boutique"
	prompt.KeyboardKeyCode = Enum.KeyCode.E
	prompt.HoldDuration = 0
	prompt.MaxActivationDistance = 14
	prompt.Parent = kiosk
	prompt.Triggered:Connect(function(player) notifyRemote:FireClient(player, "SHOP_OPEN") end)

	local modeList = { "TopFloor", "DoomHallway", "JustGoHome" }
	for i, key in ipairs(modeList) do
		local mode = Config.Modes[key]
		local x = (i - 2) * 64
		local portal = makePart(map, key .. " Portal", Vector3.new(28, 18, 5), CFrame.new(x, 9, -70), mode.Color, Enum.Material.Neon)
		makeLabel(portal, mode.Name, mode.Description, mode.Color)
		local pad = makePart(map, key .. " Queue Pad", Vector3.new(26, 1, 18), CFrame.new(x, 0.5, -56), mode.Color, Enum.Material.Neon)
		pad.Transparency = .15
		local queuePrompt = Instance.new("ProximityPrompt")
		queuePrompt.ActionText = "Join " .. mode.Name
		queuePrompt.ObjectText = "Hotel Game Portal"
		queuePrompt.HoldDuration = 0
		queuePrompt.MaxActivationDistance = 12
		queuePrompt.Parent = pad
		queuePrompt.Triggered:Connect(function(player)
			local q = queues[key]
			if not table.find(q, player) then table.insert(q, player) end
			notifyRemote:FireClient(player, "QUEUED:" .. mode.Name .. " • " .. #q .. "/" .. mode.MaxPlayers)
		end)
	end
	local sign = makePart(map, "Hotel Title Sign", Vector3.new(72, 14, 2), CFrame.new(0, 56, -142), dark, Enum.Material.Metal)
	makeLabel(sign, "HOTEL: LAST FLOOR", "CHECK IN. PLAY TO WIN. MAKE IT HOME.", gold)
end

local function loadPlayer(player)
	local data = { Money = Config.StartingMoney, LoftLevel = 1, OwnedItems = {} }
	local ok, saved = pcall(function() return Store:GetAsync("u_" .. player.UserId) end)
	if ok and type(saved) == "table" then
		data.Money = tonumber(saved.Money) or tonumber(saved.Points) or data.Money -- migrate legacy points balance to cash
		data.LoftLevel = tonumber(saved.LoftLevel) or 1
		data.OwnedItems = type(saved.OwnedItems) == "table" and saved.OwnedItems or {}
	end
	sessionData[player] = data
	local stats = Instance.new("Folder")
	stats.Name = "leaderstats"
	stats.Parent = player
	local money = Instance.new("IntValue")
	money.Name = "Money"
	money.Value = data.Money
	money.Parent = stats
	local loft = Instance.new("IntValue")
	loft.Name = "LoftLevel"
	loft.Value = data.LoftLevel
	loft.Parent = stats
end

local function savePlayer(player)
	local data = sessionData[player]
	if not data then return end
	local payload = { Money = data.Money, LoftLevel = data.LoftLevel, OwnedItems = data.OwnedItems }
	pcall(function() Store:SetAsync("u_" .. player.UserId, payload) end)
end

shopRemote.OnServerInvoke = function(player, itemId)
	local data = sessionData[player]
	if not data then return false, "Your hotel account is still loading." end
	local item
	for _, entry in ipairs(Config.Shop) do if entry.Id == itemId then item = entry break end end
	if not item then return false, "That item is not in the hotel catalog." end
	if data.OwnedItems[itemId] then return false, "You already own this item." end
	if data.Money < item.Price then return false, "Not enough money." end
	data.Money -= item.Price
	data.OwnedItems[itemId] = true
	if item.Id == "loft_level_2" then data.LoftLevel = math.max(data.LoftLevel, 2) end
	if item.Id == "vip_room" then data.LoftLevel = math.max(data.LoftLevel, 3) end
	player.leaderstats.Money.Value = data.Money
	player.leaderstats.LoftLevel.Value = data.LoftLevel
	return true, "Purchased " .. item.Name .. "!"
end

Players.PlayerAdded:Connect(loadPlayer)
Players.PlayerRemoving:Connect(function(player) savePlayer(player); sessionData[player] = nil end)
buildLobby()
task.spawn(function()
	while true do task.wait(Config.AutoSaveSeconds); for _, player in ipairs(Players:GetPlayers()) do savePlayer(player) end end
end)
