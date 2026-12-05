
local m = require(script.Parent)

-- MOVE STYLE: Pulse


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 6
	local expandTime = 0.1
	local lingerTime = 0.8
	local projDmg = 25
	local projLifetime = 30
	local projSpeed = 70

	-- For visuals
	local intensity = 40

	-- Attack part properties
	local data1 = {
		Size = Vector3.zero,
		Color = Color3.new(0, 0, 0),
		Anchored = true
	}
	local fullSize = Vector3.new(18, 1, 18)
	local projData = {
		Size = Vector3.new(3,3,3),
		Color = Color3.new(0, 0, 0)
	}





	-- ATTACK ITSELF
	
	local oldSpeed = character.Humanoid.WalkSpeed
	if oldSpeed~=0 then m.SetSpeed(character, 0) end


	-- Make parts
	local guy = m.MakePart("Ball", data1, expandTime+lingerTime+5)
	guy.CFrame = CFrame.new((character:GetPivot() * CFrame.new(0, -3, 0)).Position)
	local proj = m.MakePart("Ball", projData, projLifetime)
	proj.CFrame = character:GetPivot()

	-- Visuals

	-- Damage
	m.RegisterWeaponPart(character, {guy}, dmg, function(hit, hitChar)
		m.Flip(hitChar.HumanoidRootPart)
		m.OnHitSquares(hitChar)
		hitChar:PivotTo(hitChar:GetPivot()*CFrame.new(0, -0.2, 0))
	end, nil, true)
	guy.Parent = workspace.AttackParts

	local path = m.ForwardVector(character)*projSpeed
	m.RegisterWeaponPart(character, {proj}, projDmg, function(hit, hitChar)
		proj:Destroy()
		m.MakeExplosion(hit.Position, 10)
		m.Flip(hitChar.HumanoidRootPart)
	end)
	m.ApplyVelocity(proj, path)
	proj.Parent = workspace.AttackParts

	-- Growing
	local dontDeleteYet = true
	task.spawn(function()
		while dontDeleteYet do
			guy.CFrame = CFrame.new((character:GetPivot() * CFrame.new(0, -3, 0)).Position)
			task.wait(0.05)
		end
	end)
	m.SizeChangeStuttery(guy, fullSize, expandTime)
	
	task.wait(lingerTime)
	dontDeleteYet = false
	guy:Destroy()


	if oldSpeed~=0 then m.SetSpeed(character, oldSpeed) end

end


return Use
