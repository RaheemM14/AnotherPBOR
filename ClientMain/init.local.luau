
-- One Meter. One secondo. (petrification beam sound)

for i, child in script:GetChildren() do
	if child:IsA("Folder") then
		for j, child2 in child:GetChildren() do
			require(child2)
		end
	else
		require(child)
	end
end

