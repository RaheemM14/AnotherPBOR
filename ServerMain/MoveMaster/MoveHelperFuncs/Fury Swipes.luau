
local m = require(script.Parent)

-- MOVE STYLE: Thrash


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 5 -- per block -- remember that this move spam-hits (no Touched blacklist)
	local duration = math.random()*2+2 -- of the move itself
	local tilesPerSec = 10
	local tileLifetime = 0.7

	-- For visuals
	local intensity = 25

	-- Attack part properties
	local data1 = {
		Size = Vector3.new(7,7,7),
		Color = Color3.new(1, 1, 1),
		Transparency = 0.2
	}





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
		local particles = m.MakeParticlesByIntensity("Cuts", Color3.new(1, 1, 1), intensity, true, tilesPerSec)
		particles.Parent = guy

		-- Damage
		m.RegisterWeaponPart(character, {guy}, dmg, function(hit, hitChar)
			particles:Emit(4)
			m.Flip(hitChar)
			m.OnHitSquares(hitChar, Color3.new(1, 0, 0), 1)
		end, nil, true)
		guy.Parent = workspace.AttackParts
		
		task.wait(timeBetweenTiles)
	end
	
end


return Use
