
local m = require(script.Parent)

-- MOVE STYLE: Thrash


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 8
	local duration = 0.5
	local tilesPerSec = 30
	local tileLifetime = 0.8

	-- For visuals
	local intensity = 15

	-- Attack part properties
	local data1 = {
		Size = Vector3.new(7, 7, 7),
		Color = Color3.new(1, 1, 0),
		Transparency = 0.7
	}
	local finalSize = Vector3.new(12,12,12)





	-- ATTACK ITSELF
	local totalTiles = tilesPerSec*duration
	local timeBetweenTiles = 1/tilesPerSec
	
	-- dash setup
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
		local guy = m.MakePart("Ball", data1, tileLifetime)
		guy.CFrame = character:GetPivot()*CFrame.new(0, 0.5, 0)

		-- Visuals
		--local particles = m.MakeParticlesByIntensity("Cuts", Color3.new(1, 1, 1), intensity, true, tilesPerSec)
		--particles.Parent = guy

		-- Damage
		m.RegisterWeaponPart(character, {guy}, dmg, function(hit, hitChar)
			m.Flip(hitChar)
			guy.Anchored = true
			local boomOut = game.TweenService:Create(guy, TweenInfo.new(0.5), {Size=finalSize, Transparency = 1})
			boomOut:Play()
			boomOut.Completed:Wait()
			guy:Destroy()
		end)
		guy.Parent = workspace.AttackParts
		
		task.wait(timeBetweenTiles)
	end
	
end


return Use
