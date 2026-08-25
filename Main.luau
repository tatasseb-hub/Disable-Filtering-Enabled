local FilteringEnabled=false
started=false

if FilteringEnabled==false then
	started=false
	local FDServer=script.FDServer:Clone()
	local FDClient=script.FDClient:Clone()
	FDServer.Parent=game:GetService("ServerScriptService")
	FDServer.Disabled=false
	FDClient.Parent=game:GetService("StarterGui")
	started=true
	for i,v in pairs(script.ReplicatedStorage:GetChildren()) do
		v.Parent=game:GetService("ReplicatedStorage")
	end
	wait()
	script.Parent=nil
end