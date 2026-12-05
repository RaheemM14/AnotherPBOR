
local m = require(script.Parent)

-- MOVE STYLE: Punch


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 8 -- rememebr it spam hits
	local duration = 3
	local armLocation = CFrame.new(0, -7, 0) -- 0,-2,0 is the palm, recommended to make it a bit further

	-- For visuals
	local intensity = 45

	-- Attack part properties
	local data1 = {
		Color = Color3.new(0.266667, 1, 0),
		Size = Vector3.new(6,6,6),
		Transparency = 0.1,
		Material = "Neon"
	}





	-- ATTACK ITSELF

	local arm = character["Right Arm"]
	local shoulder:Motor6D = character.Torso["Right Shoulder"]

	-- Make parts
	local guy = m.MakePart("Ball", data1, duration+5)
	guy.CFrame = arm:GetPivot()*armLocation
	m.WeldParts(arm,guy)

	-- Visuals
	--local particle = m.MakeParticlesByIntensity("Fire", Color3.new(1, 1, 1), intensity)
	--particle.Parent = guy
	local glow = m.MakeGlowByIntensity(Color3.new(0, 1, 0.533333), intensity)
	glow.Parent = guy


	-- Damage
	m.RegisterWeaponPart(character, {guy}, dmg, function(hit, hitChar)
		m.OnHitSquares(hitChar, Color3.new(0.933333, 1, 0.921569), 2)
		m.Flip(hitChar.HumanoidRootPart)
		hitChar:PivotTo(hitChar:GetPivot()*CFrame.new(0,0.2,0))
	end, nil, true)
	guy.Parent = workspace.AttackParts



	-- Arm tweak
	local endAt = tick()+duration
	while tick()<=endAt do
		shoulder.C0 = CFrame.Angles(0, math.rad(math.random(105,150)), math.rad(math.random(75,150)))
		task.wait(0.1)
	end
	
	shoulder.C0 = CFrame.Angles(0, math.pi/2, 0)
	guy:Destroy()

end


return Use
