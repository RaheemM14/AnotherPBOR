
local m = require(script.Parent)

-- MOVE STYLE: OneProjectile


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 30
	local timeBetweenMoves = 0.05
	local lingerTime = 1

	-- For visuals
	local intensity = 20

	-- Attack part properties
	local data1 = {
		Color = Color3.new(0.368627, 0.968627, 1),
		Transparency = 0.2,
		Anchored = true
	}
	local steps = {
		{Size=Vector3.new(3,3,6), Offset=CFrame.new(0, 0, -4)},
		{Size=Vector3.new(4,4,8), Offset=CFrame.new(0, 0, -10)},
		{Size=Vector3.new(7,7,12), Offset=CFrame.new(0, 0, -30)},
		{Size=Vector3.new(8,8,17), Offset=CFrame.new(0, 0, -60)},
		{Size=Vector3.new(8,8,20), Offset=CFrame.new(0, 0, -90)},
		{Size=Vector3.new(9,9,20), Offset=CFrame.new(0, 0, -120)}
	}





	-- ATTACK ITSELF


	local oldSpeed = character.Humanoid.WalkSpeed
	if oldSpeed~=0 then m.SetSpeed(character, 0) end

	-- Make parts
	local guy = m.MakePart("Block", data1, 60)
	
	-- Visuals
	local glow = m.MakeGlowByIntensity(Color3.new(0, 1, 0.933333), intensity)
	glow.Parent = guy


	-- Damage
	m.RegisterWeaponPart(character, {guy}, dmg, function(hit, hitChar)
		guy.Parent = nil
		m.StatusEffectFreeze(hitChar)
	end)
	guy.Parent = workspace.AttackParts


	-- Launching
	for i = 1, #steps do
		guy.CFrame = character:GetPivot()*steps[i].Offset
		guy.Size = steps[i].Size
		task.wait(timeBetweenMoves)
	end
	
	task.wait(lingerTime)
	guy:Destroy()


	if oldSpeed~=0 then m.SetSpeed(character, oldSpeed) end

end


return Use
