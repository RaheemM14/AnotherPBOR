
local m = require(script.Parent)

-- MOVE STYLE: FusionBolt


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)
	
	-- SET UP VARIABLES
	
	-- Move stats
	local dmg = 30 -- x2
	local speed = math.max(character.Humanoid.WalkSpeed+10, 100)
	local duration = 0.8 -- x2
	local timeBetween = 0.5
	
	-- For visuals
	local intensity = 20
	
	-- Attack part properties
	local data1 = {
		AssetName = "DoubleKick"
	}
	local finalSize = Vector3.new(18,18,18)
	
	
	
	
	
	-- ATTACK ITSELF
	
	for i = 1, 2 do
		local part = m.MakePart("SSP", data1, duration+5)
		part.CFrame = character:GetPivot()

		-- Visuals
		--local glow = m.MakeGlowByIntensity(Color3.new(0.839216, 0.505882, 0.85098), intensity)
		--glow.Parent = part
		--local particle = m.MakeParticlesByIntensity("WaterSplash", Color3.new(1, 1, 1), intensity)
		--particle.Parent = part

		-- Add the part to the workspace
		part.Parent = workspace.AttackParts
		local weld = m.WeldParts(character.HumanoidRootPart, part)

		m.RegisterWeaponPart(character, {part}, dmg, function(hit, hitChar)
			weld:Destroy()
			part.Anchored = true
			part.ParticleEmitter.Enabled = false
			local boomOut = game.TweenService:Create(part, TweenInfo.new(0.5), {Size=finalSize, Transparency = 1})
			boomOut:Play()
			boomOut.Completed:Wait()
			part:Destroy()
		end)



		-- Create velocity object
		local path = m.ForwardVector(character)*speed
		local bv = m.ApplyVelocity(character.HumanoidRootPart, path)[1]

		bv.MaxForce = Vector3.new(math.huge, 0, math.huge)

		task.wait(duration)


		part:Destroy()
		bv:Destroy()
		
		
		task.wait(timeBetween)
	end
	
end


return Use
