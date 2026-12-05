
local m = require(script.Parent)

-- MOVE STYLE: AoE



function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local currentMon = require(game.ServerScriptService.Main.DataStore).GetStat(plr, "BaseForm")
	local monLevels = require(game.ServerScriptService.Main.DataStore).GetStat(plr, "MonLevels")
	local dmg = math.clamp(monLevels[currentMon], 50, 150)
	local expandTime = 0.8
	local lingerTime = 1.5

	-- For visuals
	local intensity = dmg/3

	-- Attack part properties
	local data1 = {
		Size = Vector3.zero,
		Color = Color3.new(0.0941176, 0.247059, 0.364706),
		Transparency = 1-dmg/150,
		Material = "SmoothPlastic"
	}
	local finalSize = Vector3.new(20, 20, 20)





	-- ATTACK ITSELF


	-- Make parts
	local guy = m.MakePart("Ball", data1, expandTime+lingerTime+5)
	guy.CFrame = character:GetPivot()
	guy.Anchored = true

	-- Visuals
	m.MakeFade(guy)
	local glow = m.MakeGlowByIntensity(Color3.new(0.529412, 0.415686, 0.721569), intensity)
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
