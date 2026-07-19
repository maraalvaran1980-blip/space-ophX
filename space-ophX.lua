-- ====================================================================
-- SPACEX UNIVERSAL HUB - BLOCK 1 (Initialization & Tab 1)
-- ====================================================================
local Rayfield = loadstring(game:HttpGet('https://sirius.menu'))()
local Window = Rayfield:CreateWindow({
   Name = "SpaceX Universal Troller Hub",
   LoadingTitle = "Launching SpaceX Utilities...",
   LoadingSubtitle = "by SpaceX Development",
   ConfigurationSaving = { Enabled = true, Folder = "SpaceXHub_Configs", FileName = "UniversalConfig" },
   KeySystem = true,
   KeySettings = {
      Title = "SpaceX Hub | Access Panel", Subtitle = "Security Verification", Note = "The universal key is: troller",
      FileName = "SpaceX_KeyCache", SaveKey = true, GrabKeyFromUrl = false, Key = {"troller"}
   }
})

local Players = game:GetService("Players")
local LP = Players.LocalPlayer
local RS = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")

local InfJump, NoRagdoll, Noclip, ClickTP, AntiIdle, AutoRespawn, AutoSpam, RainbowBody = false, false, false, false, false, false, false, false

local LocalTab = Window:CreateTab("Player Hacks", 4483345998)
LocalTab:CreateSection("Movement Adjustments")
LocalTab:CreateSlider({ Name = "1. WalkSpeed Slider", Range = {16, 500}, Increment = 1, CurrentValue = 16, Flag = "WS", Callback = function(v) if LP.Character and LP.Character:FindFirstChildOfClass("Humanoid") then LP.Character:FindFirstChildOfClass("Humanoid").WalkSpeed = v end end })
LocalTab:CreateSlider({ Name = "2. JumpPower Slider", Range = {50, 500}, Increment = 1, CurrentValue = 50, Flag = "JP", Callback = function(v) local h = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid") if h then h.UseJumpPower = true; h.JumpPower = v end end })
LocalTab:CreateSlider({ Name = "3. World Gravity", Range = {0, 196.2}, Increment = 1, CurrentValue = 196.2, Flag = "Grav", Callback = function(v) game.Workspace.Gravity = v end })
LocalTab:CreateToggle({ Name = "4. Infinite Jump", CurrentValue = false, Flag = "InfJ", Callback = function(v) InfJump = v end })
UIS.JumpRequest:Connect(function() if InfJump and LP.Character and LP.Character:FindFirstChildOfClass('Humanoid') then LP.Character:FindFirstChildOfClass('Humanoid'):ChangeState("Jumping") end end)
LocalTab:CreateToggle({ Name = "5. Noclip (Walk Through Walls)", CurrentValue = false, Flag = "Noclip", Callback = function(v) Noclip = v end })
RS.Stepped:Connect(function() if Noclip and LP.Character then for _, p in pairs(LP.Character:GetChildren()) do if p:IsA("BasePart") then p.CanCollide = false end end end end)
LocalTab:CreateSection("Survival & Bypasses")
LocalTab:CreateToggle({ Name = "6. No Ragdoll Bypass", CurrentValue = false, Flag = "NoRag", Callback = function(v) NoRagdoll = v end })
RS.Heartbeat:Connect(function() if NoRagdoll and LP.Character then for _, v in pairs(LP.Character:GetDescendants()) do if v:IsA("BallSocketConstraint") or v:IsA("HingeConstraint") then v:Destroy() end end end end)
LocalTab:CreateToggle({ Name = "7. Anti-AFK Kick Protection", CurrentValue = false, Flag = "AntiAFK", Callback = function(v) AntiIdle = v end })
LP.Idled:Connect(function() if AntiIdle then local vu = game:GetService('VirtualUser') vu:CaptureController() vu:ClickButton2(Vector2.new(0,0)) end end)
LocalTab:CreateToggle({ Name = "8. Fast Instant Respawn", CurrentValue = false, Flag = "AutoResp", Callback = function(v) AutoRespawn = v end })
LP.CharacterRemoving:Connect(function() if AutoRespawn then task.wait(0.1) LP:LoadCharacter() end end)
LocalTab:CreateButton({ Name = "9. Force Instant Reset", Callback = function() if LP.Character then LP.Character:BreakJoints() end end })
LocalTab:CreateButton({ Name = "10. Force Character Sit", Callback = function() if LP.Character and LP.Character:FindFirstChildOfClass("Humanoid") then LP.Character:FindFirstChildOfClass("Humanoid").Sit = true end end })
-- ====================================================================
-- SPACEX UNIVERSAL HUB - BLOCK 2 (Tabs 2-3)
-- ====================================================================
local TrollTab = Window:CreateTab("Troller Engine", 4483345998)
TrollTab:CreateSection("Physics Collisions (FE Bypasses)")
TrollTab:CreateButton({ Name = "11. Fling All Players", Callback = function() local c = LP.Character; local hrp = c and c:FindFirstChild("HumanoidRootPart") if hrp then local b = Instance.new("BodyAngularVelocity", hrp) b.AngularVelocity, b.MaxTorque = Vector3.new(0, 99999, 0), Vector3.new(0, 99999, 0) for _, p in pairs(Players:GetPlayers()) do if p ~= LP and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then hrp.CFrame = p.Character.HumanoidRootPart.CFrame task.wait(0.05) end end; b:Destroy() end end })
TrollTab:CreateButton({ Name = "12. Scan & Trigger Kill All Remotes", Callback = function() for _,v in pairs(game:GetDescendants()) do if v:IsA("RemoteEvent") and (v.Name:lower():find("damage") or v.Name:lower():find("hit")) then for _,p in pairs(Players:GetPlayers()) do v:FireServer(p, math.huge) end end end end })
TrollTab:CreateButton({ Name = "13. Remote Spy Kick All Attack", Callback = function() for _,v in pairs(game:GetDescendants()) do if v:IsA("RemoteEvent") and (v.Name:lower():find("kick") or v.Name:lower():find("ban")) then for _,p in pairs(Players:GetPlayers()) do if p ~= LP then v:FireServer(p) end end end end end })
TrollTab:CreateButton({ Name = "14. Freeze All Players (Client)", Callback = function() for _, p in pairs(Players:GetPlayers()) do if p ~= LP and p.Character then for _, part in pairs(p.Character:GetChildren()) do if part:IsA("BasePart") then part.Anchored = true end end end end end })
TrollTab:CreateButton({ Name = "15. Unfreeze All Players (Client)", Callback = function() for _, p in pairs(Players:GetPlayers()) do if p.Character then for _, part in pairs(p.Character:GetChildren()) do if part:IsA("BasePart") then part.Anchored = false end end end end end })
TrollTab:CreateSection("Target Tracking & Server Trolls")
TrollTab:CreateToggle({ Name = "16. Ctrl + Click Teleport", CurrentValue = false, Flag = "ClickTP", Callback = function(v) ClickTP = v end })
LP:GetMouse().Button1Down:Connect(function() if ClickTP and UIS:IsKeyDown(Enum.KeyCode.LeftControl) and LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") then LP.Character.HumanoidRootPart.CFrame = CFrame.new(LP:GetMouse().Hit.p + Vector3.new(0, 3, 0)) end end)
TrollTab:CreateButton({ Name = "17. Vacuum Drop Items/Tools", Callback = function() for _,v in pairs(workspace:GetChildren()) do if v:IsA("BackpackItem") and v:FindFirstChild("Handle") then v.Handle.CFrame = LP.Character.HumanoidRootPart.CFrame end end end })
TrollTab:CreateToggle({ Name = "18. Active Server Chat Spammer", CurrentValue = false, Flag = "Spam", Callback = function(v) AutoSpam = v spawn(function() while AutoSpam do game:GetService("ReplicatedStorage").DefaultChatSystemChatEvents.SayMessageRequest:FireServer("SpaceX Universal Hub dominates this lobby!", "All") task.wait(1.5) end end) end })
TrollTab:CreateButton({ Name = "19. Mock Godmode All (Local)", Callback = function() for _, p in pairs(Players:GetPlayers()) do if p.Character and p.Character:FindFirstChildOfClass("Humanoid") then p.Character:FindFirstChildOfClass("Humanoid").MaxHealth, p.Character:FindFirstChildOfClass("Humanoid").Health = math.huge, math.huge end end end })
TrollTab:CreateButton({ Name = "20. Client Memory Lag Simulation", Callback = function() spawn(function() while true do print(math.random(1,100000)) end end) end })

local VisualsTab = Window:CreateTab("Visual Engine", 4483345998)
VisualsTab:CreateSection("Player Tracking")
local function ApplyESP(p) if p ~= LP and p.Character and not p.Character:FindFirstChild("SpaceXESP") then local h = Instance.new("Highlight", p.Character) h.Name = "SpaceXESP"; h.FillColor, h.OutlineColor = Color3.fromRGB(0, 255, 255), Color3.fromRGB(255,255,255) end end
VisualsTab:CreateButton({ Name = "21. Enable Character ESP Highlights", Callback = function() for _,p in pairs(Players:GetPlayers()) do ApplyESP(p) p.CharacterAdded:Connect(function() task.wait(0.5) ApplyESP(p) end) end end })
VisualsTab:CreateButton({ Name = "22. Clear All Active ESP Blocks", Callback = function() for _,p in pairs(Players:GetPlayers()) do if p.Character and p.Character:FindFirstChild("SpaceXESP") then p.Character.SpaceXESP:Destroy() end end end })
VisualsTab:CreateButton({ Name = "23. Overhead Name Display Hack", Callback = function() for _,p in pairs(Players:GetPlayers()) do if p.Character and p.Character:FindFirstChild("Head") then local b = Instance.new("BillboardGui", p.Character.Head) b.Size = UDim2.new(0,200,0,50) b.AlwaysOnTop = true; local l = Instance.new("TextLabel", b) l.Size, l.Text, l.TextColor3 = UDim2.new(1,0,1,0), p.Name, Color3.fromRGB(0,255,255) end end end })
VisualsTab:CreateSection("Environment Render Control")
VisualsTab:CreateToggle({ Name = "24. Enable Map Fullbright Mode", CurrentValue = false, Flag = "FB", Callback = function(v) if v then Lighting.Ambient, Lighting.Brightness = Color3.fromRGB(255,255,255), 2 else Lighting.Ambient = Color3.fromRGB(128,128,128) end end })
VisualsTab:CreateButton({ Name = "25. Terminate Environmental Fog", Callback = function() Lighting.FogEnd, Lighting.FogStart = 999999, 999999 end })
VisualsTab:CreateButton({ Name = "26. Lock Server Time to Midday", Callback = function() Lighting.ClockTime = 14 end })
VisualsTab:CreateButton({ Name = "27. Lock Server Time to Midnight", Callback = function() Lighting.ClockTime = 0 end })
VisualsTab:CreateButton({ Name = "28. Neon Deep Purple Sky Overlay", Callback = function() local s = Instance.new("Sky", Lighting) s.SkyboxBk, s.SkyboxDn, s.SkyboxFt, s.SkyboxLf, s.SkyboxRt, s.SkyboxUp = "rbxassetid://252760981", "rbxassetid://252761439", "rbxassetid://252761453", "rbxassetid://252761474", "rbxassetid://252761486", "rbxassetid://252761499" end })
VisualsTab:CreateButton({ Name = "29. Delete Textures & Map Decals", Callback = function() for _,v in pairs(workspace:GetDescendants()) do if v:IsA("Decal") or v:IsA("Texture") then v:Destroy() end end end })
VisualsTab:CreateButton({ Name = "30. Map Glass Transparency X-Ray", Callback = function() for _,v in pairs(workspace:GetDescendants()) do if v:IsA("BasePart") and not v.Parent:FindFirstChildOfClass("Humanoid") then v.Transparency = 0.5 end end end })
-- ====================================================================
-- SPACEX UNIVERSAL HUB - BLOCK 3 (Tabs 4-5 & Final Loops)
-- ====================================================================
local CombatTab = Window:CreateTab("Combat Tools", 4483345998)
CombatTab:CreateSection("Target Tracking Systems")
CombatTab:CreateButton({ Name = "31. Target Camera Lock to Closest Head", Callback = function() local target, shortDist = nil, math.huge for _, p in pairs(Players:GetPlayers()) do if p ~= LP and p.Character and p.Character:FindFirstChild("Head") and LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") then local dist = (p.Character.HumanoidRootPart.Position - LP.Character.HumanoidRootPart.Position).Magnitude if dist < shortDist then shortDist = dist; target = p.Character.Head end end end if target then workspace.CurrentCamera.CFrame = CFrame.new(workspace.CurrentCamera.CFrame.Position, target.Position) end end })
CombatTab:CreateButton({ Name = "32. Expand Player Hitboxes (Big Head)", Callback = function() for _, p in pairs(Players:GetPlayers()) do if p ~= LP and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then p.Character.HumanoidRootPart.Size, p.Character.HumanoidRootPart.Transparency, p.Character.HumanoidRootPart.CanCollide = Vector3.new(10, 10, 10), 0.7, false end end end })
CombatTab:CreateButton({ Name = "33. Automatic Proximity Tool Swipe", Callback = function() for _,v in pairs(LP.Backpack:GetChildren()) do if v:IsA("Tool") then v.Parent = LP.Character; v:Activate() end end end })
CombatTab:CreateButton({ Name = "34. Warp Randomly Behind a Player", Callback = function() local plrs = Players:GetPlayers() local chosen = plrs[math.random(1, #plrs)] if chosen ~= LP and chosen.Character and chosen.Character:FindFirstChild("HumanoidRootPart") then LP.Character.HumanoidRootPart.CFrame = chosen.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3) end end })
CombatTab:CreateButton({ Name = "35. Fire Tool Reload Network Packets", Callback = function() for _,v in pairs(game:GetDescendants()) do if v:IsA("RemoteEvent") and (v.Name:lower():find("reload") or v.Name:lower():find("ammo")) then v:FireServer() end end end })
CombatTab:CreateSection("Defensive Bypasses")
CombatTab:CreateButton({ Name = "36. Local Invisible Phasing", Callback = function() if LP.Character then for _,v in pairs(LP.Character:GetChildren()) do if v:IsA("BasePart") then v.Transparency = 1 end end end end })
CombatTab:CreateButton({ Name = "37. Anti-Fling Rotational Vector Clamp", Callback = function() RS.Heartbeat:Connect(function() if LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") then LP.Character.HumanoidRootPart.Velocity, LP.Character.HumanoidRootPart.RotVelocity = Vector3.new(0,0,0), Vector3.new(0,0,0) end end) end })
CombatTab:CreateButton({ Name = "38. Network Desync Lag Shield", Callback = function() settings().Network.IncomingReplicationLag = 1000 task.wait(5) settings().Network.IncomingReplicationLag = 0 end })
CombatTab:CreateButton({ Name = "39. Un-trip Character States", Callback = function() if LP.Character and LP.Character:FindFirstChildOfClass("Humanoid") then LP.Character:FindFirstChildOfClass("Humanoid"):ChangeState(Enum.HumanoidStateType.GettingUp) end end })
CombatTab:CreateButton({ Name = "40. Instantly Pull All Tools From Bag", Callback = function() for _,v in pairs(LP.Backpack:GetChildren()) do v.Parent = LP.Character end end })

local MiscTab = Window:CreateTab("Automation Extras", 4483345998)
MiscTab:CreateSection("Visual Character Effects")
MiscTab:CreateToggle({ Name = "41. Loop Neon Rainbow Core Colors", CurrentValue = false, Flag = "RB", Callback = function(v) RainbowBody = v spawn(function() while RainbowBody do if LP.Character then for _, part in pairs(LP.Character:GetChildren()) do if part:IsA("BasePart") then part.Color = Color3.fromHSV(tick() % 5 / 5, 1, 1) end end end task.wait(0.1) end end) end })
MiscTab:CreateButton({ Name = "42. Strip Hairs, Hats, and Costumes", Callback = function() if LP.Character then for _,v in pairs(LP.Character:GetChildren()) do if v:IsA("Accessory") then v:Destroy() end end end end })
MiscTab:CreateButton({ Name = "43. Explode Head Boundary (Local Visual)", Callback = function() if LP.Character and LP.Character:FindFirstChild("Head") then LP.Character.Head.Size = Vector3.new(5,5,5) end end })
MiscTab:CreateButton({ Name = "44. Uncap Maximum Camera Zoom Limit", Callback = function() LP.CameraMaxZoomDistance = math.huge end })
MiscTab:CreateButton({ Name = "45. Enable Wide Angle 120 FOV Camera", Callback = function() workspace.CurrentCamera.FieldOfView = 120 end })
MiscTab:CreateSection("Internal Engine Diagnostics")
MiscTab:CreateButton({ Name = "46. Toggle Core Engine Performance Stats", Callback = function() game:GetService("GuiService"):ToggleCoreGuiByEnum(Enum.CoreGuiType.PerformanceStats) end end })
MiscTab:CreateButton({ Name = "47. Pop Open Default Developer Engine Log", Callback = function() game:GetService("VirtualInputManager"):SendKeyEvent(true, Enum.KeyCode.F9, false, game) end })
MiscTab:CreateButton({ Name = "48. Purge Local ScreenGUIs Map Layer", Callback = function() for _,v in pairs(LP.PlayerGui:GetChildren()) do if v:IsA("ScreenGui") and v.Name ~= "Rayfield" then v:Destroy() end end end })
MiscTab:CreateButton({ Name = "49. Show Numerical PlaceID info", Callback = function() Rayfield:Notify({Title="Server Place ID", Content="Current ID: " .. tostring(game.PlaceId), Duration=5}) end })
MiscTab:CreateButton({ Name = "50. Show Active Server JobID info", Callback = function() Rayfield:Notify({Title="Server Job ID", Content="Current ID: " .. tostring(game.JobId), Duration=5}) end })
MiscTab:CreateButton({ Name = "51. Completely Shutdown SpaceX UI", Callback = function() Rayfield:Destroy() end })

Rayfield:Notify({ Name = "SpaceX Universal Framework Setup Complete!", Content = "51 Total Features Ready for Cross-Game Execution.", Duration = 5, Image = 4483345998 })
