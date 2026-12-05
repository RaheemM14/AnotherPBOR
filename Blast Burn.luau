
local m = require(script.Parent)

-- MOVE STYLE: OneProjectile


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 120
	local explodeDmg = 40
	local windup = 1
	local speed = 150
	local lifetime = 30
	local explodeLifetime = 3
	local stunAfter = 2

	-- For visuals
	local intensity = 85

	-- Attack part properties
	local data1 = {
		Color = Color3.new(1, 0.321569, 0.184314),
		Size = Vector3.zero,
		Material = "Neon"
	}
	local finalSize = Vector3.new(17,17,17)
	local finalBoomSize = Vector3.new(45,45,45)
	local datacloud = {
		AssetName = "Cloud",
		Color = Color3.new(0.635294, 0.223529, 0.223529),
		Size = Vector3.new(6,6,6),
		Transparency = 0.1,
		Anchored = true
	}
	local finalCloudSize = Vector3.new(20, 20, 20)





	-- ATTACK ITSELF

	local oldSpeed = character.Humanoid.WalkSpeed
	if oldSpeed~=0 then m.SetSpeed(character, 0) end
	
	local bv


	-- Make parts
	local guy = m.MakePart("Ball", data1, lifetime)
	guy.CFrame = character:GetPivot()*CFrame.new(0,1,-7) -- if it's too close to the ground it explodes right away
	guy.Anchored = true

	-- Visuals
	local particle = m.MakeParticlesByIntensity("Fire", Color3.new(0.67451, 0.184314, 0.184314), intensity)
	particle.Parent = guy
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
	local touchConn touchConn = m.RegisterWeaponPart(character, {guy}, dmg, function(hit, hitChar)
		if bv then bv:Destroy() end
		guy.Anchored = true
		guy.Transparency += 0.2
		touchConn:Disconnect()
		local boomOut = game.TweenService:Create(guy, TweenInfo.new(1), {Size=finalBoomSize, Transparency=1})
		boomOut:Play()
		boomOut.Completed:Connect(function() guy:Destroy() end)
		
		m.MakeExplosion(hit.Position, 40)
		local here = CFrame.new(hit.Position)*guy.CFrame.Rotation--guy.CFrame
		flameburstboom(here)
	end)[1]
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
	

	local smoke = m.StatusEffectExhaustion(character)
	task.wait(stunAfter)
	smoke:Destroy()

	if oldSpeed~=0 then m.SetSpeed(character, oldSpeed) end



end


return Use
