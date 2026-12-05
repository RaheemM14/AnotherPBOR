
local m = require(script.Parent)

-- MOVE STYLE: EarthPower


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 0
	local repeats = 20
	local speed = 100
	local delay = 0.2 -- between each projectile
	local lifetime = 10
	
	local spread = 8

	-- For visuals
	local intensity = 10

	-- Attack part properties
	local data1 = {
		Color = Color3.new(0, 0.235294, 1),
		Size = Vector3.new(1,1,1)
	}




	-- ATTACK ITSELF
	local TweenService = game.TweenService

	--local oldSpeed = character.Humanoid.WalkSpeed
	--if oldSpeed~=0 then m.SetSpeed(character, 0) end
	
	

	-- Visuals
	local glow = m.MakeGlowByIntensity(Color3.new(0.329412, 0.341176, 1), intensity)
	glow.Parent = character.HumanoidRootPart
	--local particle = m.MakeParticlesByIntensity("Fire", Color3.new(1, 0.772549, 0.0823529), intensity)
	--particle.Parent = character.HumanoidRootPart
	
	
	-- shoot the rest of them
	for i = 1, repeats do
		
		m.OnHitSquares(character, Color3.new(0, 0.101961, 1), 1, 1, nil, 12)

		-- Make parts
		local guy = m.MakePart("Ball", data1, lifetime)
		guy.CFrame = character:GetPivot()*
			CFrame.new(math.random()*spread-spread/2, -10, math.random()*spread-spread/2)


		-- Damage
		m.RegisterWeaponPart(character, {guy}, dmg, function(hit, hitChar)
			hitChar:PivotTo(hitChar:GetPivot()*CFrame.new(0, 0.5, 0))
			hitChar.Humanoid.Sit = true
		end)

		-- rising and falling
		local path = Vector3.new(0, speed, 0)
		m.ApplyVelocity(guy, path)

		guy.Parent = workspace.AttackParts

		task.wait(delay)
	end

	glow:Destroy()
	--particle:Destroy()
	--if oldSpeed~=0 then m.SetSpeed(character, oldSpeed) end

end


return Use
