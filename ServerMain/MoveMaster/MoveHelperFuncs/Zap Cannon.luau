
local m = require(script.Parent)

-- MOVE STYLE: OneProjectile


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 120
	local speed = 70
	local lifetime = 30
	
	local stunDur = 5

	-- For visuals
	local intensity = 60

	-- Attack part properties
	local data1 = {
		Color = Color3.new(1, 1, 0),
		Size = Vector3.new(4.5, 4.5, 4.5),
		Material = "Neon",
		Transparency = 0.2
	}
	local rotateBy = CFrame.Angles(0, 0, 0)




	-- ATTACK ITSELF

	local path = mouseAim*speed--m.GetCurrentMouseAim(plr)*speed

	-- Make parts
	local guy = m.MakePart("Ball", data1, lifetime)
	guy.CFrame = character:GetPivot()*CFrame.new(0,0,0)*CFrame.lookAt(Vector3.zero, path).Rotation*rotateBy

	-- Visuals
	local particle = m.MakeParticlesByIntensity("Fire", Color3.new(1, 1, 1), intensity)
	particle.Size /= 5
	particle.Parent = guy
	--local particle2 = m.MakeParticlesByIntensity("FireSparks", Color3.new(0.67451, 0.184314, 0.184314), intensity/2)
	--particle2.Parent = guy
	local glow = m.MakeGlowByIntensity(Color3.new(1, 0.917647, 0), intensity)
	glow.Parent = guy
	--m.MakeFade(guy)


	-- Damage
	m.RegisterWeaponPart(character, {guy}, dmg, function(hit, hitChar)
		guy:Destroy()
		m.MakeExplosion(hit.Position, 30)
		m.Flip(hitChar.HumanoidRootPart)
		m.StatusEffectStun(hitChar, Color3.new(1,1,0), stunDur)
	end)
	guy.Parent = workspace.AttackParts


	-- Launching
	m.ApplyVelocity(guy, path)



end


return Use
