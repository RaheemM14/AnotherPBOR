--[[
deciding text size


iphone:
absolute size is 292.825, 149.2
text size looks good at 27

ipad:
absolute size is 431.92, 288
text size looks good at 37

laptop:
absolute size is 601.705, 291.2
text size looks good at 37

xbox:
absolute size is 874.945, 416
text size looks good at 56

studio:
absolute size is 320.05, 179.6
text size looks good at 27

]]

if true then return nil end
------------------------- INITIALIZATION -------------------------

local TweenService = game:GetService("TweenService")
local TextService = game:GetService("TextService")

local plr = game.Players.LocalPlayer

local normalColor = Color3.new(0.172549, 0.254902, 0.317647)
local fadedColor = Color3.new(0.721569, 0.729412, 0.74902)
local barColors = {
	Neutral = Color3.fromRGB(81, 146, 214),
	Friendly = Color3.fromRGB(9, 179, 84),
	Enemy = Color3.fromRGB(255, 75, 75),
}
local font = Enum.Font.SourceSans

local dialogueFrame = plr.PlayerGui:WaitForChild("ScreenGui").ClassicDialogue
local portrait = dialogueFrame:WaitForChild("Portrait")
local portraitCamera = Instance.new("Camera", portrait)
local speechArrow = dialogueFrame:WaitForChild("SpeechBubbleArrow")
local dialogueBoxes = dialogueFrame:WaitForChild("DialogueBoxes")
local dialogueTemplate = dialogueBoxes:WaitForChild("DialogueTemplate")


local currentDialogues = {}
local currentPortraitModel = nil
local currentLayoutOrder = 0


local currentlyTalking = false -- acts as debounce so one interaction at a time


-- Functions

-- Decides the text size based on how big the frame is.
local function decideTextSize()
	return math.round(dialogueBoxes.AbsoluteSize.Y*0.1+7)
end

-- Resizes the specified text label depending on the message.
local function resizeForLineCount(dialogueBox, message, fontSize)
	local sizeAmount = TextService:GetTextSize(message,
		fontSize, font,
		Vector2.new(dialogueBox.Message.AbsoluteSize.X, 10000))
	local lineCount = math.round(sizeAmount.Y/fontSize)
	dialogueBox.Size = UDim2.new(1, 0, 0, 16+lineCount*fontSize)
end


-- Basically speaks a new dialogue.
local function makeNewDialogue(message:string, tone:string)
	if not tone then tone = "Neutral" end
	
	-- Create the dialogue
	local newDialogue = dialogueTemplate:Clone()
	newDialogue.Parent = dialogueBoxes

	-- Figure out the font size and color
	local fontSize = decideTextSize()
	newDialogue.Message.TextSize = fontSize
	newDialogue.Message.Text = message
	newDialogue.Message.TextColor3 = normalColor
	newDialogue.SideBar.BackgroundColor3 = barColors[tone]

	-- Figure out line count after wrapping
	resizeForLineCount(newDialogue, message, fontSize)
	
	-- Layout order control
	newDialogue.LayoutOrder = currentLayoutOrder
	currentLayoutOrder += 1

	-- Recolor the most recent dialogue
	if #currentDialogues>0 then
		currentDialogues[#currentDialogues].Message.TextColor3 = fadedColor
	end
	
	-- Make this dialogue visible
	newDialogue.Visible = true
	speechArrow.GroupTransparency = 0
	speechArrow.Visible = true
	
	
	table.insert(currentDialogues, newDialogue)
end


-- Loads the portrait for a dialogue interaction, then creates the first message.
local function beginInteraction(modelFocus:Model, message:string, tone:string)
	if currentlyTalking then return end
	currentlyTalking = true
	
	-- Load model into the portrait
	local newFocus = modelFocus:Clone()
	newFocus.Parent = portrait
	
	local focusPart = newFocus:FindFirstChild("Head") or newFocus.PrimaryPart
	portraitCamera.CFrame = focusPart.CFrame*
		CFrame.Angles(0, math.pi*7/6, 0)*
		CFrame.new(0,0,4)
	currentPortraitModel = newFocus
	
	-- Portrait fades in
	portrait.ImageTransparency = 1
	local portraitFadeIn = TweenService:Create(portrait,
		TweenInfo.new(0.5, Enum.EasingStyle.Linear),
		{ImageTransparency = 0}
	)
	portraitFadeIn:Play()
	dialogueFrame.Visible = true

	portraitFadeIn.Completed:Wait()
	
	-- Create first dialogue
	makeNewDialogue(message, tone)
end

-- Ends the current interaction.
local function endInteraction()
	if not currentlyTalking then return end
	
	-- Fade out all dialogues
	for i, dialogue in currentDialogues do
		if i==#currentDialogues then task.wait(1.5) end
		local fadeOut = TweenService:Create(dialogue,
			TweenInfo.new(1.5, Enum.EasingStyle.Linear),
			{GroupTransparency = 1})
		fadeOut:Play()
		fadeOut.Completed:Connect(function() dialogue:Destroy() end)
	end
	currentDialogues = {}
	TweenService:Create(speechArrow,
		TweenInfo.new(1.5, Enum.EasingStyle.Linear),
		{GroupTransparency = 1}):Play()
	
	task.wait(1)
	
	-- Fade out portrait
	local portraitFadeOut = TweenService:Create(portrait,
		TweenInfo.new(0.5, Enum.EasingStyle.Linear),
		{ImageTransparency = 1})
	portraitFadeOut:Play()
	portraitFadeOut.Completed:Wait()
	
	currentPortraitModel:Destroy()
	currentPortraitModel = nil
	
	currentlyTalking = false
end



speechArrow.Visible = false
dialogueTemplate.Visible = false
dialogueTemplate.Parent = nil
dialogueFrame.Visible = false
portraitCamera.CameraType = Enum.CameraType.Scriptable
portrait.CurrentCamera = portraitCamera


------------------------- CREATING DIALOGUES -------------------------


task.spawn(function()
	if true then return end
	
	
	
	task.wait(5)

	beginInteraction(game.ReplicatedStorage.Aggron, "yo what up", "Friendly")
	
	for i = 1, 1 do
		task.wait(3)
		makeNewDialogue("oh man i better build a house out of lightly weathered waxed cut cupper stairs or im cooked", "Enemy")
		task.wait(3)
		makeNewDialogue("oooh", "Neutral")
		task.wait(3)
		makeNewDialogue("broouuh", "Neutral")
	end
	
	beginInteraction(game.ReplicatedStorage.Altaria, "lalaa")

	endInteraction()
	
	task.wait(0.5)
	
	beginInteraction(game.ReplicatedStorage["Ancient Mew"], "abcdef")
	
	task.wait(5)
	
	beginInteraction(game.ReplicatedStorage.Accelgor, "oh ok")
	
	task.wait(200)
	endInteraction()
	
end)



plr.PlayerGui.BillboardGui.DialogueTemplate.Interact.Activated:Connect(function()
	plr.PlayerGui.BillboardGui.Enabled = false

	beginInteraction(game.ReplicatedStorage["Ancient Mew"], "Grains of truth. truth about grains")
	task.wait(3)
	makeNewDialogue("dog of wisdom")
	task.wait(3)
	makeNewDialogue("jarona!")
	task.wait(2)
	endInteraction()
	
	plr.PlayerGui.BillboardGui.Enabled = true
end)




return nil
