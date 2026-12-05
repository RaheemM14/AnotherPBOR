
local m = require(script.Parent)

-- MOVE STYLE: RockSlide


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 50
	local repeats = 4
	local lifetime = 7.5
	local offset = 15

	-- For visuals
	local intensity = 25

	-- Attack part properties
	local data1 = {
		Size = Vector3.new(15,15,15),
		Color = Color3.new(0.356863, 0.364706, 0.411765),
		Anchored = true,
		CanCollide = true
	}





	-- ATTACK ITSELF

	for i = 1, repeats do
		-- Make parts
		local guy = m.MakePart("Ball", data1, lifetime)
		guy.CFrame = character:GetPivot() * CFrame.Angles(0, math.rad(360/repeats*i), 0) * CFrame.new(0,-4,offset)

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
