
local m = require(script.Parent)

-- MOVE STYLE: Flight


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 1 -- per block
	local duration = 7.5 -- of the move itself
	local tilesPerSec = 10
	local tileLifetime = 1

	-- For visuals
	local intensity = 10

	-- Attack part properties
	local data1 = {
		Size = Vector3.zero,
		Color = Color3.new(0.823529, 1, 0.960784),
		Anchored = true,
		CanCollide = true
	}
	local fullSize = Vector3.new(35, 0.2, 35)





	-- ATTACK ITSELF
	local TweenService = game:GetService("TweenService")
	local totalTiles = tilesPerSec*duration
	local timeBetweenTiles = 1/tilesPerSec
	
	m.ChangeSpeed(character.Humanoid, 20)


	local tiles = {}
	local endAt = tick()+duration
	coroutine.wrap(function()
		while tick()<=endAt do
			for i, tile in tiles do
				if tile.Position.Y > character.Position.Y-2.5 then
					tile.Position.Y = character.Position.Y-2.5
				end
			end
			task.wait(0.2)
		end
	end)()
	while tick()<=endAt do
		-- Make parts
		local guy = m.MakePart("Block", data1, tileLifetime+5)
		guy.CFrame = character:GetPivot() * CFrame.new(0, -3, 0) * CFrame.Angles(0, math.random()*2*math.pi, 0)

		-- Visuals

		-- Damage
		m.RegisterWeaponPart(character, {guy}, dmg, function(hit, hitChar)
			m.OnHitSquares(hitChar, Color3.new(0.8,0,0), 1)
		end)
		guy.Parent = workspace.AttackParts
		
		-- Growing
		local grow = TweenService:Create(guy, TweenInfo.new(0.1), {Size=fullSize})
		grow.Completed:Connect(function()
			local shrink = TweenService:Create(guy, TweenInfo.new(tileLifetime), {Size=Vector3.zero})
			shrink:Play()
			shrink.Completed:Wait()
			guy:Destroy()
		end)
		grow:Play()
		table.insert(tiles, guy)


		task.wait(timeBetweenTiles)
	end

	m.ChangeSpeed(character.Humanoid, -20)

end


return Use
