
local m = require(script.Parent)

-- MOVE STYLE: FusionBolt


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)
	
	-- SET UP VARIABLES
	
	-- Move stats
	local dmg = 30 -- x2 and both poison
	local speed = math.max(character.Humanoid.WalkSpeed+10, 50)
	local duration = 7.5
	
	local leftOffset = CFrame.new(-4, 0, -5)
	local rightOffset = CFrame.new(4, 0, -5)
	
	-- For visuals
	local intensity = 35
	
	-- Attack part properties
	local data1 = {
		AssetName = "Cone",
		Color = Color3.new(0.458824, 1, 0.419608),
		Size = Vector3.new(4, 10, 4),
		Material = "Neon"
	}
	local rotateBy = CFrame.Angles(-math.pi/2, 0, 0)
	
	
	
	
	
	-- ATTACK ITSELF
	
	local leftSting = m.MakePart("SSP", data1, duration+5)
	leftSting.CFrame = character:GetPivot()*leftOffset*rotateBy
	local rightSting = m.MakePart("SSP", data1, duration+5)
	rightSting.CFrame = character:GetPivot()*rightOffset*rotateBy
	
	-- Visuals
	--local glow = m.MakeGlowByIntensity(Color3.new(0.839216, 0.505882, 0.85098), intensity)
	--glow.Parent = part
	local particle = m.MakeParticlesByIntensity("Skulls", Color3.new(0.85098, 0.0862745, 0.72549), intensity, true)
	particle.Parent = leftSting
	local particle2 = m.MakeParticlesByIntensity("Skulls", Color3.new(0.85098, 0.0862745, 0.72549), intensity, true)
	particle2.Parent = rightSting


	m.RegisterWeaponPart(character, {leftSting}, dmg, function(hit, hitChar)
		leftSting:Destroy()
		m.Flip(hitChar)
		m.MakeExplosion(hit.Position, 20)
		m.StatusEffectPoison(hitChar, 25, 3, 1)
	end)
	m.RegisterWeaponPart(character, {rightSting}, dmg, function(hit, hitChar)
		rightSting:Destroy()
		m.Flip(hitChar)
		m.MakeExplosion(hit.Position, 20)
		m.StatusEffectPoison(hitChar, 25, 3, 1)
	end)
	
	-- Add the part to the workspace
	leftSting.Parent = workspace.AttackParts
	rightSting.Parent = workspace.AttackParts
	m.WeldParts(character.HumanoidRootPart, leftSting)
	m.WeldParts(character.HumanoidRootPart, rightSting)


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
	
	
	leftSting:Destroy()
	rightSting:Destroy()
	bv:Destroy()
	
end


return Use
