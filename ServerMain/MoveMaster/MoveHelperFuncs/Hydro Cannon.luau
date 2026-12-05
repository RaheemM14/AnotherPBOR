
local m = require(script.Parent)

-- MOVE STYLE: Barrage


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 9
	local repeats = 22 -- x2
	local speed = 100
	local delay = 0.04 -- between each projectile
	local lifetime = 20
	
	local windup = 2
	local offset = 8

	-- For visuals
	local intensity = 80

	-- Attack part properties
	local data1 = {
		Size = Vector3.new(0,0,0),
		Color = Color3.new(0.243137, 0.458824, 0.854902),
		Transparency = 0.4,
		Material = "Glass"
	}
	local finalSize = Vector3.new(20, 20, 20)




	-- ATTACK ITSELF

	local oldSpeed = character.Humanoid.WalkSpeed
	if oldSpeed~=0 then m.SetSpeed(character, 0) end
	
	
	
	-- make initial balls
	local initialGuy1 = m.MakePart("Ball", data1, lifetime)
	local initialGuy2 = m.MakePart("Ball", data1, lifetime)
	initialGuy1.Anchored = true
	initialGuy2.Anchored = true
	initialGuy1.CFrame = character:GetPivot()*CFrame.new(-offset,0,0)
	initialGuy2.CFrame = character:GetPivot()*CFrame.new(offset,0,0)
	m.RegisterWeaponPart(character, {initialGuy1}, dmg, function(hit, hitChar)
		m.OnHitSquares(hitChar, Color3.new(0.243137, 0.458824, 0.854902), 1, 2)
	end)
	m.RegisterWeaponPart(character, {initialGuy2}, dmg, function(hit, hitChar)
		m.OnHitSquares(hitChar, Color3.new(0.243137, 0.458824, 0.854902), 1, 2)
	end)
	initialGuy1.Parent = workspace.AttackParts
	initialGuy2.Parent = workspace.AttackParts
	
	
	
	-- growing
	task.spawn(function() m.SizeChangeStuttery(initialGuy1, finalSize, windup) end)
	task.spawn(function() m.SizeChangeStuttery(initialGuy2, finalSize, windup) end)
	local endAt = tick()+windup
	while tick()<=endAt do
		initialGuy1.CFrame = character:GetPivot()*CFrame.new(-offset,0,0)
		initialGuy2.CFrame = character:GetPivot()*CFrame.new(offset,0,0)
		task.wait()
	end
	task.wait(1/30)
	data1.Size = finalSize
	initialGuy1.CFrame = character:GetPivot()*CFrame.new(-offset,0,0)
	initialGuy2.CFrame = character:GetPivot()*CFrame.new(offset,0,0)
	
	
	
	-- shoot the initial projectiles
	initialGuy1.Anchored = false
	initialGuy2.Anchored = false
	local path = m.ForwardVector(character)*speed
	m.ApplyVelocity(initialGuy1, path)
	m.ApplyVelocity(initialGuy2, path)
	
	
	
	-- shoot the rest of them
	for i = 1, repeats-1 do
		-- Travel path
		local path = m.ForwardVector(character)*speed

		-- Make parts
		local guy1 = m.MakePart("Ball", data1, lifetime)
		local guy2 = m.MakePart("Ball", data1, lifetime)
		guy1.CFrame = character:GetPivot()*CFrame.new(-offset,0,0)
		guy2.CFrame = character:GetPivot()*CFrame.new(offset,0,0)
		m.ApplyVelocity(guy1, path)
		m.ApplyVelocity(guy2, path)

		-- Visuals
		--local glow = m.MakeGlowByIntensity(Color3.new(0.188235, 0.164706, 0.85098), intensity)
		--glow.Parent = part
		--local particle = m.MakeParticlesByIntensity("Fire", Color3.new(0.85,0.52, 0.25), intensity, true, repeats)
		--particle.Parent = part

		-- Damage
		m.RegisterWeaponPart(character, {guy1}, dmg, function(hit, hitChar)
			m.OnHitSquares(hitChar, Color3.new(0.752941, 0.764706, 1), 1, 2)
		end)
		m.RegisterWeaponPart(character, {guy2}, dmg, function(hit, hitChar)
			m.OnHitSquares(hitChar, Color3.new(0.752941, 0.764706, 1), 1, 2)
		end)
		guy1.Parent = workspace.AttackParts
		guy2.Parent = workspace.AttackParts

		task.wait(delay)
	end

	if oldSpeed~=0 then m.SetSpeed(character, oldSpeed) end

end


return Use
