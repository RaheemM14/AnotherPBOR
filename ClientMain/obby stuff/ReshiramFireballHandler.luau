
local Debris = game:GetService("Debris")
local RunService = game:GetService("RunService")
local CollectionService = game:GetService("CollectionService")

local TAG = "FireballSpawner"

local fireballModel = game.ReplicatedStorage.ObbyItems.Fireball

local defaultFallSpeed = -50

local function spawnFireball(spawnPart, size, fallSpeed)
	if not game.Players.LocalPlayer.Character or
		(game.Players.LocalPlayer.Character:GetPivot().Position-spawnPart.Position).Magnitude>500 then
		return
	end
	
	local fireball = fireballModel:Clone()
	fireball.Parent = workspace

	local offset = Vector3.new(
		math.random() * size.X - size.X / 2,
		size.Y / 2,
		math.random() * size.Z - size.Z / 2
	)

	local part = fireball
	part.Anchored = false
	--part:SetNetworkOwner(nil)

	local spawnCFrame = spawnPart.CFrame * CFrame.new(offset)

	part.CFrame = spawnCFrame + Vector3.new(0, 0, 0)

	local att = Instance.new("Attachment", part)

	local lv = Instance.new("LinearVelocity")
	lv.Attachment0 = att
	if spawnPart.Name=="FireballSideways" then
		lv.VectorVelocity = Vector3.new(-fallSpeed, 0, 0)
	else
		lv.VectorVelocity = Vector3.new(0, -fallSpeed, 0)
	end
	lv.MaxForce = math.huge
	lv.Parent = part

	local av = Instance.new("AngularVelocity")
	av.Attachment0 = att
	av.AngularVelocity = Vector3.new(
		math.random(-8, 8),
		math.random(-8, 8),
		math.random(-8, 8)
	)
	av.MaxTorque = math.huge
	av.Parent = part

	-- Explosion
	local exploded = false
	local Players = game:GetService("Players")

	part.Touched:Connect(function(hit)
		if exploded then return end
		if not hit:IsA("BasePart") then return end
		if hit.Transparency > 0 then return end
		if hit.CanCollide == false then return end
		if hit:IsDescendantOf(fireball) then return end

		exploded = true

		local explosionPos = part.Position
		local BLAST_RADIUS = 15
		local DAMAGE = 75
		local KNOCKBACK_FORCE = 200

		-- Visual explosion
		local explosion = Instance.new("Explosion")
		explosion.Position = explosionPos
		explosion.BlastRadius = BLAST_RADIUS
		explosion.BlastPressure = 0
		explosion.DestroyJointRadiusPercent = 0
		explosion.Parent = workspace

		for _, plr in ipairs(Players:GetPlayers()) do
			local char = plr.Character
			local humanoid = char and char:FindFirstChildOfClass("Humanoid")
			local hrp = char and char:FindFirstChild("HumanoidRootPart")

			if humanoid and hrp then
				local offset = hrp.Position - explosionPos
				local distance = offset.Magnitude
				if distance <= 0 then continue end

				if distance <= BLAST_RADIUS then
					-- Damage
					humanoid:TakeDamage(DAMAGE)

					-- Direction + vertical lift
					local direction = (offset + Vector3.new(0, 4, 0)).Unit

					humanoid:ChangeState(Enum.HumanoidStateType.Physics)

					local knockVelocity =
						direction * KNOCKBACK_FORCE + Vector3.new(0, 40, 0)

					hrp.AssemblyLinearVelocity = knockVelocity

					task.delay(0.4, function()
						if humanoid then
							humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
						end
					end)
				end
			end
		end

		fireball:Destroy()
	end)

	Debris:AddItem(fireball, 15)
end

--local function setupSpawner(instance)
--	local spawnPart = instance
--	local size = spawnPart.Size
--	coroutine.wrap(function()
--		while true do
--			spawnFireball()
--			task.wait(0.5)
--		end
--	end)()
--end


--local function handleTagged(instance:Instance)
--	if instance:IsA("BasePart") then
--		setupSpinner(instance)
--	else
--		warn("The "..TAG.." tag was found on a non-BasePart: "..(instance:GetFullName()))
--	end
--end

--for _, instance in ipairs(CollectionService:GetTagged(TAG)) do
--	handleTagged(instance)
--end

local spawners = CollectionService:GetTagged(TAG)



local function waitEvent(event: RBXScriptSignal, timeout: number?): any
	local proxy = Instance.new("BindableEvent")
	timeout = timeout or 5 --5 seconds default timeout
	local connection, thread
	connection = event:Once(function(...)
		task.cancel(thread)
		proxy:Fire(true, ...)
	end)
	thread = task.delay(timeout, function()
		connection:Disconnect()
		proxy:Fire(false)
	end)
	--ensure all values get returned
	local data = {proxy.Event:Wait()}
	proxy:Destroy() --avoid memory leaks
	return table.unpack(data) --convert the data back to tuple
end



coroutine.wrap(function()
	while true do
		
		-- buffering until chunk is added, with 60s timeout just in case wonky stuff happens
		while game.ReplicatedStorage.ZoneThings.Chunks:FindFirstChild("ReshiramObby", false) do
			-- if new parent for the obby is workspace
			local newP = waitEvent(game.ReplicatedStorage.ZoneThings.Chunks:FindFirstChild("ReshiramObby", false).AncestryChanged, 300)
		end
		
		for i, spawner in spawners do
			spawnFireball(spawner, spawner.Size, spawner:GetAttribute("FallSpeed") or defaultFallSpeed)
		end
		task.wait(0.5)
	end
end)()

return nil
