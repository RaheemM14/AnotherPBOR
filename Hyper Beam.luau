
local m = require(script.Parent)

-- MOVE STYLE: Beam


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 3 -- per block
	local duration = 2 -- of the move itself
	local tilesPerSec = 60
	local tilesPerBunch = 6 -- tilesPerBunch x tilesPerSec = actual tiles per second
	local tileLifetime = 0.4
	-- note: the specified offset coordinates do not factor in the size of the parts
	-- it just makes the origin of the part appear there
	local minOffset = Vector3.new(-4, 1.5, -25) -- left, down, back
	local maxOffset = Vector3.new(4, 5.5, -125) -- right, up, forward

	-- For visuals
	local intensity = 40

	-- Attack part properties
	local minSize = Vector3.new(4,4,30)
	local maxSize = Vector3.new(7,7,80)
	local data1 = {
		--Color = Color3.new(0.635294, 1, 0.215686),
		Transparency = 0.2,
		Anchored = true
	}
	local colors = {
		Color3.new(1, 0, 1),
		Color3.new(0.858824, 0.145098, 1),
		Color3.new(0.54902, 0.0352941, 0.639216),
		Color3.new(0, 0, 0),
	}





	-- ATTACK ITSELF
	local TweenService = game:GetService("TweenService")
	local totalTiles = tilesPerSec*duration
	local timeBetweenTiles = 1/tilesPerSec
	
	
	local oldSpeed = character.Humanoid.WalkSpeed
	if oldSpeed~=0 then m.SetSpeed(character, 0) end
	
	local maxZSoFar = minOffset.Z
	task.spawn(function()
		for i = 0, 20 do
			maxZSoFar = (maxOffset.Z-minOffset.Z)*i/20 + minOffset.Z
			task.wait()
		end
		maxZSoFar = maxOffset.Z
	end)

	local endAt = tick()+duration
	while tick()<=endAt do
		for i = 1, tilesPerBunch do
			-- Make parts
			data1["Color"] = colors[math.random(1,#colors)]
			data1["Size"] = Vector3.new(
				math.random()*(maxSize.X-minSize.X)+minSize.X,
				math.random()*(maxSize.Y-minSize.Y)+minSize.Y,
				math.random()*(maxSize.Z-minSize.Z)+minSize.Z
			)
			local guy = m.MakePart("Block", data1, tileLifetime)
			guy.CFrame = character:GetPivot()*CFrame.new(
				math.random()*(maxOffset.X-minOffset.X)+minOffset.X,
				math.random()*(maxOffset.Y-minOffset.Y)+minOffset.Y,
				math.random()*(maxZSoFar-minOffset.Z)+minOffset.Z -- i use maxZSoFar so it doesnt immediately spawn far away
			)

			-- Visuals
			local glow = m.MakeGlowByIntensity(Color3.new(0.509804, 1, 0.329412), intensity)
			glow.Brightness /= 3
			glow.Parent = guy

			-- Damage
			m.RegisterWeaponPart(character, {guy}, dmg, function(hit, hitChar)
				m.MakeExplosion(hitChar:GetPivot().Position)
				m.Flip(hitChar)
			end)
			guy.Parent = workspace.AttackParts
		end
		
		task.wait(timeBetweenTiles)
	end

	if oldSpeed~=0 then m.SetSpeed(character, oldSpeed) end
	
end


return Use
