
local m = require(script.Parent)

-- MOVE STYLE: Dash


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 30 -- per block
	local recoil = 1
	local speed = 65
	local duration = 1.5 -- of the move itself
	local tilesPerSec = 30
	local tileLifetime = 1

	local increase = 0 -- ignore this its just for windup
	local speedLoss = 0
	local buffDuration = 0.5

	-- For visuals
	local intensity = 30

	-- Attack part properties
	local data1 = {
		Size = Vector3.new(10,10,10),
		--Color = Color3.new(0.882353, 0.607843, 0.25098),
		Transparency = 0.3,
		Anchored = true
	}
	local colors = {
		Color3.new(1, 1, 1),
		Color3.new(0.85098, 0.85098, 0.85098)
	}





	-- ATTACK ITSELF

	-- health boost (part 1)
	m.ChangeSpeed(character.Humanoid, -speedLoss)


	--character.Humanoid.MaxHealth += increase
	character.Humanoid.Health += increase


	task.wait(buffDuration)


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
		data1["Color"] = colors[math.random(1,#colors)]
		local guy = m.MakePart("Ball", data1, tileLifetime)
		guy.CFrame = CFrame.new(character:GetPivot().Position)*partRotation

		-- Visuals

		-- Damage
		m.RegisterWeaponPart(character, {guy}, dmg, function(hit, hitChar)
			m.MakeExplosion(hitChar:GetPivot().Position)
			m.Flip(hitChar)
			character.Humanoid.Health -= recoil
		end)
		guy.Parent = workspace.AttackParts
		
		task.wait(timeBetweenTiles)
	end
	
	bv:Destroy()
end


return Use
