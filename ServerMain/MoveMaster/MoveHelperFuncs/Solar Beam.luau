
local m = require(script.Parent)

-- MOVE STYLE: OneProjectile


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 120
	local windup = 1
	local speed = 135
	local lifetime = 30

	-- For visuals
	local intensity = 70

	-- Attack part properties
	local data1 = {
		Color = Color3.new(1, 0.968627, 0),
		Size = Vector3.zero
	}
	local finalSize = Vector3.new(13,13,13)





	-- ATTACK ITSELF

	local oldSpeed = character.Humanoid.WalkSpeed
	if oldSpeed~=0 then m.SetSpeed(character, 0) end


	-- Make parts
	local guy = m.MakePart("Ball", data1, lifetime)
	guy.CFrame = character:GetPivot()*CFrame.new(0,1,-7) -- if it's too close to the ground it explodes right away
	guy.Anchored = true

	-- Visuals
	local particle = m.MakeParticlesByIntensity("Fire", Color3.new(1, 1, 1), intensity)
	particle.Parent = guy
	local glow = m.MakeGlowByIntensity(Color3.new(1, 1, 0.32549), intensity)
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
	guy.CFrame = character:GetPivot()*CFrame.new(0,0,-7)
	m.SizeChangeStuttery(guy, finalSize, windup-0.2)
	guy.CFrame = character:GetPivot()*CFrame.new(0,0,-7)




	-- Launching
	local path = m.GetCurrentMouseAim(plr)*speed
	guy.Anchored = false
	m.ApplyVelocity(guy, path)

	if oldSpeed~=0 then m.SetSpeed(character, oldSpeed) end



end


return Use
