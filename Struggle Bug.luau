
local m = require(script.Parent)

-- MOVE STYLE: AoE



function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 50
	local expandTime = 1.5
	local lingerTime = 3

	-- For visuals
	local intensity = 20

	-- Attack part properties
	local data1 = {
		Size = Vector3.zero,
		Color = Color3.new(0.945098, 1, 0.341176),
		Transparency = 0.4,
	}
	local finalSize = Vector3.new(17,17,17)





	-- ATTACK ITSELF


	-- Make parts
	local guy = m.MakePart("Ball", data1, expandTime+lingerTime+5)
	guy.CFrame = character:GetPivot()
	guy.Anchored = true

	-- Visuals
	m.MakeFade(guy)
	local glow = m.MakeGlowByIntensity(Color3.new(0.356863, 0.721569, 0.160784), intensity)
	glow.Parent = guy


	-- Damage
	m.RegisterWeaponPart(character, {guy}, dmg, function(hit, hitChar)
		m.MakeExplosion(hit.Position)
	end)
	guy.Parent = workspace.AttackParts


	-- Chargeup
	guy.CFrame = character:GetPivot()
	coroutine.wrap(function()
		m.SizeChangeStuttery(guy, finalSize, expandTime)
	end)()
	local endAt = tick()+expandTime
	while tick()<=endAt do
		guy.CFrame = character:GetPivot()
		task.wait()
	end
	guy.CFrame = character:GetPivot()

	task.wait(lingerTime)
	guy:Destroy()

end


return Use
