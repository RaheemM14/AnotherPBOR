
local m = require(script.Parent)

-- MOVE STYLE: Dash


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 5 -- per block
	local speed = math.max(character.Humanoid.WalkSpeed+10, 120)
	local duration = 1.5 -- of the move itself
	local tilesPerSec = 20
	local tileLifetime = 1

	-- For visuals
	local intensity = 15

	-- Attack part properties
	local data1 = {
		Size = Vector3.new(3, 3, 3),
		Color = Color3.new(0.705882, 0.705882, 0.705882),
		Transparency = 0,
		Material = "Metal",
		Anchored = true
	}





	-- ATTACK ITSELF
	local TweenService = game:GetService("TweenService")
	local totalTiles = tilesPerSec*duration
	local timeBetweenTiles = 1/tilesPerSec
	
	-- dash setup
	local path = m.ForwardVector(character)*speed
	local bv = m.ApplyVelocity(character.HumanoidRootPart, path)[1]
	
	
	local partRotation = CFrame.lookAt(Vector3.zero, path).Rotation

	local endAt = tick()+duration
	while tick()<=endAt do
		-- Make parts
		local guy = m.MakePart("Block", data1, tileLifetime)
		guy.CFrame = CFrame.new(character:GetPivot().Position)*partRotation

		-- Visuals

		-- Damage
		m.RegisterWeaponPart(character, {guy}, dmg, function(hit, hitChar)
			m.MakeExplosion(hitChar:GetPivot().Position)
			m.Flip(hitChar)
		end)
		guy.Parent = workspace.AttackParts
		
		-- you can aim it
		path = m.ForwardVector(character)*speed
		bv.Velocity = path
		
		task.wait(timeBetweenTiles)
	end
	
	bv:Destroy()
end


return Use
