-- GameConfig Module: Shared configuration constants
-- Place in ReplicatedStorage as a ModuleScript named "GameConfig"

local GameConfig = {}

-- Zone positions in the hub world
GameConfig.HubCenter       = Vector3.new(0, 5, 0)
GameConfig.LabPortalPos    = Vector3.new(-60, 5, 0)
GameConfig.WarPortalPos    = Vector3.new(60, 5, 0)
GameConfig.GingerPortalPos = Vector3.new(0, 5, -60)

-- Zone spawn locations
GameConfig.LabSpawn    = Vector3.new(-60, 5, -80)
GameConfig.WarSpawn    = Vector3.new(60, 5, -80)
GameConfig.GingerSpawn = Vector3.new(0, 5, -150)
GameConfig.HubSpawn    = Vector3.new(0, 10, 30)

-- Points awarded
GameConfig.QuizCorrectPoints  = 10
GameConfig.QuizWrongPoints    = 0
GameConfig.ObstacleCompletePoints = 25
GameConfig.ChapterReadPoints  = 5

-- Colors
GameConfig.Colors = {
	HubFloor       = Color3.fromRGB(200, 200, 200),
	LabPortal      = Color3.fromRGB(0, 200, 255),
	WarPortal      = Color3.fromRGB(255, 80, 80),
	GingerPortal   = Color3.fromRGB(180, 120, 60),
	CorrectAnswer  = Color3.fromRGB(80, 200, 80),
	WrongAnswer    = Color3.fromRGB(200, 80, 80),
	ButtonNormal   = Color3.fromRGB(60, 60, 80),
	ButtonHover    = Color3.fromRGB(80, 80, 110),
	TextPrimary    = Color3.fromRGB(255, 255, 255),
	TextSecondary  = Color3.fromRGB(200, 200, 200),
	Gold           = Color3.fromRGB(255, 215, 0),
}

return GameConfig
