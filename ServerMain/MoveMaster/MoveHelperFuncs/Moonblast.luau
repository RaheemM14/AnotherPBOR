
local m = require(script.Parent)

-- MOVE STYLE: OneProjectile


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 95
	local windup = 0.7
	local speed = 90
	local lifetime = 30

	-- For visuals
	local intensity = 35

	-- Attack part properties
	local data1 = {
		Color = Color3.new(0.968627, 0.556863, 1),
		Size = Vector3.zero,
		Transparency = 0.4,
		Material = "Neon"
	}
	
	local finalSize = Vector3.new(11,11,11)





	-- ATTACK ITSELF

	local oldSpeed = character.Humanoid.WalkSpeed
	if oldSpeed~=0 then m.SetSpeed(character, 0) end


	-- Make parts
	local guy = m.MakePart("Ball", data1, lifetime)
	guy.CFrame = character:GetPivot()*CFrame.new(0,0,-7)
	guy.Anchored = true

	-- Visuals
	local particle = m.MakeParticlesByIntensity("Fire", Color3.new(1, 0.545098, 0.941176), intensity)
	particle.Parent = guy
	local glow = m.MakeGlowByIntensity(Color3.new(0.745098, 0.619608, 1), intensity)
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
	guy.CFrame = CFrame.new((character:GetPivot()*CFrame.new(0,0,-7)).Position) *
		CFrame.lookAt(Vector3.zero, path).Rotation
	m.ApplyVelocity(guy, path)
	
	
	-- make the following "ghost"
	data1["Size"] = finalSize*Vector3.new(0.8,1.2,0.8)
	local guy2 = m.MakePart("Ball", data1, lifetime)
	guy2.CFrame = character:GetPivot()*CFrame.new(0,0,-7)*CFrame.Angles(math.random()*math.pi, 0, 0)
	local att = Instance.new("Attachment", guy2)
	local av = Instance.new("AngularVelocity")
	av.AngularVelocity = Vector3.new(20, 0, 0)
	av.Attachment0 = att
	av.MaxTorque = math.huge
	av.Parent = guy2
	particle:Clone().Parent = guy2
	m.ApplyVelocity(guy2, path)
	guy2.Parent = workspace.AttackParts


	if oldSpeed~=0 then m.SetSpeed(character, oldSpeed) end



end


return Use
