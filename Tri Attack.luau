
local m = require(script.Parent)

-- MOVE STYLE: OneProjectile


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 30
	local windup = 0.7
	local speed = 100
	local lifetime = 30
	
	local offset = 7
	
	local freezeChance = 1/3
	local freezeDur = 5

	-- For visuals
	local intensity = 40

	-- Attack part properties
	local data1 = {
		Color = Color3.new(1, 1, 0),
		Size = Vector3.new(100,0,0),
		Transparency = 0,
		Material = "Neon"
	}
	local data2 = {
		Color = Color3.new(0, 1, 1),
		Size = Vector3.new(100,0,0),
		Transparency = 0,
		Material = "Neon"
	}
	local data3 = {
		Color = Color3.new(1, 0, 0),
		Size = Vector3.new(100,0,0),
		Transparency = 0,
		Material = "Neon"
	}
	local finalSize = Vector3.new(100,6,6)
	local rotateBy = CFrame.Angles(0, 0, math.pi/2)





	-- ATTACK ITSELF

	local oldSpeed = character.Humanoid.WalkSpeed
	if oldSpeed~=0 then m.SetSpeed(character, 0) end


	-- Make parts
	local guy1 = m.MakePart("Cylinder", data1, lifetime)
	guy1.CFrame = character:GetPivot()*CFrame.new(-offset,40,-7)*rotateBy
	guy1.Anchored = true
	local guy2 = m.MakePart("Cylinder", data2, lifetime)
	guy2.CFrame = character:GetPivot()*CFrame.new(0,40,-7)*rotateBy
	guy2.Anchored = true
	local guy3 = m.MakePart("Cylinder", data3, lifetime)
	guy3.CFrame = character:GetPivot()*CFrame.new(offset,40,-7)*rotateBy
	guy3.Anchored = true

	-- Visuals
	local particle1 = m.MakeParticlesByIntensity("Electricity", Color3.new(1, 1, 0), intensity)
	particle1.Parent = guy1
	local particle2 = m.MakeParticlesByIntensity("Snowflakes", Color3.new(0, 1, 1), intensity)
	particle2.Parent = guy2
	local particle3 = m.MakeParticlesByIntensity("FireSparks", Color3.new(1, 0, 0), intensity)
	particle3.Parent = guy3
	local glow = m.MakeGlowByIntensity(Color3.new(1, 1, 0), intensity)
	glow.Parent = guy1
	local glow2 = m.MakeGlowByIntensity(Color3.new(1, 1, 0), intensity)
	glow.Parent = guy2
	local glow3 = m.MakeGlowByIntensity(Color3.new(1, 1, 0), intensity)
	glow.Parent = guy3


	-- Damage
	m.RegisterWeaponPart(character, {guy1}, dmg, function(hit, hitChar)
		guy1.Parent = nil
		m.MakeExplosion(hit.Position, 40)
		m.Flip(hitChar.HumanoidRootPart)
	end)
	m.RegisterWeaponPart(character, {guy2}, dmg, function(hit, hitChar)
		guy2.Parent = nil
		m.MakeExplosion(hit.Position, 40)
		m.Flip(hitChar.HumanoidRootPart)
		if math.random()<=freezeChance then
			m.StatusEffectFreeze(hitChar, nil, freezeDur)
		end
	end)
	m.RegisterWeaponPart(character, {guy3}, dmg, function(hit, hitChar)
		guy3.Parent = nil
		m.MakeExplosion(hit.Position, 40)
		m.Flip(hitChar.HumanoidRootPart)
	end)
	guy1.Parent = workspace.AttackParts
	guy2.Parent = workspace.AttackParts
	guy3.Parent = workspace.AttackParts


	-- Chargeup
	task.wait(0.2)
	guy1.CFrame = character:GetPivot()*CFrame.new(-offset,40,-7)*rotateBy
	guy2.CFrame = character:GetPivot()*CFrame.new(0,40,-7)*rotateBy
	guy3.CFrame = character:GetPivot()*CFrame.new(offset,40,-7)*rotateBy
	task.spawn(function() m.SizeChangeStuttery(guy1, finalSize, windup-0.2) end)
	task.spawn(function() m.SizeChangeStuttery(guy2, finalSize, windup-0.2) end)
	task.spawn(function() m.SizeChangeStuttery(guy3, finalSize, windup-0.2) end)
	task.wait(windup-0.2)




	-- Launching
	local path = (m.GetCurrentMouseAim(plr)*Vector3.new(1,0,1)).Unit*speed
	guy1.Anchored = false
	guy2.Anchored = false
	guy3.Anchored = false
	m.ApplyVelocity(guy1, path)
	m.ApplyVelocity(guy2, path)
	m.ApplyVelocity(guy3, path)


	if oldSpeed~=0 then m.SetSpeed(character, oldSpeed) end



end


return Use
