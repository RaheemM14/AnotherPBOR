local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local folder = ReplicatedStorage:WaitForChild("ObbyItems")

local KartanaFolder = folder:WaitForChild("KartanaBreakableObjects")

local player = Players.LocalPlayer

local function setupGroup(model)
	local trigger = model:WaitForChild("Trigger", 10)

	if not trigger then
		warn("No Trigger found in", model.Name)
		return
	end

	local cutTime = model:GetAttribute("CutTime") or 2
	local respawnTime = model:GetAttribute("RespawnTime") or 3

	local debounce = false

	local originalPositions = {}

	for _, obj in ipairs(model:GetDescendants()) do
		if obj:IsA("BasePart") and obj.Name == "cut" then
			originalPositions[obj] = obj.CFrame
		end
	end

	trigger.Touched:Connect(function(hit)
		if debounce then return end

		local character = player.Character
		if not character then return end

		if not hit:IsDescendantOf(character) then
			return
		end

		debounce = true

		task.delay(cutTime, function()

			-- Drop parts
			local center = model:GetPivot().Position

			for part in pairs(originalPositions) do
				if part.Parent then
					part.Anchored = false
					part.CanCollide = false

					local offset = part.Position - center

					local direction =
						offset.Magnitude > 0
						and offset.Unit
						or Vector3.new(0, 1, 0)

					part.AssemblyLinearVelocity =
						direction * math.random(20, 40) +
						Vector3.new(0, 25, 0)

					part.AssemblyAngularVelocity = Vector3.new(
						math.random(-15, 15),
						math.random(-15, 15),
						math.random(-15, 15)
					)
				end
			end

			local cutSound = Instance.new("Sound")
			cutSound.SoundId = "http://www.roblox.com/asset/?id=12222208"
			cutSound.Parent = trigger
			cutSound.RollOffMaxDistance = 200
			cutSound.Volume = 1
			cutSound:Play()

			task.wait(3)

			for part, originalCFrame in pairs(originalPositions) do
				if part.Parent then
					part.Anchored = true
					part.CanCollide = true

					part.AssemblyLinearVelocity = Vector3.zero
					part.AssemblyAngularVelocity = Vector3.zero
				end
			end

			task.wait(respawnTime - 3)

			-- Reset parts
			for part, originalCFrame in pairs(originalPositions) do
				if part.Parent then
					part.CFrame = originalCFrame
				end
			end

			debounce = false
		end)
	end)
end

for _, model in ipairs(KartanaFolder:GetChildren()) do
	local clone = model:Clone()
	clone.Parent = workspace

	setupGroup(clone)
end

return nil