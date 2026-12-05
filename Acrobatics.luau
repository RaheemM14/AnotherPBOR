
local m = require(script.Parent)

-- MOVE STYLE: FusionBolt


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)
	
	-- SET UP VARIABLES
	
	local boost = math.random(1,3)==1
	print(boost)
	
	-- Move stats
	local dmg = boost and 110 or 55
	local speed = boost and math.max(character.Humanoid.WalkSpeed+10, 60) or math.max(character.Humanoid.WalkSpeed+10, 45)
	local duration = 5
	
	-- For visuals
	local intensity = boost and 50 or 35
	
	-- Attack part properties
	local data1 = {
		Size = boost and Vector3.new(12,12,12) or Vector3.new(8,8,8),
		Color = boost and Color3.new(0.541176, 1, 0.772549) or Color3.new(0.882353, 0.796078, 1),
		Transparency = 0.2,
	}
	
	
	
	
	
	-- ATTACK ITSELF
	
	local part = m.MakePart("Block", data1, duration+5)
	part.CFrame = character:GetPivot()
	
	-- Visuals
	--local glow = m.MakeGlowByIntensity(Color3.new(0.839216, 0.505882, 0.85098), intensity)
	--glow.Parent = part
	local particle = m.MakeParticlesByIntensity("GlowingDot", Color3.new(0.74902, 0.764706, 0.85098), intensity, true)
	particle.Parent = part


	m.RegisterWeaponPart(character, {part}, dmg, function(hit, hitChar)
		part:Destroy()
		m.Flip(hitChar)
		m.MakeExplosion(hit.Position, boost and 30 or 10)
	end)
	
	-- Add the part to the workspace
	part.Parent = workspace.AttackParts
	m.WeldParts(character.HumanoidRootPart, part)


	-- Create velocity object
	local path = m.ForwardVector(character)*speed
	local bv = m.ApplyVelocity(character.HumanoidRootPart, path)[1]
	
	bv.MaxForce = Vector3.new(math.huge, 0, math.huge)
	
	
	-- Updating the trajectory continuously
	local endAt = tick()+duration
	while tick()<endAt do
		path = m.ForwardVector(character)*speed
		bv.Velocity = path
		task.wait()
	end
	
	
	part:Destroy()
	bv:Destroy()
	
end


return Use
