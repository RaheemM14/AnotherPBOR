
local m = require(script.Parent)

-- MOVE STYLE: Earthquake


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 60
	local expandTime = 0.2
	local lingerTime = 0.8
	
	local slowAmount = 30
	local slowDur = 10

	-- For visuals
	local intensity = 30

	-- Attack part properties
	local data1 = {
		Size = Vector3.zero,
		Color = Color3.new(0.945098, 0.568627, 0.109804),
		Anchored = true,
		Material = "Slate"
	}
	local fullSize = Vector3.new(60, 0.2, 60)





	-- ATTACK ITSELF
	
	local oldSpeed = character.Humanoid.WalkSpeed
	if oldSpeed~=0 then m.SetSpeed(character, 0) end


	-- Make parts
	local guy = m.MakePart("Block", data1, expandTime+lingerTime+5)
	guy.CFrame = CFrame.new((character:GetPivot() * CFrame.new(0, -4, 0)).Position)

	-- Visuals

	-- Damage
	m.RegisterWeaponPart(character, {guy}, dmg, function(hit, hitChar)
		guy.Parent = nil
		m.MakeExplosion(hit.Position, 60)
		m.Flip(hitChar.HumanoidRootPart)
		m.ChangeSpeed(hitChar, -slowAmount)
		task.wait(slowDur)
		m.ChangeSpeed(hitChar, slowAmount)
	end)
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
	stillGrowing = false
	
	task.wait(lingerTime)
	guy:Destroy()


	if oldSpeed~=0 then m.SetSpeed(character, oldSpeed) end

end


return Use
