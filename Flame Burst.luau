
local m = require(script.Parent)

-- MOVE STYLE: OneProjectile


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 100
	local explodeDmg = 100
	local windup = 0.3
	local speed = 90
	local lifetime = 30
	local explodeLifetime = 5

	-- For visuals
	local intensity = 60

	-- Attack part properties
	local data1 = {
		AssetName = "SpikeBall",
		Color = Color3.new(1, 0.784314, 0.133333),
		Size = Vector3.zero,
		Material = "Neon"
	}
	local finalSize = Vector3.new(13,13,13)
	local finalBoomSize = Vector3.new(40,40,40)
	local datacloud = {
		AssetName = "Cloud",
		Color = Color3.new(1, 0.443137, 0.0470588),
		Size = Vector3.new(8,8,8),
		Transparency = 0.1,
		Anchored = true
	}
	local finalCloudSize = Vector3.new(30,30,30)





	-- ATTACK ITSELF
	local bv

	-- Make parts
	local guy = m.MakePart("SSP", data1, lifetime)
	guy.CFrame = character:GetPivot()*CFrame.new(0,2,-8) -- if it's too close to the ground it explodes right away
	guy.Anchored = true

	-- Visuals
	local particle = m.MakeParticlesByIntensity("Fire", Color3.new(0.67451, 0.184314, 0.184314), intensity)
	particle.Parent = guy
	local particle2 = m.MakeParticlesByIntensity("FireSparks", Color3.new(0.67451, 0.184314, 0.184314), intensity/2)
	particle2.Parent = guy
	local glow = m.MakeGlowByIntensity(Color3.new(0.67451, 0.521569, 0.156863), intensity)
	glow.Parent = guy


	-- Damage
	local function flameburstboom(cf)
		local boom = m.MakePart("SSP", datacloud, lifetime)
		boom.CFrame = cf
		local hitFunc:RBXScriptConnection = m.RegisterWeaponPart(character, {boom}, explodeDmg)[1]
		local TweenService = game:GetService("TweenService")
		local grow = TweenService:Create(boom, TweenInfo.new(explodeLifetime), {Size=finalCloudSize, Transparency=1})
		grow:Play()
		boom.Parent = workspace.AttackParts
		task.wait(explodeLifetime-0.2)
		hitFunc:Disconnect()
		grow.Completed:Wait()
		boom:Destroy()
	end
	local touchConns touchConns = m.RegisterWeaponPart(character, {guy}, dmg, function(hit, hitChar)
		if bv then bv:Destroy() end
		guy.Anchored = true
		guy.Transparency += 0.3
		for i, touchConn in touchConns do touchConn:Disconnect() end
		local boomOut = game.TweenService:Create(guy, TweenInfo.new(1), {Size=finalBoomSize, Transparency=1})
		boomOut:Play()
		boomOut.Completed:Connect(function() guy:Destroy() end)
		
		m.MakeExplosion(hit.Position, 40)
		local here = guy.CFrame
		flameburstboom(here)
	end,
		function(hit)
			if bv then bv:Destroy() end
			guy.Anchored = true
			guy.Transparency += 0.2
			for i, touchConn in touchConns do touchConn:Disconnect() end
			local boomOut = game.TweenService:Create(guy, TweenInfo.new(1), {Size=finalBoomSize, Transparency=1})
			boomOut:Play()
			boomOut.Completed:Connect(function() guy:Destroy() end)
			
			local here = guy.CFrame
			m.MakeExplosion(here.Position, 40)
			flameburstboom(here)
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
	bv = m.ApplyVelocity(guy, path)[1]



end


return Use
