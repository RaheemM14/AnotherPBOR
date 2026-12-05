local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")

local player = Players.LocalPlayer

local function createBoulder(spawnPoint)
	local boulder = Instance.new("Part")

	boulder.Name = "LocalBoulder"
	boulder.Parent = workspace

	boulder.Size = Vector3.new(18,18,18)
	boulder.Shape = Enum.PartType.Ball

	boulder.BrickColor = BrickColor.new("Dark orange")
	boulder.Material = Enum.Material.Slate

	boulder.Anchored = false
	boulder.Position = spawnPoint.Position

	boulder.CustomPhysicalProperties = PhysicalProperties.new(
		0.3, -- Density
		0.3, -- Friction
		0.5, -- Elasticity
		1,   -- FrictionWeight
		1    -- ElasticityWeight
	)

	return boulder
end

local function setupPuzzle(puzzle)
	local spawnPoint = puzzle:WaitForChild("SpawnPoint")
	local respawn = puzzle:WaitForChild("Respawn")
	local winCondition = puzzle:WaitForChild("WinCondition")

	local logicModule = require(puzzle:WaitForChild("PuzzleLogic"))

	local boulder = createBoulder(spawnPoint)

	local respawnDebounce = false
	local solved = false

	local function resetPuzzle()
		solved = false

		if not boulder.Parent then
			boulder = createBoulder(spawnPoint)
		else
			boulder.AssemblyLinearVelocity = Vector3.zero
			boulder.AssemblyAngularVelocity = Vector3.zero
			boulder.CFrame = spawnPoint.CFrame
		end
	end

	respawn.Touched:Connect(function(hit)
		if respawnDebounce then return end

		local character = player.Character
		if not character then return end

		if not hit:IsDescendantOf(character) then
			return
		end

		respawnDebounce = true

		resetPuzzle()

		task.wait(1)

		respawnDebounce = false
	end)

	winCondition.Touched:Connect(function(hit)
		if solved then return end
		if hit ~= boulder then return end

		solved = true

		if logicModule.OnPuzzleCompleted then
			logicModule.OnPuzzleCompleted(player)
		end
	end)

	local function connectCharacter(character)
		local humanoid = character:WaitForChild("Humanoid")

		humanoid.Died:Connect(function()
			resetPuzzle()

			if logicModule.OnPlayerDied then
				logicModule.OnPlayerDied(player)
			end
		end)
	end

	if player.Character then
		connectCharacter(player.Character)
	end

	player.CharacterAdded:Connect(connectCharacter)
end

coroutine.wrap(function()
	for _, puzzle in ipairs(CollectionService:GetTagged("BoulderPuzzle")) do
		setupPuzzle(puzzle)
	end

	CollectionService:GetInstanceAddedSignal("BoulderPuzzle"):Connect(setupPuzzle)
end)()

return nil