
local m = require(script.Parent)

-- MOVE STYLE: AoE



function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 2 -- spam hit
	local delay = 0.3 -- between walls
	local walls = 30
	local wallLifetime = 0.8

	-- For visuals
	local intensity = 40

	-- Attack part properties
	local data1 = {
		Size = Vector3.new(40,40,200),
		Color = Color3.new(0.2, 0, 1),
		Transparency = 0.8,
		Material = "Glass",
		AssetName = "WhirlWall"
	}
	local finalSize = Vector3.new(0,0,200)
	local rotateBy = CFrame.Angles(math.pi/2, 0, 0)





	-- ATTACK ITSELF

	local midpoint = character:GetPivot()*CFrame.new(0,50,0)

	for i = 1, walls do
		
		-- Make parts
		local guy = m.MakePart("SSP", data1, wallLifetime+5)
		guy.CFrame = midpoint*rotateBy

		-- Visuals
		--m.MakeFade(guy)
		--local glow = m.MakeGlowByIntensity(Color3.new(0.356863, 0.721569, 0.160784), intensity)
		--glow.Parent = guy


		-- Damage
		m.RegisterWeaponPart(character, {guy}, dmg, function(hit, hitChar)
			m.Flip(hitChar.HumanoidRootPart)
			m.OnHitSquares(hitChar, Color3.new(1,0,0), 2)
		end, nil, true)
		guy.Parent = workspace.AttackParts


		-- Shrinking
		local shrink = game.TweenService:Create(guy, TweenInfo.new(wallLifetime, Enum.EasingStyle.Linear),
			{Size=finalSize})
		shrink.Completed:Connect(function() guy:Destroy() end)
		shrink:Play()
		
		task.wait(delay)
		
	end


end


return Use
