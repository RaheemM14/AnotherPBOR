
local m = require(script.Parent)

-- MOVE STYLE: Healing OneProjectile


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 120
	local heal = 80
	local windup = 0.3
	local speed = 90
	local lifetime = 30

	-- For visuals
	local intensity = 65

	-- Attack part properties
	local data1 = {
		Size = Vector3.zero,
		Color = Color3.new(0.968627, 0, 1),
		Transparency = 0.4,
		Material = "Grass"
	}
	local dataheal = {
		Size = Vector3.new(5,5,5),
		Color = Color3.new(1, 0, 1),
		Transparency = 0.4,
		Material = "Grass"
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
	--local particle = m.MakeParticlesByIntensity("Butterflies", Color3.new(0.772549, 0.831373, 0.137255), intensity, true)
	--particle.Parent = guy
	local glow = m.MakeGlowByIntensity(Color3.new(0.0509804, 0.411765, 0.67451), intensity)
	glow.Parent = guy


	-- Damage
	m.RegisterWeaponPart(character, {guy}, 0, function(hit, hitChar)
		if not hitChar.HumanoidRootPart.Anchored then return end
		
		hitChar.Humanoid:TakeDamage(dmg)
		
		m.Flip(hitChar)
		m.Fling(hitChar.PrimaryPart, 20)
		local spawnAt = guy.CFrame
		guy:Destroy()
		
		local healGuy = m.MakePart("Ball", dataheal, lifetime)
		healGuy.CFrame = spawnAt
		--local particle = m.MakeParticlesByIntensity("Butterflies", Color3.new(0.772549, 0.831373, 0.137255), 5)
		--particle.Parent = healGuy
		local glow = m.MakeGlowByIntensity(Color3.new(0.619608, 0, 0.67451), intensity/2)
		glow.Parent = healGuy
		
		healGuy.Touched:Connect(function(hit)
			if hit.Parent==character then
				healGuy:Destroy()
				character.Humanoid.Health += heal
				local particle = m.MakeParticlesByIntensity("Sparkles", Color3.new(1, 0, 1), 25)
				particle.Rate = 0
				particle.Parent = character.HumanoidRootPart
				task.wait(0.2)
				particle:Emit(20)
				task.wait(8)
				--local particle = Instance.new("Sparkles")
				--particle.Color = Color3.new(0.745098, 1, 0.576471)
				--particle.Parent = character.HumanoidRootPart
				--task.wait(2)
				particle:Destroy()
			end
		end)
		m.ApplyVelocity(healGuy, character:GetPivot().Position-spawnAt.Position)
		healGuy.Parent = workspace.AttackParts
		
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
	m.ApplyVelocity(guy, path)


	if oldSpeed~=0 then m.SetSpeed(character, oldSpeed) end

end


return Use
