
local m = require(script.Parent)

-- MOVE STYLE: Comet


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 24
	local repeats = 20
	local speed = 100
	local delay = 0.08 -- between each projectile
	local lifetime = 10
	
	local spawnSpread = 10
	local travelUpAmount = 100
	local goalSpread = 20

	-- For visuals
	local intensity = 50

	-- Attack part properties
	local data1 = {
		AssetName = "Boulder",
		Color = Color3.new(0, 1, 1),
		Size = Vector3.new(7,7,7),
		Material = "Ice",
		Anchored = true
	}
	local finalSize = Vector3.new(18,18,18)
	local rotateBy = CFrame.Angles(math.pi/2,0,0)




	-- ATTACK ITSELF
	local TweenService = game.TweenService

	--local oldSpeed = character.Humanoid.WalkSpeed
	--if oldSpeed~=0 then m.SetSpeed(character, 0) end
	
	
	-- shoot the rest of them
	for i = 1, repeats do

		-- Make parts
		local guy = m.MakePart("SSP", data1, lifetime)
		guy.CFrame = character:GetPivot()*
			CFrame.new(math.random()*spawnSpread-spawnSpread/2, -8, math.random()*spawnSpread-spawnSpread/2)*
			rotateBy*CFrame.Angles(math.pi/2, 0, 0) -- so it aims up

		-- Visuals
		--local glow = m.MakeGlowByIntensity(Color3.new(0.188235, 0.164706, 0.85098), intensity)
		--glow.Parent = part
		--local particle = m.MakeParticlesByIntensity("Fire", Color3.new(0.85,0.52, 0.25), intensity, true, repeats)
		--particle.Parent = part

		-- Damage
		m.RegisterWeaponPart(character, {guy}, dmg, function(hit, hitChar)
			hitChar.Humanoid.Sit = true
		end)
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
			local finalSpot = CFrame.lookAt(guy.Position, goal.Position)*CFrame.new(0, 0, -600)
			local downTween = TweenService:Create(guy,
				TweenInfo.new((finalSpot.Position-guy.Position).Magnitude/speed, Enum.EasingStyle.Linear),
				{CFrame = finalSpot})
			downTween:Play()
			downTween.Completed:Wait()
			-- effect upon hitting the ground
			guy:Destroy()
		end)

		task.wait(delay)
	end


end


return Use
