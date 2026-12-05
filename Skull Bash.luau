
local m = require(script.Parent)

-- MOVE STYLE: Dash


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 10 -- per block
	local speed = math.max(character.Humanoid.WalkSpeed+10, 40)
	local duration = 3 -- of the move itself
	local tilesPerSec = 12
	local tileLifetime = 1

	local increase = 15
	local speedLoss = 30
	local buffDuration = 1

	-- For visuals
	local intensity = 40

	-- Attack part properties
	local data1 = {
		Size = Vector3.new(14,14,14),
		Color = Color3.new(1, 1, 1),
		Transparency = 0.4,
		Anchored = true
	}





	-- ATTACK ITSELF

	-- health boost (part 1)
	m.ChangeSpeed(character.Humanoid, -speedLoss)


	character.Humanoid.MaxHealth += increase
	character.Humanoid.Health += increase

	local particles = m.MakeParticlesByIntensity("Sparkles", Color3.new(0.564706, 0.564706, 0.564706), intensity)
	particles.Rate *= 3
	particles.Parent = character.HumanoidRootPart

	task.wait(buffDuration)


	particles:Destroy()

	m.ChangeSpeed(character.Humanoid, speedLoss)
	
	
	-- dash (part 2)
	local TweenService = game:GetService("TweenService")
	local totalTiles = tilesPerSec*duration
	local timeBetweenTiles = 1/tilesPerSec
	
	-- dash setup
	local path = m.ForwardVector(character)*speed
	local bv = m.ApplyVelocity(character.HumanoidRootPart, path)[1]
	
	
	local partRotation = CFrame.lookAt(Vector3.zero, path).Rotation

	local endAt = tick()+duration
	while tick()<=endAt do
		-- Make parts
		local guy = m.MakePart("Block", data1, tileLifetime)
		guy.CFrame = CFrame.new(character:GetPivot().Position)*partRotation

		-- Visuals

		-- Damage
		m.RegisterWeaponPart(character, {guy}, dmg, function(hit, hitChar)
			m.MakeExplosion(hitChar:GetPivot().Position)
			m.Flip(hitChar)
		end)
		guy.Parent = workspace.AttackParts
		
		task.wait(timeBetweenTiles)
	end
	
	bv:Destroy()
end


return Use
