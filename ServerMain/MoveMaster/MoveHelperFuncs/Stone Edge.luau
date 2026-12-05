
local m = require(script.Parent)

-- MOVE STYLE: RockSlide


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 50
	local repeats = 4
	local lifetime = 7.5
	local offset = 12

	-- For visuals
	local intensity = 50

	-- Attack part properties
	local data1 = {
		Size = Vector3.new(17,8,17),
		Color = Color3.new(0.741176, 0.509804, 0.184314),
		Material = "Slate",
		Anchored = true,
		CanCollide = true
	}





	-- ATTACK ITSELF

	for i = 1, repeats do
		-- Make parts
		local guy = m.MakePart("Block", data1, lifetime)
		guy.CFrame = character:GetPivot() * CFrame.Angles(0, math.rad(360/repeats*i), 0) *
			CFrame.new(0,-4+math.random()*2-1,offset)

		-- Visuals

		-- Damage
		m.RegisterWeaponPart(character, {guy}, dmg, function(hit, hitChar)
			m.Flip(hitChar)
			m.MakeExplosion(guy.Position)
			guy:Destroy()
		end)
		guy.Parent = workspace.AttackParts

	end

end


return Use
