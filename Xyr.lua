if _G.__xyr then return end _G.__xyr=true
local gS=game.GetService local Pl,R,U,W,RS,TS=gS(game,"Players"),gS(game,"RunService"),gS(game,"UserInputService"),gS(game,"Workspace"),gS(game,"ReplicatedStorage"),gS(game,"TweenService")
local Rem task.spawn(function()local r=RS:WaitForChild("Remotes",3)if r then Rem=r:WaitForChild("Basic",3)end end)
W.FallenPartsDestroyHeight=0/0 local lp=Pl.LocalPlayer
local en,tq,ct,yo,vw,dg,ds,sp,ml,rm,fP,s32,k32,lTL,hT,sA=false,"",nil,10.6,false,false,nil,nil,false,false,false,false,false,nil,nil,0
local pM,pL,pI="Strafe Half",{"Strafe Half","Strafe Full","Under","Over","Infront","Behind"},1
local z=Vector3.zero local c1,c2,c3=Color3.fromRGB(15,30,55),Color3.fromRGB(45,90,150),Color3.fromRGB(22,22,22)
local fB,fM=Enum.Font.Roboto,Enum.Font.Roboto local cam=W.CurrentCamera
local function mk(c,p,pr)local i=Instance.new(c,p)if pr then for k,v in pairs(pr)do i[k]=v end end return i end
local function fT()if tq==""then return end local q=tq:lower()for _,v in ipairs(Pl:GetPlayers())do if v~=lp and(v.Name:lower():find(q,1,1)or v.DisplayName:lower():find(q,1,1))then return v end end end
local g=mk("ScreenGui",lp:WaitForChild("PlayerGui"),{Name="CleanLock",ResetOnSpawn=false})
local d=mk("Frame",g,{Size=UDim2.fromOffset(20,20),AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,20,0.5,0),BackgroundTransparency=1,BorderSizePixel=0,Active=true})
local dG=mk("Frame",d,{Size=UDim2.fromScale(1,1),Rotation=45,BackgroundColor3=c1,BorderSizePixel=1,BorderColor3=Color3.fromRGB(10,20,40)})
mk("UIGradient",dG,{Color=ColorSequence.new(Color3.fromRGB(25,50,90),Color3.fromRGB(10,20,40)),Rotation=45})
local dI=mk("Frame",dG,{Size=UDim2.fromScale(0.4,0.4),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),BackgroundColor3=c2,BorderSizePixel=0})
mk("UIGradient",dI,{Color=ColorSequence.new(Color3.fromRGB(60,120,200),Color3.fromRGB(35,70,120)),Rotation=-45})
local mf=mk("Frame",d,{Size=UDim2.fromOffset(200,225),Position=UDim2.fromOffset(30,-110),BackgroundColor3=Color3.fromRGB(12,12,12),Visible=false})
mk("UICorner",mf,{CornerRadius=UDim.new(0,3)}) mk("UIStroke",mf,{Thickness=1,Color=Color3.fromRGB(35,35,35)})
mk("TextLabel",mf,{Size=UDim2.new(1,-10,0,30),Position=UDim2.new(0,0,0,0),BackgroundTransparency=1,Text="Xyr",TextColor3=Color3.fromRGB(200,200,200),Font=fB,TextSize=14,TextXAlignment=2})
local hb=mk("TextButton",mf,{Size=UDim2.fromOffset(40,18),Position=UDim2.new(0,10,0,6),BackgroundColor3=c3,Text="Help",TextColor3=Color3.fromRGB(180,180,180),Font=fB,TextSize=10})
mk("UICorner",hb,{CornerRadius=UDim.new(0,2)}) mk("UIStroke",hb,{Thickness=1,Color=Color3.fromRGB(40,40,40)})
local tb=mk("TextBox",mf,{Size=UDim2.new(0.72,0,0,32),Position=UDim2.new(0.05,0,0,40),BackgroundColor3=c3,PlaceholderText="Target Name",PlaceholderColor3=Color3.fromRGB(100,100,100),TextColor3=Color3.fromRGB(220,220,220),Font=fM,TextSize=13,TextScaled=true})
mk("UICorner",tb,{CornerRadius=UDim.new(0,3)}) mk("UIStroke",tb,{Thickness=1,Color=Color3.fromRGB(35,35,35)})
local dd=mk("TextButton",mf,{Size=UDim2.new(0.72,0,0,32),Position=UDim2.new(0.05,0,0,40),BackgroundColor3=c3,Text="Select Player \226\150\188",TextColor3=Color3.fromRGB(220,220,220),Font=fM,TextSize=13,Visible=false})
mk("UICorner",dd,{CornerRadius=UDim.new(0,3)}) mk("UIStroke",dd,{Thickness=1,Color=Color3.fromRGB(35,35,35)})
local sf=mk("ScrollingFrame",mf,{Size=UDim2.new(0.72,0,0,100),Position=UDim2.new(0.05,0,0,76),BackgroundColor3=c3,Visible=false,ZIndex=5,ScrollBarThickness=3,ScrollBarImageColor3=c2})
mk("UICorner",sf,{CornerRadius=UDim.new(0,3)}) mk("UIListLayout",sf,{SortOrder=Enum.SortOrder.LayoutOrder}) mk("UIStroke",sf,{Thickness=1,Color=Color3.fromRGB(35,35,35)})
local mbt=mk("TextButton",mf,{Size=UDim2.fromOffset(26,26),Position=UDim2.new(0.81,0,0,10),BackgroundColor3=c1,Text="M",TextColor3=Color3.fromRGB(220,220,220),Font=fB,TextSize=12})
mk("UICorner",mbt,{CornerRadius=UDim.new(0,3)}) mk("UIStroke",mbt,{Thickness=1,Color=Color3.fromRGB(20,20,20)})
local vb=mk("TextButton",mf,{Size=UDim2.fromOffset(26,26),Position=UDim2.new(0.81,0,0,43),BackgroundColor3=c1,Text="V",TextColor3=Color3.fromRGB(220,220,220),Font=fB,TextSize=12})
mk("UICorner",vb,{CornerRadius=UDim.new(0,3)}) mk("UIStroke",vb,{Thickness=1,Color=Color3.fromRGB(20,20,20)})
local rb=mk("TextButton",mf,{Size=UDim2.fromOffset(26,26),Position=UDim2.new(0.81,0,0,76),BackgroundColor3=c1,Text="R",TextColor3=Color3.fromRGB(220,220,220),Font=fB,TextSize=12})
mk("UICorner",rb,{CornerRadius=UDim.new(0,3)}) mk("UIStroke",rb,{Thickness=1,Color=Color3.fromRGB(20,20,20)})
local lb=mk("TextButton",mf,{Size=UDim2.fromOffset(26,26),Position=UDim2.new(0.81,0,0,109),BackgroundColor3=c1,Text="L",TextColor3=Color3.fromRGB(220,220,220),Font=fB,TextSize=12})
mk("UICorner",lb,{CornerRadius=UDim.new(0,3)}) mk("UIStroke",lb,{Thickness=1,Color=Color3.fromRGB(20,20,20)})
local b32=mk("TextButton",mf,{Size=UDim2.fromOffset(26,26),Position=UDim2.new(0.81,0,0,142),BackgroundColor3=c1,Text="32",TextColor3=Color3.fromRGB(220,220,220),Font=fB,TextSize=12})
mk("UICorner",b32,{CornerRadius=UDim.new(0,3)}) mk("UIStroke",b32,{Thickness=1,Color=Color3.fromRGB(20,20,20)})
local mb=mk("TextButton",mf,{Size=UDim2.new(0.72,0,0,32),Position=UDim2.new(0.05,0,0,85),BackgroundColor3=c3,Text=pM,TextColor3=c2,Font=fB,TextSize=12})
mk("UICorner",mb,{CornerRadius=UDim.new(0,3)}) mk("UIStroke",mb,{Thickness=1,Color=Color3.fromRGB(35,35,35)})
local ob=mk("TextBox",mf,{Size=UDim2.new(0.72,0,0,32),Position=UDim2.new(0.05,0,0,130),BackgroundColor3=c3,Text=tostring(yo),TextColor3=Color3.fromRGB(220,220,220),Font=fM,TextSize=13})
mk("UICorner",ob,{CornerRadius=UDim.new(0,3)}) mk("UIStroke",ob,{Thickness=1,Color=Color3.fromRGB(35,35,35)})
local tb2=mk("TextButton",mf,{Size=UDim2.new(0.9,0,0,36),Position=UDim2.new(0.05,0,0,175),BackgroundColor3=c1,Text="DISABLED",TextColor3=Color3.fromRGB(220,220,220),Font=fB,TextSize=13})
mk("UICorner",tb2,{CornerRadius=UDim.new(0,3)}) mk("UIStroke",tb2,{Thickness=1,Color=Color3.fromRGB(20,20,20)})
local tt=mk("TextLabel",g,{Size=UDim2.fromOffset(270,0),AutomaticSize=Enum.AutomaticSize.Y,TextWrapped=true,BackgroundColor3=Color3.fromRGB(15,15,15),TextColor3=Color3.fromRGB(200,200,200),Font=fM,TextSize=11,TextXAlignment=0,Visible=false,ZIndex=15})
mk("UICorner",tt,{CornerRadius=UDim.new(0,3)}) mk("UIPadding",tt,{PaddingTop=UDim.new(0,6),PaddingBottom=UDim.new(0,6),PaddingLeft=UDim.new(0,8),PaddingRight=UDim.new(0,8)}) mk("UIStroke",tt,{Thickness=1,Color=Color3.fromRGB(35,35,35)})
local function hTT(b,x)b.MouseEnter:Connect(function()tt.Text=x tt.Visible=true end)b.MouseLeave:Connect(function()tt.Visible=false end)end
hTT(mbt,"Macro Button") hTT(vb,"Type a username in the textfield and press this button to spectate them.") hTT(rb,"Resets the player when the target dies in a certain amount of time to avoid ff. (just right timing)") hTT(lb,"List Button, for dummies that cant type usernames/display names.") hTT(b32,"Teleports player to safe spot in void when not attacking target to avoid ssk bots or whatever, (based on input. not cooldowns or stun).")
local hf=mk("Frame",g,{Size=UDim2.fromOffset(300,380),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.5,0),BackgroundColor3=Color3.fromRGB(12,12,12),Visible=false,ZIndex=20})
mk("UICorner",hf,{CornerRadius=UDim.new(0,4)}) mk("UIStroke",hf,{Thickness=1,Color=Color3.fromRGB(35,35,35)})
local hX=mk("TextButton",hf,{Size=UDim2.fromOffset(22,22),Position=UDim2.new(1,-27,0,5),BackgroundColor3=c3,Text="X",TextColor3=Color3.fromRGB(150,150,150),Font=fB,TextSize=12,BorderSizePixel=0,ZIndex=21})
mk("UICorner",hX,{CornerRadius=UDim.new(0,2)}) mk("UIStroke",hX,{Thickness=1,Color=Color3.fromRGB(40,40,40)})
mk("TextLabel",hf,{Size=UDim2.new(1,0,0,34),BackgroundTransparency=1,Text="Help & Info",TextColor3=Color3.fromRGB(220,220,220),Font=fB,TextSize=13,ZIndex=21})
local hs=mk("ScrollingFrame",hf,{Size=UDim2.new(1,0,1,-40),Position=UDim2.new(0,0,0,34),BackgroundTransparency=1,ScrollBarThickness=3,ScrollBarImageColor3=c2,BorderSizePixel=0,ZIndex=21})
local hl=mk("UIListLayout",hs,{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,8)})
mk("UIPadding",hs,{PaddingLeft=UDim.new(0,12),PaddingRight=UDim.new(0,12),PaddingTop=UDim.new(0,5),PaddingBottom=UDim.new(0,5)})
local function aT(t,s,c,f)return mk("TextLabel",hs,{Size=UDim2.new(1,0,0,20),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,Text=t,TextColor3=c or Color3.fromRGB(180,180,180),Font=f or fM,TextSize=s,TextWrapped=true,TextXAlignment=0,ZIndex=22})end
aT([[yoo welcome to the free stupid Xyr Menu aka "Weld Script" that EVERYONE HAS. But this one is much cleaner and easier to use, and better features that i have seen no one else have. so its more op idc. Whole purpose of this script is to let this game die. fuck you sickle, as for n2 i wont make shit like this its pointless. Goodluck exploiting in that game you fucking cuck.]],10,Color3.fromRGB(140,140,140))
aT("How to use:",12,Color3.fromRGB(220,220,220),fB)
aT("top text box is where you enter the targets name. you don't have to enter the targets full username, you could type like 2 letters of their name and it finds the user with closest match. you can also type display names you lazy fuck.",11)
aT("middle box with the blue text is where ur location is from the target.\nso its:\nStrafe Half (spin around)\nStrafe Full (spin around more)\nUnder\nOver\nInfront (idk bro)\nBehind",11,c2)
aT("Third Box is the distance adjuster, default distance is 10.6, its perfectly put so if you have many bots with same script they wont hit eachother,\n put this to whatever u want but 10.6 is for normal stands. as for specs, idk figure it out.",11)
aT("enable button has a 2 second cooldown to avoid bugs.\nFor the rest of the small red buttons they have desc if you hover over them.",11)
aT([[Btw you can drag the menu by holding down the small 'open dot' with left click.]],11,Color3.fromRGB(160,160,160))
aT("that's it fuck you.",11,Color3.fromRGB(150,150,150))
aT("[ UI FOR THE MENU IS ALL AI MADE, Rest of the code and features was me (im not doing that shit, also script has built in antivoid and all ur slop extras so you only need this script. its like a 1 in 57 shampoo bottle).]",10,Color3.fromRGB(100,100,100))
aT("[Made by Arguz7 on Discord]",10,Color3.fromRGB(100,100,100))
hl:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()hs.CanvasSize=UDim2.new(0,0,0,hl.AbsoluteContentSize.Y+15)end)
hb.MouseButton1Click:Connect(function()hf.Visible=not hf.Visible end) hX.MouseButton1Click:Connect(function()hf.Visible=false end)
local function uC()if hT then return end local tP=vw and ct local h if tP and tP.Character then h=tP.Character:FindFirstChildOfClass("Humanoid")end if not h then local c=lp.Character h=c and c:FindFirstChildOfClass("Humanoid")end if h and cam.CameraSubject~=h then cam.CameraSubject=h end end
cam:GetPropertyChangedSignal("CameraSubject"):Connect(uC) task.spawn(function()while task.wait(.2)do uC()end end)
R.RenderStepped:Connect(function(dTime)sA=(sA+dTime*0.6)%(math.pi*2)if hT and hT.Character then local r=hT.Character:FindFirstChild("HumanoidRootPart")if r then cam.CameraType=Enum.CameraType.Scriptable cam.CFrame=CFrame.lookAt(r.Position+Vector3.new(math.cos(sA)*22,16,math.sin(sA)*22),r.Position)return end end if cam.CameraType==Enum.CameraType.Scriptable then cam.CameraType=Enum.CameraType.Custom uC()end end)
local function sV()if s32 then return end vw=false vb.BackgroundColor3=c1 uC()end local function sS()if not ct then return end vw=true vb.BackgroundColor3=c2 uC()end
local function uV(m)local c=en and c2 or c1 dG.BackgroundColor3,tb2.BackgroundColor3=c,c tb2.Text=en and"ENABLED"or"DISABLED"if not en and m then if ml then ml=false mbt.BackgroundColor3=c1 end if rm then rm=false rb.BackgroundColor3=c1 end if vw then sV()end end end
task.spawn(function()while task.wait(1)do if tq~=""and(not ct or not ct.Parent)then ct=fT()if ct and vw then sS()end end end end)
mbt.MouseButton1Click:Connect(function()ml=not ml mbt.BackgroundColor3=ml and c2 or c1 if ml then task.spawn(function()while ml do task.wait(.1)for _,v in ipairs({"Rush","Heavy","Super1","Super2","Super3","Ultimate","Click","Summon"})do if Rem then Rem:FireServer(v)end end end end)end end)
rb.MouseButton1Click:Connect(function()rm=not rm rb.BackgroundColor3=rm and c2 or c1 if rm then task.spawn(function()while rm do task.wait(.1)local tc=ct and W:FindFirstChild("Living")and W.Living:FindFirstChild(ct.Name)local th=tc and tc:FindFirstChildOfClass("Humanoid")if th and th.Health<=0 then task.wait(3.5)if rm and Rem then Rem:FireServer("Reset")end while rm and tc.Parent and th.Health<=0 do task.wait(.5)end end end end)end end)
local m1,m2,mm=Enum.UserInputType.MouseButton1,Enum.UserInputType.MouseButton2,Enum.UserInputType.MouseMovement
d.InputBegan:Connect(function(i)if i.UserInputType==m1 then dg,ds,sp=true,i.Position,d.Position elseif i.UserInputType==m2 then mf.Visible=not mf.Visible end end)
U.InputChanged:Connect(function(i)if i.UserInputType==mm then tt.Position=UDim2.fromOffset(i.Position.X+15,i.Position.Y+15)if dg then local dl=i.Position-ds d.Position=UDim2.new(sp.X.Scale,sp.X.Offset+dl.X,sp.Y.Scale,sp.Y.Offset+dl.Y)end end end)
U.InputEnded:Connect(function(i)if i.UserInputType==m1 then dg=false end end)
tb.FocusLost:Connect(function()tq=tb.Text local n=fT()if n~=ct then ct=n if vw then if ct then sS()else sV()end end end end)
ob.FocusLost:Connect(function()local n=tonumber(ob.Text)if n then yo=n else ob.Text=tostring(yo)end end)
mb.MouseButton1Click:Connect(function()pI=pI%6+1 pM=pL[pI] mb.Text=pM end)
vb.MouseButton1Click:Connect(function()if s32 then return end if vw then sV()elseif ct then sS()end end)
local pe,cE,lm,dO=false,false,false,false
local function tE(v,m)en=v uV(m)if not en then local c=lp.Character local h,hu=c and c:FindFirstChild("HumanoidRootPart"),c and c:FindFirstChildOfClass("Humanoid")if h then h.CFrame=CFrame.new(h.Position+Vector3.new(0,20,0))end if hu then hu:ChangeState(11)end end end
local function goV()if not s32 then return end en=false uV(false)local c=lp.Character local h,hu=c and c:FindFirstChild("HumanoidRootPart"),c and c:FindFirstChildOfClass("Humanoid")if h then h.CFrame=CFrame.new(0,-2147483648,0)end if hu then hu:ChangeState(11)end end
local kH=0
b32.MouseButton1Click:Connect(function()if not s32 and not ct then return end s32=not s32 b32.BackgroundColor3=s32 and c2 or c1 if s32 then if not vw then sS()end kH=0 k32=false goV()else kH=0 k32=false if not ct then tE(false,true)pe=false tb.Text=""tq=""dd.Text="Select Player \226\150\188"if vw then sV()end task.wait(0.05)local c=lp.Character local h=c and c:FindFirstChild("HumanoidRootPart")if h and lTL then h.CFrame=lTL end else tE(true,false)end end end)
local K={E=1,R=1,X=1,C=1,V=1,Z=1,Q=1,F=1}
U.InputBegan:Connect(function(i,p)if p then return end if s32 and(i.UserInputType==m1 or K[i.KeyCode.Name])then kH=kH+1 k32=true tE(true,false)end end)
U.InputEnded:Connect(function(i,p)if s32 and(i.UserInputType==m1 or K[i.KeyCode.Name])then kH=math.max(0,kH-1)if kH==0 then k32=false goV()end end end)
task.spawn(function()while task.wait(0.2)do if ct and ct.Character then local r=ct.Character:FindFirstChild("HumanoidRootPart")if r then lTL=r.CFrame end end if s32 and not k32 then en=false uV(false)local c=lp.Character local h,hu=c and c:FindFirstChild("HumanoidRootPart"),c and c:FindFirstChildOfClass("Humanoid")if h then h.CFrame=CFrame.new(0,-2147483648,0)end if hu then hu:ChangeState(11)end end end end)
tb2.MouseButton1Click:Connect(function()if cE then return end cE=true task.delay(2,function()cE=false end)tE(not en,true)pe=en end)
local function hC(c)local h=c:WaitForChild("Humanoid",5)if h then h.Died:Connect(function()if en then pe=true tE(false,false)end end)if pe then tE(true,false)end end end
if lp.Character then task.spawn(hC,lp.Character)end lp.CharacterAdded:Connect(hC)
local function uL()for _,v in ipairs(sf:GetChildren())do if v:IsA("TextButton")then v:Destroy()end end local ps,y=Pl:GetPlayers(),0 table.sort(ps,function(a,b)return a.Name:lower()<b.Name:lower()end)for i,p in ipairs(ps)do if p~=lp then local b=mk("TextButton",sf,{LayoutOrder=i,BorderSizePixel=0,Size=UDim2.new(1,0,0,25),BackgroundColor3=c3,Text=p.DisplayName.." (@"..p.Name..")",TextColor3=Color3.fromRGB(200,200,200),Font=fM,TextScaled=true,ZIndex=6})mk("UITextSizeConstraint",b,{MaxTextSize=12})b.MouseButton1Click:Connect(function()ct=p tq=p.Name dd.Text=p.DisplayName.." \226\150\188"dO=false sf.Visible=false hT=nil uC()end)b.MouseEnter:Connect(function()hT=p end)b.MouseLeave:Connect(function()if hT==p then hT=nil end end)y=y+25 end end sf.CanvasSize=UDim2.new(0,0,0,y)sf.Size=UDim2.new(0.72,0,0,y)end
Pl.PlayerAdded:Connect(function()if lm then uL()end end) Pl.PlayerRemoving:Connect(function(p)if ct==p then ct=nil end if lm then uL()end end)
lb.MouseButton1Click:Connect(function()lm=not lm lb.BackgroundColor3=lm and c2 or c1 tb.Visible=not lm dd.Visible=lm sf.Visible=false dO=false ct=nil tq=""tb.Text=""dd.Text="Select Player \226\150\188"hT=nil uC()if en then tE(false,true)pe=false end if lm then uL()end end)
dd.MouseButton1Click:Connect(function()dO=not dO sf.Visible=dO if not dO then hT=nil uC()end if dO then uL()end end)
task.spawn(function()while task.wait()do if not en or not ct then continue end local c=ct.Character local h=c and c:FindFirstChildOfClass("Humanoid")local r=h and h.RootPart if not r then continue end fP=true local oS,oG=r.Size,r.CollisionGroup local cG="AC"..math.random(1,1000)local cT=R.PreSimulation:Connect(function()if fP and r and r.Parent then for _,p in pairs(c:GetDescendants())do if p~=r and p:IsA("BasePart")then p.CanCollide=false end end r.CanCollide=true if r.Parent~=W:FindFirstChildOfClass("Terrain")then pcall(function()r.Parent=W:FindFirstChildOfClass("Terrain")end)end if r.Size~=Vector3.new(25,2,25)then r.Size=Vector3.new(25,2,25)end if r.CollisionGroup~=cG then r.CollisionGroup=cG end else cT:Disconnect()end end)repeat local lc=lp.Character local lh=lc and lc:FindFirstChildOfClass("Humanoid")local lr=lh and(lh.RootPart or lh:GetRootPart())if lr and lh and r.Parent then local tCF=r.CFrame local tV,tAV=r.AssemblyLinearVelocity,r.AssemblyAngularVelocity R.Heartbeat:Wait()tCF=r.CFrame r.AssemblyLinearVelocity=z r.AssemblyAngularVelocity=z lh:ChangeState(16)local rd=yo local u=Vector3.new(math.random()-.5,math.random()-.5,math.random()-.5).Unit u=u-tCF.LookVector*math.max(0,u:Dot(tCF.LookVector))local pt=tCF.Position+u.Unit*rd local lCF=CFrame.lookAt(pt,tCF.Position)local rnCF=CFrame.lookAt(tCF.Position+Vector3.new(math.random()*2-1,math.random()*2-1,math.random()*2-1).Unit*rd,tCF.Position)lr.CFrame=pM=="Strafe Half"and lCF or pM=="Under"and tCF*(CFrame.new(0,-yo,0)*CFrame.Angles(math.rad(90),0,0))or pM=="Over"and tCF*(CFrame.new(0,yo,0)*CFrame.Angles(math.rad(-90),0,0))or pM=="Infront"and tCF*(CFrame.new(0,0,-yo)*CFrame.Angles(0,math.rad(180),0))or pM=="Behind"and tCF*CFrame.new(0,0,yo)or rnCF lr.AssemblyLinearVelocity=z lr.AssemblyAngularVelocity=z R.PreAnimation:Wait()tCF=r.CFrame r.AssemblyLinearVelocity=tV r.AssemblyAngularVelocity=tAV lh:ChangeState(8)lr.CFrame=tCF*CFrame.new(0,2,0)lr.AssemblyLinearVelocity=z lr.AssemblyAngularVelocity=z else R.RenderStepped:Wait()end until not en or not ct or ct.Character~=c or not r.Parent fP=false if cT then cT:Disconnect()end if r then r.Size=oS r.CollisionGroup=oG pcall(function()r.Parent=c end)end end end)