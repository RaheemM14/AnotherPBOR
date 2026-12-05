
local m = require(script.Parent)

-- MOVE STYLE: FusionBolt


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)
	
	-- SET UP VARIABLES
	
	-- Move stats
	local dmg = 1500
	local speed = math.max(character.Humanoid.WalkSpeed+10, 60)
	local duration = 2
	
	local offset = CFrame.new(0, 0, -3)
	
	-- For visuals
	local intensity = 90
	
	-- Attack part properties
	local data1 = {
		AssetName = "Cone",
		Color = Color3.new(1, 1, 1),
		Size = Vector3.new(1.5,3,1.5)
	}
	local rotateBy = CFrame.Angles(-math.pi/2, 0, 0)
	
	
	
	
	
	-- ATTACK ITSELF
	
	local guy = m.MakePart("SSP", data1, duration+5)
	guy.CFrame = character:GetPivot()*offset*rotateBy
	
	-- Visuals
	--local glow = m.MakeGlowByIntensity(Color3.new(0.839216, 0.505882, 0.85098), intensity)
	--glow.Parent = part
	local particle = m.MakeParticlesByIntensity("GlowingDot", Color3.new(1, 0.87451, 0.556863), intensity, true)
	particle.Parent = guy


	m.RegisterWeaponPart(character, {guy}, dmg, function(hit, hitChar)
		guy:Destroy()
		m.OnHitSquares(hitChar, Color3.new(1,0,0), 20, 5, nil, 18)
	end)
	
	-- Add the part to the workspace
	guy.Parent = workspace.AttackParts
	m.WeldParts(character.HumanoidRootPart, guy)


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
	
	
	guy:Destroy()
	bv:Destroy()
	
end


return Use
