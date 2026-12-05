
local m = require(script.Parent)

-- MOVE STYLE: Barrage


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)
	
	
	local dmgPerHit = 6 -- remember it spam hits
	local pushStrength = 100
	
	
	-- make the player a hitbox
	local conns conns = m.RegisterWeaponPart(character,
		{character.Head, character.Torso, character["Left Arm"], character["Right Arm"]},
		dmgPerHit, function(hit, hitChar)
			m.Flip(hitChar)
			m.OnHitSquares(hitChar, Color3.new(0.623529, 1, 0.556863), 1)
			hitChar.CFrame *= CFrame.new(0, 0.2, 0)
		end
	, nil, true)

	-- indicator
	local glow = m.MakeGlowByIntensity(Color3.new(1, 0.921569, 0.0745098), 20)
	glow.Parent = character.HumanoidRootPart
	
	-- apply velocity (idk how to do a good push)
	local path = m.ForwardVector(character)*pushStrength
	local push = m.ApplyVelocity(character.HumanoidRootPart, path)[1]
	
	task.wait(0.2)
	
	push:Destroy()
	
	task.wait(0.8)
	
	for i, conn in conns do conn:Disconnect() end
	glow:Destroy()
	
	
	
end


return Use
