local remote=game:GetService("ReplicatedStorage"):WaitForChild("FD")
local remote2=game:GetService("ReplicatedStorage"):WaitForChild("FD2")
local notparented={}
createdonserver={}
local playerindex={}
local instanceindex={}
local cooldown=5
local characters={}
local blacklist={}
local moved={}
local chats={}
local chatblacklist={}
ez=nil
remote.OnServerInvoke = function(client,Arg,InstanceClass,FullName,Parent,Instancee)
	ez=nil
	if InstanceClass~="TouchTransmitter" then
	if Arg=="EasyCreation" and Instancee==nil and FullName~=nil then
		local a=Instance.new(InstanceClass,FullName) a.Name=Parent
		if a:IsA("Part") then
			a.Position=Vector3.new(3000,5000,3000)
		end
		remote:InvokeClient(client,a)
			local t={client,a}
			table.insert(blacklist,a)
		table.insert(playerindex,t)
		table.insert(instanceindex,a)
		return a;
	elseif Instancee~=nil then
		return "Fail";
		end
	else
		return "Fail";
	end
end

remote2.OnServerEvent:Connect(function(client,Arg,InstanceClass,FullName,Variable)
	local rs,err = pcall(function()
		if Arg=="Property" then
			for i,v in pairs(InstanceClass) do
				local rs,err = pcall(function()
					local skip=false
			local Var=v[2]
			local Obj=v[1]
					local setto=v[3]
					if Var=="Origin Position" or Var=="Origin Orientation" or Var=="World Pivot Position" or Var=="Origin World Pivot Orientation" or Var=="RotVelocity" or Var=="Velocity" or Var=="CFrame" or Var=="Position" then --or Var=="Orientation" or Var=="Rotation"
						if Obj:IsA("Part") or Obj:IsA("Model") then
						for i,v in pairs(characters) do
						local rs,err = pcall(function()
						if Obj:IsDescendantOf(v) or Obj==v then--client.Name~=v.Name and
										if table.find(moved,Obj) and table.find(blacklist,Obj) or table.find(moved,Obj) and Obj:IsA("Model") or Var=="RotVelocity" or Var=="Velocity" then --or Var~="Position"
									skip=true
										elseif not table.find(moved,Obj) then --and Var=="Position"
								table.insert(moved,Obj)
										end
									end
								end)
							end
						end
					end
					if Var=="TimePosition" then
						skip=true
					end
					if skip==false then
						Obj[Var]=setto
					end
				end)
				end
		end
		if Arg=="Chat" then
			for i,t in pairs(InstanceClass) do
				local adornee=t[1]
				local msg=t[2]
				local s=t[3]
				for i,l in pairs(game:GetService("Players"):GetPlayers()) do
					if l~=client and l:FindFirstChild("PlayerGui") then
						if not l.PlayerGui:FindFirstChild("BubbleChat") then
							local a=Instance.new("ScreenGui") a.Parent=l.PlayerGui a.Name="BubbleChat"
						end
						if not table.find(chatblacklist,adornee) then
					     	local chat = game:GetService("Chat")
						    chat:Chat( adornee, msg, Enum.ChatColor.White )
							table.insert(chatblacklist,adornee)
						end
					end
				end
			end
		end
	end)
end)

game:GetService("Players").PlayerAdded:Connect(function(plr)
	plr.CharacterAdded:Connect(function(a)
		wait(1)
		for i,v in pairs(characters) do
			if not v:IsDescendantOf(game) then
				table.remove(characters,i)
			end
		end
		table.insert(characters,a)
	end)
end)

while wait(cooldown) do
	for i,v in pairs(blacklist) do
		local rs,err = pcall(function()
			if not v:IsDescendantOf(game) then
				table.remove(blacklist,i)
			end
		end)
	end
	table.clear(moved)
	remote2:FireAllClients(blacklist)
	table.clear(chatblacklist)
end