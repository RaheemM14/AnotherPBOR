local Players = game.Players

local player = Players.LocalPlayer

local allGui = player.PlayerGui.OldLookGui







game.StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList,false)


-- automatically close player list for mobile players
if game.UserInputService.TouchEnabled then
	allGui.PlayerListContainer:Destroy()
	return nil
end



-- Icon setup
local icons = {
	None = "",
	Creator = "rbxasset://textures/ui/icon_placeowner.png",
	Premium = "rbxasset://87889752729892",
}
-- bc: rbxassetid://125975749479136
-- tbc: rbxassetid://90711986429708
-- obc: rbxassetid://87889752729892
--Friend = "rbxasset://textures/ui/icon_friends_16.png",
-- https://devforum.roblox.com/t/all-roblox-studio-icons/1376612




-- Initialization
local playerListFrame = allGui.PlayerListContainer.ScrollList
local initPlrRow = playerListFrame.template
initPlrRow.Parent = nil
local initFriendRow = playerListFrame.friendtemplate
initFriendRow.Parent = nil

local premiumOrOwner = {} -- for listing out whether a person is premium or owner
local isFriends = {}
local plrFrames = {} -- each player's frame

local currentlyAnimating = false
local menuOpen = true



-- Functions
local function addToPremiumOrOwnerDict(plr)
	if plr.UserId == game.CreatorId then
		premiumOrOwner[plr] = "Creator"
	elseif plr.MembershipType == Enum.MembershipType.Premium then
		premiumOrOwner[plr] = "Premium"
	else
		premiumOrOwner[plr] = "None"
	end
	pcall(function()
		if plr:IsFriendsWithAsync(player.UserId) then
			isFriends[plr] = true
		end
	end)
end

local function addNewRow(plr)
	if not plrFrames[plr] then
		addToPremiumOrOwnerDict(plr)
		local plrRow
		if isFriends[plr] then
			plrRow = initFriendRow:Clone()
			require(script.Parent.Chat).AddMessage("<b>[System]: Your friend "..(plr.Name).." has joined the game.</b>")
		else
			plrRow = initPlrRow:Clone()
		end
		plrRow.Name = plr.Name
		plrRow.Username.Text = plr.Name
		plrRow.Icon.Image = icons[premiumOrOwner[plr]]
		plrRow.Visible = true
		plrRow.Parent = playerListFrame
		plrFrames[plr] = plrRow
	end
end

local function removeRow(plr)
	if plrFrames[plr] then
		premiumOrOwner[plr] = nil
		plrFrames[plr]:Destroy()
		plrFrames[plr] = nil
	end
end


-- Add to and remove from the player list
for i, plr in game.Players:GetPlayers() do
	addNewRow(plr)
end

local joinConn joinConn = game.Players.PlayerAdded:Connect(function(plr)
	if not playerListFrame then joinConn:Disconnect() return end
	addNewRow(plr)
end)

local leaveConn leaveConn = game.Players.PlayerRemoving:Connect(function(plr)
	if not playerListFrame then leaveConn:Disconnect() return end
	removeRow(plr)
end)





-- Visibility toggle

local function toggleMenu()
	if currentlyAnimating then return end
	currentlyAnimating = true
	local goal = menuOpen and UDim2.new(1,6,0,0) or UDim2.new(0,0,0,0)
	local moving = game.TweenService:Create(playerListFrame, TweenInfo.new(0.2), {Position=goal})
	moving:Play()
	moving.Completed:Wait()
	menuOpen = not menuOpen
	currentlyAnimating = false
end

game.UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end
	if input.KeyCode == Enum.KeyCode.Tab then
		toggleMenu()
	end
end)






return nil