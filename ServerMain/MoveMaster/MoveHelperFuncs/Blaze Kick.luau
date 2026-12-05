
local m = require(script.Parent)

-- MOVE STYLE: FusionBolt


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)
	
	-- SET UP VARIABLES
	
	-- Move stats
	local dmg = 85
	local speed = math.max(character.Humanoid.WalkSpeed+10, 80)
	local duration = 1.5
	
	-- For visuals
	local intensity = 40
	
	-- Attack part properties
	local data1 = {
		AssetName = "BlazeKick",
	}
	local offset = CFrame.new(0, 0, -5)
	local rotateBy = CFrame.Angles(math.pi/2, 0, 0)
	local data2 = {
		AssetName = "BlazeKickTrail",
	}
	local finalSize = Vector3.new(18,18,18)
	local timeBetweenTrails = 0.5
	
	
	
	
	
	
	-- ATTACK ITSELF
	
	local part = m.MakePart("SSP", data1, duration+5)
	part.CFrame = character:GetPivot()*offset*rotateBy

	-- Visuals
	--local glow = m.MakeGlowByIntensity(Color3.new(0.839216, 0.505882, 0.85098), intensity)
	--glow.Parent = part
	--local particle = m.MakeParticlesByIntensity("WaterSplash", Color3.new(1, 1, 1), intensity)
	--particle.Parent = part

	-- Add the part to the workspace
	part.Parent = workspace.AttackParts
	local weld = m.WeldParts(character.HumanoidRootPart, part)

	m.RegisterWeaponPart(character, {part}, dmg, function(hit, hitChar)
		m.OnHitSquares(hitChar, Color3.new(1, 0.619608, 0.0823529), 5, 2)
		m.Flip(hitChar)
	end)
	


	-- Create velocity object
	local path = m.ForwardVector(character)*speed
	local bv = m.ApplyVelocity(character.HumanoidRootPart, path)[1]


	-- Updating the trajectory continuously
	local endAt = tick()+duration
	-- cool trail
	task.spawn(function()
		while tick()<endAt+0.1 do
			local trail = m.MakePart("SSP", data1, duration+5)
			trail.CFrame = part.CFrame
			local boomOut = game.TweenService:Create(trail, TweenInfo.new(0.5), {Size=finalSize, Transparency = 1})
			boomOut:Play()
			trail.Parent = workspace.AttackParts
			boomOut.Completed:Connect(function() trail:Destroy() end)
			task.wait(timeBetweenTrails)
		end
	end)
	while tick()<endAt do
		path = m.ForwardVector(character)*speed
		bv.Velocity = path
		task.wait()
	end


	bv:Destroy()
	task.wait(0.3)
	part:Destroy()
	
end


return Use
