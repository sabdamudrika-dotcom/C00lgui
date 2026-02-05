local Players=game:GetService("Players")
local RS=game:GetService("ReplicatedStorage")
local Lighting=game:GetService("Lighting")
local Debris=game:GetService("Debris")

local remote=Instance.new("RemoteEvent")
remote.Name="CoolGUIRemote"
remote.Parent=RS

remote.OnServerEvent:Connect(function(p,cmd)
	if cmd=="KillAll" then
		for _,plr in ipairs(Players:GetPlayers()) do
			local h=plr.Character and plr.Character:FindFirstChildOfClass("Humanoid")
			if h then h.Health=0 end
		end
	elseif cmd=="KickAll" then
		for _,plr in ipairs(Players:GetPlayers()) do
			plr:Kick("c00lgui")
		end
	elseif cmd=="ExplodeAll" then
		for _,plr in ipairs(Players:GetPlayers()) do
			local hrp=plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
			if hrp then
				local e=Instance.new("Explosion")
				e.Position=hrp.Position
				e.BlastRadius=40
				e.Parent=workspace
			end
		end
	elseif cmd=="FlingAll" then
		for _,plr in ipairs(Players:GetPlayers()) do
			local hrp=plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
			if hrp then
				hrp.Velocity=Vector3.new(math.random(-900,900),900,math.random(-900,900))
			end
		end
	elseif cmd=="FreezeAll" then
		for _,plr in ipairs(Players:GetPlayers()) do
			if plr.Character then
				for _,v in ipairs(plr.Character:GetChildren()) do
					if v:IsA("BasePart") then v.Anchored=true end
				end
			end
		end
	elseif cmd=="UnfreezeAll" then
		for _,plr in ipairs(Players:GetPlayers()) do
			if plr.Character then
				for _,v in ipairs(plr.Character:GetChildren()) do
					if v:IsA("BasePart") then v.Anchored=false end
				end
			end
		end
	elseif cmd=="RemoveLimbs" then
		for _,plr in ipairs(Players:GetPlayers()) do
			if plr.Character then
				for _,v in ipairs(plr.Character:GetChildren()) do
					if v:IsA("BasePart") and v.Name~="HumanoidRootPart" then v:Destroy() end
				end
			end
		end
	elseif cmd=="TeleportRandom" then
		for _,plr in ipairs(Players:GetPlayers()) do
			local hrp=plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
			if hrp then
				hrp.CFrame=CFrame.new(math.random(-200,200),math.random(10,120),math.random(-200,200))
			end
		end
	elseif cmd=="Gravity0" then
		workspace.Gravity=0
	elseif cmd=="GravityOn" then
		workspace.Gravity=196.2
	elseif cmd=="SpamParts" then
		for i=1,300 do
			local pr=Instance.new("Part")
			pr.Size=Vector3.new(6,6,6)
			pr.Position=Vector3.new(math.random(-150,150),150,math.random(-150,150))
			pr.Parent=workspace
			Debris:AddItem(pr,12)
		end
	elseif cmd=="FireAll" then
		for _,plr in ipairs(Players:GetPlayers()) do
			local hrp=plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
			if hrp then Instance.new("Fire",hrp) end
		end
	elseif cmd=="SparklesAll" then
		for _,plr in ipairs(Players:GetPlayers()) do
			local hrp=plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
			if hrp then Instance.new("Sparkles",hrp) end
		end
	elseif cmd=="DarkLighting" then
		Lighting.Brightness=0
		Lighting.FogEnd=60
	elseif cmd=="RedLighting" then
		Lighting.Ambient=Color3.fromRGB(120,0,0)
		Lighting.OutdoorAmbient=Color3.fromRGB(120,0,0)
	elseif cmd=="ClearWorkspace" then
		for _,v in ipairs(workspace:GetChildren()) do
			if v:IsA("Part") then v:Destroy() end
		end
	elseif cmd=="Shutdown" then
		for _,plr in ipairs(Players:GetPlayers()) do
			plr:Kick("Server closed")
		end
	end
end)

local function draggable(frame)
	local uis=game:GetService("UserInputService")
	local drag=false
	local dragStart,posStart
	frame.InputBegan:Connect(function(i)
		if i.UserInputType==Enum.UserInputType.MouseButton1 then
			drag=true
			dragStart=i.Position
			posStart=frame.Position
		end
	end)
	frame.InputEnded:Connect(function(i)
		if i.UserInputType==Enum.UserInputType.MouseButton1 then
			drag=false
		end
	end)
	uis.InputChanged:Connect(function(i)
		if drag and i.UserInputType==Enum.UserInputType.MouseMovement then
			local d=i.Position-dragStart
			frame.Position=UDim2.new(posStart.X.Scale,posStart.X.Offset+d.X,posStart.Y.Scale,posStart.Y.Offset+d.Y)
		end
	end)
end

local function makeGui(plr)
	local g=Instance.new("ScreenGui",plr:WaitForChild("PlayerGui"))
	g.ResetOnSpawn=false

	local toggle=Instance.new("TextButton",g)
	toggle.Size=UDim2.new(0,120,0,35)
	toggle.Position=UDim2.new(0,20,0,200)
	toggle.Text="C00lgui"
	toggle.BackgroundColor3=Color3.fromRGB(0,0,0)
	toggle.TextColor3=Color3.fromRGB(255,0,0)
	toggle.BorderSizePixel=0
	draggable(toggle)

	local f=Instance.new("Frame",g)
	f.Size=UDim2.new(0,430,0,560)
	f.Position=UDim2.new(0.5,-215,0.5,-280)
	f.BackgroundColor3=Color3.fromRGB(15,15,15)
	f.Visible=false
	draggable(f)

	local t=Instance.new("TextLabel",f)
	t.Size=UDim2.new(1,0,0,42)
	t.Text="c00lgui"
	t.TextScaled=true
	t.TextColor3=Color3.fromRGB(255,0,0)
	t.BackgroundTransparency=1

	toggle.MouseButton1Click:Connect(function()
		f.Visible=not f.Visible
	end)

	local y=50
	local function btn(txt,cmd)
		local b=Instance.new("TextButton",f)
		b.Size=UDim2.new(0.9,0,0,38)
		b.Position=UDim2.new(0.05,0,0,y)
		y=y+42
		b.Text=txt
		b.BackgroundColor3=Color3.fromRGB(30,30,30)
		b.TextColor3=Color3.new(1,1,1)
		b.BorderSizePixel=0
		b.MouseButton1Click:Connect(function()
			remote:FireServer(cmd)
		end)
	end

	btn("Kill All","KillAll")
	btn("Kick All","KickAll")
	btn("Explode All","ExplodeAll")
	btn("Fling All","FlingAll")
	btn("Freeze All","FreezeAll")
	btn("Unfreeze All","UnfreezeAll")
	btn("Remove Limbs","RemoveLimbs")
	btn("Teleport All Random","TeleportRandom")
	btn("Gravity 0","Gravity0")
	btn("Gravity Normal","GravityOn")
	btn("Spam Parts","SpamParts")
	btn("Fire All","FireAll")
	btn("Sparkles All","SparklesAll")
	btn("Dark Lighting","DarkLighting")
	btn("Red Lighting","RedLighting")
	btn("Clear Workspace","ClearWorkspace")
	btn("Shutdown Server","Shutdown")
end

Players.PlayerAdded:Connect(makeGui)
for _,p in ipairs(Players:GetPlayers()) do
	makeGui(p)
end
