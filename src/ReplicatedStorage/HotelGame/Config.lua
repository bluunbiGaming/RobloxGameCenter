-- Shared game settings and shop catalog
local Config = {}

Config.GameName = "HOTEL: LAST FLOOR"
Config.StartingPoints = 250
Config.DataStoreName = "HotelLastFloor_PlayerData_v1"
Config.AutoSaveSeconds = 90

Config.Modes = {
	TopFloor = { Name = "TOP FLOOR", Description = "30 enter. One reaches the top.", MaxPlayers = 30, Winners = 1, Color = Color3.fromRGB(190, 151, 69) },
	DoomHallway = { Name = "DOOM HALLWAY", Description = "20 race. Only 3 make it.", MaxPlayers = 20, Winners = 3, Color = Color3.fromRGB(194, 64, 74) },
	JustGoHome = { Name = "JUST WANNA GO HOME", Description = "A solo story of tasks, secrets, and getting home.", MaxPlayers = 1, Winners = 1, Color = Color3.fromRGB(74, 166, 160) },
}

Config.Shop = {
	{ Id = "gold_suit", Name = "Gold Lounge Suit", Type = "Clothing", Price = 600, Description = "A sharp VIP look." },
	{ Id = "neon_trail", Name = "Neon Footstep Trail", Type = "Effect", Price = 850, Description = "Leave a glow behind." },
	{ Id = "loft_level_2", Name = "Loft Upgrade I", Type = "Upgrade", Price = 1000, Description = "Unlock a bigger loft." },
	{ Id = "velvet_sofa", Name = "Velvet Sofa", Type = "Furniture", Price = 300, Description = "A plush statement piece." },
	{ Id = "gold_lamp", Name = "Gold Floor Lamp", Type = "Furniture", Price = 180, Description = "Warm luxury lighting." },
	{ Id = "crystal_table", Name = "Crystal Coffee Table", Type = "Furniture", Price = 250, Description = "A shining centerpiece." },
	{ Id = "vip_room", Name = "VIP Loft Finish", Type = "Upgrade", Price = 2200, Description = "A premium interior finish." },
}

return Config
