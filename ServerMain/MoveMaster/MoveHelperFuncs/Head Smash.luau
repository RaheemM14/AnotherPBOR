
local m = require(script.Parent)

-- MOVE STYLE: Dash


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 30 -- per block
	local recoil = 5
	local speed = math.max(character.Humanoid.WalkSpeed+10, 60)
	local duration = 2 -- of the move itself
	local tilesPerSec = 30
	local tileLifetime = 1

	local increase = 0 -- ignore this its just for windup
	local speedLoss = 30
	local buffDuration = 0.5

	-- For visuals
	local intensity = 40

	-- Attack part properties
	local data1 = {
		Size = Vector3.new(14, 14, 14),
		Color = Color3.new(0.882353, 0.607843, 0.25098),
		Transparency = 0,
		Anchored = true
	}





	-- ATTACK ITSELF

	-- health boost (part 1)
	m.ChangeSpeed(character.Humanoid, -speedLoss)


	--character.Humanoid.MaxHealth += increase
	character.Humanoid.Health += increase

	local particles:ParticleEmitter = m.MakeParticlesByIntensity("Sparkles", Color3.new(0.533333, 0, 0), intensity)
	particles.Speed = NumberRange.new(20)
	particles.Parent = character.HumanoidRootPart

	task.wait(0.2)
	particles:Emit(25)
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
			character.Humanoid.Health -= recoil
			m.OnHitSquares(character, Color3.new(0.729412, 0.419608, 0.0705882))
		end)
		guy.Parent = workspace.AttackParts
		
		task.wait(timeBetweenTiles)
	end
	
	bv:Destroy()
end


return Use
