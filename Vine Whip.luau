
local m = require(script.Parent)

-- MOVE STYLE: Special


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)
	
	-- SET UP VARIABLES
	
	-- Move stats
	local hitDMG = 10
	local slamDMG = 50
	local swings = 3
	local timePerSwingGoing = 0.8
	local timePerSwingComingBack = 0.5
	local slamTime = 0.5
	
	
	-- Attack part properties
	local data1 = {
		AssetName = "VineWhip"
	}
	local startSwingAngle = CFrame.Angles(math.pi/2, math.pi/8, 0)
	local endSwingAngle = CFrame.Angles(math.pi/2, -math.pi/2, 0)
	local endSwingRotatedUp = CFrame.Angles(math.pi*3/4, -math.pi/2, 0)
	
	
	
	
	
	-- ATTACK ITSELF
	local vinebase = m.MakePart("ServerStoragePart", data1, 20)
	vinebase.CFrame = character:GetPivot()*startSwingAngle
	local weld = Instance.new("Weld") -- using a normal weld so i can change C0
	weld.Part0 = vinebase
	weld.Part1 = character.PrimaryPart
	weld.C0 = startSwingAngle
	weld.Parent = vinebase
	vinebase.Parent = workspace.AttackParts
	
	
	-- Damage
	local bodypositions = {}
	local vines = {}
	local currentGoal = vinebase.Tip.Position
	m.RegisterWeaponPart(character, vinebase:GetChildren(), hitDMG, function(hit, hitChar)
		local bp = Instance.new("BodyPosition")
		bp.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
		bp.P = 100000
		bp.Position = currentGoal
		bp.Parent = hitChar.HumanoidRootPart
		table.insert(bodypositions, bp)
		table.insert(vines, m.StatusEffectBind(hitChar, vinebase.Color))
		vinebase.Destroying:Wait()
		m.OnHitSquares(hitChar, Color3.new(0.14902, 0.694118, 0), 6, 1)
		m.Flip(hitChar)
		hitChar.Humanoid:TakeDamage(slamDMG)
	end)
	
	coroutine.wrap(function()
		while vinebase~=nil and vinebase:FindFirstChild("Tip") do
			for i, bp in bodypositions do
				if not vinebase:FindFirstChild("Tip") then break end
				bp.Position = vinebase.Tip.Position
			end
			task.wait(0.05)
		end
		for i, bp in bodypositions do bp:Destroy() end
		for i, vinesGroup in vines do for j, vine in vinesGroup do vine:Destroy() end end
	end)()
	
	
	-- Tweens
	local TweenService = game:GetService("TweenService")
	local going = TweenService:Create(weld, TweenInfo.new(timePerSwingGoing), {C0=endSwingAngle})
	local comingBack = TweenService:Create(weld, TweenInfo.new(timePerSwingComingBack), {C0=startSwingAngle})
	local slamUp = TweenService:Create(weld, TweenInfo.new(slamTime/2), {C0=endSwingRotatedUp})
	local slamDown = TweenService:Create(weld, TweenInfo.new(slamTime/2), {C0=endSwingAngle})
	
	-- initial wild swings
	for i = 1, swings do
		going:Play()
		going.Completed:Wait()
		comingBack:Play()
		comingBack.Completed:Wait()
	end
	-- put it back where it was
	going:Play()
	going.Completed:Wait()
	-- slam the players down then destroy the vine
	slamUp:Play()
	slamUp.Completed:Wait()
	slamDown:Play()
	slamDown.Completed:Wait()
	task.wait(0.2)
	vinebase:Destroy()
	
	
	
	
end


return Use
