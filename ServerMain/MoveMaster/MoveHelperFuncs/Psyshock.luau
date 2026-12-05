
local m = require(script.Parent)

-- MOVE STYLE: AoE



function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 80
	local expandTime = 0.8
	local lingerTime = 1.5

	-- For visuals
	local intensity = 50

	-- Attack part properties
	local data1 = {
		Size = Vector3.zero,
		Color = Color3.new(0.94902, 0.380392, 1),
		Transparency = 0.1,
	}
	local finalSize = Vector3.new(19,19,19)





	-- ATTACK ITSELF


	-- Make parts
	local guy = m.MakePart("Ball", data1, expandTime+lingerTime+5)
	guy.CFrame = character:GetPivot()
	guy.Anchored = true

	-- Visuals
	m.MakeFade(guy)
	local particle = m.MakeParticlesByIntensity("Sparkles", Color3.new(0.917647, 0, 1), intensity)
	particle.Parent = guy
	local glow = m.MakeGlowByIntensity(Color3.new(0.227451, 0.721569, 0.172549), intensity)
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
