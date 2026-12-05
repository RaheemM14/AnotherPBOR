
local m = require(script.Parent)

-- MOVE STYLE: OneProjectile


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 15
	local repeats = math.random(5,10)
	local speed = 80
	local delay = 0.08 -- time between each
	local lifetime = 30

	-- For visuals
	local intensity = 8

	-- Attack part properties
	local data1 = {
		AssetName = "Cone",
		Color = Color3.new(0.937255, 1, 0.937255),
		Size = Vector3.new(3,5,3)
	}
	local rotateBy = CFrame.Angles(-math.pi/2, 0, 0)





	-- ATTACK ITSELF

	local path = mouseAim*speed--m.GetCurrentMouseAim(plr)*speed
	
	for i = 1, repeats do
		-- Make parts
		local guy = m.MakePart("SSP", data1, lifetime)
		guy.CFrame = CFrame.new((character:GetPivot()*CFrame.new(0,0,-3)).Position)*
			CFrame.lookAt(Vector3.zero, path).Rotation*rotateBy

		-- Visuals
		--local particle = m.MakeParticlesByIntensity("Skulls", Color3.new(0.662745, 0.352941, 0.67451), intensity)
		--particle.Parent = guy
		--local particle2 = m.MakeParticlesByIntensity("FireSparks", Color3.new(0.67451, 0.184314, 0.184314), intensity/2)
		--particle2.Parent = guy
		--local glow = m.MakeGlowByIntensity(Color3.new(0.67451, 0.521569, 0.156863), intensity)
		--glow.Parent = guy


		-- Damage
		m.RegisterWeaponPart(character, {guy}, dmg, function(hit, hitChar)
			m.MakeExplosion(hit.Position)
			m.Flip(hitChar.HumanoidRootPart)
		end)
		guy.Parent = workspace.AttackParts


		-- Launching
		m.ApplyVelocity(guy, path)
		
		task.wait(delay)
	end




end


return Use
