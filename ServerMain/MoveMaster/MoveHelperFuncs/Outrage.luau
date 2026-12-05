
local m = require(script.Parent)

-- MOVE STYLE: Thrash


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 5
	local duration = 1.5
	local tilesPerSec = 20
	local tileLifetime = 0.7
	
	local epdmg = 9
	local epspeed = 110
	local epdelay = 1/60 -- between each projectile
	local eplifetime = 10
	local epspread = 20

	-- For visuals
	local intensity = 75

	-- Attack part properties
	local data1 = {
		Size = Vector3.new(17,17,17),
		--Color = Color3.new(1, 1, 1),
		Transparency = 0.2
	}
	local epdata = {
		--Color = Color3.new(0.870588, 0.12549, 1),
		Size = Vector3.new(4,6,4),
		Material = "Neon",
	}
	local colors = {
		Color3.new(0.607843, 0.054902, 1),
		Color3.new(0.917647, 0.298039, 1),
		Color3.new(1, 0.85098, 0),
	}





	-- ATTACK ITSELF
	local totalTiles = tilesPerSec*duration
	local timeBetweenTiles = 1/tilesPerSec
	
	-- dash setup
	

	-- Visuals
	local glow = m.MakeGlowByIntensity(Color3.new(1, 0.968627, 0), intensity)
	glow.Parent = character.HumanoidRootPart
	local particle = m.MakeParticlesByIntensity("Fire", Color3.new(0.815686, 0.258824, 1), intensity)
	particle.Parent = character.HumanoidRootPart
	
	local doneThrashing = false
	
	task.spawn(function()
		-- shoot the rest of them
		while not doneThrashing do

			-- Make parts
			data1["Color"] = colors[math.random(1,#colors)]
			local guy = m.MakePart("Ball", epdata, eplifetime)
			guy.CFrame = character:GetPivot()*
				CFrame.new(math.random()*epspread-epspread/2, -10, math.random()*epspread-epspread/2)


			-- Damage
			m.RegisterWeaponPart(character, {guy}, epdmg, function(hit, hitChar)
				m.MakeExplosion(hit.Position)
				m.Flip(hitChar.HumanoidRootPart)
				hitChar:PivotTo(hitChar:GetPivot()*CFrame.new(0, 0.5, 0))
			end)

			-- rising and falling
			local path = Vector3.new(0, epspeed, 0)
			m.ApplyVelocity(guy, path)

			guy.Parent = workspace.AttackParts

			task.wait(epdelay)
		end

		glow:Destroy()
		particle:Destroy()
	end)
	
	
	
	local endAt = tick()+duration
	-- trap the player in place
	task.spawn(function()
		while tick()<=endAt do
			character:PivotTo(character:GetPivot()*CFrame.Angles(0, math.random()*2*math.pi, 0))
			task.wait()
		end
	end)
	-- damage parts
	while tick()<=endAt do
		-- Make parts
		data1["Color"] = colors[math.random(1,#colors)]
		local guy = m.MakePart("Ball", data1, tileLifetime)
		guy.CFrame = character:GetPivot()*CFrame.new(0, 0.5, 0)

		-- Visuals
		--local particles = m.MakeParticlesByIntensity("Cuts", Color3.new(1, 1, 1), intensity, true, tilesPerSec)
		--particles.Parent = guy

		-- Damage
		m.RegisterWeaponPart(character, {guy}, dmg, function(hit, hitChar)
			m.Flip(hitChar)
			m.OnHitSquares(hitChar, Color3.new(1, 0, 0), 1)
		end)
		guy.Parent = workspace.AttackParts
		
		task.wait(timeBetweenTiles)
	end
	doneThrashing = true
	
end


return Use
