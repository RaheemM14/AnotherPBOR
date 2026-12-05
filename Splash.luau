
local m = require(script.Parent)

-- MOVE STYLE: Barrage


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)
	
	m.OnHitSquares(character, Color3.new(1,1,1), 10, 1, nil, 10)
	character.Humanoid.Sit = true
	
end


return Use
