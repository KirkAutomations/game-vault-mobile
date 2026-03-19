-- MainServer: Core server-side game logic
-- Place in ServerScriptService as a Script named "MainServer"

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local GameData = require(ReplicatedStorage:WaitForChild("GameData"))
local GameConfig = require(ReplicatedStorage:WaitForChild("GameConfig"))
local WorldBuilder = require(ServerScriptService:WaitForChild("WorldBuilder"))

---------------------------------------------------------------------------
-- CREATE REMOTE EVENTS
---------------------------------------------------------------------------
local function createRemote(className, name)
	local r = Instance.new(className)
	r.Name = name
	r.Parent = ReplicatedStorage
	return r
end

local ShowElementInfo   = createRemote("RemoteEvent", "ShowElementInfo")
local StartQuiz         = createRemote("RemoteEvent", "StartQuiz")
local SubmitAnswer      = createRemote("RemoteEvent", "SubmitAnswer")
local QuizResult        = createRemote("RemoteEvent", "QuizResult")
local QuizQuestion      = createRemote("RemoteEvent", "QuizQuestion")
local QuizEnd           = createRemote("RemoteEvent", "QuizEnd")
local UpdateScore       = createRemote("RemoteEvent", "UpdateScore")
local TeleportPlayer    = createRemote("RemoteEvent", "TeleportPlayer")
local ShowChapterInfo   = createRemote("RemoteEvent", "ShowChapterInfo")
local ShowNotification  = createRemote("RemoteEvent", "ShowNotification")

---------------------------------------------------------------------------
-- PLAYER DATA
---------------------------------------------------------------------------
local playerData = {} -- [player] = {score, quizState, readChapters, etc.}

local function initPlayerData(player)
	playerData[player] = {
		score = 0,
		currentQuiz = nil,       -- {type, questionIndex, questions}
		readWarChapters = {},
		readGingerChapters = {},
		viewedElements = {},
	}
end

local function addScore(player, amount)
	if playerData[player] then
		playerData[player].score = playerData[player].score + amount
		UpdateScore:FireClient(player, playerData[player].score)
	end
end

---------------------------------------------------------------------------
-- BUILD THE WORLD
---------------------------------------------------------------------------
WorldBuilder.BuildAll()
print("[ElementQuest] World built successfully!")

---------------------------------------------------------------------------
-- PORTAL TELEPORTATION
---------------------------------------------------------------------------
local function setupPortals()
	for _, obj in ipairs(workspace:GetDescendants()) do
		if obj:IsA("BasePart") and obj:GetAttribute("IsPortal") then
			obj.Touched:Connect(function(hit)
				local player = Players:GetPlayerFromCharacter(hit.Parent)
				if player and player.Character then
					local destX = obj:GetAttribute("DestX")
					local destY = obj:GetAttribute("DestY")
					local destZ = obj:GetAttribute("DestZ")
					local dest = Vector3.new(destX, destY, destZ)

					local hrp = player.Character:FindFirstChild("HumanoidRootPart")
					if hrp then
						-- Debounce: prevent rapid teleports
						if not obj:GetAttribute("_cooldown_" .. player.UserId) then
							obj:SetAttribute("_cooldown_" .. player.UserId, true)
							hrp.CFrame = CFrame.new(dest)
							ShowNotification:FireClient(player, "Teleported to " .. obj.Name:gsub("Portal_", ""))
							task.delay(2, function()
								obj:SetAttribute("_cooldown_" .. player.UserId, nil)
							end)
						end
					end
				end
			end)
		end
	end
end

---------------------------------------------------------------------------
-- ELEMENT CLICK HANDLING
---------------------------------------------------------------------------
local function setupElementClicks()
	for _, obj in ipairs(workspace:GetDescendants()) do
		if obj:IsA("BasePart") and obj:GetAttribute("IsElement") then
			local cd = obj:FindFirstChildOfClass("ClickDetector")
			if cd then
				cd.MouseClick:Connect(function(player)
					local idx = obj:GetAttribute("ElementIndex")
					local elem = GameData.Elements[idx]
					if elem and playerData[player] then
						ShowElementInfo:FireClient(player, {
							number = elem.number,
							symbol = elem.symbol,
							name = elem.name,
							category = elem.category,
							fact = elem.fact,
						})
						-- Award points for first view
						if not playerData[player].viewedElements[idx] then
							playerData[player].viewedElements[idx] = true
							addScore(player, 2)
							ShowNotification:FireClient(player, "+2 pts: Discovered " .. elem.name .. "!")
						end
					end
				end)
			end
		end
	end
end

---------------------------------------------------------------------------
-- WAR PANEL CLICK HANDLING
---------------------------------------------------------------------------
local function setupWarPanels()
	for _, obj in ipairs(workspace:GetDescendants()) do
		if obj:IsA("BasePart") and obj:GetAttribute("IsWarPanel") then
			local cd = obj:FindFirstChildOfClass("ClickDetector")
			if cd then
				cd.MouseClick:Connect(function(player)
					local idx = obj:GetAttribute("ChapterIndex")
					if playerData[player] and not playerData[player].readWarChapters[idx] then
						playerData[player].readWarChapters[idx] = true
						addScore(player, GameConfig.ChapterReadPoints)
						ShowNotification:FireClient(player, "+" .. GameConfig.ChapterReadPoints .. " pts: Read War Chapter " .. idx)
					end
					ShowChapterInfo:FireClient(player, {
						type = "war",
						chapter = GameData.WarChapters[idx],
						index = idx,
					})
				end)
			end
		end
	end
end

---------------------------------------------------------------------------
-- GINGERBREAD PANEL CLICK HANDLING
---------------------------------------------------------------------------
local function setupGingerPanels()
	for _, obj in ipairs(workspace:GetDescendants()) do
		if obj:IsA("BasePart") and obj:GetAttribute("IsGingerPanel") then
			local cd = obj:FindFirstChildOfClass("ClickDetector")
			if cd then
				cd.MouseClick:Connect(function(player)
					local idx = obj:GetAttribute("ChapterIndex")
					if playerData[player] and not playerData[player].readGingerChapters[idx] then
						playerData[player].readGingerChapters[idx] = true
						addScore(player, GameConfig.ChapterReadPoints)
						ShowNotification:FireClient(player, "+" .. GameConfig.ChapterReadPoints .. " pts: Read Gingerbread Chapter " .. idx)
					end
					ShowChapterInfo:FireClient(player, {
						type = "gingerbread",
						chapter = GameData.GingerbreadChapters[idx],
						index = idx,
					})
				end)
			end
		end
	end
end

---------------------------------------------------------------------------
-- DAMAGE ZONES (steam vents, river, etc.)
---------------------------------------------------------------------------
local function setupDamageZones()
	for _, obj in ipairs(workspace:GetDescendants()) do
		if obj:IsA("BasePart") and obj:GetAttribute("IsDamageZone") then
			obj.Touched:Connect(function(hit)
				local player = Players:GetPlayerFromCharacter(hit.Parent)
				if player and player.Character then
					local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
					if humanoid and humanoid.Health > 0 then
						humanoid:TakeDamage(20)
						ShowNotification:FireClient(player, "Ouch! Watch out!")
					end
				end
			end)
		end
	end
end

---------------------------------------------------------------------------
-- QUIZ SYSTEM
---------------------------------------------------------------------------
local function setupQuizPodiums()
	for _, obj in ipairs(workspace:GetDescendants()) do
		if obj:IsA("BasePart") and obj:GetAttribute("IsQuizStart") then
			obj.Touched:Connect(function(hit)
				local player = Players:GetPlayerFromCharacter(hit.Parent)
				if player and playerData[player] then
					-- Debounce
					if not obj:GetAttribute("_quizcool_" .. player.UserId) then
						obj:SetAttribute("_quizcool_" .. player.UserId, true)

						local quizType = obj:GetAttribute("QuizType")
						local questions
						if quizType == "elements" then
							questions = GameData.ElementQuizzes
						elseif quizType == "war" then
							questions = GameData.WarQuizzes
						elseif quizType == "gingerbread" then
							questions = GameData.GingerbreadQuizzes
						end

						if questions then
							-- Shuffle and pick 5 questions
							local shuffled = {}
							for i, q in ipairs(questions) do
								shuffled[i] = q
							end
							for i = #shuffled, 2, -1 do
								local j = math.random(1, i)
								shuffled[i], shuffled[j] = shuffled[j], shuffled[i]
							end
							local selected = {}
							for i = 1, math.min(5, #shuffled) do
								table.insert(selected, shuffled[i])
							end

							playerData[player].currentQuiz = {
								type = quizType,
								questions = selected,
								questionIndex = 1,
								correct = 0,
								total = #selected,
							}

							-- Send first question
							StartQuiz:FireClient(player, {
								type = quizType,
								totalQuestions = #selected,
							})
							QuizQuestion:FireClient(player, {
								questionNum = 1,
								totalQuestions = #selected,
								question = selected[1].q,
								choices = selected[1].choices,
							})
						end

						task.delay(3, function()
							obj:SetAttribute("_quizcool_" .. player.UserId, nil)
						end)
					end
				end
			end)
		end
	end
end

-- Handle quiz answer submissions
SubmitAnswer.OnServerEvent:Connect(function(player, answerIndex)
	local data = playerData[player]
	if not data or not data.currentQuiz then return end

	local quiz = data.currentQuiz
	local currentQ = quiz.questions[quiz.questionIndex]
	local isCorrect = (answerIndex == currentQ.answer)

	if isCorrect then
		quiz.correct = quiz.correct + 1
		addScore(player, GameConfig.QuizCorrectPoints)
	end

	QuizResult:FireClient(player, {
		correct = isCorrect,
		correctAnswer = currentQ.answer,
		correctText = currentQ.choices[currentQ.answer],
	})

	-- Next question or end quiz
	task.delay(1.5, function()
		quiz.questionIndex = quiz.questionIndex + 1
		if quiz.questionIndex <= quiz.total then
			local nextQ = quiz.questions[quiz.questionIndex]
			QuizQuestion:FireClient(player, {
				questionNum = quiz.questionIndex,
				totalQuestions = quiz.total,
				question = nextQ.q,
				choices = nextQ.choices,
			})
		else
			-- Quiz complete
			local bonus = quiz.correct * 5
			addScore(player, bonus)
			QuizEnd:FireClient(player, {
				correct = quiz.correct,
				total = quiz.total,
				bonusPoints = bonus,
				totalScore = data.score,
			})
			data.currentQuiz = nil
		end
	end)
end)

---------------------------------------------------------------------------
-- PLAYER CONNECTIONS
---------------------------------------------------------------------------
Players.PlayerAdded:Connect(function(player)
	initPlayerData(player)
	player.CharacterAdded:Connect(function(char)
		task.delay(1, function()
			UpdateScore:FireClient(player, playerData[player].score)
		end)
	end)
end)

Players.PlayerRemoving:Connect(function(player)
	playerData[player] = nil
end)

---------------------------------------------------------------------------
-- INITIALIZE EVERYTHING
---------------------------------------------------------------------------
task.defer(function()
	setupPortals()
	setupElementClicks()
	setupWarPanels()
	setupGingerPanels()
	setupDamageZones()
	setupQuizPodiums()
	print("[ElementQuest] All systems initialized!")
end)
