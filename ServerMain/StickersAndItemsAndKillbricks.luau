
local Players = game:GetService("Players")
local DataStore = require(script.Parent.DataStore)

local messageEvent = game.ReplicatedStorage.MessagesEvent
local stickers = workspace.Stickers
local items = workspace.Items

local stickerCooldown = 5
local itemCooldown = 60

local module = {}



for i, sticker in stickers:GetChildren() do
	local debounce = false
	sticker.Touched:Connect(function(hit)
		if debounce then return end
		debounce = true
		local hitChar = hit.Parent
		local plr = Players:GetPlayerFromCharacter(hitChar)
		if plr then
			if hitChar.Humanoid.Health > 0 then
				-- sticker collected
				sticker.Parent = nil
				task.delay(stickerCooldown, function() sticker.Parent = stickers end)
				
				-- unlock the mon and decide what message to send
				local unlockMessage
				local unlockedMons = DataStore.GetStat(plr, "EarnedUnlockedMons")
				if table.find(unlockedMons, sticker.Name) then
					unlockMessage = "You already have "..sticker.Name.."!"
				else
					unlockMessage = "You got "..sticker.Name.."!"
					table.insert(unlockedMons, sticker.Name)
					DataStore.SetStat(plr, "EarnedUnlockedMons", unlockedMons)
				end
				messageEvent:FireClient(plr, "Sticker", sticker.Name, unlockMessage)
			end
		end
		debounce = false
	end)
end



for i, item in items:GetChildren() do
	local debounce = false
	item.Touched:Connect(function(hit)
		if debounce then return end
		debounce = true
		local hitChar = hit.Parent
		local plr = Players:GetPlayerFromCharacter(hitChar)
		if plr then
			if hitChar.Humanoid.Health > 0 then
				-- item collected
				item.Parent = nil
				task.delay(itemCooldown, function() item.Parent = items end)
				
				-- give them the item
				local inventory = DataStore.GetStat(plr, "Inventory")
				inventory[item.Name] = inventory[item.Name]~=nil and inventory[item.Name]+1 or 1
				DataStore.SetStat(plr, "Inventory", inventory)
			end
		end
		debounce = false
	end)
end


-- i am also gonna put obby teleports here
-- techncially they can go in any serverside script so ya
local obbyTps = workspace.ObbyTeleports

do
	local debounce = false
	obbyTps.kartana.Touched:Connect(function(hit)
		if debounce then return end
		debounce = true
		local hitChar = hit.Parent
		local plr = Players:GetPlayerFromCharacter(hitChar)
		if plr then
			if hitChar.Humanoid.Health > 0 then
				task.wait(2)
				messageEvent:FireClient(plr, "JoinObby", "Ultra Forest", "CombativeInfernape", nil,
					require(script.Parent.SpawnpointHandler).Checkpoints.Kartana.Start.CFrame*CFrame.new(0,5,0))
				task.wait(12)
				DataStore.SetStat(plr, "CurrentObby", "Kartana")
				DataStore.SetStat(plr, "Checkpoint", "Start")
				-- also respawn the player
				task.wait(1) -- brief delay so the player can recognize CurrentObby is no longer "None"
				plr:LoadCharacterAsync()
			end
		end
		debounce = false
	end)
end
do
	local debounce = false
	obbyTps.reshiram.Touched:Connect(function(hit)
		if debounce then return end
		debounce = true
		local hitChar = hit.Parent
		local plr = Players:GetPlayerFromCharacter(hitChar)
		if plr then
			if hitChar.Humanoid.Health > 0 then
				task.wait(2)
				messageEvent:FireClient(plr, "JoinObby", "White Castle", "CombativeInfernape", nil,
					require(script.Parent.SpawnpointHandler).Checkpoints.Reshiram.Start.CFrame*CFrame.new(0,5,0))
				task.wait(12)
				DataStore.SetStat(plr, "CurrentObby", "Reshiram")
				DataStore.SetStat(plr, "Checkpoint", "Start")
				-- also respawn the player
				task.wait(1) -- brief delay so the player can recognize CurrentObby is no longer "None"
				plr:LoadCharacterAsync()
			end
		end
		debounce = false
	end)
end
do
	local debounce = false
	obbyTps.regirock.Touched:Connect(function(hit)
		if debounce then return end
		debounce = true
		local hitChar = hit.Parent
		local plr = Players:GetPlayerFromCharacter(hitChar)
		if plr then
			if hitChar.Humanoid.Health > 0 then
				task.wait(2)
				messageEvent:FireClient(plr, "JoinObby", "Rock Peak Ruins", "CombativeInfernape", nil,
					require(script.Parent.SpawnpointHandler).Checkpoints.Regirock.Start.CFrame*CFrame.new(0,5,0))
				task.wait(12)
				DataStore.SetStat(plr, "CurrentObby", "Regirock")
				DataStore.SetStat(plr, "Checkpoint", "Start")
				-- also respawn the player
				task.wait(1) -- brief delay so the player can recognize CurrentObby is no longer "None"
				plr:LoadCharacterAsync()
			end
		end
		debounce = false
	end)
end




-- below part is pasted directly from alp's killbrick script
-- i am obsessed with having very few scripts idk why

local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")

local TAG = "KillPart"

local function onTouched(hit)
	if hit.Parent and hit.Parent:IsA("Accessory") then
		return
	end

	local character = hit:FindFirstAncestorOfClass("Model")
	if not character then return end

	local humanoid = character:FindFirstChildOfClass("Humanoid")
	if not humanoid then return end
	if humanoid.Health <= 0 then return end

	humanoid.Health = 0
end

for _, part in ipairs(CollectionService:GetTagged(TAG)) do
	if part:FindFirstAncestor("ZoneThings") then
		part.Parent = workspace.ServerSideKillbricks
	end
	part.Touched:Connect(onTouched)
end

CollectionService:GetInstanceAddedSignal(TAG):Connect(function(part)
	if part:FindFirstAncestor("ZoneThings") then
		part.Parent = workspace.ServerSideKillbricks
	end
	part.Touched:Connect(onTouched)
end)





return module
