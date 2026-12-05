
local m = require(script.Parent)

-- MOVE STYLE: FusionBolt


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)
	
	-- SET UP VARIABLES
	
	-- Move stats
	local dmg = 40--+useCounter*8
	local speed = math.max(character.Humanoid.WalkSpeed+10, 50)
	local duration = 7.5
	
	-- For visuals
	local intensity = 15
	
	-- Attack part properties
	local size = 8--+useCounter*1
	local data1 = {
		Size = Vector3.new(size,size,size),
		Color = Color3.new(0.505882, 0.309804, 0.0588235),
		Transparency = 0.2,
		Material = "Slate"
	}
	
	
	
	
	
	-- ATTACK ITSELF
	
	local part = m.MakePart("Ball", data1, duration+5)
	part.CFrame = character:GetPivot()
	
	-- Visuals
	--local glow = m.MakeGlowByIntensity(Color3.new(0.839216, 0.505882, 0.85098), intensity)
	--glow.Parent = part
	local particle = m.MakeParticlesByIntensity("Rocks", Color3.new(0.85098, 0.321569, 0.321569), intensity)
	particle.Parent = part


	m.RegisterWeaponPart(character, {part}, dmg, function(hit, hitChar)
		part:Destroy()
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
