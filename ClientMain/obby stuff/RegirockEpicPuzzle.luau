
local epicPuzzle = game.ReplicatedStorage.ObbyItems.EpicPuzzleSegment
local plr = game.Players.LocalPlayer


local function createBoulder(spawnPoint)
	local boulder = Instance.new("Part")

	boulder.Name = "Boulder"
	boulder.Parent = workspace

	boulder.Size = Vector3.new(18,18,18)
	boulder.Shape = Enum.PartType.Ball

	boulder.BrickColor = BrickColor.new("Dark orange")
	boulder.Material = Enum.Material.Slate

	boulder.Anchored = false
	boulder.Position = spawnPoint.Position

	boulder.CustomPhysicalProperties = PhysicalProperties.new(
		0.05, -- Density THIS IS THE ONLY DIFFERENT PART
		0.3, -- Friction
		0.5, -- Elasticity
		1,   -- FrictionWeight
		1    -- ElasticityWeight
	)

	return boulder
end


local function setPartsTangible(parts, toBeTangible)
	local t = toBeTangible and 0 or 0.5
	for i, part in parts do
		part.Transparency = t
		part.CanCollide = toBeTangible
	end
end


-- pad setup
for i, pad:BasePart in epicPuzzle.Pads:GetChildren() do
	local padChildren = pad:GetChildren()
	setPartsTangible(padChildren, false)
	pad.Touched:Connect(function(hit)
		if hit.Name=="Boulder" then setPartsTangible(padChildren, true) end
	end)
	pad.TouchEnded:Connect(function(hit)
		if hit.Name=="Boulder" then setPartsTangible(padChildren, false) end
	end)
end


-- boulder respawning
local bouldersNow = {}
local spawnPoints = epicPuzzle.BoulderSpawns:GetChildren()
for i = 1, #spawnPoints do
	bouldersNow[i] = createBoulder(spawnPoints[i])
	bouldersNow[i].Parent = workspace
end
local debounce = false
epicPuzzle.RespawnPad.Touched:Connect(function(hit)
	if debounce then return end
	debounce = true
	if hit.Parent == plr.Character then
		for i = 1, #spawnPoints do
			if not bouldersNow[i] or not bouldersNow[i].Parent then bouldersNow[i] = createBoulder(spawnPoints[i]) end
			bouldersNow[i].AssemblyLinearVelocity = Vector3.zero
			bouldersNow[i].AssemblyAngularVelocity = Vector3.zero
			bouldersNow[i].CFrame = spawnPoints[i].CFrame
		end
	end
	debounce = false
end)





epicPuzzle.Parent = workspace


return nil