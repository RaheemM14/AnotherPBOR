
local m = require(script.Parent)

-- MOVE STYLE: AoE



function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 200
	local expandTime = 1
	local lingerTime = 5

	-- For visuals
	local intensity = 90

	-- Attack part properties
	local data1 = {
		Size = Vector3.zero,
		Color = Color3.new(1, 0, 0),
		Transparency = 0.2,
	}
	local data2 = {
		Size = Vector3.zero,
		Color = Color3.new(1, 1, 1),
		Transparency = 0.1,
	}
	local finalSize1 = Vector3.new(35, 35, 35)
	local finalSize2 = Vector3.new(35, 10, 35)





	-- ATTACK ITSELF


	-- Make parts
	local guy = m.MakePart("Ball", data1, expandTime+lingerTime+5)
	guy.CFrame = character:GetPivot()
	guy.Anchored = true
	local guy2 = m.MakePart("Ball", data2, expandTime+lingerTime+5)
	guy2.CFrame = character:GetPivot()
	guy2.Anchored = true

	-- Visuals
	local particles1 = m.MakeParticlesByIntensity("Fire", Color3.new(1,0,0), intensity)
	particles1.Parent = guy
	local particles2 = m.MakeParticlesByIntensity("Fire", Color3.new(1, 1, 1), intensity)
	particles2.Parent = guy
	local glow = m.MakeGlowByIntensity(Color3.new(1, 0, 0), intensity)
	glow.Parent = guy


	-- Damage
	m.RegisterWeaponPart(character, {guy, guy2}, dmg, function(hit, hitChar)
		m.MakeExplosion(hit.Position, 90)
	end)
	guy.Parent = workspace.AttackParts
	guy2.Parent = workspace.AttackParts


	-- Chargeup
	guy.CFrame = character:GetPivot()
	task.spawn(function()
		m.SizeChangeStuttery(guy, finalSize1, expandTime)
	end)
	task.spawn(function()
		m.SizeChangeStuttery(guy2, finalSize2, expandTime)
	end)
	local endAt = tick()+expandTime
	while tick()<=endAt do
		guy.CFrame = character:GetPivot()
		guy2.CFrame = character:GetPivot()
		task.wait()
	end
	guy.CFrame = character:GetPivot()
	guy2.CFrame = character:GetPivot()
	
	m.SetSpeed(character, 0)

	task.wait(lingerTime)
	guy:Destroy()
	guy2:Destroy()

	character.Humanoid.Health -= 100000 -- sosoruze korewa!

end


return Use
