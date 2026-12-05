
local m = require(script.Parent)

-- MOVE STYLE: Earthquake


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 50
	local expandTime = 0.3
	local lingerTime = 0.8

	-- For visuals
	local intensity = 55

	-- Attack part properties
	local data1 = {
		Size = Vector3.zero,
		Color = Color3.new(0.505882, 0.309804, 0.0588235),
		Anchored = true,
		Material = "Slate"
	}
	local fullSize = Vector3.new(70, 0.2, 70)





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
		character.Humanoid.Health += 50 -- (surprised gen) JIMADE???????????????????????????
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
