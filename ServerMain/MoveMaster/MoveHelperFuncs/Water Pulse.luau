
local m = require(script.Parent)

-- MOVE STYLE: Barrage

function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 33
	local repeats = 4
	local speed = 85
	local delay = 0.15 -- between each projectile
	local lifetime = 30

	-- For visuals
	local intensity = 35

	-- Attack part properties
	local data1 = {
		AssetName = "ThickRing",
		Color = Color3.new(0.74902, 0.909804, 0.941176),
		Size = Vector3.new(7.5,1.5,7.5),
		Transparency = 0.3
	}
	local rotateBy = CFrame.Angles(math.pi/2, 0, 0)




	-- ATTACK ITSELF

	local oldSpeed = character.Humanoid.WalkSpeed
	if oldSpeed~=0 then m.SetSpeed(character, 0) end

	for i = 1, repeats do
		-- Travel path
		local path = m.ForwardVector(character)*speed

		-- Make parts
		local guy = m.MakePart("SSP", data1, lifetime)
		guy.CFrame = character:GetPivot()*CFrame.new(0,0,-7)*rotateBy
		--m.ApplyVelocity(guy, path)

		-- Visuals
		local particles = m.MakeParticlesByIntensity("WaterSplash", Color3.new(1, 1, 1), intensity, false, 1)
		particles.Parent = guy

		-- Damage
		m.RegisterWeaponPart(character, {guy}, dmg, function(hit, hitChar)
			m.Flip(hitChar)
			guy:Destroy()
		end)
		guy.Parent = workspace.AttackParts
		
		task.spawn(function()
			local lastMoveAt = tick()
			while guy do
				-- shrink
				for i = 1, 20 do
					guy.Size = data1.Size*(1-(i/20*0.2)) -- 1x to 0.8x
					guy.Transparency = data1.Transparency*(1-i/20) -- 1x to 0x
					guy.Position = guy.Position+path*(tick()-lastMoveAt)
					lastMoveAt = tick()
					task.wait()
				end
				for i = 20, 1, -1 do
					guy.Size = data1.Size*(1-(i/20*0.2)) -- 1x to 0.8x
					guy.Transparency = data1.Transparency*(1-i/20) -- 1x to 0x
					guy.Position = guy.Position+path*(tick()-lastMoveAt)
					lastMoveAt = tick()
					task.wait()
				end
				
				-- grow
				for i = 1, 20 do
					guy.Size = data1.Size*(1+(i/30*0.4)) -- 1x to 1.4x
					guy.Transparency = data1.Transparency*(1+i/20) -- 1x to 2x
					guy.Position = guy.Position+path*(tick()-lastMoveAt)
					lastMoveAt = tick()
					task.wait()
				end
				for i = 20, 1, -1 do
					guy.Size = data1.Size*(1+(i/30*0.4)) -- 1x to 1.4x
					guy.Transparency = data1.Transparency*(1+i/20) -- 1x to 2x
					guy.Position = guy.Position+path*(tick()-lastMoveAt)
					lastMoveAt = tick()
					task.wait()
				end
			end
		end)

		task.wait(delay)
	end

	if oldSpeed~=0 then m.SetSpeed(character, oldSpeed) end

end


return Use
