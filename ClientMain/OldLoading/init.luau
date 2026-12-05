
--local Players = game.Players

--local player = Players.LocalPlayer
--local char = player.Character or player.CharacterAdded:Wait()
--local hum:Humanoid = game.Players.LocalPlayer.Character:WaitForChild("Humanoid")
--script.Parent.TopBarFrame.Username.Text = player.Name




-- Lighting (best to do this manually):
-- Set Lighting.PrioritizeLightingQuality to false.
-- Optionally, add a ColorCorrectionEffect and set Contrast to -0.1.



-- Backpack
-- open: rbxassetid://18474505724
-- closed: rbxassetid://18474502697

-- chat
-- open: rbxassetid://76785383245448
-- closed: rbxassetid://103749514199551

-- hamburger
-- open: rbxassetid://85680627193930
-- closed: rbxassetid://120197912469593





local plr = game.Players.LocalPlayer

local teleportTemplate = script.TeleportTemplate -- move it somewhere good

-- DO CTRL F "game:IsLoaded()" AND REPLACE IT WITH YOUR CONDITION FOR PROPERLY LOADING




-- Fake loading screen

local function fakeTeleport(title:string, author:string, image:string, goalCF:CFrame, doFakeLagAndSky:boolean)

	local lagTime = 4
	local fakeSkyTime = 7
	local loadScreenFadeoutTime = 0.7


	-- initialize fake join screen
	local teleportMessage = teleportTemplate:Clone()	
	local onTopGui = Instance.new("ScreenGui")
	onTopGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling -- strangely, the fade out doesn't work without this
	onTopGui.IgnoreGuiInset = true
	onTopGui.DisplayOrder = 10000000
	onTopGui.ResetOnSpawn = false
	teleportMessage.Size = UDim2.new(1,0,1,0)
	teleportMessage.Title.Text = title
	teleportMessage.Author.Text = "By "..author
	teleportMessage.Thumbnail.Image = image
	teleportMessage.ZIndex = 9999999999
	teleportMessage.Parent = onTopGui
	onTopGui.Parent = plr.PlayerGui

	--if true then return end


	if doFakeLagAndSky then
		task.wait(2) -- fake loading

		teleportMessage.Visible = false
		teleportMessage.FakeSky.Visible = true

		-- create artifical lag
		local endLagAt = tick()+lagTime
		while tick()<endLagAt do
		end
		-- clear other guis
		game.StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false)
		game.UserInputService.MouseIconEnabled = false

		-- create fake loading sky
		teleportMessage.Visible = true
		task.wait(2)
		endLagAt = tick()+fakeSkyTime
		while tick()<endLagAt do
		end
		---- good time to teleport the camera
		local camera = workspace.CurrentCamera
		camera.CameraType = Enum.CameraType.Scriptable
		camera.CFrame = goalCF
		-- btw i handle the teleportation of the character on the server in my game so uhh i guess you can do
		-- that as well
		-- or just put this on the load character part inside the 50 for loop
		-- plr.Character:PivotTo(goalCF)

		teleportMessage.FakeSky.Visible = false
	else
		-- clear other guis
		game.StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false)
		game.UserInputService.MouseIconEnabled = false
		
		teleportMessage.FakeSky.Visible = false
		teleportMessage.Visible = true
	end
	

	

	-- create fake loading screen
	local logoSpin = game.TweenService:Create(teleportMessage.Logo,
		TweenInfo.new(2, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
		{Rotation = 375})
	logoSpin.Completed:Connect(function()
		if not teleportMessage or not teleportMessage:FindFirstChild("Logo") then return end
		teleportMessage.Logo.Rotation = 15
		logoSpin:Play()
	end)
	logoSpin:Play()
	task.wait(2)
	while not game:IsLoaded() do -- REPLACE THIS WITH WHATEVER IS THE NECESSARY THING TO LOAD
		task.wait()
	end
	task.wait(1.5)

	-- load character
	if not plr.Character then plr.CharacterAdded:Wait() end
	local camera = workspace.CurrentCamera
	while not camera do camera = workspace.CurrentCamera task.wait() end
	camera.CameraType = Enum.CameraType.Custom
	for i = 1, 50 do
		camera.CameraSubject = plr.Character
		task.wait(1/60)
	end

	-- fade out fake loading screen
	local fadeOut = game.TweenService:Create(teleportMessage,
		TweenInfo.new(loadScreenFadeoutTime, Enum.EasingStyle.Linear),
		{GroupTransparency = 1})
	fadeOut:Play()
	fadeOut.Completed:Wait()
	logoSpin:Cancel()

	-- return guis to normal
	game.StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, true)
	game.UserInputService.MouseIconEnabled = true
	onTopGui:Destroy()
end




teleportTemplate:WaitForChild("FakeSky")
teleportTemplate:WaitForChild("Title")
teleportTemplate:WaitForChild("Author")
teleportTemplate:WaitForChild("Logo")
game.StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, false)
game.StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false)
game.StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Health, false)
game.ReplicatedFirst:RemoveDefaultLoadingScreen()

local title = "Another Pokemon Battle or RPG"
local creator = "CombativeInfernape"
local thumbnail = "rbxassetid://115611384374899"
fakeTeleport(title, creator, thumbnail, CFrame.new(0,0,0), false)





-- In case you perform other fake teleports (feel free to delete this part)
--local debounce = false
--game.ReplicatedStorage.TeleportEvent.OnClientEvent:Connect(function(title, author, thumbnail, goalCF)
--	if debounce then return end
--	debounce = true

--	if not title then title = "Mystical Power Plant" end
--	if not author then author = "Aerixuna" end
--	if not thumbnail then thumbnail = "rbxassetid://115611384374899" end
--	if not goalCF then goalCF = plr.Character:GetPivot() end
--	fakeTeleport(title, author, thumbnail, goalCF, true)

--	debounce = false
--end)







-- Require other modules

local allGui = game.ReplicatedStorage.OldLookGui
allGui.Parent = game.Players.LocalPlayer.PlayerGui



for i, guy in script:GetChildren() do
	if not guy:IsA("ModuleScript") then continue end
	print(guy)
	require(guy)
end


game.ContentProvider:PreloadAsync({script.TeleportTemplate.FakeSky.Image})


--game.StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, true)


local debounce = false
return {
	FakeTeleport = function(title, author, thumbnail, goalCF)
		if debounce then return end
		debounce = true

		if not title then title = "Mystical Power Plant" end
		if not author then author = "Aerixuna" end
		if not thumbnail then thumbnail = "rbxassetid://115611384374899" end
		if not goalCF then goalCF = plr.Character:GetPivot() end
		
		fakeTeleport(title, author, thumbnail, goalCF, true)

		debounce = false
	end,
}