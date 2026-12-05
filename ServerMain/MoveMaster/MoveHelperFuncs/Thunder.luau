
local m = require(script.Parent)

-- MOVE STYLE: Special


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)
	
	-- SET UP VARIABLES
	
	-- Move stats
	local hitDMG = 110
	local lingerTime = 2
	
	-- Visual data
	local intensity = 90
	
	-- Attack part properties
	local data1 = {
		AssetName = "Thunder",
		Anchored = true
	}
	local rotateBy = CFrame.Angles(0, 0, math.pi/2)
	
	
	
	
	
	-- ATTACK ITSELF
	local goal = m.GetCurrentMousePosition(plr)
	local thunder = m.MakePart("ServerStoragePart", data1, 20)
	thunder.CFrame = goal*rotateBy
	
	-- Damage
	local parts = thunder:GetChildren()
	table.insert(parts, thunder)
	m.RegisterWeaponPart(character, parts, hitDMG, function(hit, hitChar)
		m.Flip(hitChar)
		m.OnHitSquares(hitChar, Color3.new(0.984314, 1, 0), 9, 4, nil, 15)
		m.Fling(hitChar.HumanoidRootPart, 50)
	end)
	
	local glow = m.MakeGlowByIntensity(Color3.new(1,1,0), intensity)
	glow.Parent = thunder

	thunder.Parent = workspace.AttackParts
	thunder.CFrame = goal*rotateBy
	task.wait(1/30)
	thunder.CFrame = goal*rotateBy
	
	
	local endAt = tick()+lingerTime
	local innerWave = thunder.InnerWave
	innerWave.WeldConstraint:Destroy()
	innerWave.Anchored = true
	local outerWave = thunder.OuterWave
	outerWave.WeldConstraint:Destroy()
	outerWave.Anchored = true
	while tick()<=endAt do
		innerWave.CFrame*=CFrame.Angles(0, math.pi/8, 0)
		outerWave.CFrame*=CFrame.Angles(0, math.pi/8, 0)
		task.wait()
	end
	
	
	
	thunder:Destroy()
	
	
	
	
end


return Use
