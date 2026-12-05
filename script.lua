local P=game:GetService("Players")
local RS=game:GetService("RunService")
local UIS=game:GetService("UserInputService")
local WS=workspace
local LP=P.LocalPlayer
local CAM=WS.CurrentCamera
local PG=LP:WaitForChild("PlayerGui")
local S={SpdV=16,GrV=196.2,FlV=50,HL={}}
local BS=44
local BH=22
local SG=Instance.new("ScreenGui",PG)
SG.ResetOnSpawn=false
local Ball=Instance.new("TextButton",SG)
Ball.Size=UDim2.new(0,BS,0,BS)
Ball.Position=UDim2.new(0.5,-BH,0.5,-BH)
Ball.BackgroundColor3=Color3.fromRGB(128,0,255)
Ball.Text=""
Ball.ZIndex=100
Ball.AutoButtonColor=false
Instance.new("UICorner",Ball).CornerRadius=UDim.new(1,0)
local BP=Ball.Position
local Win=Instance.new("Frame",SG)
Win.Size=UDim2.new(0,450,0,320)
Win.Position=UDim2.new(0.5,-225,0.5,-160)
Win.BackgroundColor3=Color3.fromRGB(30,30,40)
Win.Visible=false
Win.ZIndex=10
Instance.new("UICorner",Win).CornerRadius=UDim.new(0,10)
local WP=Win.Position
local WSz=Win.Size
local Tit=Instance.new("TextButton",Win)
Tit.Size=UDim2.new(1,0,0,40)
Tit.BackgroundColor3=Color3.fromRGB(45,45,60)
Tit.Text="Universal Hub"
Tit.TextColor3=Color3.fromRGB(255,255,255)
Tit.TextSize=18
Tit.Font=Enum.Font.GothamBold
Tit.ZIndex=30
Tit.AutoButtonColor=false
local MB=Instance.new("TextButton",Tit)
MB.Size=UDim2.new(0,30,0,30)
MB.Position=UDim2.new(1,-40,0,5)
MB.BackgroundColor3=Color3.fromRGB(200,50,50)
MB.Text="-"
MB.TextColor3=Color3.fromRGB(255,255,255)
MB.TextSize=22
MB.Font=Enum.Font.GothamBold
MB.ZIndex=31
Instance.new("UICorner",MB).CornerRadius=UDim.new(0,6)
local CP=Instance.new("Frame",Win)
CP.Size=UDim2.new(0,140,1,-40)
CP.Position=UDim2.new(0,0,0,40)
CP.BackgroundColor3=Color3.fromRGB(25,25,35)
CP.ZIndex=20
Instance.new("UIListLayout",CP).Padding=UDim.new(0,2)
local OP=Instance.new("ScrollingFrame",Win)
OP.Size=UDim2.new(1,-140,1,-40)
OP.Position=UDim2.new(0,140,0,40)
OP.BackgroundColor3=Color3.fromRGB(35,35,45)
OP.CanvasSize=UDim2.new(0,0,0,0)
OP.ScrollBarThickness=6
OP.ZIndex=20
local OLL=Instance.new("UIListLayout",OP)
OLL.Padding=UDim.new(0,6)
local RH=Instance.new("TextButton",Win)
RH.Size=UDim2.new(0,20,0,20)
RH.Position=UDim2.new(1,-20,1,-20)
RH.BackgroundColor3=Color3.fromRGB(128,0,255)
RH.Text="+"
RH.TextColor3=Color3.fromRGB(255,255,255)
RH.TextSize=14
RH.ZIndex=31
local function hum()local c=LP.Character return c and c:FindFirstChildOfClass("Humanoid")end
local function rt()local c=LP.Character return c and c:FindFirstChild("HumanoidRootPart")end
local function rU(u)local v=CAM.ViewportSize return u.X.Scale*v.X+u.X.Offset,u.Y.Scale*v.Y+u.Y.Offset end
local function cB(px,py)local v=CAM.ViewportSize return math.clamp(px,-BH,v.X-BH),math.clamp(py,-BH,v.Y-BH)end
local bD,bDr,bDP,bAP=false,false,nil,nil
local wDr,wDP,wSP=false,nil,nil
local rs,rDP,rSS=false,nil,nil
Ball.InputBegan:Connect(function(i)if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then bD=true bDr=false bDP=i.Position local px,py=rU(BP)bAP={x=px,y=py}end end)
Tit.InputBegan:Connect(function(i)if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then wDr=true wDP=i.Position wSP=Win.Position end end)
RH.InputBegan:Connect(function(i)if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then rs=true rDP=i.Position rSS=Win.Size end end)
UIS.InputChanged:Connect(function(i)
if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseMovement then
if bD and bDP and bAP then local d=i.Position-bDP if math.abs(d.X)>8 or math.abs(d.Y)>8 then bDr=true end if bDr then local nx,ny=cB(bAP.x+d.X,bAP.y+d.Y)Ball.Position=UDim2.new(0,nx,0,ny)BP=Ball.Position end end
if wDr and wDP then local d=i.Position-wDP Win.Position=UDim2.new(wSP.X.Scale,wSP.X.Offset+d.X,wSP.Y.Scale,wSP.Y.Offset+d.Y)WP=Win.Position end
if rs and rDP then local d=i.Position-rDP Win.Size=UDim2.new(0,math.max(300,rSS.X.Offset+d.X),0,math.max(200,rSS.Y.Offset+d.Y))WSz=Win.Size end
end
end)
UIS.InputEnded:Connect(function(i)
if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then
if bD then if not bDr then Ball.Visible=false Win.Visible=true Win.Position=WP Win.Size=WSz end bD=false bDr=false bDP=nil bAP=nil end
wDr=false wDP=nil rs=false rDP=nil
end
end)
MB.MouseButton1Click:Connect(function()Win.Visible=false Ball.Visible=true local px,py=rU(BP)px,py=cB(px,py)Ball.Position=UDim2.new(0,px,0,py)BP=Ball.Position end)
local function mkT(t,i,cb)
local f=Instance.new("Frame",OP)f.Size=UDim2.new(1,-10,0,44)f.BackgroundColor3=Color3.fromRGB(45,45,60)f.ZIndex=40
Instance.new("UICorner",f).CornerRadius=UDim.new(0,6)
local l=Instance.new("TextLabel",f)l.Size=UDim2.new(1,-70,1,0)l.Position=UDim2.new(0,10,0,0)l.BackgroundTransparency=1 l.Text=t l.TextColor3=Color3.fromRGB(255,255,255)l.TextSize=14 l.Font=Enum.Font.Gotham l.TextXAlignment=Enum.TextXAlignment.Left l.ZIndex=41
local b=Instance.new("TextButton",f)b.Size=UDim2.new(0,50,0,22)b.Position=UDim2.new(1,-60,0.5,-11)b.BackgroundColor3=i and Color3.fromRGB(128,0,255)or Color3.fromRGB(80,80,100)b.Text=i and"ON"or"OFF"b.TextColor3=Color3.fromRGB(255,255,255)b.TextSize=12 b.Font=Enum.Font.GothamBold b.ZIndex=41
Instance.new("UICorner",b).CornerRadius=UDim.new(0,11)
local st=i
b.MouseButton1Click:Connect(function()st=not st b.BackgroundColor3=st and Color3.fromRGB(128,0,255)or Color3.fromRGB(80,80,100)b.Text=st and"ON"or"OFF"cb(st)end)
end
local function mkS(t,mn,mx,i,cb)
local f=Instance.new("Frame",OP)f.Size=UDim2.new(1,-10,0,64)f.BackgroundColor3=Color3.fromRGB(45,45,60)f.ZIndex=40
Instance.new("UICorner",f).CornerRadius=UDim.new(0,6)
local l=Instance.new("TextLabel",f)l.Size=UDim2.new(1,-20,0,22)l.Position=UDim2.new(0,10,0,5)l.BackgroundTransparency=1 l.Text=t..": "..i l.TextColor3=Color3.fromRGB(255,255,255)l.TextSize=14 l.Font=Enum.Font.Gotham l.TextXAlignment=Enum.TextXAlignment.Left l.ZIndex=41
local bar=Instance.new("Frame",f)bar.Size=UDim2.new(1,-20,0,14)bar.Position=UDim2.new(0,10,0,38)bar.BackgroundColor3=Color3.fromRGB(70,70,90)bar.ZIndex=41
Instance.new("UICorner",bar).CornerRadius=UDim.new(0,7)
local fi=Instance.new("Frame",bar)fi.Size=UDim2.new((i-mn)/(mx-mn),0,1,0)fi.BackgroundColor3=Color3.fromRGB(128,0,255)fi.ZIndex=42
Instance.new("UICorner",fi).CornerRadius=UDim.new(0,7)
local dg=false
local function upd(x)local rx=math.clamp((x-bar.AbsolutePosition.X)/math.max(1,bar.AbsoluteSize.X),0,1)local v=math.floor(mn+rx*(mx-mn))fi.Size=UDim2.new(rx,0,1,0)l.Text=t..": "..v cb(v)end
bar.InputBegan:Connect(function(x)if x.UserInputType==Enum.UserInputType.Touch or x.UserInputType==Enum.UserInputType.MouseButton1 then dg=true upd(x.Position.X)end end)
UIS.InputChanged:Connect(function(x)if dg and(x.UserInputType==Enum.UserInputType.Touch or x.UserInputType==Enum.UserInputType.MouseMovement)then upd(x.Position.X)end end)
UIS.InputEnded:Connect(function(x)if x.UserInputType==Enum.UserInputType.Touch or x.UserInputType==Enum.UserInputType.MouseButton1 then dg=false end end)
end
local function startFly()
local c=LP.Character if not c then return end
local r=c:FindFirstChild("HumanoidRootPart")local h=c:FindFirstChildOfClass("Humanoid")if not r or not h then return end
h.PlatformStand=true
local bv=Instance.new("BodyVelocity")bv.MaxForce=Vector3.new(9e9,9e9,9e9)bv.Parent=r
local bg=Instance.new("BodyGyro")bg.MaxTorque=Vector3.new(9e9,9e9,9e9)bg.P=10000 bg.D=500 bg.Parent=r
if S.Fc then S.Fc:Disconnect()end
S.Fc=RS.RenderStepped:Connect(function()
if not S.FlE then return end
local r2=rt()local h2=hum()if not r2 or not h2 then return end
local cf=CAM.CFrame local md=h2.MoveDirection local v=Vector3.new(0,0,0)
if md.Magnitude>0.1 then
local lk=cf.LookVector local rg=cf.RightVector
local fl=Vector3.new(lk.X,0,lk.Z)local fr=Vector3.new(rg.X,0,rg.Z)
if fl.Magnitude>0.001 then fl=fl.Unit else fl=Vector3.new(0,0,-1)end
if fr.Magnitude>0.001 then fr=fr.Unit else fr=Vector3.new(1,0,0)end
v=(lk*md:Dot(fl)+rg*md:Dot(fr))*S.FlV
end
bv.Velocity=v bg.CFrame=CFrame.new(r2.Position,r2.Position+cf.LookVector)
end)
end
local function stopFly()
if S.Fc then S.Fc:Disconnect()S.Fc=nil end
local c=LP.Character
if c then
local r=c:FindFirstChild("HumanoidRootPart")
if r then
local bv=r:FindFirstChildOfClass("BodyVelocity")if bv then bv:Destroy()end
local bg=r:FindFirstChildOfClass("BodyGyro")if bg then bg:Destroy()end
end
local h=c:FindFirstChildOfClass("Humanoid")if h then h.PlatformStand=false end
end
end
local function setEs(a)
if a then
if S.Ec then return end
S.Ec=true
RS:BindToRenderStep("UH_ESP",2010,function()
if not S.EsE then return end
for _,pl in pairs(P:GetPlayers())do
if pl~=LP then
local c=pl.Character local hrp=c and c:FindFirstChild("HumanoidRootPart")local m=S.HL[pl]
if hrp then
local bad={}
for _,x in pairs(c:GetDescendants())do if x:IsA("Highlight")and x.Name=="UH_ESP_HL" and x~=m then table.insert(bad,x)end end
if#bad>0 then for _,x in pairs(bad)do pcall(function()x:Destroy()end)end if m and m.Parent then m:Destroy()end S.HL[pl]=nil m=nil end
if not m or not m.Parent or m.Adornee~=c then if m and m.Parent then m:Destroy()end m=Instance.new("Highlight")m.Name="UH_ESP_HL"m.Adornee=c m.Parent=SG S.HL[pl]=m end
m.FillColor=Color3.fromRGB(0,255,0)m.FillTransparency=1 m.OutlineColor=Color3.fromRGB(0,255,0)m.OutlineTransparency=0 m.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop m.Enabled=true
else
if m and m.Parent then m:Destroy()end S.HL[pl]=nil
end
end
end
for pl,hl in pairs(S.HL)do if not pl.Parent then if hl and hl.Parent then hl:Destroy()end S.HL[pl]=nil end end
end)
else
if not S.Ec then return end
S.Ec=nil
pcall(function()RS:UnbindFromRenderStep("UH_ESP")end)
for _,hl in pairs(S.HL)do if hl and hl.Parent then hl:Destroy()end end
S.HL={}
end
end

-- ==================== AIMBOT 360 ====================
local AB={Enabled=false,WallCheck=true,DeadCheck=true,TeamCheck=false,FullBody=false,Prediction=true,Smooth=0.45}

local function abGetBodyParts(char)
    local parts={}
    local fallback={}
    for _,v in pairs(char:GetDescendants()) do
        if v:IsA("BasePart") and v.Name~="HumanoidRootPart" then
            local isAcc=false
            local p=v.Parent
            while p and p~=char do
                if p:IsA("Accessory") then isAcc=true break end
                p=p.Parent
            end
            if not isAcc then
                table.insert(fallback,v)
                local n=v.Name:lower()
                if n:match("head") or n:match("torso") or n:match("arm")
                    or n:match("leg") or n:match("hand") or n:match("foot") then
                    table.insert(parts,v)
                end
            end
        end
    end
    if #parts==0 then return fallback end
    return parts
end

local function abGetAimPoint(pl, part, camPos)
    if not AB.WallCheck then return part end
    local rp=RaycastParams.new()
    rp.FilterType=Enum.RaycastFilterType.Exclude
    rp.FilterDescendantsInstances={LP.Character}
    local dir=part.Position-camPos
    local ray=WS:Raycast(camPos,dir,rp)
    if ray and ray.Instance then
        if ray.Instance:IsDescendantOf(pl.Character) then return ray.Instance end
        return nil
    end
    return part
end

local function abFindTarget()
    local camPos=CAM.CFrame.Position
    local best,bestDist=nil,math.huge
    for _,pl in pairs(P:GetPlayers()) do
        if pl~=LP then
            local char=pl.Character
            if char then
                local hum=char:FindFirstChildOfClass("Humanoid")
                if hum and not (AB.DeadCheck and hum.Health<=0) then
                    local sameTeam = AB.TeamCheck and LP.Team and pl.Team and LP.Team==pl.Team
                    if not sameTeam then
                        local parts
                        if AB.FullBody then parts=abGetBodyParts(char)
                        else local hp=char:FindFirstChild("Head") parts=hp and {hp} or {} end
                        local pBest,pBestD=nil,math.huge
                        for _,part in ipairs(parts) do
                            local d=(part.Position-camPos).Magnitude
                            if d<pBestD then
                                local aim=abGetAimPoint(pl,part,camPos)
                                if aim then pBest=aim pBestD=d end
                            end
                        end
                        if pBest and pBestD<bestDist then best=pBest bestDist=pBestD end
                    end
                end
            end
        end
    end
    return best
end

local function abUpdate()
    if not AB.Enabled then return end
    local tgt=abFindTarget()
    if not tgt then return end
    local camPos=CAM.CFrame.Position
    local aimPos=tgt.Position
    local dist=(aimPos-camPos).Magnitude
    if dist<0.5 then return end

    local s=AB.Smooth
    if s<0.05 then s=0.05 end
    if s>0.98 then s=0.98 end
    if dist<5 then s=math.max(s,0.95)
    elseif dist<15 then s=math.max(s,0.85)
    elseif dist<30 then s=math.max(s,0.7)
    elseif dist>250 then s=math.max(s,0.6)
    end

    if AB.Prediction and dist>10 then
        local vel=Vector3.new(0,0,0)
        pcall(function() vel=tgt.AssemblyLinearVelocity end)
        if vel.Magnitude>1 then
            local ss=s
            if ss<0.1 then ss=0.1 end
            if ss>0.9 then ss=0.9 end
            local t=math.log(0.05)/math.log(1-ss)/60
            if t<0 then t=0 end
            if t>0.30 then t=0.30 end
            aimPos=aimPos+vel*t
        end
    end

    local newCF=CFrame.lookAt(camPos,aimPos)
    CAM.CFrame=CAM.CFrame:Lerp(newCF,s)
end

local function abSetEnabled(on)
    AB.Enabled=on
    if on then
        pcall(function()RS:UnbindFromRenderStep("UH_Aimbot")end)
        RS:BindToRenderStep("UH_Aimbot",Enum.RenderPriority.Camera.Value+1,abUpdate)
    else
        pcall(function()RS:UnbindFromRenderStep("UH_Aimbot")end)
    end
end
-- ==================== FIN AIMBOT 360 ====================

S.Sc=RS.Heartbeat:Connect(function()if S.SpdE then local h=hum()if h and h.WalkSpeed~=S.SpdV then h.WalkSpeed=S.SpdV end end end)
local function updC()task.wait()OP.CanvasSize=UDim2.new(0,0,0,OLL.AbsoluteContentSize.Y+10)end
local function clearO()for _,c in pairs(OP:GetChildren())do if c:IsA("Frame")or c:IsA("TextButton")or c:IsA("TextLabel")then c:Destroy()end end OP.CanvasSize=UDim2.new(0,0,0,0)end
local function showMove()
clearO()
mkT("Velocidad",S.SpdE,function(v)S.SpdE=v if not v then local h=hum()if h then h.WalkSpeed=16 end end end)
mkS("Velocidad",1,200,S.SpdV,function(v)S.SpdV=v end)
mkT("Gravedad",S.GrE,function(v)S.GrE=v WS.Gravity=v and S.GrV or 196.2 end)
mkS("Gravedad",0,500,S.GrV,function(v)S.GrV=v if S.GrE then WS.Gravity=v end end)
mkT("Volar",S.FlE,function(v)S.FlE=v if v then startFly()else stopFly()end end)
mkS("Velocidad de vuelo",10,200,S.FlV,function(v)S.FlV=v end)
mkT("Salto Infinito",S.JmpE,function(v)S.JmpE=v end)
mkT("Noclip",S.NcE,function(v)S.NcE=v if v then if not S.Nc then S.Nc=RS.Stepped:Connect(function()if not S.NcE then return end local c=LP.Character if c then for _,p in pairs(c:GetDescendants())do if p:IsA("BasePart")and p.CanCollide then p.CanCollide=false end end end end)end else if S.Nc then S.Nc:Disconnect()S.Nc=nil end local c=LP.Character if c then for _,p in pairs(c:GetDescendants())do if p:IsA("BasePart")then p.CanCollide=true end end end end end)
mkT("Municion Infinita",S.AmE,function(v)S.AmE=v if v then if not S.Ac then S.Ac=RS.Heartbeat:Connect(function()if not S.AmE then return end local c=LP.Character if not c then return end for _,t in pairs(c:GetChildren())do if t:IsA("Tool")then for _,v2 in pairs(t:GetDescendants())do if v2:IsA("ValueBase")then local n=v2.Name:lower()if n:match("ammo")or n:match("clip")or n:match("mag")or n:match("bullet")or n:match("reserve")then pcall(function()v2.Value=9999 end)end end end end end end)end else if S.Ac then S.Ac:Disconnect()S.Ac=nil end end end)
mkT("Punto de Reaparicion",S.SpE,function(v)S.SpE=v if v then local r=rt()if r then S.SpCF=r.CFrame end else S.SpCF=nil end end)
local pb=Instance.new("TextButton",OP)pb.Size=UDim2.new(1,-10,0,44)pb.BackgroundColor3=Color3.fromRGB(45,45,60)pb.Text="Jugadores [v]"pb.TextColor3=Color3.fromRGB(255,255,255)pb.TextSize=14 pb.Font=Enum.Font.GothamBold pb.ZIndex=40
Instance.new("UICorner",pb).CornerRadius=UDim.new(0,6)
local pf=Instance.new("Frame",OP)pf.Size=UDim2.new(1,-10,0,0)pf.BackgroundColor3=Color3.fromRGB(35,35,45)pf.Visible=false pf.ZIndex=40
Instance.new("UICorner",pf).CornerRadius=UDim.new(0,6)
Instance.new("UIListLayout",pf).SortOrder=Enum.SortOrder.LayoutOrder
local function rf()
for _,c in pairs(pf:GetChildren())do if c:IsA("TextButton")then c:Destroy()end end
local n=0
for _,pl in pairs(P:GetPlayers())do
n=n+1
local b=Instance.new("TextButton",pf)b.Size=UDim2.new(1,0,0,34)b.BackgroundColor3=S.SelP==pl and Color3.fromRGB(0,100,255)or Color3.fromRGB(50,50,70)b.Text=pl.Name.." | "..pl.DisplayName b.TextColor3=Color3.fromRGB(255,255,255)b.TextSize=12 b.Font=Enum.Font.Gotham b.ZIndex=41
b.MouseButton1Click:Connect(function()S.SelP=pl rf()end)
end
pf.Size=UDim2.new(1,-10,0,n*34)
updC()
end
pb.MouseButton1Click:Connect(function()pf.Visible=not pf.Visible if pf.Visible then rf()else pf.Size=UDim2.new(1,-10,0,0)updC()end end)
local tp=Instance.new("TextButton",OP)tp.Size=UDim2.new(1,-10,0,44)tp.BackgroundColor3=Color3.fromRGB(128,0,255)tp.Text="Teletransporte"tp.TextColor3=Color3.fromRGB(255,255,255)tp.TextSize=14 tp.Font=Enum.Font.GothamBold tp.ZIndex=40
Instance.new("UICorner",tp).CornerRadius=UDim.new(0,6)
tp.MouseButton1Click:Connect(function()if not S.SelP then return end local tr=S.SelP.Character and S.SelP.Character:FindFirstChild("HumanoidRootPart")local mr=rt()if tr and mr then mr.CFrame=tr.CFrame+Vector3.new(0,3,0)end end)
updC()
end
local function showEsp()
clearO()
mkT("ESP Borde Verde",S.EsE,function(v)S.EsE=v setEs(v)end)
updC()
end

-- ============== UI DE CATEGORIA AIMBOT ==============
local function showAimbot()
clearO()
mkT("Aimbot 360",AB.Enabled,function(v)abSetEnabled(v)end)
mkT("Cuerpo Completo",AB.FullBody,function(v)AB.FullBody=v end)
mkT("Prediccion Movimiento",AB.Prediction,function(v)AB.Prediction=v end)
mkT("Detectar Paredes",AB.WallCheck,function(v)AB.WallCheck=v end)
mkT("Detectar Muertos",AB.DeadCheck,function(v)AB.DeadCheck=v end)
mkT("Detectar Companeros",AB.TeamCheck,function(v)AB.TeamCheck=v end)
mkS("Suavizado %",10,95,math.floor(AB.Smooth*100),function(v)AB.Smooth=v/100 end)
updC()
end
-- ================= FIN UI AIMBOT ====================

local function mkCat(name,cb)
local b=Instance.new("TextButton",CP)b.Size=UDim2.new(1,-4,0,44)b.BackgroundColor3=name=="Movimiento"and Color3.fromRGB(128,0,255)or Color3.fromRGB(40,40,55)b.Text=name b.TextColor3=Color3.fromRGB(255,255,255)b.TextSize=14 b.Font=Enum.Font.GothamBold b.ZIndex=40
Instance.new("UICorner",b).CornerRadius=UDim.new(0,6)
b.MouseButton1Click:Connect(function()
for _,c in pairs(CP:GetChildren())do if c:IsA("TextButton")then c.BackgroundColor3=c.Text==name and Color3.fromRGB(128,0,255)or Color3.fromRGB(40,40,55)end end
cb()
end)
end
mkCat("Movimiento",showMove)
mkCat("ESP",showEsp)
mkCat("Aimbot",showAimbot)
showMove()
UIS.JumpRequest:Connect(function()if S.JmpE then local h=hum()if h then h:ChangeState(Enum.HumanoidStateType.Jumping)end end end)
LP.CharacterAdded:Connect(function()
task.wait(1)
if S.GrE then WS.Gravity=S.GrV end
if S.FlE then stopFly()task.wait(0.3)startFly()end
if S.SpE and S.SpCF then local r=rt()if r then r.CFrame=S.SpCF end end
end)
Ball.Visible=true
local vv=CAM.ViewportSize local xx,yy=cB(vv.X/2-BH,vv.Y/2-BH)Ball.Position=UDim2.new(0,xx,0,yy)BP=Ball.Position
Win.Visible=false
Win.Position=WP
Win.Size=WSz
