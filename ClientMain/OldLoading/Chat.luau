local Players = game.Players

local player = Players.LocalPlayer

local allGui = player.PlayerGui.OldLookGui








game.StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat,false)





-- Initialization
local TextChatService = game:GetService("TextChatService")
local RBXGeneral:TextChannel = TextChatService:WaitForChild("TextChannels"):WaitForChild("RBXGeneral")
local TweenService = game:GetService("TweenService")

local chatFrame = allGui.ChatContainer
local inputBox = chatFrame.InputFrame.InputTextBox
local messagesFrame = chatFrame.Messages
local initMessage = messagesFrame.Template
initMessage.Parent = nil
local chatToggle = allGui.TopBarFrame.ChatToggle
chatToggle.RedNotification.Visible = false

local chatHistoryFunc = game.ReplicatedStorage.FullChatHistoryFunction

local chatIsOpen = true
local timeUntilFadeOut = 5
local fadeTweenInfo = TweenInfo.new(1) -- fade out duration
local seenMessages = {} -- map from ID (a number from 1-999999) to true

local messageNum = 0 -- used for the layoutorder
local lastTimeActivated = tick()+10 -- used for deciding when to fade out
local missedMessages = 0 -- amount of messages missed while the chat was closed



-- Functions


-- Colors
nameColors = {"#fd2943", "#01a2ff", "#02b857", "#6b327c", "#da8541", "#f5cd30", "#e8bac8", "#d7c59a"}

local function ComputeNameColor(username:string):Color3
	
	if username=="System" then return "#ffffff" end
	local value = 0
	for i = 1, #username do
		local cValue = (username:sub(i,i)):byte()
		local reverseIndex = #username - i + 1
		if #username%2 == 1 then
			reverseIndex = reverseIndex - 1
		end
		if reverseIndex%4 >= 2 then
			cValue *= -1
		end
		value += cValue
	end
	return nameColors[(value % #nameColors) + 1]
end

-- Prefix check
local function checkPrefix(message:string, prefix:string)
	if #message>#prefix+1 and message:sub(1,#prefix+1)==prefix.." " then
		return message:sub(#prefix+2):split(" ")
	else
		return nil
	end
end




-- Sets some settings that are necessary for the scrolling frame when its bounds are exceeded
-- (it sucks that we can't just leave it on verticalalignment bottom cuz that screws up the scaling)
local function adjustScrollingFrame()
	local isExceeded = messagesFrame.AbsoluteCanvasSize.Y>messagesFrame.AbsoluteSize.Y
	
	if isExceeded then
		messagesFrame.UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Top
		messagesFrame.UIPadding.PaddingTop = UDim.new(0,10)
		messagesFrame.UIPadding.PaddingBottom = UDim.new(0,8)
	else
		messagesFrame.UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
		messagesFrame.UIPadding.PaddingTop = UDim.new(0,-5)
		messagesFrame.UIPadding.PaddingBottom = UDim.new(0,0)
	end
	
	messagesFrame.CanvasPosition = Vector2.new(0, messagesFrame.AbsoluteCanvasSize.Y)
end

-- Returns a formatted version of the message (cuz it's rich text)
local function formatMessage(speakerName:string, messageContent:string)
	
	
	local formatted
	-- /me handling
	if checkPrefix(messageContent, "/me") then
		local actualContent = #messageContent>4 and messageContent:sub(5) or ""
		formatted = "<i>"..speakerName.." "..actualContent.."</i>"
	else
		
		
		local c = ComputeNameColor(speakerName)
		formatted = "<b><font color=\""..c.."\">["..speakerName.."]:</font> "

		-- whisper handling
		local whisperInfo = checkPrefix(messageContent:sub(2), "/w")
		if not whisperInfo then whisperInfo = checkPrefix(messageContent:sub(2), "/whisper") end

		if whisperInfo and #whisperInfo>=1 then
			local whisperTarget:Player = game.Players:FindFirstChild(whisperInfo[1])
			table.remove(whisperInfo, 1)
			messageContent = table.concat(whisperInfo, " ")

			if whisperTarget==player then
				formatted = formatted.."<font color=\"#a67d82\">(*FROM "..(speakerName).."*)</font> "
			else
				formatted = formatted.."<font color=\"#a67d82\">(*TO "..(whisperTarget.Name).."*)</font> "
			end
			
		end
			
		formatted = formatted..messageContent.."</b>"
	end
	
	return formatted
end

-- Adds the given message to the GUI (assumes that all formatting for the string has already been done)
local function addMessage(message:string)
	
	-- Add the message to the frame
	local messageText = initMessage:Clone()
	messageText.Text = message
	messageText.LayoutOrder = messageNum
	messageText.Parent = messagesFrame
	--print("added "..message)
	
	adjustScrollingFrame()

	messageNum+=1
	
	if not chatIsOpen then
		missedMessages+=1
		chatToggle.RedNotification.Visible = true
		chatToggle.RedNotification.Text = missedMessages
	end
end


-- Visibility functions
local messagesFade = TweenService:Create(messagesFrame, fadeTweenInfo, {BackgroundTransparency=1, ScrollBarImageTransparency=1})
local inputBGFade = TweenService:Create(inputBox.Parent, fadeTweenInfo, {BackgroundTransparency=1})
local inputTextFade = TweenService:Create(inputBox, fadeTweenInfo, {TextTransparency=1, BackgroundTransparency=1})

local function fadeOut()
	messagesFade:Play()
	inputBGFade:Play()
	inputTextFade:Play()
end

local function becomeVisible()
	messagesFade:Cancel()
	inputBGFade:Cancel()
	inputTextFade:Cancel()
	
	messagesFrame.BackgroundTransparency = 0.6
	messagesFrame.ScrollBarImageTransparency = 0
	inputBox.Parent.BackgroundTransparency = 0.6
	inputBox.BackgroundTransparency = 0.2
	inputBox.TextTransparency = 0
	
	chatIsOpen = true
	chatFrame.Visible = true
	chatToggle.Image = "rbxassetid://76785383245448"
	chatToggle.RedNotification.Visible = false
	missedMessages = 0
end










-- Add messages

-- First, load all prior existing messages
local history = chatHistoryFunc:InvokeServer()
for i, messageData in history do
	if seenMessages[messageData.ID] then continue end
	seenMessages[messageData.ID] = true
	addMessage(formatMessage(messageData.Username, messageData.Message))
end
-- Tutorial message
addMessage("<b>Please chat '/?' for a list of commands.</b>")


-- When the LocalPlayer types
inputBox.Focused:Connect(function()
	inputBox.PlaceholderText = ""
	lastTimeActivated = tick()
	becomeVisible()
	task.wait()
	if #inputBox.Text>0 and (inputBox.Text:sub(#inputBox.Text,#inputBox.Text)=="/" or inputBox.Text:sub(#inputBox.Text,#inputBox.Text)=="?") then
		if #(inputBox.Text)>1 then
			inputBox.Text = inputBox.Text:sub(1,#inputBox.Text-1)
		else
			inputBox.Text = ""
		end
	end
end)
inputBox.FocusLost:Connect(function(enterPressed)
	inputBox.PlaceholderText = "To chat, click here or press '/' key"
	lastTimeActivated = tick()
	becomeVisible()
	
	if enterPressed then
		local messageContent = inputBox.Text
		
		-- Handle commands that shouldn't be seen (/? and /sit)
		
		if #messageContent==2 and messageContent:sub(1,2)=="/?" then
			addMessage("<b>These are the basic chat commands.</b>")
			addMessage("<b>/whisper <speaker> or /w <speaker>: private message with speaker.</b>")
			addMessage("<b>/sit: perform an emote.</b>")
			addMessage("<b>/me <message>: display the message differently than normal.</b>")
		elseif #messageContent==4 and messageContent:sub(1,4)=="/sit" then
			local humanoid = player.Character and player.Character:FindFirstChild("Humanoid")
			if humanoid then
				humanoid.Sit = true
			end
		elseif #messageContent>0 then

			-- Whisper handling
			-- (note that the server handles only the desired client seeing it, we just need to
			--  notify this player if they try to contact someone who doesn't exist)
			local whisperInfo = checkPrefix(messageContent, "/w")
			if not whisperInfo then whisperInfo = checkPrefix(messageContent, "/whisper") end

			if whisperInfo and #whisperInfo>=1 and not game.Players:FindFirstChild(whisperInfo[1]) then
				RBXGeneral:DisplaySystemMessage("<b>[System]: Player "..whisperInfo[1].." not found.</b>")
				
			else
				if whisperInfo and #whisperInfo>=1 then messageContent = "/"..messageContent end
				-- Regular message handling (send it to server)
				local success, response = pcall(function()
					return RBXGeneral:SendAsync(messageContent)
				end)

				if not success then
					RBXGeneral:DisplaySystemMessage("<b>[System]: Message \""..messageContent.."\" not sent. Try again.</b>")
				end
			end
				

				
			
			
		end
		
		inputBox.Text = ""
	end
end)


-- When other people type
RBXGeneral.OnIncomingMessage = function(message:TextChatMessage)
	if message.Status~=Enum.TextChatMessageStatus.Success then return end
	if seenMessages[message.MessageId] then return end
	seenMessages[message.MessageId] = true
	
	--print("receiving "..message.Text)
	
	if not message.TextSource then
		-- system message
		addMessage(message.Text)
	else
		-- user message
		local chatter = game.Players:GetPlayerByUserId(message.TextSource.UserId)
		if chatter then
			addMessage(formatMessage(chatter.Name, message.Text))
			
			if chatter.Character then
				game.TextChatService:DisplayBubble(chatter.Character, message.Text)
			end
		end
	end
	
	
end
















-- visibility toggle
chatToggle.Activated:Connect(function()
	chatIsOpen = not chatIsOpen
	chatFrame.Visible = chatIsOpen
	if chatIsOpen then
		lastTimeActivated = tick()
		becomeVisible()
		chatToggle.Image = "rbxassetid://76785383245448"
	else
		chatToggle.Image = "rbxassetid://103749514199551"
	end
end)


-- shortcut for opening/closing the textbox
game.UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end
	if input.KeyCode==Enum.KeyCode.Slash then
		inputBox:CaptureFocus()
	elseif input.KeyCode==Enum.KeyCode.Escape and inputBox:IsFocused() then
		inputBox:ReleaseFocus(false)
	end
end)

-- mousing over the frame also causes it to become visible
chatFrame.MouseEnter:Connect(function()
	if chatIsOpen then
		lastTimeActivated = tick()
		becomeVisible()
	end
end)


-- checks if it's time to fade out the text box due to inactivity
game.RunService.RenderStepped:Connect(function()
	-- if enough time has passed since the last activation
	if lastTimeActivated+timeUntilFadeOut<=tick() then
		-- make sure the player is not typing rn
		if inputBox:IsFocused() then
			lastTimeActivated = tick()
		else
			-- if the tween has not already played
			if messagesFade.PlaybackState~=Enum.PlaybackState.Playing and
				messagesFrame.BackgroundTransparency~=0
			then
				-- launch the fade out
				fadeOut()
			end
		end
		
	end
end)



return {AddMessage = addMessage, FormatMessage = formatMessage}