
local m = require(script.Parent)

-- MOVE STYLE: OneProjectile


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 60
	local speed = 80
	local lifetime = 30

	local offset = 6

	-- For visuals
	local intensity = 25

	-- Attack part properties
	local data1 = {
		Color = Color3.new(0.85098, 0.803922, 1),
		Size = Vector3.new(8,8,8),
		Transparency = 0
	}





	-- ATTACK ITSELF

	local oldSpeed = character.Humanoid.WalkSpeed
	if oldSpeed~=0 then m.SetSpeed(character, 0) end


	-- Make parts
	local guy1 = m.MakePart("Ball", data1, lifetime)
	guy1.CFrame = character:GetPivot()*CFrame.new(-offset,1,-7)
	local guy2 = m.MakePart("Ball", data1, lifetime)
	guy2.CFrame = character:GetPivot()*CFrame.new(offset,1,-7)

	-- Visuals
	--local particle = m.MakeParticlesByIntensity("Fire", Color3.new(0.54902, 0.227451, 1), intensity)
	--particle.Parent = guy
	--local glow = m.MakeGlowByIntensity(Color3.new(0.694118, 0.321569, 1), intensity)
	--glow.Parent = guy


	-- Damage
	m.RegisterWeaponPart(character, {guy1}, dmg, function(hit, hitChar)
		guy.Parent = nil
		m.MakeExplosion(hit.Position, 40)
		m.Flip(hitChar.HumanoidRootPart)
	end)
	m.RegisterWeaponPart(character, {guy2}, dmg, function(hit, hitChar)
		guy.Parent = nil
		m.MakeExplosion(hit.Position, 40)
		m.Flip(hitChar.HumanoidRootPart)
	end)
	guy1.Parent = workspace.AttackParts
	guy2.Parent = workspace.AttackParts




	-- Launching
	local path = m.ForwardVector(plr)*speed
	m.ApplyVelocity(guy1, path)
	m.ApplyVelocity(guy2, path)




end


return Use
