
-- Required Services --
local MonStats = require(script.Parent.MonStats)
local MoveMaster = require(script.Parent.MoveMaster)
local MorphModels = game.ServerStorage.MorphModels


-- Private variables --

local equivalents = {
	["Torso"] = "Chest",
	["Left Arm"] = "Arm2",
	["Right Arm"] = "Arm1",
	["Left Leg"] = "Leg2",
	["Right Leg"] = "Leg1"
}
local limbNames = {"Torso", "Left Arm", "Right Arm", "Left Leg", "Right Leg"}


-- Private functions --

local function EvolveAnim(targetCF:CFrame)
	local part = Instance.new("Part")
	part.CanCollide, part.Anchored, part.Massless, part.Size, part.Reflectance, part.Shape =
		false, true, true, Vector3.new(1,1,1), 1, Enum.PartType.Ball
	part.CFrame = targetCF
	part.Parent = workspace
	
	for i = 1, 8 do
		part.Size = Vector3.new(i, i, i)
		task.wait(0.1)
	end
	task.delay(1, function() part:Destroy() end)
end


-- Public functions --

local module = {}

module.Morph = function(plr:Player, target:string, isEvolution:boolean)
	------------------------------ MORPHING ------------------------------

	local char = plr.Character
	local initModel = MorphModels[target]
	local model = initModel:Clone()

	char.HumanoidRootPart.Anchored = true
	if isEvolution then EvolveAnim(char:GetPivot()) end
	
	if plr.Character.Humanoid.Health == 0 then -- you died during the anim lol
		char.HumanoidRootPart.Anchored = false
		model:Destroy()
		return
	end

	for i, limb in limbNames do
		-- where this limb's parts are stored
		if char:FindFirstChild(equivalents[limb]) then char[equivalents[limb]]:Destroy() end
		local limbDir = Instance.new("Model")
		limbDir.Name = equivalents[limb]
		limbDir.Parent = char

		-- set up our limb and the model's limb
		local myLimb = char[limb]
		myLimb.Transparency = 1
		local modelLimb = model[equivalents[limb]]

		-- neatly gets everything to line up
		modelLimb.PrimaryPart = modelLimb.Middle
		modelLimb:PivotTo(myLimb.CFrame)

		for j, piece in modelLimb:GetChildren() do
			-- weld the model limb to our limb
			local weld = Instance.new("WeldConstraint")
			weld.Part0, weld.Part1 = myLimb, piece
			weld.Parent = piece
			-- give the piece to us finally
			piece.Massless, piece.Anchored, piece.CanCollide = true, false, false
			piece.Parent = limbDir
		end


	end
	model:Destroy()

	char.Head.Transparency = 0.99
	char.HumanoidRootPart.Anchored = false
	
	
	-- remove accessories
	for i, child in char:GetChildren() do
		if child:IsA("Accessory") then
			child:Destroy()
		end
	end



	------------------------------ LOADING STATS ------------------------------
	local myStats = MonStats.MonStats[target]
	if not myStats then
		myStats = MonStats.MonStats["Default"]
		warn(target.." has no stats!")
	end

	local hum = char.Humanoid

	-- HP and Speed
	local hpDiff = hum.MaxHealth-hum.Health
	hum.MaxHealth = myStats["HP"]
	hum.Health = myStats["HP"]-hpDiff
	hum.WalkSpeed = myStats["Speed"]

	-- Giving moves (move functions are stored in MoveMaster)
	
	--local destroyThese = plr.Backpack:GetChildren()
	
	--for i, move in plr.Backpack:GetChildren() do
	--	move:Destroy()
	--end
	--for i, move in myStats["Moves"] do
	--	--if backpack:FindFirstChild(move) then
	--	--	table.remove(destroyThese, table.find(destroyThese, backpack[move]))
	--	--	continue
	--	--end

	--	-- Making the move tool
	--	local thisMove = Instance.new("Tool")
	--	thisMove.Name = move
	--	thisMove.RequiresHandle = false
	--	local uses = 0
	--	local lastUseAt = 0 -- for cooldown
	--	local equippedNow = false
	--	thisMove.Equipped:Connect(function(mouse)
	--		equippedNow = true
	--		local cdLeft = MoveMaster.Cooldowns[move] - (tick()-lastUseAt)
	--		if cdLeft <= 0 then
	--			mouse.Icon = "rbxassetid://8508980536"
	--		else
	--			mouse.Icon = "rbxassetid://109251560"
	--			--task.wait(cdLeft)
	--			--if equippedNow then
	--			--	mouse.Icon = "rbxassetid://8508980536"
	--			--end
	--		end
	--	end)
	--	thisMove.Unequipped:Connect(function()
	--		equippedNow = false
	--	end)
	--	thisMove.Activated:Connect(function()
	--		local cdLeft = MoveMaster.Cooldowns[move] - (tick()-lastUseAt)
	--		if cdLeft <= 0 then
	--			lastUseAt = tick()
	--			local aim = char:GetPivot().LookVector
	--			aim = Vector3.new(aim.X, 0, aim.Z)
	--			-- grrrrrrrrrr
	--			--local aim = CFrame.lookAt(char:GetPivot().Position, plr:GetMouse().Hit.Position)
	--			MoveMaster.Scripts[move](char, aim, uses)
	--			uses += 1
	--		end
	--	end)
	--	thisMove.Parent = backpack
	--end

	--for i, move in destroyThese do
	--	move:Destroy()
	--end
	
	return myStats
end


-- Code --

--task.wait(10)

--module.Morph(game.Players.Skit_y, "Chandelure")



return module