
local m = require(script.Parent)

-- MOVE STYLE: OneProjectile


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 15
	local repeats = math.random(5,10)
	local speed = 80
	local lifetime = 30
	local delay = 0.08 -- time between projectiles

	-- For visuals
	local intensity = 20

	-- Attack part properties
	local data1 = {
		AssetName = "Diamond",
		Color = Color3.new(0.305882, 1, 0.941176),
		Size = Vector3.new(3,3,7)
	}
	local rotateBy = CFrame.Angles(0, 0, 0)





	-- ATTACK ITSELF

	local path = mouseAim*speed--m.GetCurrentMouseAim(plr)*speed
	
	for i = 1, repeats do
		-- Make parts
		local guy = m.MakePart("SSP", data1, lifetime)
		guy.CFrame = CFrame.new((character:GetPivot()*CFrame.new(0,0,-7)).Position)*
			CFrame.lookAt(Vector3.zero, path).Rotation*rotateBy

		-- Visuals
		local particle = m.MakeParticlesByIntensity("GlowingDot", Color3.new(0.843137, 1, 0.988235), intensity, false, repeats)
		particle.Parent = guy
		--local particle2 = m.MakeParticlesByIntensity("FireSparks", Color3.new(0.67451, 0.184314, 0.184314), intensity/2)
		--particle2.Parent = guy
		--local glow = m.MakeGlowByIntensity(Color3.new(0.67451, 0.521569, 0.156863), intensity)
		--glow.Parent = guy


		-- Damage
		m.RegisterWeaponPart(character, {guy}, dmg, function(hit, hitChar)
			m.Flip(hitChar.HumanoidRootPart)
		end)
		guy.Parent = workspace.AttackParts


		-- Launching
		m.ApplyVelocity(guy, path)
		
		task.wait(delay)
	end




end


return Use
