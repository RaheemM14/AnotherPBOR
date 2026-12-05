
local m = require(script.Parent)

-- MOVE STYLE: OneProjectile


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 80
	local speed = 120
	local lifetime = 30

	-- For visuals
	local intensity = 40

	-- Attack part properties
	local data1 = {
		Color = Color3.new(0.286275, 0.0784314, 0.403922),
		Size = Vector3.new(3.5,3.5,3.5),
		Material = "Grass",
		Transparency = 0
	}
	local data2 = {
		Color = Color3.new(0.780392, 0.219608, 1),
		Size = Vector3.new(5.5,5.5,5.5),
		Material = "SmoothPlastic",
		Transparency = 0.5
	}





	-- ATTACK ITSELF

	local path = mouseAim*speed--m.GetCurrentMouseAim(plr)*speed

	-- Make parts
	local guy = m.MakePart("Ball", data1, lifetime)
	guy.CFrame = character:GetPivot()*CFrame.new(0,0,-7)*CFrame.lookAt(Vector3.zero, path).Rotation
	local guy2 = m.MakePart("Ball", data2, lifetime)
	guy2.CFrame = character:GetPivot()*CFrame.new(0,0,-7)*CFrame.lookAt(Vector3.zero, path).Rotation

	-- Visuals
	--local particle = m.MakeParticlesByIntensity("Skulls", Color3.new(0.662745, 0.352941, 0.67451), intensity)
	--particle.Parent = guy
	--local particle2 = m.MakeParticlesByIntensity("FireSparks", Color3.new(0.67451, 0.184314, 0.184314), intensity/2)
	--particle2.Parent = guy
	local glow = m.MakeGlowByIntensity(Color3.new(0.47451, 0.419608, 0.886275), intensity)
	glow.Parent = guy
	m.MakeFade(guy)


	-- Damage
	m.RegisterWeaponPart(character, {guy, guy2}, dmg, function(hit, hitChar)
		guy:Destroy()
		guy2:Destroy()
		m.MakeExplosion(hit.Position, 15)
		m.Flip(hitChar.HumanoidRootPart)
	end)

	-- Launching
	m.ApplyVelocity(guy, path)
	m.ApplyVelocity(guy2, path)
	
	
	
	guy.Parent = workspace.AttackParts
	guy2.Parent = workspace.AttackParts





end


return Use
