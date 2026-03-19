-- MainGUI: Client-side GUI system for all game interfaces
-- Place in StarterGui as a LocalScript named "MainGUI"
-- IMPORTANT: Also place a ScreenGui named "GameGUI" in StarterGui first

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Wait for remotes
local ShowElementInfo  = ReplicatedStorage:WaitForChild("ShowElementInfo")
local StartQuiz        = ReplicatedStorage:WaitForChild("StartQuiz")
local SubmitAnswer     = ReplicatedStorage:WaitForChild("SubmitAnswer")
local QuizResult       = ReplicatedStorage:WaitForChild("QuizResult")
local QuizQuestion     = ReplicatedStorage:WaitForChild("QuizQuestion")
local QuizEnd          = ReplicatedStorage:WaitForChild("QuizEnd")
local UpdateScore      = ReplicatedStorage:WaitForChild("UpdateScore")
local ShowChapterInfo  = ReplicatedStorage:WaitForChild("ShowChapterInfo")
local ShowNotification = ReplicatedStorage:WaitForChild("ShowNotification")

---------------------------------------------------------------------------
-- CREATE THE SCREEN GUI
---------------------------------------------------------------------------
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "ElementQuestGUI"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = playerGui

---------------------------------------------------------------------------
-- UTILITY
---------------------------------------------------------------------------
local function tweenIn(frame, duration)
	frame.Visible = true
	frame.BackgroundTransparency = 1
	local tween = TweenService:Create(frame, TweenInfo.new(duration or 0.3), {BackgroundTransparency = 0.1})
	tween:Play()
	-- Also tween children
	for _, child in ipairs(frame:GetDescendants()) do
		if child:IsA("TextLabel") or child:IsA("TextButton") then
			child.TextTransparency = 1
			TweenService:Create(child, TweenInfo.new(duration or 0.3), {TextTransparency = 0}):Play()
		end
	end
end

local function tweenOut(frame, duration)
	local tween = TweenService:Create(frame, TweenInfo.new(duration or 0.2), {BackgroundTransparency = 1})
	tween:Play()
	for _, child in ipairs(frame:GetDescendants()) do
		if child:IsA("TextLabel") or child:IsA("TextButton") then
			TweenService:Create(child, TweenInfo.new(duration or 0.2), {TextTransparency = 1}):Play()
		end
	end
	task.delay(duration or 0.2, function()
		frame.Visible = false
	end)
end

local function makeRound(parent, radius)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, radius or 12)
	c.Parent = parent
	return c
end

---------------------------------------------------------------------------
-- HUD (Score display, top bar)
---------------------------------------------------------------------------
local hudFrame = Instance.new("Frame")
hudFrame.Name = "HUD"
hudFrame.Size = UDim2.new(0, 300, 0, 50)
hudFrame.Position = UDim2.new(0.5, -150, 0, 10)
hudFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
hudFrame.BackgroundTransparency = 0.3
hudFrame.Parent = screenGui
makeRound(hudFrame, 16)

local scoreIcon = Instance.new("TextLabel")
scoreIcon.Size = UDim2.new(0, 40, 1, 0)
scoreIcon.Position = UDim2.new(0, 5, 0, 0)
scoreIcon.BackgroundTransparency = 1
scoreIcon.Text = "★"
scoreIcon.TextColor3 = Color3.fromRGB(255, 215, 0)
scoreIcon.TextScaled = true
scoreIcon.Font = Enum.Font.GothamBold
scoreIcon.Parent = hudFrame

local scoreLabel = Instance.new("TextLabel")
scoreLabel.Name = "ScoreLabel"
scoreLabel.Size = UDim2.new(0, 250, 1, 0)
scoreLabel.Position = UDim2.new(0, 45, 0, 0)
scoreLabel.BackgroundTransparency = 1
scoreLabel.Text = "Knowledge Points: 0"
scoreLabel.TextColor3 = Color3.new(1, 1, 1)
scoreLabel.TextScaled = true
scoreLabel.Font = Enum.Font.GothamBold
scoreLabel.TextXAlignment = Enum.TextXAlignment.Left
scoreLabel.Parent = hudFrame

-- Game title mini
local titleMini = Instance.new("TextLabel")
titleMini.Size = UDim2.new(0, 200, 0, 25)
titleMini.Position = UDim2.new(0.5, -100, 0, 65)
titleMini.BackgroundTransparency = 1
titleMini.Text = "Element Quest: History & Tales Academy"
titleMini.TextColor3 = Color3.fromRGB(200, 200, 200)
titleMini.TextScaled = true
titleMini.Font = Enum.Font.Gotham
titleMini.Parent = screenGui

---------------------------------------------------------------------------
-- NOTIFICATION SYSTEM
---------------------------------------------------------------------------
local notifContainer = Instance.new("Frame")
notifContainer.Name = "NotifContainer"
notifContainer.Size = UDim2.new(0, 350, 0, 200)
notifContainer.Position = UDim2.new(1, -360, 0, 10)
notifContainer.BackgroundTransparency = 1
notifContainer.Parent = screenGui

local notifLayout = Instance.new("UIListLayout")
notifLayout.SortOrder = Enum.SortOrder.LayoutOrder
notifLayout.Padding = UDim.new(0, 5)
notifLayout.Parent = notifContainer

local function showNotification(text)
	local notif = Instance.new("Frame")
	notif.Size = UDim2.new(1, 0, 0, 35)
	notif.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
	notif.BackgroundTransparency = 0.2
	notif.Parent = notifContainer
	makeRound(notif, 8)

	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(1, -10, 1, 0)
	label.Position = UDim2.new(0, 5, 0, 0)
	label.BackgroundTransparency = 1
	label.Text = text
	label.TextColor3 = Color3.fromRGB(255, 215, 0)
	label.TextScaled = true
	label.Font = Enum.Font.GothamBold
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.Parent = notif

	task.delay(3, function()
		tweenOut(notif, 0.5)
		task.delay(0.6, function()
			notif:Destroy()
		end)
	end)
end

---------------------------------------------------------------------------
-- ELEMENT INFO POPUP
---------------------------------------------------------------------------
local elementPopup = Instance.new("Frame")
elementPopup.Name = "ElementPopup"
elementPopup.Size = UDim2.new(0, 400, 0, 300)
elementPopup.Position = UDim2.new(0.5, -200, 0.5, -150)
elementPopup.BackgroundColor3 = Color3.fromRGB(20, 25, 40)
elementPopup.BackgroundTransparency = 0.05
elementPopup.Visible = false
elementPopup.Parent = screenGui
makeRound(elementPopup, 16)

-- Border glow
local elemStroke = Instance.new("UIStroke")
elemStroke.Color = Color3.fromRGB(0, 200, 255)
elemStroke.Thickness = 2
elemStroke.Parent = elementPopup

local elemNumber = Instance.new("TextLabel")
elemNumber.Name = "ElemNumber"
elemNumber.Size = UDim2.new(0, 60, 0, 40)
elemNumber.Position = UDim2.new(0, 20, 0, 15)
elemNumber.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
elemNumber.Text = "1"
elemNumber.TextColor3 = Color3.new(1,1,1)
elemNumber.TextScaled = true
elemNumber.Font = Enum.Font.GothamBold
elemNumber.Parent = elementPopup
makeRound(elemNumber, 8)

local elemSymbol = Instance.new("TextLabel")
elemSymbol.Name = "ElemSymbol"
elemSymbol.Size = UDim2.new(0, 120, 0, 80)
elemSymbol.Position = UDim2.new(0.5, -60, 0, 10)
elemSymbol.BackgroundTransparency = 1
elemSymbol.Text = "H"
elemSymbol.TextColor3 = Color3.new(1,1,1)
elemSymbol.TextScaled = true
elemSymbol.Font = Enum.Font.GothamBold
elemSymbol.Parent = elementPopup

local elemName = Instance.new("TextLabel")
elemName.Name = "ElemName"
elemName.Size = UDim2.new(1, -40, 0, 35)
elemName.Position = UDim2.new(0, 20, 0, 95)
elemName.BackgroundTransparency = 1
elemName.Text = "Hydrogen"
elemName.TextColor3 = Color3.fromRGB(100, 200, 255)
elemName.TextScaled = true
elemName.Font = Enum.Font.GothamBold
elemName.Parent = elementPopup

local elemCategory = Instance.new("TextLabel")
elemCategory.Name = "ElemCategory"
elemCategory.Size = UDim2.new(1, -40, 0, 25)
elemCategory.Position = UDim2.new(0, 20, 0, 130)
elemCategory.BackgroundTransparency = 1
elemCategory.Text = "Category: Nonmetal"
elemCategory.TextColor3 = Color3.fromRGB(180, 180, 200)
elemCategory.TextScaled = true
elemCategory.Font = Enum.Font.Gotham
elemCategory.TextXAlignment = Enum.TextXAlignment.Left
elemCategory.Parent = elementPopup

local elemFact = Instance.new("TextLabel")
elemFact.Name = "ElemFact"
elemFact.Size = UDim2.new(1, -40, 0, 70)
elemFact.Position = UDim2.new(0, 20, 0, 165)
elemFact.BackgroundTransparency = 1
elemFact.Text = "Fun fact here"
elemFact.TextColor3 = Color3.new(1,1,1)
elemFact.TextScaled = true
elemFact.TextWrapped = true
elemFact.Font = Enum.Font.Gotham
elemFact.TextXAlignment = Enum.TextXAlignment.Left
elemFact.TextYAlignment = Enum.TextYAlignment.Top
elemFact.Parent = elementPopup

local elemClose = Instance.new("TextButton")
elemClose.Name = "CloseBtn"
elemClose.Size = UDim2.new(0, 120, 0, 35)
elemClose.Position = UDim2.new(0.5, -60, 1, -50)
elemClose.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
elemClose.Text = "Close"
elemClose.TextColor3 = Color3.new(1,1,1)
elemClose.TextScaled = true
elemClose.Font = Enum.Font.GothamBold
elemClose.Parent = elementPopup
makeRound(elemClose, 8)

elemClose.MouseButton1Click:Connect(function()
	tweenOut(elementPopup)
end)

---------------------------------------------------------------------------
-- CHAPTER INFO POPUP (War / Gingerbread)
---------------------------------------------------------------------------
local chapterPopup = Instance.new("Frame")
chapterPopup.Name = "ChapterPopup"
chapterPopup.Size = UDim2.new(0, 500, 0, 350)
chapterPopup.Position = UDim2.new(0.5, -250, 0.5, -175)
chapterPopup.BackgroundColor3 = Color3.fromRGB(30, 25, 20)
chapterPopup.BackgroundTransparency = 0.05
chapterPopup.Visible = false
chapterPopup.Parent = screenGui
makeRound(chapterPopup, 16)

local chapStroke = Instance.new("UIStroke")
chapStroke.Color = Color3.fromRGB(200, 170, 80)
chapStroke.Thickness = 2
chapStroke.Parent = chapterPopup

local chapTitle = Instance.new("TextLabel")
chapTitle.Name = "ChapTitle"
chapTitle.Size = UDim2.new(1, -40, 0, 40)
chapTitle.Position = UDim2.new(0, 20, 0, 15)
chapTitle.BackgroundTransparency = 1
chapTitle.Text = "Chapter Title"
chapTitle.TextColor3 = Color3.fromRGB(255, 215, 0)
chapTitle.TextScaled = true
chapTitle.Font = Enum.Font.GothamBold
chapTitle.TextXAlignment = Enum.TextXAlignment.Left
chapTitle.Parent = chapterPopup

local chapBody = Instance.new("TextLabel")
chapBody.Name = "ChapBody"
chapBody.Size = UDim2.new(1, -40, 0, 220)
chapBody.Position = UDim2.new(0, 20, 0, 65)
chapBody.BackgroundTransparency = 1
chapBody.Text = "Chapter body text..."
chapBody.TextColor3 = Color3.new(1,1,1)
chapBody.TextScaled = true
chapBody.TextWrapped = true
chapBody.Font = Enum.Font.Gotham
chapBody.TextXAlignment = Enum.TextXAlignment.Left
chapBody.TextYAlignment = Enum.TextYAlignment.Top
chapBody.Parent = chapterPopup

local chapClose = Instance.new("TextButton")
chapClose.Size = UDim2.new(0, 120, 0, 35)
chapClose.Position = UDim2.new(0.5, -60, 1, -50)
chapClose.BackgroundColor3 = Color3.fromRGB(80, 60, 30)
chapClose.Text = "Close"
chapClose.TextColor3 = Color3.new(1,1,1)
chapClose.TextScaled = true
chapClose.Font = Enum.Font.GothamBold
chapClose.Parent = chapterPopup
makeRound(chapClose, 8)

chapClose.MouseButton1Click:Connect(function()
	tweenOut(chapterPopup)
end)

---------------------------------------------------------------------------
-- QUIZ INTERFACE
---------------------------------------------------------------------------
local quizFrame = Instance.new("Frame")
quizFrame.Name = "QuizFrame"
quizFrame.Size = UDim2.new(0, 500, 0, 400)
quizFrame.Position = UDim2.new(0.5, -250, 0.5, -200)
quizFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 35)
quizFrame.BackgroundTransparency = 0.05
quizFrame.Visible = false
quizFrame.Parent = screenGui
makeRound(quizFrame, 16)

local quizStroke = Instance.new("UIStroke")
quizStroke.Color = Color3.fromRGB(255, 200, 0)
quizStroke.Thickness = 2
quizStroke.Parent = quizFrame

local quizHeader = Instance.new("TextLabel")
quizHeader.Name = "QuizHeader"
quizHeader.Size = UDim2.new(1, -20, 0, 35)
quizHeader.Position = UDim2.new(0, 10, 0, 10)
quizHeader.BackgroundTransparency = 1
quizHeader.Text = "QUIZ - Question 1/5"
quizHeader.TextColor3 = Color3.fromRGB(255, 215, 0)
quizHeader.TextScaled = true
quizHeader.Font = Enum.Font.GothamBold
quizHeader.Parent = quizFrame

local quizQuestion = Instance.new("TextLabel")
quizQuestion.Name = "QuizQuestion"
quizQuestion.Size = UDim2.new(1, -40, 0, 80)
quizQuestion.Position = UDim2.new(0, 20, 0, 50)
quizQuestion.BackgroundTransparency = 1
quizQuestion.Text = "Question text here?"
quizQuestion.TextColor3 = Color3.new(1,1,1)
quizQuestion.TextScaled = true
quizQuestion.TextWrapped = true
quizQuestion.Font = Enum.Font.Gotham
quizQuestion.Parent = quizFrame

-- Answer buttons
local answerButtons = {}
for i = 1, 4 do
	local btn = Instance.new("TextButton")
	btn.Name = "Answer" .. i
	btn.Size = UDim2.new(0.9, 0, 0, 50)
	btn.Position = UDim2.new(0.05, 0, 0, 140 + (i - 1) * 60)
	btn.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
	btn.Text = "Answer " .. i
	btn.TextColor3 = Color3.new(1,1,1)
	btn.TextScaled = true
	btn.Font = Enum.Font.GothamBold
	btn.Parent = quizFrame
	makeRound(btn, 10)

	local btnStroke = Instance.new("UIStroke")
	btnStroke.Color = Color3.fromRGB(80, 80, 120)
	btnStroke.Thickness = 1
	btnStroke.Parent = btn

	btn.MouseButton1Click:Connect(function()
		-- Disable all buttons
		for _, b in ipairs(answerButtons) do
			b.Active = false
		end
		SubmitAnswer:FireServer(i)
	end)

	btn.MouseEnter:Connect(function()
		if btn.Active then
			TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(70, 70, 100)}):Play()
		end
	end)
	btn.MouseLeave:Connect(function()
		if btn.Active then
			TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(50, 50, 70)}):Play()
		end
	end)

	answerButtons[i] = btn
end

-- Quiz result overlay
local resultLabel = Instance.new("TextLabel")
resultLabel.Name = "ResultLabel"
resultLabel.Size = UDim2.new(1, 0, 0, 40)
resultLabel.Position = UDim2.new(0, 0, 1, -45)
resultLabel.BackgroundTransparency = 1
resultLabel.Text = ""
resultLabel.TextColor3 = Color3.fromRGB(80, 255, 80)
resultLabel.TextScaled = true
resultLabel.Font = Enum.Font.GothamBold
resultLabel.Parent = quizFrame

---------------------------------------------------------------------------
-- QUIZ END SCREEN
---------------------------------------------------------------------------
local quizEndFrame = Instance.new("Frame")
quizEndFrame.Name = "QuizEndFrame"
quizEndFrame.Size = UDim2.new(0, 400, 0, 280)
quizEndFrame.Position = UDim2.new(0.5, -200, 0.5, -140)
quizEndFrame.BackgroundColor3 = Color3.fromRGB(20, 30, 20)
quizEndFrame.BackgroundTransparency = 0.05
quizEndFrame.Visible = false
quizEndFrame.Parent = screenGui
makeRound(quizEndFrame, 16)

local endStroke = Instance.new("UIStroke")
endStroke.Color = Color3.fromRGB(80, 255, 80)
endStroke.Thickness = 2
endStroke.Parent = quizEndFrame

local endTitle = Instance.new("TextLabel")
endTitle.Size = UDim2.new(1, -20, 0, 40)
endTitle.Position = UDim2.new(0, 10, 0, 15)
endTitle.BackgroundTransparency = 1
endTitle.Text = "QUIZ COMPLETE!"
endTitle.TextColor3 = Color3.fromRGB(255, 215, 0)
endTitle.TextScaled = true
endTitle.Font = Enum.Font.GothamBold
endTitle.Parent = quizEndFrame

local endScore = Instance.new("TextLabel")
endScore.Name = "EndScore"
endScore.Size = UDim2.new(1, -20, 0, 120)
endScore.Position = UDim2.new(0, 10, 0, 60)
endScore.BackgroundTransparency = 1
endScore.Text = "Score details"
endScore.TextColor3 = Color3.new(1,1,1)
endScore.TextScaled = true
endScore.TextWrapped = true
endScore.Font = Enum.Font.Gotham
endScore.Parent = quizEndFrame

local endClose = Instance.new("TextButton")
endClose.Size = UDim2.new(0, 150, 0, 40)
endClose.Position = UDim2.new(0.5, -75, 1, -55)
endClose.BackgroundColor3 = Color3.fromRGB(50, 100, 50)
endClose.Text = "Continue"
endClose.TextColor3 = Color3.new(1,1,1)
endClose.TextScaled = true
endClose.Font = Enum.Font.GothamBold
endClose.Parent = quizEndFrame
makeRound(endClose, 10)

endClose.MouseButton1Click:Connect(function()
	tweenOut(quizEndFrame)
end)

---------------------------------------------------------------------------
-- WELCOME SCREEN
---------------------------------------------------------------------------
local welcomeFrame = Instance.new("Frame")
welcomeFrame.Name = "WelcomeScreen"
welcomeFrame.Size = UDim2.new(1, 0, 1, 0)
welcomeFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 20)
welcomeFrame.BackgroundTransparency = 0
welcomeFrame.Parent = screenGui
welcomeFrame.ZIndex = 10

local welcomeTitle = Instance.new("TextLabel")
welcomeTitle.Size = UDim2.new(0.8, 0, 0, 80)
welcomeTitle.Position = UDim2.new(0.1, 0, 0.15, 0)
welcomeTitle.BackgroundTransparency = 1
welcomeTitle.Text = "ELEMENT QUEST"
welcomeTitle.TextColor3 = Color3.fromRGB(255, 215, 0)
welcomeTitle.TextScaled = true
welcomeTitle.Font = Enum.Font.GothamBold
welcomeTitle.ZIndex = 11
welcomeTitle.Parent = welcomeFrame

local welcomeSub = Instance.new("TextLabel")
welcomeSub.Size = UDim2.new(0.8, 0, 0, 40)
welcomeSub.Position = UDim2.new(0.1, 0, 0.28, 0)
welcomeSub.BackgroundTransparency = 1
welcomeSub.Text = "History & Tales Academy"
welcomeSub.TextColor3 = Color3.fromRGB(180, 180, 220)
welcomeSub.TextScaled = true
welcomeSub.Font = Enum.Font.Gotham
welcomeSub.ZIndex = 11
welcomeSub.Parent = welcomeFrame

local welcomeDesc = Instance.new("TextLabel")
welcomeDesc.Size = UDim2.new(0.7, 0, 0, 150)
welcomeDesc.Position = UDim2.new(0.15, 0, 0.38, 0)
welcomeDesc.BackgroundTransparency = 1
welcomeDesc.Text = "Explore three amazing zones:\n\n"
	.. "🧪 Periodic Table Lab - Discover all the elements!\n\n"
	.. "⚔️ Peloponnesian War Museum - Walk through ancient history!\n\n"
	.. "🍪 Gingerbread Trail - Adventure through the classic tale!\n\n"
	.. "Click elements, read exhibits, take quizzes, and earn Knowledge Points!"
welcomeDesc.TextColor3 = Color3.new(1, 1, 1)
welcomeDesc.TextScaled = true
welcomeDesc.TextWrapped = true
welcomeDesc.Font = Enum.Font.Gotham
welcomeDesc.ZIndex = 11
welcomeDesc.Parent = welcomeFrame

local welcomeBtn = Instance.new("TextButton")
welcomeBtn.Size = UDim2.new(0, 250, 0, 60)
welcomeBtn.Position = UDim2.new(0.5, -125, 0.78, 0)
welcomeBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
welcomeBtn.Text = "START EXPLORING!"
welcomeBtn.TextColor3 = Color3.new(1, 1, 1)
welcomeBtn.TextScaled = true
welcomeBtn.Font = Enum.Font.GothamBold
welcomeBtn.ZIndex = 11
welcomeBtn.Parent = welcomeFrame
makeRound(welcomeBtn, 14)

welcomeBtn.MouseButton1Click:Connect(function()
	TweenService:Create(welcomeFrame, TweenInfo.new(0.8), {BackgroundTransparency = 1}):Play()
	for _, child in ipairs(welcomeFrame:GetDescendants()) do
		if child:IsA("TextLabel") or child:IsA("TextButton") then
			TweenService:Create(child, TweenInfo.new(0.6), {TextTransparency = 1}):Play()
		end
	end
	task.delay(1, function()
		welcomeFrame:Destroy()
	end)
end)

---------------------------------------------------------------------------
-- REMOTE EVENT HANDLERS
---------------------------------------------------------------------------
UpdateScore.OnClientEvent:Connect(function(score)
	scoreLabel.Text = "Knowledge Points: " .. tostring(score)
	-- Flash effect
	local orig = scoreLabel.TextColor3
	scoreLabel.TextColor3 = Color3.fromRGB(255, 255, 0)
	TweenService:Create(scoreLabel, TweenInfo.new(0.5), {TextColor3 = orig}):Play()
end)

ShowNotification.OnClientEvent:Connect(function(text)
	showNotification(text)
end)

ShowElementInfo.OnClientEvent:Connect(function(data)
	elemNumber.Text = tostring(data.number)
	elemSymbol.Text = data.symbol
	elemName.Text = data.name
	elemCategory.Text = "Category: " .. data.category
	elemFact.Text = "💡 " .. data.fact
	tweenIn(elementPopup)
end)

ShowChapterInfo.OnClientEvent:Connect(function(data)
	local ch = data.chapter
	if data.type == "war" then
		chapTitle.Text = "Ch " .. data.index .. ": " .. ch.title .. " (" .. ch.year .. ")"
		chapBody.Text = ch.text
		chapStroke.Color = Color3.fromRGB(200, 50, 50)
	else
		chapTitle.Text = "Ch " .. data.index .. ": " .. ch.title
		chapBody.Text = ch.text
		chapStroke.Color = Color3.fromRGB(180, 120, 60)
	end
	tweenIn(chapterPopup)
end)

StartQuiz.OnClientEvent:Connect(function(data)
	quizFrame.Visible = true
	quizEndFrame.Visible = false
	resultLabel.Text = ""

	local typeNames = {
		elements = "PERIODIC TABLE",
		war = "PELOPONNESIAN WAR",
		gingerbread = "GINGERBREAD MAN",
	}
	quizHeader.Text = (typeNames[data.type] or "QUIZ") .. " QUIZ"
end)

QuizQuestion.OnClientEvent:Connect(function(data)
	quizFrame.Visible = true
	quizHeader.Text = quizHeader.Text:gsub("Question .+", "") .. "Question " .. data.questionNum .. "/" .. data.totalQuestions
	quizQuestion.Text = data.question
	resultLabel.Text = ""

	for i, btn in ipairs(answerButtons) do
		btn.Text = data.choices[i] or ""
		btn.Visible = (data.choices[i] ~= nil)
		btn.Active = true
		btn.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
	end
end)

QuizResult.OnClientEvent:Connect(function(data)
	if data.correct then
		resultLabel.Text = "✓ CORRECT! +10 pts"
		resultLabel.TextColor3 = Color3.fromRGB(80, 255, 80)
	else
		resultLabel.Text = "✗ Wrong! Answer: " .. data.correctText
		resultLabel.TextColor3 = Color3.fromRGB(255, 80, 80)
	end

	-- Highlight correct/wrong
	for i, btn in ipairs(answerButtons) do
		if i == data.correctAnswer then
			btn.BackgroundColor3 = Color3.fromRGB(40, 160, 40)
		elseif not data.correct then
			-- Leave wrong answers dimmed
			btn.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
		end
	end
end)

QuizEnd.OnClientEvent:Connect(function(data)
	quizFrame.Visible = false

	local grade = ""
	local ratio = data.correct / data.total
	if ratio == 1 then
		grade = "PERFECT SCORE! A+"
	elseif ratio >= 0.8 then
		grade = "EXCELLENT! A"
	elseif ratio >= 0.6 then
		grade = "GOOD JOB! B"
	elseif ratio >= 0.4 then
		grade = "NOT BAD! C"
	else
		grade = "KEEP STUDYING! D"
	end

	endScore.Text = string.format(
		"%s\n\nCorrect: %d / %d\nBonus Points: +%d\nTotal Score: %d",
		grade, data.correct, data.total, data.bonusPoints, data.totalScore
	)
	tweenIn(quizEndFrame)
end)

print("[ElementQuest] GUI loaded for " .. player.Name)
