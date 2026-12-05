
local m = require(script.Parent)

-- MOVE STYLE: Comet


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 34
	local repeats = 20
	local speed = 180
	local delay = 0.04 -- between each projectile
	local lifetime = 10
	local fireDmg = 30
	local fireLifetime = 5
	
	local travelUpAmount = 200
	local goalSpread = 40

	-- For visuals
	local intensity = 85

	-- Attack part properties
	local data1 = {
		AssetName = "Meteor",
		--Color = Color3.new(0.219608, 0.0823529, 1),
		Size = Vector3.new(4,4,4),
		Anchored = true
	}
	local finalSize = Vector3.new(20,20,20)
	local rotateBy = CFrame.Angles(0,0,0)
	local fireData = {
		Size = Vector3.new(28, 16, 28),
		Anchored = true,
		Transparency = 1
	}




	-- ATTACK ITSELF
	local TweenService = game.TweenService

	--local oldSpeed = character.Humanoid.WalkSpeed
	--if oldSpeed~=0 then m.SetSpeed(character, 0) end
	
	
	-- shoot the rest of them
	for i = 1, repeats do

		-- Make parts
		local guy = m.MakePart("SSP", data1, lifetime)
		guy.CFrame = character:GetPivot()*rotateBy*CFrame.Angles(math.pi/2, 0, 0) -- so it aims up

		-- Visuals
		--local glow = m.MakeGlowByIntensity(Color3.new(0.188235, 0.164706, 0.85098), intensity)
		--glow.Parent = part
		local particle = m.MakeParticlesByIntensity("Fire", Color3.new(1, 1, 1), intensity, false, repeats)
		particle.Parent = guy
		local particle2 = m.MakeParticlesByIntensity("GlowingDot", Color3.new(1, 0.580392, 0.215686), intensity, true, repeats)
		particle2.Parent = guy

		-- Damage
		m.RegisterWeaponPart(character, {guy}, dmg, function(hit, hitChar)
			hitChar.Humanoid.Sit = true
		end)
		--function(hit)
		--	local firePart = m.MakePart("Block", fireData, fireLifetime)
		--	firePart.CFrame = CFrame.new(guy.Position)
		--	local fireParticle = m.MakeParticlesByIntensity("Fire", Color3.new(0.643137, 0.0235294, 1), intensity)
		--	fireParticle.Parent = firePart
		--	m.RegisterWeaponPart(character, {firePart}, fireDmg)
		--	firePart.Parent = workspace.AttackParts
		--	guy:Destroy()
		--end)
		guy.Parent = workspace.AttackParts

		-- rising and falling
		local upTween = TweenService:Create(guy, TweenInfo.new(travelUpAmount/speed, Enum.EasingStyle.Linear),
			{CFrame = character:GetPivot()*CFrame.new(0, travelUpAmount, 0)*rotateBy})
		upTween:Play()
		upTween.Completed:Connect(function()
			
			-- falling part starts here
			local goal = m.GetCurrentMousePosition(plr) *
				CFrame.new(math.random()*goalSpread-goalSpread/2, 0, math.random()*goalSpread-goalSpread/2)
			guy.CFrame = CFrame.lookAt(guy.Position, goal.Position)*rotateBy
			guy.Size = finalSize

			
			-- might as well use a tween for the falling
			local finalSpot = CFrame.lookAt(guy.Position, goal.Position)*
				CFrame.new(0, 0, -(goal.Position-guy.Position).Magnitude-speed*0.12)
			local downTween = TweenService:Create(guy,
				TweenInfo.new((finalSpot.Position-guy.Position).Magnitude/speed, Enum.EasingStyle.Linear),
				{CFrame = finalSpot})
			downTween:Play()
			downTween.Completed:Wait()
			

			-- effect upon hitting the ground
			local firePart = m.MakePart("Block", fireData, fireLifetime)
			firePart.CFrame = CFrame.new(goal.Position)
			local fireParticle = m.MakeParticlesByIntensity("Fire", Color3.new(0.643137, 0.0235294, 1), intensity)
			fireParticle.Parent = firePart
			m.RegisterWeaponPart(character, {firePart}, fireDmg)
			firePart.Parent = workspace.AttackParts
			guy:Destroy()
			
		end)

		task.wait(delay)
	end


end


return Use
