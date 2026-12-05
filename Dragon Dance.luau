
local m = require(script.Parent)

-- MOVE STYLE: Barrage


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)
	
	local duration = 2
	local upSpeed = 40
	
	
	
	-- create indicator
	local data = {AssetName = "DragonDance"}
	local indicator = m.MakePart("SSP", data, duration+5)
	indicator.CFrame = character:GetPivot()
	m.WeldParts(character.HumanoidRootPart, indicator)
	indicator.Parent = workspace.AttackParts
	
	-- rising up
	local path = Vector3.new(0, upSpeed, 0)
	local bv = m.ApplyVelocity(character.HumanoidRootPart, path, true)[1]
	bv.MaxForce = Vector3.new(0, 5000, 0)


	task.wait(duration)
	indicator:Destroy()
	bv:Destroy()
	
	
	
end


return Use
