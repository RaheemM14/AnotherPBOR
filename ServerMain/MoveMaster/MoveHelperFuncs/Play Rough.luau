
local m = require(script.Parent)

-- MOVE STYLE: Thrash


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 9
	local duration = 1.5
	local tilesPerSec = 20
	local tileLifetime = 0.7

	-- For visuals
	local intensity = 20

	-- Attack part properties
	local data1 = {
		Size = Vector3.new(15,15,15),
		Color = Color3.new(0.984314, 0.54902, 1),
		Transparency = 0.8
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
		local particles:ParticleEmitter = m.MakeParticlesByIntensity("Stars", Color3.new(1, 0.917647, 0), intensity, true, tilesPerSec)
		particles.Size = NumberSequence.new(2)
		particles.Parent = guy
		local particles2 = m.MakeParticlesByIntensity("Hearts", Color3.new(1, 0, 0.0156863), intensity, true, tilesPerSec)
		particles2.Size = NumberSequence.new(2)
		particles2.Parent = guy

		-- Damage
		m.RegisterWeaponPart(character, {guy}, dmg, function(hit, hitChar)
			particles:Emit(2)
			particles2:Emit(2)
			m.Flip(hitChar)
			m.OnHitSquares(hitChar, Color3.new(1, 0, 0), 1)
		end)
		guy.Parent = workspace.AttackParts
		
		task.wait(timeBetweenTiles)
	end
	
end


return Use
