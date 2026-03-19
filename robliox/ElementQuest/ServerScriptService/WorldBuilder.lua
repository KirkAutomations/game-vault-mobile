-- WorldBuilder: Generates the entire game world (hub, zones, obstacles)
-- Place in ServerScriptService as a Script named "WorldBuilder"

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local GameData = require(ReplicatedStorage:WaitForChild("GameData"))
local GameConfig = require(ReplicatedStorage:WaitForChild("GameConfig"))

local WorldBuilder = {}

---------------------------------------------------------------------------
-- UTILITY HELPERS
---------------------------------------------------------------------------
local function makePart(props)
	local p = Instance.new("Part")
	p.Anchored = true
	p.Size = props.Size or Vector3.new(4,4,4)
	p.Position = props.Position or Vector3.new(0,0,0)
	p.Color = props.Color or Color3.fromRGB(200,200,200)
	p.Material = props.Material or Enum.Material.SmoothPlastic
	p.Name = props.Name or "Part"
	p.CanCollide = (props.CanCollide ~= false)
	p.Transparency = props.Transparency or 0
	p.Parent = props.Parent or workspace
	if props.Shape then p.Shape = props.Shape end
	return p
end

local function makeText(parent, text, size, pos, color)
	local bg = Instance.new("BillboardGui")
	bg.Size = UDim2.new(size or 8, 0, size and size/3 or 3, 0)
	bg.StudsOffset = Vector3.new(0, 3, 0)
	bg.Adornee = parent
	bg.Parent = parent
	bg.AlwaysOnTop = true

	local tl = Instance.new("TextLabel")
	tl.Size = UDim2.new(1, 0, 1, 0)
	tl.BackgroundTransparency = 1
	tl.Text = text
	tl.TextColor3 = color or Color3.new(1,1,1)
	tl.TextScaled = true
	tl.Font = Enum.Font.GothamBold
	tl.Parent = bg
	return bg
end

local function makeSpawn(pos, name)
	local sp = Instance.new("SpawnLocation")
	sp.Anchored = true
	sp.Position = pos
	sp.Size = Vector3.new(8, 1, 8)
	sp.Material = Enum.Material.Neon
	sp.Color = Color3.fromRGB(100, 200, 255)
	sp.Name = name or "SpawnLocation"
	sp.CanCollide = true
	sp.Parent = workspace
	return sp
end

local function makeTouchPortal(pos, color, destPos, label)
	local portal = makePart({
		Size = Vector3.new(10, 15, 2),
		Position = pos,
		Color = color,
		Material = Enum.Material.Neon,
		Name = "Portal_" .. label,
		Transparency = 0.3,
		CanCollide = false,
	})

	-- Glow effect
	local light = Instance.new("PointLight")
	light.Color = color
	light.Brightness = 2
	light.Range = 20
	light.Parent = portal

	-- Label
	makeText(portal, label, 10, nil, Color3.new(1,1,1))

	-- Destination stored as attribute
	portal:SetAttribute("DestX", destPos.X)
	portal:SetAttribute("DestY", destPos.Y)
	portal:SetAttribute("DestZ", destPos.Z)
	portal:SetAttribute("IsPortal", true)

	return portal
end

---------------------------------------------------------------------------
-- HUB WORLD
---------------------------------------------------------------------------
function WorldBuilder.BuildHub()
	local hubFolder = Instance.new("Folder")
	hubFolder.Name = "HubWorld"
	hubFolder.Parent = workspace

	-- Main floor
	makePart({
		Size = Vector3.new(200, 2, 200),
		Position = Vector3.new(0, 0, 0),
		Color = GameConfig.Colors.HubFloor,
		Material = Enum.Material.Marble,
		Name = "HubFloor",
		Parent = hubFolder,
	})

	-- Welcome sign
	local sign = makePart({
		Size = Vector3.new(30, 10, 2),
		Position = Vector3.new(0, 15, 20),
		Color = Color3.fromRGB(40, 40, 60),
		Material = Enum.Material.SmoothPlastic,
		Name = "WelcomeSign",
		Parent = hubFolder,
	})
	makeText(sign, "ELEMENT QUEST\nHistory & Tales Academy", 20, nil, GameConfig.Colors.Gold)

	-- Subtitle sign
	local sub = makePart({
		Size = Vector3.new(40, 4, 1),
		Position = Vector3.new(0, 8, 20),
		Color = Color3.fromRGB(40, 40, 60),
		Name = "SubtitleSign",
		Parent = hubFolder,
	})
	makeText(sub, "Walk into a portal to begin learning!", 15, nil, GameConfig.Colors.TextSecondary)

	-- Spawn
	makeSpawn(GameConfig.HubSpawn, "HubSpawn")

	-- Three portals
	makeTouchPortal(
		GameConfig.LabPortalPos,
		GameConfig.Colors.LabPortal,
		GameConfig.LabSpawn,
		"Periodic Table Lab"
	)
	makeTouchPortal(
		GameConfig.WarPortalPos,
		GameConfig.Colors.WarPortal,
		GameConfig.WarSpawn,
		"Peloponnesian War"
	)
	makeTouchPortal(
		GameConfig.GingerPortalPos,
		GameConfig.Colors.GingerPortal,
		GameConfig.GingerSpawn,
		"Gingerbread Trail"
	)

	-- Decorative columns
	for i = -2, 2 do
		for _, side in ipairs({-1, 1}) do
			makePart({
				Size = Vector3.new(4, 20, 4),
				Position = Vector3.new(i * 25, 10, side * 40),
				Color = Color3.fromRGB(220, 220, 240),
				Material = Enum.Material.Marble,
				Name = "Column",
				Parent = hubFolder,
			})
		end
	end
end

---------------------------------------------------------------------------
-- PERIODIC TABLE LAB
---------------------------------------------------------------------------
function WorldBuilder.BuildLab()
	local labFolder = Instance.new("Folder")
	labFolder.Name = "PeriodicTableLab"
	labFolder.Parent = workspace

	-- Lab floor
	makePart({
		Size = Vector3.new(160, 2, 120),
		Position = Vector3.new(-60, 0, -120),
		Color = Color3.fromRGB(220, 230, 255),
		Material = Enum.Material.SmoothPlastic,
		Name = "LabFloor",
		Parent = labFolder,
	})

	-- Lab walls
	makePart({
		Size = Vector3.new(2, 20, 120),
		Position = Vector3.new(-139, 10, -120),
		Color = Color3.fromRGB(200, 210, 240),
		Material = Enum.Material.SmoothPlastic,
		Name = "LabWallL",
		Parent = labFolder,
	})
	makePart({
		Size = Vector3.new(2, 20, 120),
		Position = Vector3.new(19, 10, -120),
		Color = Color3.fromRGB(200, 210, 240),
		Material = Enum.Material.SmoothPlastic,
		Name = "LabWallR",
		Parent = labFolder,
	})
	makePart({
		Size = Vector3.new(160, 20, 2),
		Position = Vector3.new(-60, 10, -179),
		Color = Color3.fromRGB(200, 210, 240),
		Material = Enum.Material.SmoothPlastic,
		Name = "LabWallBack",
		Parent = labFolder,
	})

	-- Title
	local labTitle = makePart({
		Size = Vector3.new(40, 6, 1),
		Position = Vector3.new(-60, 18, -178),
		Color = Color3.fromRGB(0, 100, 200),
		Material = Enum.Material.Neon,
		Name = "LabTitle",
		Parent = labFolder,
	})
	makeText(labTitle, "PERIODIC TABLE OF ELEMENTS", 18, nil, Color3.new(1,1,1))

	-- Build element display blocks (first 36 in a grid)
	-- Standard periodic table layout approximation
	local startX = -130
	local startZ = -170
	local blockSize = 6
	local gap = 1.5

	-- Row/column layout for first 36 elements (simplified grid)
	local periodicLayout = {
		-- {element_index, row, col}
		{1,  1, 1}, {2,  1, 18},
		{3,  2, 1}, {4,  2, 2}, {5,  2, 13}, {6,  2, 14}, {7,  2, 15}, {8,  2, 16}, {9,  2, 17}, {10, 2, 18},
		{11, 3, 1}, {12, 3, 2}, {13, 3, 13}, {14, 3, 14}, {15, 3, 15}, {16, 3, 16}, {17, 3, 17}, {18, 3, 18},
		{19, 4, 1}, {20, 4, 2}, {21, 4, 3}, {22, 4, 4}, {23, 4, 5}, {24, 4, 6}, {25, 4, 7}, {26, 4, 8},
		{27, 4, 9}, {28, 4, 10}, {29, 4, 11}, {30, 4, 12}, {31, 4, 13}, {32, 4, 14}, {33, 4, 15}, {34, 4, 16},
		{35, 4, 17}, {36, 4, 18},
	}

	for _, layout in ipairs(periodicLayout) do
		local elemIdx = layout[1]
		local row = layout[2]
		local col = layout[3]
		local elem = GameData.Elements[elemIdx]
		if elem then
			local catColor = GameData.CategoryColors[elem.category] or Color3.fromRGB(180,180,180)
			local pos = Vector3.new(
				startX + (col - 1) * (blockSize + gap),
				4 + (blockSize / 2),
				startZ + (row - 1) * (blockSize + gap)
			)

			local block = makePart({
				Size = Vector3.new(blockSize, blockSize, blockSize),
				Position = pos,
				Color = catColor,
				Material = Enum.Material.SmoothPlastic,
				Name = "Element_" .. elem.symbol,
				Parent = labFolder,
			})

			-- Element info billboard
			local bg = Instance.new("BillboardGui")
			bg.Size = UDim2.new(6, 0, 6, 0)
			bg.Adornee = block
			bg.Parent = block
			bg.AlwaysOnTop = false

			local frame = Instance.new("Frame")
			frame.Size = UDim2.new(1, 0, 1, 0)
			frame.BackgroundTransparency = 0.3
			frame.BackgroundColor3 = catColor
			frame.Parent = bg

			Instance.new("UICorner", frame).CornerRadius = UDim.new(0.1, 0)

			local numLabel = Instance.new("TextLabel")
			numLabel.Size = UDim2.new(1, 0, 0.2, 0)
			numLabel.Position = UDim2.new(0, 0, 0.02, 0)
			numLabel.BackgroundTransparency = 1
			numLabel.Text = tostring(elem.number)
			numLabel.TextColor3 = Color3.new(0,0,0)
			numLabel.TextScaled = true
			numLabel.Font = Enum.Font.Gotham
			numLabel.Parent = frame

			local symLabel = Instance.new("TextLabel")
			symLabel.Size = UDim2.new(1, 0, 0.45, 0)
			symLabel.Position = UDim2.new(0, 0, 0.22, 0)
			symLabel.BackgroundTransparency = 1
			symLabel.Text = elem.symbol
			symLabel.TextColor3 = Color3.new(0,0,0)
			symLabel.TextScaled = true
			symLabel.Font = Enum.Font.GothamBold
			symLabel.Parent = frame

			local nameLabel = Instance.new("TextLabel")
			nameLabel.Size = UDim2.new(1, 0, 0.2, 0)
			nameLabel.Position = UDim2.new(0, 0, 0.7, 0)
			nameLabel.BackgroundTransparency = 1
			nameLabel.Text = elem.name
			nameLabel.TextColor3 = Color3.new(0,0,0)
			nameLabel.TextScaled = true
			nameLabel.Font = Enum.Font.Gotham
			nameLabel.Parent = frame

			-- Click detector for element info
			local cd = Instance.new("ClickDetector")
			cd.MaxActivationDistance = 30
			cd.Parent = block

			-- Store element data as attributes
			block:SetAttribute("ElementIndex", elemIdx)
			block:SetAttribute("IsElement", true)
		end
	end

	-- Notable heavy elements display (separate row)
	local heavyStart = 37 -- index in GameData.Elements
	for i = heavyStart, #GameData.Elements do
		local elem = GameData.Elements[i]
		local catColor = GameData.CategoryColors[elem.category] or Color3.fromRGB(180,180,180)
		local col = i - heavyStart
		local pos = Vector3.new(
			startX + col * (blockSize + gap) * 2,
			4 + (blockSize / 2),
			startZ + 5 * (blockSize + gap)
		)

		local block = makePart({
			Size = Vector3.new(blockSize, blockSize, blockSize),
			Position = pos,
			Color = catColor,
			Material = Enum.Material.Neon,
			Name = "Element_" .. elem.symbol,
			Parent = labFolder,
		})

		makeText(block, elem.symbol .. "\n" .. elem.name, 6, nil, Color3.new(0,0,0))

		local cd = Instance.new("ClickDetector")
		cd.MaxActivationDistance = 30
		cd.Parent = block
		block:SetAttribute("ElementIndex", i)
		block:SetAttribute("IsElement", true)
	end

	-- Quiz podium
	local quizPodium = makePart({
		Size = Vector3.new(10, 6, 10),
		Position = Vector3.new(-60, 3, -90),
		Color = Color3.fromRGB(0, 150, 255),
		Material = Enum.Material.Neon,
		Name = "LabQuizPodium",
		Parent = labFolder,
	})
	makeText(quizPodium, "ELEMENT QUIZ\n(Touch to start!)", 10, nil, Color3.new(1,1,1))
	quizPodium:SetAttribute("IsQuizStart", true)
	quizPodium:SetAttribute("QuizType", "elements")
	quizPodium.CanCollide = false
	quizPodium.Transparency = 0.3

	-- Return portal
	makeTouchPortal(
		Vector3.new(-60, 5, -65),
		Color3.fromRGB(255, 255, 100),
		GameConfig.HubSpawn,
		"Return to Hub"
	)
end

---------------------------------------------------------------------------
-- PELOPONNESIAN WAR MUSEUM
---------------------------------------------------------------------------
function WorldBuilder.BuildWarMuseum()
	local warFolder = Instance.new("Folder")
	warFolder.Name = "WarMuseum"
	warFolder.Parent = workspace

	-- Museum floor
	makePart({
		Size = Vector3.new(160, 2, 200),
		Position = Vector3.new(60, 0, -150),
		Color = Color3.fromRGB(180, 160, 140),
		Material = Enum.Material.Slate,
		Name = "MuseumFloor",
		Parent = warFolder,
	})

	-- Greek-style columns along the sides
	for i = 0, 7 do
		for _, side in ipairs({-1, 1}) do
			local col = makePart({
				Size = Vector3.new(4, 25, 4),
				Position = Vector3.new(60 + side * 35, 12, -80 - i * 22),
				Color = Color3.fromRGB(240, 235, 220),
				Material = Enum.Material.Marble,
				Name = "MuseumColumn",
				Parent = warFolder,
			})
			-- Column top
			makePart({
				Size = Vector3.new(6, 2, 6),
				Position = Vector3.new(60 + side * 35, 25, -80 - i * 22),
				Color = Color3.fromRGB(240, 235, 220),
				Material = Enum.Material.Marble,
				Name = "ColumnCap",
				Parent = warFolder,
			})
		end
	end

	-- Title
	local museumTitle = makePart({
		Size = Vector3.new(50, 8, 2),
		Position = Vector3.new(60, 20, -78),
		Color = Color3.fromRGB(139, 69, 19),
		Material = Enum.Material.Wood,
		Name = "MuseumTitle",
		Parent = warFolder,
	})
	makeText(museumTitle, "THE PELOPONNESIAN WAR\n431-404 BC", 22, nil, GameConfig.Colors.Gold)

	-- History exhibit panels (walk-through timeline)
	for i, chapter in ipairs(GameData.WarChapters) do
		local zPos = -90 - (i - 1) * 22

		-- Exhibit panel (large info board)
		local panel = makePart({
			Size = Vector3.new(25, 15, 1),
			Position = Vector3.new(60, 10, zPos),
			Color = Color3.fromRGB(60, 50, 40),
			Material = Enum.Material.Wood,
			Name = "WarPanel_" .. i,
			Parent = warFolder,
		})

		-- Panel content
		local bg = Instance.new("BillboardGui")
		bg.Size = UDim2.new(20, 0, 12, 0)
		bg.Adornee = panel
		bg.Parent = panel
		bg.AlwaysOnTop = false

		local frame = Instance.new("Frame")
		frame.Size = UDim2.new(1, 0, 1, 0)
		frame.BackgroundColor3 = Color3.fromRGB(40, 35, 30)
		frame.BackgroundTransparency = 0.1
		frame.Parent = bg
		Instance.new("UICorner", frame).CornerRadius = UDim.new(0.02, 0)

		-- Chapter number
		local chapNum = Instance.new("TextLabel")
		chapNum.Size = UDim2.new(0.15, 0, 0.15, 0)
		chapNum.Position = UDim2.new(0.02, 0, 0.02, 0)
		chapNum.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
		chapNum.Text = "CH " .. i
		chapNum.TextColor3 = Color3.new(1,1,1)
		chapNum.TextScaled = true
		chapNum.Font = Enum.Font.GothamBold
		chapNum.Parent = frame
		Instance.new("UICorner", chapNum).CornerRadius = UDim.new(0.2, 0)

		-- Title
		local titleLabel = Instance.new("TextLabel")
		titleLabel.Size = UDim2.new(0.78, 0, 0.15, 0)
		titleLabel.Position = UDim2.new(0.19, 0, 0.02, 0)
		titleLabel.BackgroundTransparency = 1
		titleLabel.Text = chapter.title .. "  (" .. chapter.year .. ")"
		titleLabel.TextColor3 = GameConfig.Colors.Gold
		titleLabel.TextScaled = true
		titleLabel.Font = Enum.Font.GothamBold
		titleLabel.TextXAlignment = Enum.TextXAlignment.Left
		titleLabel.Parent = frame

		-- Body text
		local bodyLabel = Instance.new("TextLabel")
		bodyLabel.Size = UDim2.new(0.96, 0, 0.72, 0)
		bodyLabel.Position = UDim2.new(0.02, 0, 0.2, 0)
		bodyLabel.BackgroundTransparency = 1
		bodyLabel.Text = chapter.text
		bodyLabel.TextColor3 = Color3.new(1,1,1)
		bodyLabel.TextScaled = true
		bodyLabel.TextWrapped = true
		bodyLabel.Font = Enum.Font.Gotham
		bodyLabel.TextXAlignment = Enum.TextXAlignment.Left
		bodyLabel.TextYAlignment = Enum.TextYAlignment.Top
		bodyLabel.Parent = frame

		-- Click to read aloud / get points
		local cd = Instance.new("ClickDetector")
		cd.MaxActivationDistance = 25
		cd.Parent = panel
		panel:SetAttribute("IsWarPanel", true)
		panel:SetAttribute("ChapterIndex", i)

		-- Floor marker
		makePart({
			Size = Vector3.new(8, 0.2, 8),
			Position = Vector3.new(60, 1.2, zPos + 5),
			Color = Color3.fromRGB(200, 50, 50),
			Material = Enum.Material.Neon,
			Name = "FloorMarker_" .. i,
			Transparency = 0.5,
			Parent = warFolder,
		})
	end

	-- Athens vs Sparta decorative statues
	-- Athens (left side)
	local athensBase = makePart({
		Size = Vector3.new(8, 3, 8),
		Position = Vector3.new(30, 2, -85),
		Color = Color3.fromRGB(200, 200, 220),
		Material = Enum.Material.Marble,
		Name = "AthensStatueBase",
		Parent = warFolder,
	})
	local athensBody = makePart({
		Size = Vector3.new(4, 10, 4),
		Position = Vector3.new(30, 9, -85),
		Color = Color3.fromRGB(220, 220, 240),
		Material = Enum.Material.Marble,
		Name = "AthensStatue",
		Parent = warFolder,
	})
	makeText(athensBody, "ATHENS\nDemocracy & Navy", 8, nil, Color3.fromRGB(100, 150, 255))

	-- Sparta (right side)
	local spartaBase = makePart({
		Size = Vector3.new(8, 3, 8),
		Position = Vector3.new(90, 2, -85),
		Color = Color3.fromRGB(200, 180, 180),
		Material = Enum.Material.Marble,
		Name = "SpartaStatueBase",
		Parent = warFolder,
	})
	local spartaBody = makePart({
		Size = Vector3.new(4, 10, 4),
		Position = Vector3.new(90, 9, -85),
		Color = Color3.fromRGB(220, 200, 200),
		Material = Enum.Material.Marble,
		Name = "SpartaStatue",
		Parent = warFolder,
	})
	makeText(spartaBody, "SPARTA\nMilitary & Discipline", 8, nil, Color3.fromRGB(255, 80, 80))

	-- War quiz podium
	local warQuiz = makePart({
		Size = Vector3.new(10, 6, 10),
		Position = Vector3.new(60, 3, -270),
		Color = Color3.fromRGB(200, 50, 50),
		Material = Enum.Material.Neon,
		Name = "WarQuizPodium",
		Parent = warFolder,
	})
	makeText(warQuiz, "WAR HISTORY QUIZ\n(Touch to start!)", 10, nil, Color3.new(1,1,1))
	warQuiz:SetAttribute("IsQuizStart", true)
	warQuiz:SetAttribute("QuizType", "war")
	warQuiz.CanCollide = false
	warQuiz.Transparency = 0.3

	-- Return portal
	makeTouchPortal(
		Vector3.new(60, 5, -70),
		Color3.fromRGB(255, 255, 100),
		GameConfig.HubSpawn,
		"Return to Hub"
	)
end

---------------------------------------------------------------------------
-- GINGERBREAD TRAIL
---------------------------------------------------------------------------
function WorldBuilder.BuildGingerbreadTrail()
	local gingerFolder = Instance.new("Folder")
	gingerFolder.Name = "GingerbreadTrail"
	gingerFolder.Parent = workspace

	-- Ground (cookie-colored)
	makePart({
		Size = Vector3.new(80, 2, 300),
		Position = Vector3.new(0, 0, -250),
		Color = Color3.fromRGB(210, 170, 120),
		Material = Enum.Material.Sand,
		Name = "GingerFloor",
		Parent = gingerFolder,
	})

	-- Title
	local gingerTitle = makePart({
		Size = Vector3.new(30, 6, 2),
		Position = Vector3.new(0, 12, -110),
		Color = Color3.fromRGB(180, 100, 40),
		Material = Enum.Material.Wood,
		Name = "GingerTitle",
		Parent = gingerFolder,
	})
	makeText(gingerTitle, "THE GINGERBREAD TRAIL", 18, nil, Color3.new(1,1,1))

	-- Candy cane decorations along the path
	for i = 0, 14 do
		for _, side in ipairs({-1, 1}) do
			local cane = makePart({
				Size = Vector3.new(2, 12, 2),
				Position = Vector3.new(side * 30, 6, -120 - i * 18),
				Color = (i % 2 == 0) and Color3.fromRGB(255, 50, 50) or Color3.fromRGB(255, 255, 255),
				Material = Enum.Material.SmoothPlastic,
				Name = "CandyCane",
				Parent = gingerFolder,
				Shape = Enum.PartType.Cylinder,
			})
			-- Top ball
			makePart({
				Size = Vector3.new(3, 3, 3),
				Position = Vector3.new(side * 30, 13, -120 - i * 18),
				Color = (i % 2 == 0) and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(255, 50, 50),
				Material = Enum.Material.SmoothPlastic,
				Name = "CandyTop",
				Parent = gingerFolder,
				Shape = Enum.PartType.Ball,
			})
		end
	end

	-- Story panels and obstacles for each chapter
	for i, chapter in ipairs(GameData.GingerbreadChapters) do
		local zPos = -130 - (i - 1) * 55

		-- Story panel
		local storyPanel = makePart({
			Size = Vector3.new(20, 12, 1),
			Position = Vector3.new(-25, 8, zPos),
			Color = Color3.fromRGB(139, 90, 43),
			Material = Enum.Material.Wood,
			Name = "StoryPanel_" .. i,
			Parent = gingerFolder,
		})

		local bg = Instance.new("BillboardGui")
		bg.Size = UDim2.new(16, 0, 10, 0)
		bg.Adornee = storyPanel
		bg.Parent = storyPanel

		local frame = Instance.new("Frame")
		frame.Size = UDim2.new(1, 0, 1, 0)
		frame.BackgroundColor3 = Color3.fromRGB(80, 50, 20)
		frame.BackgroundTransparency = 0.1
		frame.Parent = bg
		Instance.new("UICorner", frame).CornerRadius = UDim.new(0.05, 0)

		local titleL = Instance.new("TextLabel")
		titleL.Size = UDim2.new(0.96, 0, 0.18, 0)
		titleL.Position = UDim2.new(0.02, 0, 0.02, 0)
		titleL.BackgroundTransparency = 1
		titleL.Text = "Chapter " .. i .. ": " .. chapter.title
		titleL.TextColor3 = GameConfig.Colors.Gold
		titleL.TextScaled = true
		titleL.Font = Enum.Font.GothamBold
		titleL.Parent = frame

		local bodyL = Instance.new("TextLabel")
		bodyL.Size = UDim2.new(0.96, 0, 0.6, 0)
		bodyL.Position = UDim2.new(0.02, 0, 0.22, 0)
		bodyL.BackgroundTransparency = 1
		bodyL.Text = chapter.text
		bodyL.TextColor3 = Color3.new(1,1,1)
		bodyL.TextScaled = true
		bodyL.TextWrapped = true
		bodyL.Font = Enum.Font.Gotham
		bodyL.TextXAlignment = Enum.TextXAlignment.Left
		bodyL.TextYAlignment = Enum.TextYAlignment.Top
		bodyL.Parent = frame

		local obstL = Instance.new("TextLabel")
		obstL.Size = UDim2.new(0.96, 0, 0.15, 0)
		obstL.Position = UDim2.new(0.02, 0, 0.83, 0)
		obstL.BackgroundTransparency = 1
		obstL.Text = "CHALLENGE: " .. chapter.obstacle
		obstL.TextColor3 = Color3.fromRGB(255, 200, 100)
		obstL.TextScaled = true
		obstL.Font = Enum.Font.GothamBold
		obstL.Parent = frame

		storyPanel:SetAttribute("IsGingerPanel", true)
		storyPanel:SetAttribute("ChapterIndex", i)

		local cd = Instance.new("ClickDetector")
		cd.MaxActivationDistance = 25
		cd.Parent = storyPanel

		-- OBSTACLE COURSE for each chapter
		local obstacleZ = zPos - 10

		if i == 1 then
			-- Oven Escape: steam vent platforms to jump over
			for j = 0, 4 do
				-- Safe platform
				makePart({
					Size = Vector3.new(8, 2, 6),
					Position = Vector3.new(j * 10 - 20, 1.5 + j * 2, obstacleZ),
					Color = Color3.fromRGB(200, 100, 50),
					Material = Enum.Material.Brick,
					Name = "OvenPlatform_" .. j,
					Parent = gingerFolder,
				})
				-- Steam vent (kill brick)
				if j < 4 then
					local vent = makePart({
						Size = Vector3.new(4, 4, 6),
						Position = Vector3.new(j * 10 - 15, 2, obstacleZ),
						Color = Color3.fromRGB(255, 100, 0),
						Material = Enum.Material.Neon,
						Name = "SteamVent_" .. j,
						Parent = gingerFolder,
						Transparency = 0.4,
						CanCollide = false,
					})
					vent:SetAttribute("IsDamageZone", true)
				end
			end

		elseif i == 2 then
			-- Kitchen Run: dodge obstacles
			for j = 0, 5 do
				local obstacle = makePart({
					Size = Vector3.new(6, 6, 6),
					Position = Vector3.new(((j % 2 == 0) and -10 or 10), 4, obstacleZ - j * 6),
					Color = Color3.fromRGB(200, 180, 150),
					Material = Enum.Material.Wood,
					Name = "RollingPin_" .. j,
					Parent = gingerFolder,
					Shape = Enum.PartType.Cylinder,
				})
			end

		elseif i == 3 then
			-- Farm Dash: zigzag between fences
			for j = 0, 4 do
				makePart({
					Size = Vector3.new(20, 5, 1),
					Position = Vector3.new(((j % 2 == 0) and -5 or 5), 3, obstacleZ - j * 8),
					Color = Color3.fromRGB(139, 90, 43),
					Material = Enum.Material.Wood,
					Name = "Fence_" .. j,
					Parent = gingerFolder,
				})
				-- Gap to run through
			end
			-- Farm animals (simple block representations)
			local animalColors = {
				Color3.fromRGB(150, 100, 50), -- cow
				Color3.fromRGB(180, 140, 100), -- horse
			}
			for j, col in ipairs(animalColors) do
				makePart({
					Size = Vector3.new(5, 4, 8),
					Position = Vector3.new(20 * (j == 1 and -1 or 1), 3, obstacleZ - 15),
					Color = col,
					Material = Enum.Material.SmoothPlastic,
					Name = j == 1 and "Cow" or "Horse",
					Parent = gingerFolder,
				})
			end

		elseif i == 4 then
			-- River Crossing: lily pad platforms
			-- Water
			local water = makePart({
				Size = Vector3.new(60, 1, 30),
				Position = Vector3.new(0, 0, obstacleZ - 15),
				Color = Color3.fromRGB(50, 100, 200),
				Material = Enum.Material.Glass,
				Name = "River",
				Parent = gingerFolder,
				CanCollide = false,
			})
			water:SetAttribute("IsDamageZone", true)

			-- Lily pads
			local lilyPositions = {
				Vector3.new(-15, 2, obstacleZ - 5),
				Vector3.new(-5, 2, obstacleZ - 12),
				Vector3.new(8, 2, obstacleZ - 8),
				Vector3.new(15, 2, obstacleZ - 18),
				Vector3.new(5, 2, obstacleZ - 24),
				Vector3.new(-8, 2, obstacleZ - 28),
			}
			for j, pos in ipairs(lilyPositions) do
				makePart({
					Size = Vector3.new(6, 1, 6),
					Position = pos,
					Color = Color3.fromRGB(50, 180, 50),
					Material = Enum.Material.Grass,
					Name = "LilyPad_" .. j,
					Parent = gingerFolder,
					Shape = Enum.PartType.Cylinder,
				})
			end

			-- Fox at the end
			local fox = makePart({
				Size = Vector3.new(4, 5, 8),
				Position = Vector3.new(0, 3.5, obstacleZ - 35),
				Color = Color3.fromRGB(220, 130, 50),
				Material = Enum.Material.SmoothPlastic,
				Name = "TheFox",
				Parent = gingerFolder,
			})
			makeText(fox, "THE FOX", 6, nil, Color3.fromRGB(255, 80, 0))
		end
	end

	-- Gingerbread quiz at the end
	local gingerQuiz = makePart({
		Size = Vector3.new(10, 6, 10),
		Position = Vector3.new(0, 3, -400),
		Color = Color3.fromRGB(180, 120, 60),
		Material = Enum.Material.Neon,
		Name = "GingerQuizPodium",
		Parent = gingerFolder,
	})
	makeText(gingerQuiz, "GINGERBREAD QUIZ\n(Touch to start!)", 10, nil, Color3.new(1,1,1))
	gingerQuiz:SetAttribute("IsQuizStart", true)
	gingerQuiz:SetAttribute("QuizType", "gingerbread")
	gingerQuiz.CanCollide = false
	gingerQuiz.Transparency = 0.3

	-- Build a giant gingerbread man decoration at the start
	-- Body
	makePart({
		Size = Vector3.new(12, 16, 4),
		Position = Vector3.new(25, 10, -120),
		Color = Color3.fromRGB(180, 120, 60),
		Material = Enum.Material.SmoothPlastic,
		Name = "GingerBody",
		Parent = gingerFolder,
	})
	-- Head
	makePart({
		Size = Vector3.new(8, 8, 4),
		Position = Vector3.new(25, 22, -120),
		Color = Color3.fromRGB(180, 120, 60),
		Material = Enum.Material.SmoothPlastic,
		Name = "GingerHead",
		Parent = gingerFolder,
		Shape = Enum.PartType.Ball,
	})
	-- Eyes (raisins)
	makePart({
		Size = Vector3.new(1.5, 1.5, 1.5),
		Position = Vector3.new(23, 23, -118),
		Color = Color3.fromRGB(40, 20, 10),
		Material = Enum.Material.SmoothPlastic,
		Name = "GingerEyeL",
		Parent = gingerFolder,
		Shape = Enum.PartType.Ball,
	})
	makePart({
		Size = Vector3.new(1.5, 1.5, 1.5),
		Position = Vector3.new(27, 23, -118),
		Color = Color3.fromRGB(40, 20, 10),
		Material = Enum.Material.SmoothPlastic,
		Name = "GingerEyeR",
		Parent = gingerFolder,
		Shape = Enum.PartType.Ball,
	})
	-- Icing buttons
	for j = 0, 2 do
		makePart({
			Size = Vector3.new(2, 2, 2),
			Position = Vector3.new(25, 14 - j * 4, -118),
			Color = Color3.fromRGB(255, 255, 255),
			Material = Enum.Material.SmoothPlastic,
			Name = "IcingButton_" .. j,
			Parent = gingerFolder,
			Shape = Enum.PartType.Ball,
		})
	end

	-- Return portal
	makeTouchPortal(
		Vector3.new(0, 5, -105),
		Color3.fromRGB(255, 255, 100),
		GameConfig.HubSpawn,
		"Return to Hub"
	)
end

---------------------------------------------------------------------------
-- BUILD ALL
---------------------------------------------------------------------------
function WorldBuilder.BuildAll()
	WorldBuilder.BuildHub()
	WorldBuilder.BuildLab()
	WorldBuilder.BuildWarMuseum()
	WorldBuilder.BuildGingerbreadTrail()
end

return WorldBuilder
