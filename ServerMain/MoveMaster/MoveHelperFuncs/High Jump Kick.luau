
local m = require(script.Parent)

-- MOVE STYLE: Special


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)
	
	-- SET UP VARIABLES
	
	-- Move stats
	local dmg = 130 -- the cloud also does this much
	local riseTime = 0.6
	local lingerTime = 0.5
	local maxFallTime = 3 -- after this time, the tween will stop, and you won't make an explosion when landing
	local cloudLifetime = 1.5
	
	local riseDistance = 30  -- go up this much
	local fallSpeed = 120 -- fall this fast
	
	-- For visuals
	local intensity = 75
	
	-- Attack part properties
	local data1 = {
		Size = Vector3.new(10,10,10),
		Color = Color3.new(0.690196, 0.215686, 0.215686),
		Transparency = 0.3,
		Material = "Neon"
	}
	local finalBoomSize = Vector3.new(15,15,15)
	local datacloud = {
		AssetName = "Cloud",
		Color = Color3.new(1, 0.443137, 0.0470588),
		Size = Vector3.new(10,10,10),
		Transparency = 0.1,
		Material = "Neon",
		Anchored = true
	}
	local finalCloudSize = Vector3.new(35,35,35)
	
	
	
	
	
	-- ATTACK ITSELF
	
	local TweenService = game:GetService("TweenService")
	
	-- rise up (easingstye is quad on purpose)
	character.HumanoidRootPart.Anchored = true
	local riseUp = TweenService:Create(character.HumanoidRootPart, TweenInfo.new(riseTime),
		{CFrame = character:GetPivot()*CFrame.new(0, riseDistance, 0)})
	riseUp:Play()
	riseUp.Completed:Wait()
	task.wait(lingerTime/2)
	
	
	
	local part = m.MakePart("Ball", data1, 30)
	part.CFrame = character:GetPivot()
	
	-- Visuals
	local glow = m.MakeGlowByIntensity(Color3.new(1, 0.368627, 0), intensity)
	glow.Parent = part
	local particle = m.MakeParticlesByIntensity("Fire", Color3.new(1, 0, 0), intensity)
	particle.Parent = part
	local particle2 = m.MakeParticlesByIntensity("GlowingDot", Color3.new(1, 0, 0), intensity)
	particle2.Parent = part

	-- Add the part to the workspace
	part.Parent = workspace.AttackParts
	local weld = m.WeldParts(character.HumanoidRootPart, part)
	
	
	-- create the cloud and make it invisible so we can include it in the registerweaponpart
	local cloud = m.MakePart("SSP", datacloud, cloudLifetime+60)
	

	m.RegisterWeaponPart(character, {part, cloud}, dmg, function(hit, hitChar)
	end)
	


	task.wait(lingerTime/2)
	
	-- doing some math to figure out how to crash down
	local aimPoint = m.GetCurrentMousePosition()
	local dist = (aimPoint.Position-character.HumanoidRootPart.Position).Magnitude
	local travelTime = dist/fallSpeed
	local crashIsDelayed = false
	
	if travelTime>maxFallTime then
		travelTime = maxFallTime
		aimPoint = CFrame.lookAt(character.HumanoidRootPart.Position, aimPoint.Position)*
			CFrame.new(0, 0, -fallSpeed*maxFallTime)
		crashIsDelayed = true
	end
	
	aimPoint = CFrame.new(aimPoint.Position)*CFrame.lookAt(character.HumanoidRootPart.Position, aimPoint.Position).Rotation
	
	
	
	-- now do the crashing
	local crash = TweenService:Create(character.HumanoidRootPart,
		TweenInfo.new(travelTime, Enum.EasingStyle.Back, Enum.EasingDirection.In),
		{CFrame = aimPoint})
	crash:Play()
	crash.Completed:Wait()
	
	-- kaboom
	local function landing()
		weld:Destroy()
		part.Anchored = true
		local boomOut = TweenService:Create(part, TweenInfo.new(0.5), {Size=finalBoomSize, Transparency = 1})
		boomOut:Play()
		boomOut.Completed:Connect(function() part:Destroy() end)
		
		cloud.CFrame = part.CFrame
		cloud.Parent = workspace.AttackParts
		local cloudBoom = TweenService:Create(cloud, TweenInfo.new(cloudLifetime), {Size=finalCloudSize, Transparency=1})
		cloudBoom:Play()
		boomOut.Completed:Connect(function() cloud:Destroy() end)
	end
	
	if crashIsDelayed then
		local conn conn = character.Humanoid.StateChanged:Connect(function(oldState, newState)
			if newState==Enum.HumanoidStateType.Dead or newState==Enum.HumanoidStateType.Running then
				conn:Disconnect()
				landing()
			end
		end)
	else
		landing()
	end
	

	-- kaboom

	
end


return Use
