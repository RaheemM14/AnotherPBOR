
local m = require(script.Parent)

-- MOVE STYLE: Special


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)
	
	-- SET UP VARIABLES
	
	-- Move stats
	local hitDMG = 110
	local swingTime = 0.8
	
	
	-- Attack part properties
	local data1 = {
		AssetName = "AquaTail"
	}
	local startSwingAngle = CFrame.Angles(math.pi/2, 0, math.pi) -- these dont do anything
	local endSwingAngle = CFrame.Angles(math.pi/2, 0, math.pi)
	
	
	
	
	
	-- ATTACK ITSELF
	local vinebase = m.MakePart("ServerStoragePart", data1, 20)
	vinebase.CFrame = character:GetPivot()*startSwingAngle
	vinebase.Anchored = true
	vinebase.Parent = workspace.AttackParts
	
	--print(vinebase.Parent)
	--print("a")
	--local n = tick()+10
	--while tick()<n do
	--	print(tick()..": "..vinebase.Parent.Name..", "..tostring(vinebase.CFrame))
	--	vinebase.CFrame = character:GetPivot()*startSwingAngle
	--	task.wait()
	--end
	
	-- Damage
	m.RegisterWeaponPart(character, vinebase:GetChildren(), hitDMG, function(hit, hitChar)
		m.Flip(hitChar)
		m.OnHitSquares(hitChar, Color3.new(0.168627, 0.360784, 0.509804), 6, 1)
		m.Fling(hitChar.HumanoidRootPart, 50)
	end)
	
	
	-- Tweens
	--local TweenService = game:GetService("TweenService")
	--local going = TweenService:Create(vinebase, TweenInfo.new(swingTime), {CFrame=character:GetPivot()*endSwingAngle})

	--task.wait(1)
	--going:Play()
	--going.Completed:Wait()
	
	--task.wait(1)
	--vinebase:Destroy()
	
	local startPos = character:GetPivot()*CFrame.new(0, 1.3, 0)
	
	local endAt
	
	-- following
	endAt = tick()+0.6
	while tick()<=endAt do
		vinebase.CFrame = startPos*startSwingAngle
		task.wait()
	end
	
	-- swinging
	endAt = tick()+swingTime
	while tick()<=endAt do
		local progress = 1 - (endAt-tick())/swingTime
		vinebase.CFrame = startPos*CFrame.Angles(math.pi/2, 0, math.pi*(1-2*progress))
		task.wait()
	end
	
	-- despawning
	endAt = tick()+1
	while tick()<=endAt do
		vinebase.CFrame = startPos*endSwingAngle
		task.wait()
	end
	
	vinebase:Destroy()
	
	
	
	
	
end


return Use
