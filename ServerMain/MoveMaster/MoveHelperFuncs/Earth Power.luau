
local m = require(script.Parent)

-- MOVE STYLE: EarthPower


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 11
	local repeats = 70
	local speed = 100
	local delay = 1/60 -- between each projectile
	local lifetime = 10
	
	local spread = 25

	-- For visuals
	local intensity = 55

	-- Attack part properties
	local data1 = {
		Color = Color3.new(1, 0.482353, 0.137255),
		Size = Vector3.new(6.3,9,6.3),
		Material = "Neon",
	}




	-- ATTACK ITSELF
	local TweenService = game.TweenService

	local oldSpeed = character.Humanoid.WalkSpeed
	if oldSpeed~=0 then m.SetSpeed(character, 0) end
	
	

	-- Visuals
	local glow = m.MakeGlowByIntensity(Color3.new(1, 0.47451, 0.168627), intensity)
	glow.Parent = character.HumanoidRootPart
	local particle = m.MakeParticlesByIntensity("Fire", Color3.new(1, 0.772549, 0.0823529), intensity)
	particle.Parent = character.HumanoidRootPart
	
	
	-- shoot the rest of them
	for i = 1, repeats do

		-- Make parts
		local guy = m.MakePart("Ball", data1, lifetime)
		guy.CFrame = character:GetPivot()*
			CFrame.new(math.random()*spread-spread/2, -10, math.random()*spread-spread/2)


		-- Damage
		m.RegisterWeaponPart(character, {guy}, dmg, function(hit, hitChar)
			m.MakeExplosion(hit.Position)
			m.Flip(hitChar.HumanoidRootPart)
			hitChar:PivotTo(hitChar:GetPivot()*CFrame.new(0, 0.5, 0))
		end)

		-- rising and falling
		local path = Vector3.new(0, speed, 0)
		m.ApplyVelocity(guy, path)

		guy.Parent = workspace.AttackParts

		task.wait(delay)
	end

	glow:Destroy()
	particle:Destroy()
	if oldSpeed~=0 then m.SetSpeed(character, oldSpeed) end

end


return Use
