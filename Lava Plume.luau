
local m = require(script.Parent)

-- MOVE STYLE: Barrage


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)
	
	-- SET UP VARIABLES
	
	-- Move stats
	local dmg = 4 -- it pierces
	local repeats = 10
	local delay = 0.15 -- between each projectile
	local growingSpeed = 120
	local growingTime = 2
	local fullyGrownSpeed = 60
	local fullyGrownTime = 3
	
	-- For visuals
	local intensity = 40
	
	-- Attack part properties
	local data1 = {
		Size = Vector3.new(2, 2, 2),
		--Color = Color3.new(1, 0.501961, 0.0627451)
		Transparency = 0.2,
		Anchored = true
	}
	local finalSize = Vector3.new(25,25,25)

	local colors = {
		Color3.new(1, 0.501961, 0.0627451),
		Color3.new(1, 0.792157, 0.0392157),
		Color3.new(1, 0.870588, 0.14902),
		Color3.new(1, 0.235294, 0.101961),
		Color3.new(1, 0.407843, 0.133333),
	}
	
	
	
	
	-- ATTACK ITSELF
	
	--local oldSpeed = character.Humanoid.WalkSpeed
	--if oldSpeed~=0 then m.SetSpeed(character, 0) end
	
	for i = 1, repeats do
		
		-- Make parts
		data1["Color"] = colors[math.random(1,#colors)]
		local part = m.MakePart("Block", data1, growingTime+fullyGrownTime+5)
		part.CFrame = character:GetPivot()*CFrame.new(0,0,-3)
		--local bv = m.ApplyVelocity(part, path)[1]
		
		-- Visuals
		local glow = m.MakeGlowByIntensity(part.Color, intensity)
		glow.Parent = part
		--local particle = m.MakeParticlesByIntensity("Fire", Color3.new(0.85,0.52, 0.25), intensity, true, repeats)
		--particle.Parent = part
		
		-- Damage
		m.RegisterWeaponPart(character, {part}, dmg, function(hit, hitChar)
			hitChar.Humanoid.Sit = true
		end, nil, true)
		part.Parent = workspace.AttackParts
		
		-- making it spin and stuff
		task.spawn(function()
			local directionOfTravel = CFrame.lookAt(Vector3.zero, m.ForwardVector(character)).Rotation
			local doneGrowing = false
			task.spawn(function()
				m.SizeChangeStuttery(part, finalSize, growingTime)
				doneGrowing = true
				task.wait(0.2)
			end)

			while not doneGrowing do
				part.CFrame = CFrame.new(part.Position)*directionOfTravel*
					CFrame.new(0, 0, -fullyGrownSpeed/30)*
					CFrame.Angles(
						math.random()*2*math.pi,
						math.random()*2*math.pi,
						math.random()*2*math.pi
					)
				--part.Orientation = Vector3.new(math.random()*360, math.random()*360, math.random()*360)
				task.wait(1/30)
			end
			task.wait(0.2)
			local nextFade = tick()+fullyGrownTime/6
			while part.Transparency~=1 do
				part.CFrame = CFrame.new(part.Position)*directionOfTravel*
					CFrame.new(0, 0, -fullyGrownSpeed*0.1)*
					CFrame.Angles(
					math.random()*2*math.pi,
					math.random()*2*math.pi,
					math.random()*2*math.pi
				)
				--part.Orientation = Vector3.new(math.random()*360, math.random()*360, math.random()*360)
				if tick() >= nextFade then
					nextFade = tick()+fullyGrownTime/6
					part.Transparency += (1 - data1["Transparency"])/6
				end
				task.wait(0.1)
			end
			part:Destroy()
			
			
		end)
		
		task.wait(delay)
	end

	--if oldSpeed~=0 then m.SetSpeed(character, oldSpeed) end
	
end


return Use
