
local m = require(script.Parent)

-- MOVE STYLE: AoE



function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 0 -- it poisons
	local expandTime = 0.8
	local lingerTime = 1.5

	-- For visuals
	local intensity = 15

	-- Attack part properties
	local data1 = {
		Size = Vector3.zero,
		Color = Color3.new(0.611765, 0.258824, 0.67451),
		Transparency = 0.3,
	}
	local finalSize = Vector3.new(22,22,22)





	-- ATTACK ITSELF


	-- Make parts
	local guy = m.MakePart("Ball", data1, expandTime+lingerTime+5)
	guy.CFrame = character:GetPivot()
	guy.Anchored = true

	-- Visuals
	m.MakeFade(guy)
	local glow = m.MakeGlowByIntensity(Color3.new(0.662745, 0, 0.721569), intensity)
	glow.Parent = guy


	-- Damage
	m.RegisterWeaponPart(character, {guy}, dmg, function(hit, hitChar)
		m.StatusEffectPoison(hitChar, 25, 5, 1)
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
