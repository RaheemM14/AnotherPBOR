
local m = require(script.Parent)

-- MOVE STYLE: FusionBolt


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)
	
	-- SET UP VARIABLES
	
	-- Move stats
	local dmg = 70--+useCounter*8
	local speed = math.max(character.Humanoid.WalkSpeed+10, 60)
	local duration = 5
	
	-- For visuals
	local intensity = 15
	
	-- Attack part properties
	local data1 = {
		Size = Vector3.new(10,10,10),
		Color = Color3.new(0.203922, 0.521569, 1),
		Transparency = 0.3,
		Material = "Slate"
	}
	local finalSize = Vector3.new(16,16,16)
	
	
	
	
	
	-- ATTACK ITSELF
	
	local part = m.MakePart("Ball", data1, duration+5)
	part.CFrame = character:GetPivot()
	
	-- Visuals
	--local glow = m.MakeGlowByIntensity(Color3.new(0.839216, 0.505882, 0.85098), intensity)
	--glow.Parent = part
	local particle = m.MakeParticlesByIntensity("WaterSplash", Color3.new(1, 1, 1), intensity)
	particle.Parent = part

	-- Add the part to the workspace
	part.Parent = workspace.AttackParts
	local weld = m.WeldParts(character.HumanoidRootPart, part)

	m.RegisterWeaponPart(character, {part}, dmg, function(hit, hitChar)
		weld:Destroy()
		part.Anchored = true
		local boomOut = game.TweenService:Create(part, TweenInfo.new(0.5), {Size=finalSize, Transparency = 1})
		boomOut:Play()
		boomOut.Completed:Wait()
		part:Destroy()
	end)
	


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
