
local m = require(script.Parent)

-- MOVE STYLE: OneProjectile


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 60
	local windup = 0.7
	local speed = 80
	local lifetime = 30

	-- For visuals
	local intensity = 30

	-- Attack part properties
	local data1 = {
		Color = Color3.new(0.603922, 0.447059, 0.227451),
		Size = Vector3.zero,
		Transparency = 0
	}
	local finalSize = Vector3.new(8,8,8)





	-- ATTACK ITSELF

	local oldSpeed = character.Humanoid.WalkSpeed
	if oldSpeed~=0 then m.SetSpeed(character, 0) end


	-- Make parts
	local guy = m.MakePart("Ball", data1, lifetime)
	guy.CFrame = character:GetPivot()*CFrame.new(0,1,-7)
	guy.Anchored = true

	-- Visuals
	local particle = m.MakeParticlesByIntensity("Fire", Color3.new(0.54902, 0.227451, 1), intensity)
	particle.Parent = guy
	local glow = m.MakeGlowByIntensity(Color3.new(0.694118, 0.321569, 1), intensity)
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
