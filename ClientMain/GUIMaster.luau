

local plr = game.Players.LocalPlayer

local InputService = game:GetService("UserInputService")
local updateEvent = game.ReplicatedStorage.ClientDataUpdateEvent
local messagesEvent = game.ReplicatedStorage.MessagesEvent
local settingsFunc = game.ReplicatedStorage.UpdateSettingsFunction
local Stylization = require(game.ReplicatedStorage.Stylization)

local initMenu = game.ReplicatedStorage.SpawnMenu
local allMenu = initMenu:Clone() -- we copy this original menu



--------- SETUP ---------
local constantMenu = allMenu.ConstantInterface -- always on in the main game
local spawnMenu = allMenu.SpawningInterface -- always on in the lobby
local playingMenu = allMenu.PlayingInterface -- always on when roaming overworld
local obbyMenu = allMenu.ObbyInterface -- always on in obbies (not main game)
local settingsMenu = allMenu.SettingsInterface -- always on NO MATTER WHAT

local statsDisplay = constantMenu.StatsDisplay
local cooldownDisplay = constantMenu.FilledMoveCooldown.MoveCooldown
local inventoryDisplay = constantMenu.Inventory
local settingsDisplay = settingsMenu.SettingsMenu
local settingsDesc = settingsMenu.SettingsDescription
spawnMenu.Visible = false
playingMenu.Visible = false
obbyMenu.Visible = false
statsDisplay.Visible = false
settingsDisplay.Visible = false
settingsDesc.Visible = false
inventoryDisplay.Visible = false
spawnMenu.Spawns.Visible = false

local itemTemplate = inventoryDisplay.ItemTemplate
itemTemplate.Parent = nil
local stickerTemplate = settingsMenu.StickerTemplate
stickerTemplate.Visible = true
stickerTemplate.Parent = nil
--local teleportTemplate = settingsMenu.TeleportTemplate
--teleportTemplate.Visible = true
--teleportTemplate.Parent = nil


-- Simple toggle buttons
spawnMenu.ToggleDisplay.Activated:Connect(function()
	spawnMenu.MonSelectMenu.Visible = not spawnMenu.MonSelectMenu.Visible
	spawnMenu.ToggleDisplay.Message.Text = (spawnMenu.MonSelectMenu.Visible and "Close" or "Open").." Pokemon"
end)
playingMenu.EvolveDisplay.Activated:Connect(function()
	playingMenu.Evolutions.Visible = not playingMenu.Evolutions.Visible
end)
playingMenu.Shop.Activated:Connect(function()
	playingMenu.Shop.Text = "oo not added yet"
end)
constantMenu.InventoryToggle.Activated:Connect(function()
	inventoryDisplay.Visible = not inventoryDisplay.Visible
end)
settingsMenu.SettingsToggle.Activated:Connect(function()
	settingsDisplay.Visible = not settingsDisplay.Visible
	settingsDesc.Visible = false
end)
constantMenu.LeftMenu.Information.Activated:Connect(function()
	constantMenu.Information.Visible = not constantMenu.Information.Visible
end)
spawnMenu.EquippedSpawn.Activated:Connect(function()
	spawnMenu.Spawns.Visible = not spawnMenu.Spawns.Visible
end)

-- Less simple buttons but still pretty simple
constantMenu.LeftMenu.Roleplay.Activated:Connect(function()
	plr.Character.Humanoid.MaxHealth = 1000000
	plr.Character.Humanoid.Health = 1000000
	local sparkles = Instance.new("Sparkles")
	sparkles.Parent = plr.Character.HumanoidRootPart
	plr.Backpack:ClearAllChildren()
	-- might add more stuff
end)
local spawnSelectDebounce = false
for i, button in spawnMenu.Spawns:GetChildren() do
	if not button:IsA("TextButton") then continue end
	button.Activated:Connect(function()
		if spawnSelectDebounce then return end
		spawnSelectDebounce = true
		local updatedSpawn = settingsFunc:InvokeServer("SpawnArea", button.Name)
		if updatedSpawn then
			spawnMenu.EquippedSpawn.Text = "<font size='10'>Equipped Spawn:\n</font><font size='20'>"..button.Name.."</font>"
		end
		spawnSelectDebounce = false
	end)
end


local playerSpawned = true -- becomes true during gameplay; it's false to force us to load

local regionConnections = {} -- stores the mon button functions for regions
-- as monName = {true(playable)/false(locked), on-click function, unlock req display or nil}
-- also has the next and previous region buttons
-- as region..Next/PrevRegion = {nil, on-click function, nil}
local regionsUpdated = {} -- Kanto=true (etc) if its last update was after the last stat update

local myEXP = 0 -- client's copy of the exp, so that it can increase it for the display
local currentMoves = {} -- the moves the client has accounted for (i.e. these have buttons)

local profile, tempProfile


--------- MENU LOADING FUNCTIONS ---------


-- FUNCTIONS IN THE MAIN GAMEPLAY --
local function LoadPlayingMenu()
	playerSpawned = true

	-- load evolutions
	local evoFrame = playingMenu.Evolutions
	evoFrame.Visible = false
	local evolutions = Stylization.Evolutions[tempProfile.PlayingAs]

	-- clear old ones
	for i, child in evoFrame:GetChildren() do
		if child.Name~="EvoTemplate" then child:Destroy() end
	end

	-- make buttons for new ones
	if evolutions then
		playingMenu.EvolveDisplay.Visible = true
		local baseType = Stylization.DexTypes[tempProfile.PlayingAs]
		local debounce = false
		for i, evolution in evolutions do
			local evoMon = evolution.To
			local evoButton = evoFrame.EvoTemplate:Clone()
			evoButton.Name = evoMon
			evoButton.Position = UDim2.new(0.09*i, 8, 0.5, 0)

			-- the image is that of the mon
			if Stylization.DexImages[evoMon] then
				evoButton.MonImage.Image = Stylization.DexImages[evoMon]
			else
				evoButton.MonImage.Image = Stylization.DexImages.Placeholder
			end

			-- the color is that of the mon's type (try to highlight type differences)
			local evoType = Stylization.DexTypes[evoMon]
			local typeOfBG = nil
			if baseType[1]~=evoType[1] or baseType[2]==evoType[2] then
				typeOfBG = evoType[1]
			else
				typeOfBG = evoType[2]
			end
			evoButton.BackgroundColor3 = Stylization.TypeColorsByName[typeOfBG]

			-- the text depends on how you evolve (so that level evos are simpler)
			if evolution.Need=="Level" then
				evoButton.MonName.Text = evoMon.." ("..evolution.Quantity..")"
			else
				evoButton.MonName.Text = evoMon.." ("..evolution.Need.." x"..evolution.Quantity..")"
			end

			-- prepare on-click function
			evoButton.Activated:Connect(function()
				if debounce then return end
				debounce = true
				-- attempt to evolve into this mon
				local monStats = game.ReplicatedStorage.MorphingFunction:InvokeServer(evoMon, true)
				if monStats then
					tempProfile.PlayingAs = evoMon
					LoadPlayingMenu()
				else
					-- little red flash if we fail
					for i = 1, 2 do
						evoButton.MonName.TextColor3 = Color3.new(1,0,0)
						task.wait(0.15)
						evoButton.MonName.TextColor3 = Color3.new(1,1,1)
						task.wait(0.15)
					end
				end
				debounce = false
			end)

			evoButton.Visible = true
			evoButton.Parent = evoFrame
		end
	else
		playingMenu.EvolveDisplay.Visible = false
	end

	-- finally, make it visible
	playingMenu.Visible = true
end

local function LoadInventory()
	local itemDatas = Stylization.Inventory
	-- each element of Stylization.Inventory is
	-- {name, imageid, alwaysvisible}
	local curZIndex = 100
	for itemName, itemData in itemDatas do
		local itemButton = itemTemplate:Clone()
		itemButton.Name = itemName
		itemButton.ZIndex = curZIndex
		itemButton.Caption.Text = itemName
		itemButton.Picture.Image = itemData[1]
		itemButton.Amount.Text = "x0"
		itemButton.Picture.MouseEnter:Connect(function()
			itemButton.Caption.Visible = true
		end)
		itemButton.Picture.MouseLeave:Connect(function()
			itemButton.Caption.Visible = false
		end)
		curZIndex -= 1
		itemButton.Parent = inventoryDisplay
	end
end

local function UpdateInventory()
	-- this one runs every time the stats are updated
	-- so that it changes the amount
	for itemName, amount in profile.Inventory do
		local itemButton = inventoryDisplay:FindFirstChild(itemName)
		itemButton.Amount.Text = "x"..profile.Inventory[itemName]
		itemButton.Visible = Stylization.Inventory[itemName][3] or profile.Inventory[itemName]~=0
	end
end


-- FUNCTIONS IN THE LOBBY --
local function TransitionRegionOut(currentRegionGui)
	--for i, conn in regionConnections do conn:Disconnect() end
	spawnMenu.MonSelectMenu.Visible = false
	currentRegionGui.Visible = false
end

local function TransitionRegionIn(currentRegionGui)
	spawnMenu.MonSelectMenu.Visible = true
	currentRegionGui.Visible = true
end

local function LoadSpecificRegion(currentRegionNum)
	playingMenu.Visible = false

	-- initialization
	local selectMenu = spawnMenu.MonSelectMenu
	local unlockReqTemplate = spawnMenu.UnlockReqTemplate

	local debounce = false
	local currentRegionName = Stylization.RegionOrder[currentRegionNum]
	local currentRegionGui = selectMenu[currentRegionName]

	if not regionsUpdated[currentRegionName] then
		for i, monButton in currentRegionGui:GetChildren() do
			if not monButton:FindFirstChild("IsMonButton") then continue end

			-- Identify whether this mon is not unlocked or unlocked.
			local mon = monButton.Name

			monButton.Visible = true
			--print(tempProfile)
			if tempProfile.UnlockedMons[mon] then
				-- UNLOCKED: make it clickable to spawn in
				monButton.ImageButton.ImageColor3 = Color3.new(1,1,1)
				monButton.Grayer.Visible = false

				-- if there is no button function, or the button function is for "not unlocked"
				-- ([1]=false is to show that the function in [2] is for "not unlocked")
				if not regionConnections[mon] or regionConnections[mon][1]==false then
					-- for "not unlocked", [3] is the thing that shows up when you click it
					if regionConnections[mon] and regionConnections[mon][3] then
						regionConnections[mon][3]:Destroy()
					end

					regionConnections[mon] = {true, function()
						if debounce then return end
						debounce = true
						local thisMonStats = game.ReplicatedStorage.MorphingFunction:InvokeServer(mon)
						if thisMonStats then
							tempProfile.PlayingAs = mon
							tempProfile.BaseForm = mon
							TransitionRegionOut(currentRegionGui)
							spawnMenu.Visible = false
							LoadPlayingMenu()
						end
						debounce = false
					end, nil}
				end

			else
				-- NOT UNLOCKED: make it clickable to pop up unlock description
				monButton.ImageButton.ImageColor3 = Color3.new(0,0,0)
				monButton.Grayer.Visible = true
				--monButton.TextLabel.Text = "???"

				-- if there is no button function, or the button function is for "unlocked"
				-- ([1]=true is to show that the function in [2] is for "unlocked" aka playable)
				if not regionConnections[mon] or regionConnections[mon][1]==true then

					regionConnections[mon] = {false, function()
						-- Unlock requirement appears when you click
						local unlockReq = regionConnections[mon][3]
						if unlockReq then
							unlockReq.Visible = not unlockReq.Visible
						else
							-- It doesn't exist, so make one
							local unlock = Stylization.UnlockReqs[mon]
							if not unlock or (type(unlock)~="string" and type(unlock)~="table") then
								unlock = Stylization.UnlockReqs["Placeholder"]
							end

							unlockReq = unlockReqTemplate:Clone()
							unlockReq.Heading.Text = "To unlock "..mon..":"

							if type(unlock) == "string" then
								unlockReq.UnlockText.Size = UDim2.new(1, 0, 3, 0)
								unlockReq.UnlockText.Text = unlock
							else -- so type(unlock) == "table"
								unlockReq.UnlockText.Size = UDim2.new(1, 0, 1, 0)
								local yOffset = 1
								for mon, level in unlock do
									local thisUnlockReq = unlockReq.UnlockText:Clone()
									local mainType
									if Stylization.DexTypes[mon] and #Stylization.DexTypes[mon]>0 then
										mainType = Stylization.DexTypes[mon][1]
									else
										mainType = "None"
									end
									thisUnlockReq.Text = "Level "..level.." "..mon
									thisUnlockReq.Position = UDim2.new(0, 0, yOffset, 0)
									thisUnlockReq.BackgroundColor3 = Stylization.TypeColorsByName[mainType]
									thisUnlockReq.Parent = unlockReq
									yOffset+=1
								end
								unlockReq.UnlockText:Destroy()
							end

							unlockReq.Position = UDim2.new(
								monButton.Position.X.Scale+monButton.Size.X.Scale+0.01,
								0, monButton.Position.Y.Scale-0.03, 0)
							unlockReq.Visible = true
							unlockReq.Parent = currentRegionGui
							regionConnections[mon][3] = unlockReq
						end
					end, nil}
				end

			end
			-- this used to have monI that makes unlock check a double-pointer O(n) function
			-- but nah O(n^2) is better imo
		end
		regionsUpdated[currentRegionName] = true
	end
	-- finally, make it visible
	TransitionRegionIn(currentRegionGui)
end

local function LoadSpawnMenu()
	if playerSpawned==false then return end -- you reset in the menu
	playerSpawned = false

	local selectMenu = spawnMenu.MonSelectMenu

	local selectedRegion = 1
	selectMenu.Visible = false -- change to be the end result of TransitionRegionOut()
	LoadSpecificRegion(1)
	for i, region in selectMenu:GetChildren() do
		regionConnections[region.Name.."NextRegion"] = {nil, function()
			TransitionRegionOut(selectMenu[Stylization.RegionOrder[selectedRegion]])
			selectedRegion += 1
			if selectedRegion > #Stylization.RegionOrder then selectedRegion = 1 end -- failsafe
			LoadSpecificRegion(selectedRegion)
		end, nil}
		regionConnections[region.Name.."PrevRegion"] = {nil, function()
			TransitionRegionOut(selectMenu[Stylization.RegionOrder[selectedRegion]])
			selectedRegion -= 1
			if selectedRegion > #Stylization.RegionOrder then selectedRegion = 1 end -- failsafe
			LoadSpecificRegion(selectedRegion)
		end, nil}
	end

	spawnMenu.Visible = true
end


-- FUNCTIONS FOR STAT DISPLAY --
local function ActivateStatsDisplay()
	-- only needs to run once
	coroutine.wrap(function()
		while true do
			myEXP+=1
			statsDisplay.EXP.Text = "EXP: "..myEXP
			if tempProfile.BaseForm == "" or not profile.MonLevels[tempProfile.BaseForm] then
				statsDisplay.MonLevel.Text = "Level: ..."
			else
				statsDisplay.MonLevel.Text = "Level: "..profile.MonLevels[tempProfile.BaseForm]
			end
			statsDisplay.PlayerLevel.Text = "Player Level: "..profile.PlayerLevel
			task.wait(1)
		end
	end)()
end

local function CharacterStatsDisplay()
	-- reruns each time the character is made
	local hum:Humanoid = plr.Character.Humanoid
	statsDisplay.Health.Text = "HP: "..hum.Health
	statsDisplay.Speed.Text = "Speed: "..hum.WalkSpeed
	hum.Changed:Connect(function(property)
		if property=="Health" then
			statsDisplay.Health.Text = "HP: "..hum.Health
		elseif property=="WalkSpeed" then
			statsDisplay.Speed.Text = "SPD: "..hum.WalkSpeed
		end
	end)
end


-- FUNCTION FOR SETTINGS DISPLAY --

--local settingsInfo = {
--	MouseAimSetting = {
--		Stat = "ForwardAimOnly",
--		WhatCheckedMeans = false,
--		Description = [[When enabled, aims some attacks using the mouse. These attacks fly toward the mouse, and in some cases are positioned where the mouse is.
--When disabled, attacks will always fly forward. For those appearing at the mouse's position, they spawn 80 studs in front of you.]]
--	},
--	ObbyLeaveSetting = {
--		Stat = "ForwardAimOnly",
--		WhatCheckedMeans = false,
--		Description = [[When enabled, aims some attacks using the mouse. These attacks fly toward the mouse, and in some cases are positioned where the mouse is.
--When disabled, attacks will always fly forward. For those appearing at the mouse's position, they spawn 80 studs in front of you.]]
--	},
--}
local settingsDescs = {
	MouseAimSetting = [[When enabled, aims some attacks using the mouse. These attacks fly toward the mouse, and in some cases are positioned where the mouse is.
When disabled, attacks will always fly forward. For those appearing at the mouse's position, they spawn 80 studs in front of you.]],
	ObbyLeaveSetting = [[When clicked, you will exit the obby you are currently in, and return to the main game. (Note that currently, checkpoints do not save.)]],
	AdminObbySetting = [[Type the name of an obby and press Enter to go to it.]],
	AdminCheckpointSetting = [[Type the name of a checkpoint in the current obby and press Enter to go to it.]]
}
local checkImage = "rbxassetid://6594749870"

local function LoadSettings()
	-- Description display functions
	for i, setting:Frame in settingsDisplay:GetChildren() do
		if not setting:IsA("Frame") then continue end
		setting.MouseEnter:Connect(function()
			settingsDesc.Text = settingsDescs[setting.Name]
			settingsDesc.Visible = true
		end)
		setting.MouseLeave:Connect(function()
			settingsDesc.Visible = false
		end)
	end
	
	-- Button click functions
	settingsDisplay.MouseAimSetting.Check.Activated:Connect(function()
		-- for the mouse aim setting:
		-- check means ForwardAimOnly is false
		-- therefore, check means you aim with your mouse, no check means forward
		local currentVal = profile.ForwardAimOnly
		local didUpdate = settingsFunc:InvokeServer("ForwardAimOnly", not currentVal)
		if didUpdate then
			currentVal = not currentVal
			if currentVal==false then
				settingsDisplay.MouseAimSetting.Check.Image = checkImage
			else
				settingsDisplay.MouseAimSetting.Check.Image = ""
			end
		end
	end)
	settingsDisplay.ObbyLeaveSetting.Check.Activated:Connect(function()
		-- for the obby leave setting:
		-- it is an escape rope you click on to set your obby to "None"
		local didUpdate = settingsFunc:InvokeServer("CurrentObby", "None")
	end)
	
	if plr.Name=="SkarlitRibbons" or plr.Name=="AlpacaLord200" then
		settingsDisplay.AdminObbySetting.TextBox.FocusLost:Connect(function(submitted)
			if submitted then
				local didUpdate = settingsFunc:InvokeServer("CurrentObby",
					settingsDisplay.AdminObbySetting.TextBox.Text)
			end
		end)
		settingsDisplay.AdminCheckpointSetting.TextBox.FocusLost:Connect(function(submitted)
			if submitted then
				local didUpdate = settingsFunc:InvokeServer("Checkpoint",
					settingsDisplay.AdminCheckpointSetting.TextBox.Text)
			end
		end)
	else
		settingsDisplay.AdminObbySetting:Destroy()
		settingsDisplay.AdminCheckpointSetting:Destroy()
	end
end


-- FUNCTION FOR INPUT PROCESSING --
local function ProcessUserInputs(input:InputObject, alreadyProcessed)

	if playerSpawned then
		-- Gameplay inputs
		-- maybe gonna add moves later
	else
		-- Lobby inputs

		if (input.UserInputType == Enum.UserInputType.MouseButton1
			or input.UserInputType == Enum.UserInputType.Touch)
			and spawnMenu.MonSelectMenu.Visible then

			-- IN THE MON SELECT MENU; try to determine which mon is being clicked on
			-- initialize
			local clickPos = input.Position
			local selectMenu = spawnMenu.MonSelectMenu
			local curRegion = nil
			local selectedMonName = nil

			-- Step 1: Determine the region
			for i, region in selectMenu:GetChildren() do
				if region.Visible then
					curRegion = region
					break
				end
			end
			if not curRegion then return end

			-- Step 2: Check if it's the next/previous buttons of that region
			do
				local cButton:TextButton
				local pos, size -- imma assume the anchor is 0,0
				cButton = curRegion["NextRegion"]
				pos, size = cButton.AbsolutePosition, cButton.AbsoluteSize
				if cButton.Visible and
					clickPos.X>=pos.X and clickPos.X<=pos.X+size.X and
					clickPos.Y>=pos.Y and clickPos.Y<=pos.Y+size.Y then
					-- it was the next region button
					regionConnections[curRegion.Name.."NextRegion"][2]()
					return
				end
				cButton = curRegion["PrevRegion"]
				pos, size = cButton.AbsolutePosition, cButton.AbsoluteSize
				if cButton.Visible and
					clickPos.X>=pos.X and clickPos.X<=pos.X+size.X and
					clickPos.Y>=pos.Y and clickPos.Y<=pos.Y+size.Y then
					-- it was the prev region button
					regionConnections[curRegion.Name.."PrevRegion"][2]()
					return
				end
			end

			-- Step 3: Loop through the mons in that region
			for i, monButton in curRegion:GetChildren() do
				if not monButton:FindFirstChild("IsMonButton") then continue end
				-- hitbox logic to see if it's overlapping with this button
				local monButtonI = monButton.ImageButton
				local pos, size, anchor =
					monButtonI.AbsolutePosition, monButtonI.AbsoluteSize, monButtonI.AnchorPoint
				if clickPos.X>=pos.X-size.X*(anchor.X) and
					clickPos.X<=pos.X+size.X*(1-anchor.X) and
					clickPos.Y>=pos.Y-size.Y*(anchor.Y) and
					clickPos.Y<=pos.Y+size.Y*(1-anchor.Y) then
					selectedMonName = monButton.Name
					break
				end
			end
			if not selectedMonName then return end

			-- Step 3: Run the function for that button
			regionConnections[selectedMonName][2]()
		end
	end
end


-- hitscan
local function hitScanAttack(distance:number, thickness:number)
	local rayParams = RaycastParams.new()
	rayParams.FilterType = Enum.RaycastFilterType.Exclude
	rayParams.FilterDescendantsInstances = {plr.Character, workspace.AttackParts}
	rayParams.RespectCanCollide = true
	
	local origin = plr.Character.HumanoidRootPart.CFrame
	local direction = (plr:GetMouse().Hit.Position - plr.Character.HumanoidRootPart.Position).Unit*distance

	local raycastResults = {}
	local gap = 1 -- distance between each raycast
	-- do raycasts in a 2d array formation
	-- this loop thing seems really weird but it ensures we do raycasts for every point
	-- inclusive of the end of the range
	-- (ok ngl i shoudl have just used nested for loops and accepted not including the end
	--  of the range)
	local xOffset = -thickness/2
	local endXLoop = false
	while not endXLoop do

		if xOffset>=thickness/2 then
			endXLoop = true
		end
		
		local yOffset = -thickness/2
		local endYLoop = false
		while not endYLoop do
			
			if yOffset>=thickness/2 then
				endYLoop = true
			end
			
			local bruh = Instance.new("Part")
			bruh.Anchored, bruh.CanCollide = true, false
			bruh.Size = Vector3.new(0.1,0.1,distance)
			bruh.BrickColor = BrickColor.Random()
			local abcdefg = (origin * CFrame.new(xOffset, yOffset, 0)).Position
			bruh.CFrame = CFrame.lookAt(abcdefg+direction/2, abcdefg+direction)
			game.Debris:AddItem(bruh, 1) -- make it 30 during testing
			bruh.Parent = workspace
			
			local thisRayResult = workspace:Raycast((origin * CFrame.new(xOffset, yOffset, 0)).Position, direction, rayParams)
			while thisRayResult and thisRayResult.Instance.Parent:FindFirstChild("Humanoid") do
				--print(rayParams.FilterDescendantsInstances,"shouidl get",thisRayResult.Instance.Parent.Name)
				table.insert(raycastResults, thisRayResult.Instance)
				local a = rayParams.FilterDescendantsInstances
				table.insert(a, thisRayResult.Instance.Parent)
				rayParams.FilterDescendantsInstances = a
				thisRayResult = workspace:Raycast((origin * CFrame.new(xOffset, yOffset, 0)).Position, direction, rayParams)
			end
			
			yOffset+=gap
			if yOffset>=thickness/2 then
				yOffset=thickness/2
			end
		end
		xOffset+=gap
		if xOffset>=thickness/2 then
			xOffset=thickness/2
			endXLoop = true
		end
	end
	
	return raycastResults
end

-- moves are stored like ["Ember"] = {Slot = 1, LastUsedAt = DateTime.now().UnixTimestampMillis/1000, Cooldown = 8, Function = func}
local function UpdateMoveset()
	local backpack = plr.Backpack -- rn they are just items
	local mouse = plr:GetMouse()

	-- Clean up current moves (iterate right to left)
	local alreadyHave = {}
	for i = #currentMoves, 1, -1 do
		local curMove = currentMoves[i]

		if not tempProfile.Moveset[curMove] then
			-- Delete this move (get rid of it from the array and delete its button)
			table.remove(currentMoves, i)
			if backpack:FindFirstChild(curMove) then
				backpack[curMove]:Destroy()
			end
		end
		alreadyHave[curMove] = true
	end

	-- Create buttons for new moves
	local debounce = false
	local curCDTween:Tween = nil
	for moveName, data in tempProfile.Moveset do
		if alreadyHave[moveName] then continue end -- sad but it has to be this way :(
		table.insert(currentMoves, moveName)

		local thisMove = Instance.new("Tool")
		thisMove.Name = moveName
		thisMove.RequiresHandle = false
		local equippedNow = false

		thisMove.Equipped:Connect(function(mouse)
			--print("move equip "..moveName)
			equippedNow = true
			local cdLeft = tempProfile.Moveset[moveName].Cooldown -
				(DateTime.now().UnixTimestampMillis/1000 - tempProfile.Moveset[moveName].LastUsedAt)
			--print(timeDiff.." | "..(DateTime.now().UnixTimestampMillis/1000).." | "..(timeDiff-DateTime.now().UnixTimestampMillis/1000))
			--print("cooldown left for "..plr.Name.." on "..moveName.." (equipped at "..(os.clock())..": "..cdLeft)
			if cdLeft <= 0 then
				mouse.Icon = "rbxassetid://74817248694132"
			else
				if curCDTween then curCDTween:Pause() curCDTween:Destroy() end -- or cancel idk
				cooldownDisplay.Size = UDim2.new(cdLeft/tempProfile.Moveset[moveName].Cooldown, 0, 1, 0)
				curCDTween = game.TweenService:Create(cooldownDisplay, TweenInfo.new(cdLeft,
					Enum.EasingStyle.Linear), {Size = UDim2.new(0, 0, 1, 0)})
				curCDTween:Play()
				mouse.Icon = "rbxassetid://72644768299696"
				task.wait(cdLeft)
				if curCDTween then -- no need to check equippedNow, it must be true
					mouse.Icon = "rbxassetid://74817248694132"
				end
			end
		end)
		thisMove.Unequipped:Connect(function()
			--print("move unequip "..moveName)
			if curCDTween then curCDTween:Pause() curCDTween:Destroy() end -- or cancel idk
			cooldownDisplay.Size = UDim2.new(0, 0, 1, 0)
			equippedNow = false
		end)

		thisMove.Activated:Connect(function()
			--print("move use "..moveName)
			if debounce then return end
			debounce = true
			local cdLeft = tempProfile.Moveset[moveName].Cooldown -
				(DateTime.now().UnixTimestampMillis/1000 - tempProfile.Moveset[moveName].LastUsedAt)
			if cdLeft <= 0 then
				local ogUses = tempProfile.Moveset[moveName].Uses -- just to prevent a desync

				local aim = mouse.Hit.LookVector -- aim is the clicked position
				local charAim = plr.Character:GetPivot().LookVector -- charAim is directly forward (likely wont be used)
				charAim = Vector3.new(charAim.X, 0, charAim.Z).Unit
				-- special handling for hitscan moves
				local hitscanResult
				if thisMove.Name=="Snipe Shot" then
					hitscanResult = {
						MousePos = plr:GetMouse().Hit.Position,
						RaycastResults = hitScanAttack(200, 5)
					}
				end
				local result = game.ReplicatedStorage.UsingMoveFunction
					:InvokeServer(moveName, aim, charAim, DateTime.now().UnixTimestampMillis/1000, hitscanResult)
				-- so suspenseful!

				if result then
					--print("move use worked "..moveName)
					--print(tempProfile.Moveset)
					tempProfile.Moveset[moveName].Uses = ogUses+1
					tempProfile.Moveset[moveName].LastUsedAt = DateTime.now().UnixTimestampMillis/1000

					-- Reload bar
					if curCDTween then curCDTween:Pause() end -- or cancel idk
					cooldownDisplay.Size = UDim2.new(1, 0, 1, 0)
					curCDTween = game.TweenService:Create(cooldownDisplay, TweenInfo.new(
						tempProfile.Moveset[moveName].Cooldown, Enum.EasingStyle.Linear),
						{Size = UDim2.new(0, 0, 1, 0)})
					curCDTween:Play()

					-- Mouse icon
					mouse.Icon = "rbxassetid://72644768299696"
					task.delay(tempProfile.Moveset[moveName].Cooldown, function()
						if curCDTween then -- no need to check equippedNow, it must be true
							mouse.Icon = "rbxassetid://74817248694132"
						end
					end)
				end
			end
			debounce = false
		end)

		thisMove.Parent = backpack
	end
end




--------- CALLING THE FUNCTIONS ---------

LoadInventory()
LoadSettings()

-- initialize our copy of the stats by doing this:
-- update our stats automatically when the server does SetStat
updateEvent.OnClientEvent:Connect(function(newProfile, newTempProfile)
	profile, tempProfile = newProfile, newTempProfile
	myEXP = profile.EXP -- cuz gaining exp on the server doesnt trigger this event, so we keep a copy
	regionsUpdated = {} -- empty it because no region is trustworthy now
	UpdateInventory() -- update the amount of every item in inventory
	UpdateMoveset() -- update the moveset because it's outdated now
	
	if tempProfile.CurrentObby~="None" then
		playerSpawned = true
		obbyMenu.Visible = true
		constantMenu.Visible = false
		playingMenu.Visible = false
		spawnMenu.Visible = false
		settingsMenu.Visible = true
	else
		obbyMenu.Visible = false
		constantMenu.Visible = true
		settingsMenu.Visible = true
	end
end)
updateEvent:FireServer(plr) -- and we immediately request the server to update our stats now
repeat task.wait() until profile~=nil

-- received messages
messagesEvent.OnClientEvent:Connect(function(messageType, ...)
	local args = {...}
	if messageType=="Sticker" then
		-- args={pokemonname, message}
		local thisMessage = stickerTemplate:Clone()
		thisMessage.Picture.Image = Stylization.DexImages[args[1]]
		thisMessage.Message.Text = args[2]
		thisMessage.Parent = settingsMenu
		task.wait(5)
		thisMessage:Destroy()
	elseif messageType=="ObbyUnlock" then
		-- args={pokemonname} (so far, anyway)
		local thisMessage = stickerTemplate:Clone()
		thisMessage.Picture.Image = Stylization.DexImages[args[1]]
		thisMessage.Message.Text = args[2]
		thisMessage.Parent = settingsMenu
		task.wait(5)
		thisMessage:Destroy()
	elseif messageType=="JoinObby" then
		-- args={obbyname, author, thumbnail, cframe}
		require(script.Parent.OldLoading).FakeTeleport(args[1], args[2], args[3], args[4])
	end
end)


ActivateStatsDisplay() -- only needs to run once
if not plr.Character then plr.CharacterAdded:Wait() end
CharacterStatsDisplay() -- needs to run every time the character is made
LoadSpawnMenu() -- also needs to run every time


plr.CharacterAdded:Connect(function()
	plr.Character:WaitForChild("Humanoid")
	CharacterStatsDisplay()
	LoadSpawnMenu()
end)

InputService.InputBegan:Connect(ProcessUserInputs)


statsDisplay.Visible = true

allMenu.Parent = plr.PlayerGui
allMenu.Enabled = true







-- ok this part really has nothing relating to the stuff above but im just gonna put it here
-- instead of making a new script cuz lets be real you dont need a whole new script for this
local mouseAimFunc = game.ReplicatedStorage.MouseAimFunction
mouseAimFunc.OnClientInvoke = function() return {plr:GetMouse().Hit.LookVector, plr:GetMouse().Hit.Position} end


return nil