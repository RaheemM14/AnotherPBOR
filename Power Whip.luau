
local m = require(script.Parent)

-- MOVE STYLE: Special


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)
	
	-- SET UP VARIABLES
	
	-- Move stats
	local hitDMG = 120
	local swingTime = 5
	
	
	-- Attack part properties
	local data1 = {
		AssetName = "PowerWhip"
	}
	local startSwingAngle = CFrame.Angles(math.pi/2, 0, math.pi/8) -- these dont do anything
	local endSwingAngle = CFrame.Angles(math.pi/2, 0, -math.pi)
	
	
	
	
	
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
		hitChar.Humanoid.Sit = true
	end)
	
	
	-- Tweens
	--local TweenService = game:GetService("TweenService")
	--local going = TweenService:Create(vinebase, TweenInfo.new(swingTime), {CFrame=character:GetPivot()*endSwingAngle})

	--task.wait(1)
	--going:Play()
	--going.Completed:Wait()
	
	--task.wait(1)
	--vinebase:Destroy()
	
	local startPos = character:GetPivot()
	
	local endAt
	
	-- following
	endAt = tick()+1
	while tick()<=endAt do
		vinebase.CFrame = startPos*startSwingAngle
		task.wait()
	end
	
	-- swinging
	endAt = tick()+swingTime
	while tick()<=endAt do
		local progress = 1 - (endAt-tick())/swingTime
		vinebase.CFrame = startPos*CFrame.Angles(math.pi/2, 0, math.pi*(1/8-(9/8)*progress))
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
