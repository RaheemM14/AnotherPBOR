local RunService = game:GetService("RunService")
local CollectionService = game:GetService("CollectionService")

local TAG = "Spinner"

local spinners = {}

local function setupSpinner(part)
	if not part:IsA("BasePart") then return end

	local speed =
		part:GetAttribute("Speed")
		or 5

	local axis =
		part:GetAttribute("SpinAxis")
		or Vector3.new(0, 1, 0)

	local safeAxis = axis.Magnitude > 0 and axis.Unit or Vector3.new(0, 1, 0)

	spinners[part] = {
		speed = speed,
		axis = safeAxis
	}
end

local function handleTagged(instance)
	if instance:IsA("BasePart") then
		setupSpinner(instance)

	elseif instance:IsA("Model") then
		for _, descendant in ipairs(instance:GetDescendants()) do
			if descendant:IsA("BasePart") then
				setupSpinner(descendant)
			end
		end
	end
end

for _, instance in ipairs(CollectionService:GetTagged(TAG)) do
	handleTagged(instance)
end

CollectionService:GetInstanceAddedSignal(TAG):Connect(handleTagged)


RunService.RenderStepped:Connect(function(deltaTime)
	-- for distance detection
	if not game.Players.LocalPlayer.Character then return end
	local plrPos = game.Players.LocalPlayer.Character:GetPivot().Position
	
	for part, data in pairs(spinners) do
		
		-- for distance detection
		if (plrPos-part.Position).Magnitude>2000 then continue end
		
		if part and part.Parent then
			local angle = data.speed * deltaTime

			part.CFrame *= CFrame.fromAxisAngle(data.axis, angle)
		else
			spinners[part] = nil
		end
	end
end)

return nil