
local m = require(script.Parent)

-- MOVE STYLE: Punch


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 35
	local duration = 3
	local armLocation = CFrame.new(0, -5, 0) -- 0,-2,0 is the palm, recommended to make it a bit further

	-- For visuals
	local intensity = 7

	-- Attack part properties
	local data1 = {
		Color = Color3.new(0.988235, 0.592157, 1),
		Size = Vector3.new(1,7,2),
		Transparency = 0.2
	}





	-- ATTACK ITSELF

	local arm = character["Right Arm"]
	local shoulder:Motor6D = character.Torso["Right Shoulder"]

	-- Make parts
	local guy = m.MakePart("Block", data1, duration+5)
	guy.CFrame = arm:GetPivot()*armLocation
	m.WeldParts(arm,guy)

	-- Visuals
	local particle = m.MakeParticlesByIntensity("GlowingDot", Color3.new(0.737255, 0.615686, 1), intensity)
	particle.Parent = guy
	--local glow = m.MakeGlowByIntensity(Color3.new(0.109804, 0.117647, 0.403922), intensity)
	--glow.Parent = guy


	-- Damage
	m.RegisterWeaponPart(character, {guy}, dmg, function(hit, hitChar)
		guy.Parent = nil
		m.MakeExplosion(hit.Position, 15)
		m.Flip(hitChar.HumanoidRootPart)
	end)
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
