
local m = require(script.Parent)

-- MOVE STYLE: Barrage


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)
	

	-- Move stats
	local dmg = 30 -- remember it pierces
	local duration = 0.8
	local upSpeed = 60
	local expandTime = 1
	local lingerTime = 0.5

	-- For visuals
	local intensity = 55

	-- Attack part properties
	local data1 = {
		Size = Vector3.zero,
		Color = Color3.new(0.792157, 0.792157, 0.792157),
		Anchored = true
	}
	local fullSize = Vector3.new(20, 0.2, 20)
	
	
	
	-- ATTACK ITSELF
	
	-- rising up
	local path = Vector3.new(0, upSpeed, 0)
	local bv = m.ApplyVelocity(character.HumanoidRootPart, path)[1]
	bv.MaxForce = Vector3.new(0, 5000, 0)


	task.wait(duration)
	bv:Destroy()
	
	


	local oldSpeed = character.Humanoid.WalkSpeed
	if oldSpeed~=0 then m.SetSpeed(character, 0) end


	-- Make parts
	local guy = m.MakePart("Block", data1, expandTime+lingerTime+5)
	guy.CFrame = CFrame.new((character:GetPivot() * CFrame.new(0, -4, 0)).Position)

	-- Visuals

	-- Damage
	m.RegisterWeaponPart(character, {guy}, dmg, function(hit, hitChar)
		m.Flip(hitChar.HumanoidRootPart)
		m.OnHitSquares(hitChar, Color3.new(0.772549, 0.772549, 0.772549), 2, 2)
	end,nil,true)
	guy.Parent = workspace.AttackParts

	-- Growing
	local stillGrowing = true
	task.spawn(function()
		while stillGrowing do
			guy.CFrame = CFrame.new((character:GetPivot() * CFrame.new(0, -4, 0)).Position)
			task.wait(0.05)
		end
	end)
	m.SizeChangeStuttery(guy, fullSize, expandTime)

	task.wait(lingerTime)
	stillGrowing = false
	guy:Destroy()


	if oldSpeed~=0 then m.SetSpeed(character, oldSpeed) end
	
	
	
end


return Use
