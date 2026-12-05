
local m = require(script.Parent)

-- MOVE STYLE: OneProjectile


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 95
	local windup = 0.7
	local speed = 80
	local lifetime = 30
	
	local forwardOffset = 120

	-- For visuals
	local intensity = 30

	-- Attack part properties
	local data1 = {
		Color = Color3.new(0, 0.0352941, 0.196078),
		Size = Vector3.zero,
		Transparency = 0.1,
		Material = "Neon"
	}
	local finalSize = Vector3.new(9,9,9)





	-- ATTACK ITSELF

	local oldSpeed = character.Humanoid.WalkSpeed
	if oldSpeed~=0 then m.SetSpeed(character, 0) end


	-- Make parts
	local guy = m.MakePart("Ball", data1, lifetime)
	guy.CFrame = character:GetPivot()*CFrame.new(0,0,-forwardOffset)
	guy.Anchored = true

	-- Visuals
	local particle = m.MakeParticlesByIntensity("Fire", Color3.new(1, 0, 0.701961), intensity)
	particle.Parent = guy
	local glow = m.MakeGlowByIntensity(Color3.new(0.764706, 0.219608, 1), intensity)
	glow.Parent = guy


	-- Damage
	m.RegisterWeaponPart(character, {guy}, dmg, function(hit, hitChar)
		guy.Parent = nil
		m.MakeExplosion(hit.Position, 40)
		m.Flip(hitChar.HumanoidRootPart)
	end)
	guy.Parent = workspace.AttackParts


	-- Chargeup
	task.wait(0.2)
	guy.CFrame = character:GetPivot()*CFrame.new(0,0,-forwardOffset)
	m.SizeChangeStuttery(guy, finalSize, windup-0.2)
	guy.CFrame = character:GetPivot()*CFrame.new(0,0,-forwardOffset)




	-- Launching
	local path = m.ForwardVector(character)*-speed
	guy.Anchored = false
	m.ApplyVelocity(guy, path)

	if oldSpeed~=0 then m.SetSpeed(character, oldSpeed) end



end


return Use
