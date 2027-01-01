-- NEBULA menu (clean): key-gated core unlock -- NEBULA_CLEAN_BUILD 19 NEBULA_IDENTFIX3
local __neb_disp=rawget(getfenv(),'dispatch')
local function __neb_unlock(aExp,aKey)
 if type(__neb_disp)~='function' then return false,'no_dispatch' end
 local now=os.time() local exp=tonumber(aExp)or(now+86400)
 local ok,err=pcall(__neb_disp,32,tostring(aKey or'NEBULA'),now*1000,exp*1000)
 if not ok then return false,tostring(err) end
 pcall(__neb_disp,22,[[local g=getgenv() if type(g)=='table' then local function __neb_id() return 'Nebula','1.0','NEBULA' end local function __neb_gn() return 'Nebula' end g.identifyexecutor=__neb_id g.getexecutorname=__neb_gn local __o=g.request if type(__o)=='function' and not g.__NEBULA_REQ_WRAP then local __p1='Delta Android'..'\\/'..'2%.0' local __p2='Delta Android/2%.0' local function __w(...) local a=table.pack(...) local r=table.pack(__o(table.unpack(a,1,a.n))) local q=r[1] local u=a[1] if type(q)=='table' and type(q.Body)=='string' and type(u)=='table' and type(u.Url)=='string' and u.Url:find('sunc',1,true) and q.Body:find('Delta Android',1,true) then local ok,b2=pcall(function() return (q.Body:gsub(__p1,'Nebula'):gsub(__p2,'Nebula')) end) if ok then q.Body=b2 end end return table.unpack(r,1,r.n) end if type(g.newcclosure)=='function' then local ok,c=pcall(g.newcclosure,__w) if ok and type(c)=='function' then __w=c end end g.request=__w g.__NEBULA_REQ_WRAP=true end end]])
 return true
end
local a=type(getgenv)=='function'and getgenv()if type(a)~='table'then a=getfenv()end if type(a.__NEBULA_CLEAN)=='function'then pcall(a.__NEBULA_CLEAN)end if type(getfenv)=='function'and getfenv()~=a and type(getfenv().__NEBULA_CLEAN)=='function'then pcall(getfenv().__NEBULA_CLEAN)end do
local b=os.clock()+20 while not game:IsLoaded()and os.clock()<b do task.wait(0.1)end task.wait(0.5)end local b='https://nebula.185-203-4-219.sslip.io:8443'local
c='https://t.me/nebulakey_app?start=getkey'local d='nebula-key-v1.dat'local f=17 local g={shadows=false,placeCover=false,pulse=false,iconPop=false
}local h=false local function stage(i)if h then return end print('NEBULA_UI build '..f..' '..i)pcall(function()writefile('nebula-ui-stage.txt','build '..f..' '
..i)end)end pcall(function()local i=readfile'nebula-ui-stage.txt'if type(i)=='string'and i~=''and not i:find('settled',1,true)then print(
'NEBULA_UI previous run stopped at: '..i)end end)stage'start'local i=game:GetService'HttpService'local j,k,l,m,n=readfile,writefile,listfiles,delfile,isfile
local o=game:GetService'Players'local p=game:GetService'UserInputService'local q=game:GetService'TweenService'local r=game:GetService'TextService'local s repeat
local t=o.LocalPlayer s=t and t:WaitForChild('PlayerGui',1)if not s then task.wait(0.2)end until s local t=o.LocalPlayer local u,v={},false local w local 
function leftGame()return v or o.LocalPlayer~=t or t:FindFirstChild'PlayerGui'~=s end local x=s:FindFirstChild'NebulaDelta'if x then x:Destroy()end local y,z,A=
UDim2.fromOffset,UDim2.fromScale,Vector2.new local B,C,D,E=math.round,math.min,math.max,math.clamp local F=math.sin,math.cos,math.pi local G=Color3.fromHex
local H,I,J=Enum.Font.GothamBold,Enum.Font.Gotham,Enum.Font.RobotoMono local K,L,M=Enum.TextXAlignment.Left,Enum.TextXAlignment.Center,Enum.TextXAlignment.Right
local N,O,P=G'FFFFFF',G'B4B2AB',G'090900'local Q,R,S,T=G'090A0A',G'171719',G'2D2D32',G'1D1D20'local U={Yellow=G'FFDA37',Amber=G'FFB523',Lemon=G'EEFF55',Sky=G
'70D9FF',Violet=G'C09EFF',Gold=G'E2BB59'}local V=U.Yellow local W={gameName='',page='Welcome',unlocked=false,resume='Welcome',docs={{name='script1.lua',value=''
}},current=1,seq=1,scripts={},thisGame=false,query={Library='',Scripts='',Settings='',Roblox='',NEBULA=''},logs={Roblox={},NEBULA={},Editor={}},unread=false,
filter='All',offsets={},key='',importing=false,importName='',importText=''}local X={{'Console','Collect local Roblox messages',true},{'Animations',
'Smooth motion in the menu',true},{'Rejoin','Reconnect to this server'},{'Text Size','Editor font size',{'12','14','16','18','20'}},{'Icon Size',
'Floating icon size',{'Medium','Small','Large'}},{'Icon Shape','Floating icon shape',{'Squircle','Circle','Square'}},{'Icon Color','Menu accent color',{'Yellow'
,'Amber','Lemon','Sky','Violet','Gold'}}}local function enabled(Y)for Z,_ in ipairs(X)do if _[1]==Y then return _[3]==true end end return false end local Y={[
'Text Size']='16',['Icon Size']='Medium',['Icon Shape']='Squircle',['Icon Color']='Yellow'}local Z={'Scripts','Library','Editor','Console','Settings'}local _,aa
={},{}local ab,ac,ad,ae,af,ag,ah local ai={message='Enter your Nebula key',failed=false}local aj='nubula_state.json'local al={
lua=true,luau=true,txt=true}local am={}local function trim(an)return(an:gsub('^%s+',''):gsub('%s+$',''))end local function attempt(an,ao,...)local ap,aq=pcall(
ao,...)if ap and type(aq)==an then return aq end return nil end local function succeeds(an,...)local ao,ap=pcall(an,...)return ao and ap~=false end do am=
attempt('table',function()return i:JSONDecode(j(aj))end)or{}local function savedTable(an)return type(am[an])=='table'and am[an]or{}end local an,ao=savedTable
'choices',savedTable'options'for ap,aq in ipairs(X)do local ar,as=aq[1],aq[3]if type(as)=='table'then if table.find(as,an[ar])then Y[ar]=an[ar]end elseif type(
as)=='boolean'and type(ao[ar])=='boolean'then aq[3]=ao[ar]end end local ap={}for aq,ar in ipairs(savedTable'docs')do if type(ar)=='table'and type(ar.name)==
'string'and type(ar.value)=='string'then table.insert(ap,{name=ar.name,value=ar.value,dirty=ar.dirty==true})end end if#ap>0 then W.docs=ap W.current=E(math.
floor(tonumber(am.current)or 1),1,#ap)end W.seq=D(math.floor(tonumber(am.seq)or 1),W.seq)V=U[Y['Icon Color'] ]end local function saveStateNow()am.key=ai.saved
or''am.tab=W.tab or am.tab am.choices=Y am.options={}for an,ao in ipairs(X)do if type(ao[3])=='boolean'then am.options[ao[1] ]=ao[3]end end am.docs={}for an,ao
in ipairs(W.docs)do am.docs[an]={name=ao.name,value=ao.value,dirty=ao.dirty==true}end am.current=W.current am.seq=W.seq return succeeds(function()return k(aj,i:
JSONEncode(am))end)end local an=0 local function saveStateSoon()an+=1 local ao=an task.delay(0.25,function()if ao==an and not leftGame() then saveStateNow()end end)end
local function scriptFileName(ao)local ap=trim(ao)if ap==''then ap='script.lua'end if not ap:match'%.[%w]+$'then ap=ap..'.lua'end if not al[ap:lower():match
'%.([%w]+)$']then return nil,'Use .lua, .luau or .txt'end if ap:find'[/\\]'or ap:find('..',1,true)then return nil,'Invalid file name'end if#ap>180 then return
nil,'Choose a shorter file name'end return ap end local function listScriptFiles()local ap,aq={},{}local function add(ao)if type(ao)~='table'then return end for ar,as in ipairs(ao)do local at=tostring(as):match'[^/\\]+$'or''if al[at:lower():match'%.(%w+)$']and not aq[at]then aq[at]=true table.insert(ap,at)end end end add(attempt('table',l,'Scripts'))table.sort(ap,function(ar,as)return ar:lower()<as:lower()end)return ap end local function readScriptFile(ao)return attempt('string',j,'Scripts/'..ao)end local function writeScriptFile(ao,ap)return succeeds(k,'Scripts/'..ao,ap)and attempt('string',j,'Scripts/'..ao)==ap end local function deleteScriptFile(ao)pcall(m,'Scripts/'..ao)return attempt('string',j,'Scripts/'..ao)==nil end local function uniqueScriptName(
ao)local ap={}for aq,ar in ipairs(listScriptFiles())do ap[ar:lower()]=true end local aq,ar=ao:match'^(.-)(%.%w+)$'local as,at=ao,1 while ap[as:lower()]do at+=1
as=(aq or ao)..' ('..at..')'..(ar or'.lua')end return as end local function loadScriptsFromDisk()W.scripts={}for ao,ap in ipairs(listScriptFiles())do local aq=
readScriptFile(ap)if aq then table.insert(W.scripts,{name=ap,text=aq,tag='local'})end end end local function migrateLegacyScripts()local ao=am.scripts if type(
ao)~='table'then return end local ap={}for aq,ar in ipairs(am._scriptsMigratedV2 and{}or ao)do if type(ar)=='table'and type(ar.name)=='string'and type(ar.code)
=='string'then local as=ar.name:gsub('[/\\]','_')local at=scriptFileName(as)or scriptFileName(as:gsub('%.','_')..'.lua')local au=at and(readScriptFile(at)==ar.
code or writeScriptFile(uniqueScriptName(at),ar.code))if not au then table.insert(ap,ar)end end end am.scripts=#ap>0 and ap or nil if#ap<#ao or#ap==0 then
saveStateSoon()end end local function clipboardEnvSources()local ao,ap={},{}local aq={_G=function()return _G end,fenv=getfenv,genv=getgenv,shared=function()
return shared end}for ar,as in ipairs{'_G','fenv','genv','shared'}do local at=attempt('table',aq[as])if at and not ap[at]then ap[at]=true table.insert(ao,{as,at
})end end return ao end local function clipboardResolve(ao,ap)return attempt('function',function()return ao[ap]end)end local function clipboardFunctions(ao)
local ap,aq={},{}for ar,as in ipairs(clipboardEnvSources())do for at,au in ipairs(ao)do local av,aw,ax=as[2],au:match'^(%w+)%.(.+)$'if aw then av=attempt(
'table',function()return as[2][aw]end)end local ay=clipboardResolve(av,ax or au)if ay and not aq[ay]then aq[ay]=true table.insert(ap,aw=='clipboard'and function
()return ay(av)end or ay)end end end return ap end local function clipboardRead()local ao for ap,aq in ipairs(clipboardFunctions{'getclipboard','fromclipboard',
'readclipboard','readclipboard_hideenv','readClipboard','getClipboard','get_clipboard','getClipboardText','get_clipboard_text','clipboardRead','clipboard.get',
'clipboard.read','clipboard.GetText','clipboard.getText','syn.read_clipboard'})do local ar=attempt('string',aq)if ar and ar~=''then return ar end ao=ao or ar
end if type(ao)~='string'or ao==''then ao=attempt('string',j,'__nbclip__')end return ao end local function clipboardWrite(ao)for ap,aq in ipairs(clipboardFunctions{'setclipboard','toclipboard','setrbxclipboard','set_clipboard',
'writeclipboard','writeClipboard','syn.write_clipboard'})do if succeeds(aq,ao)then return true end end return false end local function openLink(ao)for ap,aq in ipairs(clipboardFunctions{'openurl','open_url','openbrowser','open_browser','openBrowser','openURL','openUrl','launchurl','launch_url','launchUrl','launchBrowser','visit','visiturl','visit_url','visitUrl','open_link','openLink','syn.open_url','syn.openurl','http.open_url'})do if succeeds(aq,ao)then return true end end local ap=ao:gsub('.',function(ap)return string.format('%02x',ap:byte())end)local aq,ar=pcall(n,'__nburl_'..ap..'__')return aq and ar and true or false end local function assign(ao,ap)for aq,ar in pairs(ap)do ao[aq]=ar end end local function create(ao,ap,aq)local ar=Instance.new(ao)assign(ar,aq)if
ao=='TextLabel'or ao=='TextButton'or ao=='TextBox'then pcall(function()ar.AutoLocalize=false end)end ar.Parent=ap return ar end local function bind(ao,ap)table.
insert(u,ao:Connect(ap))end local function later(ao,ap,aq)task.delay(ap,function()if not leftGame() and ao.Parent and ao:IsDescendantOf(s)then aq()end end)end local 
function motion()local ao,ap=pcall(function()return game:GetService'GuiService'.ReducedMotionEnabled end)return enabled'Animations'and not(ao and ap==true)end
local function move(ao,ap,aq,ar)if not motion()then assign(ao,aq)return end local aB=q:Create(ao,TweenInfo.new(ap,ar or Enum.EasingStyle.Quad,Enum.EasingDirection.Out),aq)local aC=u.tweens or{}u.tweens=aC table.insert(aC,aB)aB.Completed:Connect(function()local aD=table.find(aC,aB)if aD then table.remove(aC,aD)end end)aB:Play() end local function slideIn(ao,ap,aq,ar)if not motion()then return end local as=ao.Position ao.Position=as+y(ap,aq)move(ao,ar,{Position=as})end local 
function shadow(ao,ap,aq)if not g.shadows then return end pcall(function()create('UIShadow',ao,{BlurRadius=UDim.new(0,ap),Offset=y(0,aq),Color=Color3.new(0,0,0)
,Transparency=0.5})end)end local function place(ao,ap,aq,ar,as)ao.Position=y(B(ap),B(aq))ao.Size=y(D(0,B(ap+ar)-B(ap)),D(0,B(aq+as)-B(aq)))return ao end local 
function corner(ao,ap)if ap and ap>0 then create('UICorner',ao,{CornerRadius=UDim.new(0,ap)})end end local function outline(ao,ap)return create('UIStroke',ao,{
Color=ap,Thickness=1,ApplyStrokeMode=Enum.ApplyStrokeMode.Border})end local function box(ao,ap,aq,ar,as,at,au,av,aw,ax)local ay=create(ax or'Frame',ao,{Name=ap,
BorderSizePixel=0,ZIndex=aw or 1,BackgroundTransparency=au and 0 or 1,BackgroundColor3=au or Q})corner(ay,av)return place(ay,aq,ar,as,at)end local function 
label(ao,ap,aq,ar,as,at,au,av,aw,ax)local ay=create('TextLabel',ao,{Name='Label',BackgroundTransparency=1,BorderSizePixel=0,Text=ap,TextColor3=av or N,TextSize=
B(au),Font=ax or H,TextXAlignment=aw or K,TextTruncate=Enum.TextTruncate.AtEnd,ZIndex=3})return place(ay,aq,ar,as,at)end local function measure(ao,ap,aq,ar)
return r:GetTextSize(ao,B(ap),aq or H,A(ar or 10000,100000))end local function wrap(ao,ap)ao.TextWrapped=true ao.TextTruncate=Enum.TextTruncate.None ao.
LineHeight=ap or 1.15 return ao end local function button(ao,ap,aq,ar,as,at,au,av,aw,ax)local ay=box(ao,ap,aq,ar,as,at,av,aw,4,'TextButton')assign(ay,{Text='',
AutoButtonColor=false})if ax then outline(ay,ax)end if not au then assign(ay,{Interactable=false,Selectable=false,Active=false})return ay end if ap~='Dismiss'
then local az local function glow(aA,aB)if not az then local aC=av and 0 or 4 az=box(ay,'Tap',0,0,1,1,av and av.R+av.G>1.2 and P or N,av and aw or 10)assign(az,
{Position=y(aC,aC),Size=UDim2.new(1,-2*aC,1,-2*aC),BackgroundTransparency=1})end if aA<1 then az.BackgroundTransparency=aA end if aB then move(az,aB,{
BackgroundTransparency=1})end end ay.MouseButton1Down:Connect(function()glow(0.84)end)ay.MouseLeave:Connect(function()if az then glow(1,0.2)end end)ay.
InputEnded:Connect(function()if az then glow(1,0.3)end end)ay.Activated:Connect(function()glow(0.76,0.4)end)end ay.Activated:Connect(au)if av then local 
function fade(az,aA)return function()move(ay,az,{BackgroundColor3=aA})end end local az=fade(0.14,av)ay.MouseEnter:Connect(fade(0.14,av:Lerp(N,0.07)))ay.
MouseLeave:Connect(az)ay.MouseButton1Down:Connect(fade(0.08,av:Lerp(P,0.18)))ay.MouseButton1Up:Connect(az)ay.InputEnded:Connect(function(aA)if aA.UserInputType
==Enum.UserInputType.Touch then az()end end)end return ay end local function action(ao,ap,aq,ar,as,at,au,av,aw)aw=aw or 14 local ax=button(ao,ap,aq,ar,as,at,au,
av and V or T,11,not av and G'303030'or nil)local ay=label(ax,ap,3,0,as-6,at,aw,av and P or G'EEEEEE',L)if measure(ap,aw).X>as-7 then wrap(ay,1)end return ax
end local function scroll(ao,ap,aq,ar,as,at,au)local av=box(ao,ap,aq,ar,as,at,nil,nil,2,'ScrollingFrame')assign(av,{ClipsDescendants=true,Active=true,
ScrollBarThickness=0,CanvasSize=y(0,0),ElasticBehavior=Enum.ElasticBehavior.Never,ScrollingDirection=au and Enum.ScrollingDirection.X or Enum.ScrollingDirection
.Y})return av end local function bytePosition(ao,ap)local aq=ao.Text if ap<1 then return ap end if p.TouchEnabled then local ar=utf8.len(aq)if ar and ar<#aq and
ap-1<=ar then return utf8.offset(aq,ap)end end return ap>#aq and#aq+1 or utf8.offset(aq,0,ap)end local function mirrorText(ao,ap)local aq,ar=ao.TextSize,ao.Font
ao.TextTransparency=1 ao.PlaceholderText=''local as=create('Frame',ao,{Name='Shown',Size=z(1,1),BackgroundTransparency=1,BorderSizePixel=0,ClipsDescendants=true
})local at=create('TextLabel',as,{Name='Text',Size=z(1,1),BackgroundTransparency=1,BorderSizePixel=0,Font=ar,TextSize=aq,TextXAlignment=K})local au=create(
'Frame',as,{Name='Caret',Size=y(2,B(aq*1.2)),BackgroundColor3=V,BorderSizePixel=0,Visible=false,ZIndex=2})local function paint()local av,aw=ao.Text,ao:
IsFocused()local ax,ay,az=0,0,0 if aw then local aA=bytePosition(ao,ao.CursorPosition)ax=measure(aA>0 and av:sub(1,aA-1)or av,aq,ar).X az=measure(av,aq,ar).X
local aB=ao.AbsoluteSize.X local aC=ao.Size.X.Offset*(aB>0 and as.AbsoluteSize.X/aB or 1)ay=D(0,ax+4-aC)end at.Text=av==''and ap or av at.TextColor3=av==''and
ao.PlaceholderColor3 or ao.TextColor3 at.TextTruncate=aw and Enum.TextTruncate.None or Enum.TextTruncate.AtEnd at.Position=y(-ay,0)at.Size=aw and UDim2.new(1,az
,1,0)or z(1,1)au.Visible=aw au.Position=UDim2.new(0,ax-ay,0.5,-B(aq*0.6))end for av,aw in ipairs{'Text','CursorPosition','PlaceholderColor3'}do ao:
GetPropertyChangedSignal(aw):Connect(paint)end ao.Focused:Connect(paint)ao.FocusLost:Connect(paint)paint()end local function input(ao,ap,aq,ar,as,at,au,av,aw,ax
)local ay=box(ao,ap,as,at,au,av,nil,nil,4,'TextBox')assign(ay,{ClearTextOnFocus=false,MultiLine=ax or false,TextWrapped=ax or false,ShowNativeInput=false,
TextXAlignment=K,TextColor3=N,PlaceholderColor3=G'898984',Font=ax and J or I,TextSize=B(aw),PlaceholderText=ar})if ax then ay.TextYAlignment=Enum.TextYAlignment
.Top end ay.Text=aq if not ax then mirrorText(ay,ar)end return ay end local function watch(ao,ap)ao:GetPropertyChangedSignal'Text':Connect(function()ap(ao.Text)
end)end local function focusBorder(ao,ap)local aq=ap.Color ao.Focused:Connect(function()ap.Color=V end)ao.FocusLost:Connect(function()ap.Color=aq end)end local 
function matches(ao,ap)return ao:lower():find(trim(ap):lower(),1,true)~=nil end local function appendLog(ao,ap,aq)local ar=W.logs[ao]local as=ar[#ar]local at=os
.date'%H:%M:%S'if as and as.text==ap and as.level==aq then as.count=as.count+1 as.time=at else table.insert(ar,{text=ap,level=aq,time=at,count=1})if#ar>(ao==
'Roblox'and 100 or 300)then table.remove(ar,1)end end if ao=='Editor'then if aa.refreshOutput then aa.refreshOutput()end elseif W.page~='Console'then W.unread=
true if aa.logDot then aa.logDot.Visible=true end elseif aa.consoleUpdate then aa.consoleUpdate(ao)end end local function log(ao,ap)appendLog('NEBULA',ao,ap or
'normal')end local function interface()local ao=create('ScreenGui',s,{Name='NebulaDelta',ResetOnSpawn=false,DisplayOrder=2^31-1,ScreenInsets=Enum.ScreenInsets.
None,ClipToDeviceSafeArea=false,SafeAreaCompatibility=Enum.SafeAreaCompatibility.None,ZIndexBehavior=Enum.ZIndexBehavior.Sibling})local ap=create('Frame',ao,{
Name='FullScreen',Size=z(1,1),BorderSizePixel=0,BackgroundTransparency=1})local aq=create('Frame',ap,{Name='Menu',Size=z(1,1),BorderSizePixel=0,
BackgroundTransparency=1})local ar=box(aq,'Backdrop',0,0,1,1,Q)ar.Size=z(1,1)ar.Active=true local as=box(aq,'NEBULA',0,0,1,1,nil,nil,2)local at,au,av local 
function openFader(aw,ax)if av then return end av=create('CanvasGroup',ap,{Name='Menu transition',Size=z(1,1),Position=y(0,ax),BorderSizePixel=0,
BackgroundTransparency=1,GroupTransparency=aw})aq.Parent=av end local function closeFader()at=nil if not av or p:GetFocusedTextBox()then return end aq.Parent=ap
av:Destroy()av=nil end local function animateMenu(aw,ax,ay,az)openFader(0,0)if at then at:Cancel()end local aA=motion()and 0.3 or 0 local aB=q:Create(av,
TweenInfo.new(aA,Enum.EasingStyle.Quad,ay),{GroupTransparency=aw,Position=y(0,ax)})at=aB aB:Play()later(aq,aA,function()if at~=aB then return end if az then az(
)end closeFader()end)end local aw={}for ax,ay in ipairs{'TopbarSafeInsets','CoreUISafeInsets'}do pcall(function()local az=create('ScreenGui',s,{Name='Nebula '..
ay,ResetOnSpawn=false,ScreenInsets=Enum.ScreenInsets[ay]})aw[ay]=create('Frame',az,{Name='Probe '..ay,Size=z(1,1),BorderSizePixel=0,BackgroundTransparency=1})
end)end local function topEdge()local ax=ap.AbsolutePosition.Y local ay,az=aw.CoreUISafeInsets,aw.TopbarSafeInsets local aA=ay and ay.AbsolutePosition.Y-ax or 0
if az and az.AbsoluteSize.Y<ap.AbsoluteSize.Y/4 then aA=D(aA,az.AbsolutePosition.Y+az.AbsoluteSize.Y-ax)end return aA end local ax=false local function 
hideBackpack(ay)if ay==ax then return end pcall(function()local az=game:GetService'StarterGui'local aA=Enum.CoreGuiType.Backpack if ay and not az:
GetCoreGuiEnabled(aA)then return end az:SetCoreGuiEnabled(aA,not ay)ax=ay end)end local ay,az local aA,aB do local aC,aD=Enum.UserInputType.MouseButton1,Enum.
UserInputType.Touch local aE={}function aB(aF,aG,aH,aI,aJ,aK,aL,aM,aN)aK,aL=D(0,aK),D(0,aL)local function setPosition(aO,aP)aI,aJ=E(aO,0,aK),E(aP,0,aL)aG.
Position=y(B(aI),B(aJ))end local aO=aE[aH]if aO then setPosition(aO.x*aK,aO.y*aL)else setPosition(aI,aJ)end aF.Active=true aF.InputBegan:Connect(function(aP)
local aQ=aP.UserInputType if aA or ay or(aQ~=aC and aQ~=aD)then return end local aR,aS=aI,aJ aA={input=aP,handle=aF,first=aP.Position,tap=aN,moved=false,move=
function(aT,aU)setPosition(aR+aT/aM,aS+aU/aM)aE[aH]={x=aI/D(1,aK),y=aJ/D(1,aL)}end}end)if aN then aF.Activated:Connect(function(aP)if aP and(aP.UserInputType==
aC or aP.UserInputType==aD)then return end if aF.Parent and not aA then aN()end end)end end local function belongs(aF,aG)local aH=aA and aA.input return aH and(
aF==aH or aH.UserInputType==aC and aF.UserInputType==aG)end bind(p.InputChanged,function(aF)if leftGame()then return end if not belongs(aF,Enum.UserInputType.MouseMovement)then return end
local aG=aA local aH,aI=aF.Position.X-aG.first.X,aF.Position.Y-aG.first.Y if not aG.moved and aH*aH+aI*aI<=36 then return end aG.moved=true aG.move(aH,aI)end)
bind(p.InputEnded,function(aF)if leftGame()or not belongs(aF,aC)then return end local aG=aA aA=nil if not aG.moved and aG.tap and aG.handle.Parent and aF.UserInputState~=
Enum.UserInputState.Cancel then aG.tap()end end)bind(p.WindowFocusReleased,function()aA=nil end)end local function toast(aC)if az then az:Destroy()end local aD=
C(_.w*0.9,measure(aC,14).X+48)local aE=D(46,measure(aC,14,nil,aD-32).Y+28)local aF=box(as,'Toast',(_.w-aD)/2,_.h*0.95-aE,aD,aE,G'161616',14,45)wrap(label(aF,aC,
12,3,aD-24,aE-6,14,V,L))shadow(aF,18,6)slideIn(aF,0,aE+30,0.28)az=aF later(aF,2.6,function()if motion()then move(aF,0.2,{Position=aF.Position+y(0,aE+40)})end
later(aF,0.2,function()if az==aF then az=nil end aF:Destroy()end)end)end local function calculate(aC,aD)local aE=C(1,aC/350,aD/294)aC,aD=B(aC/aE),B(aD/aE)local
aF,aG,aH=aC<=960,aC<=760,aC<=620 local aI=aC>aD and aD<=540 local aJ=aH and 14 or aF and aC*0.04 or D(aC*0.05,(aC-1160)/2)local aK=aI and E(B(aC*0.066),48,56)or
aG and 60 or E(B(aC*0.066),56,84)local aL=aK+(aI and 16 or aG and 18 or 22)local aM=W.page if not aH and(aM=='Editor'or aM=='Scripts'or aM=='Library'and not W.
importing)then aJ=C(aJ,B(aC*0.04))if aM~='Editor'and aI and aD>=480 then aK=E(B(aC*0.066),56,80)aL=aK+22 end end local aN=aI and 6 or aG and 14 or aD*0.05 local
aO=aI and 10 or aG and 14 or 24 return{w=aC,h=aD,scale=aE,tablet=aG,tiny=aH,short=aI,pad=aJ,nav=aK,top=aL,cw=aC-aJ*2,ch=aD-aL-aN,gap=aO,portrait=aD>=aC}end
local aC=false local function path(aD,aE,aF,aG,aH,aI,aJ,aK)local aL={}for aM=1,#aG,2 do aL[#aL+1]=Path2DControlPoint.new(z(aG[aM]/aE,aG[aM+1]/aF))end local aM,
aN=pcall(function()create('Path2D',aD,{Name='Curve',Color3=aH,Thickness=aI or 1,ZIndex=aK or 2,Closed=aJ or false,Visible=true}):SetControlPoints(aL)end)if not
aM and not aC then aC=true warn('NEBULA_UI_WARN curve: '..tostring(aN))end end local function emblem(aD,aE,aF,aG,aH,aI,aJ)local aK=box(aD,'Orbit',aE,aF,aG,aH,
nil,nil,3)local aL=C(aG/92,aH/62)local aM,aN=aG/2,aH/2 local aO=math.rad(-24)local aP,aQ=math.cos(aO),math.sin(aO)local function arc(aR,aS,aT,aU,aV)local aW={}
for aX=0,40 do local aY=math.rad(aR+(aS-aR)*aX/40)local aZ,a_=45*aL*math.cos(aY),14*aL*math.sin(aY)aW[#aW+1]=aM+aZ*aP-a_*aQ aW[#aW+1]=aN+aZ*aQ+a_*aP end path(aK
,aG,aH,aW,aT,aU*aL,false,aV)end box(aK,'Planet',aM-28*aL,aN-28*aL,56*aL,56*aL,aI,1000,1)arc(45,135,aJ,14.6,2)arc(-45,225,aI,5.4,3)end local function cloudLogo(
aD,aE,aF,aG,aH,aI)local aJ=box(aD,'Cloud',aE,aF,aG,aG,nil,nil,3)local aK=aG/92 local function disc(aL,aM,aN)box(aJ,'Puff',(aL-aN)*aK,(aM-aN)*aK,2*aN*aK,2*aN*aK,
aH,1000)end disc(24,54,20)disc(48,36,27)disc(71,53,21)box(aJ,'Base',24*aK,48*aK,47*aK,26*aK,aH)local aL=D(3,B(20*aK))local aM,aN=B(48*aK),B(45*aK)box(aJ,'Star',
aM-aL,aN-aL,2*aL,2*aL,aI,nil,2)for aO=0,3 do local aP,aQ=aO%2,aO//2 local aR=box(aJ,'Corner',aM-aL+aP*aL,aN-aL+aQ*aL,aL,aL,nil,nil,3)aR.ClipsDescendants=true
box(aR,'Disc',(aP-1)*aL,(aQ-1)*aL,2*aL,2*aL,aH,aL)end end local aD do local aE={frame={3,3,18,18,4},parts={{7,1,10,5,2}}}local aF={Library={parts={{2,2,9,9},{13
,2,9,9},{2,13,9,9},{13,13,9,9}}},Scripts={parts={{1,10,22,10,6},{5,4,14,14,7}}},Editor={lines={{2.4,{7,6,1,12,7,18}},{2.4,{17,6,23,12,17,18}},{2.4,{14,3,10,21}}
}},Console={lines={{3,{3,5,9,11,3,17}},{3,{13,18,22,18}}}},Hide={lines={{2.6,{12,2,4,2,4,22,12,22}},{2.6,{10,12,22,12}},{2.6,{18,8,22,12,18,16}}}},Save={frame={
3,3,18,18,4},parts={{8,5,8,5,1}},lines={{2,{7,16,17,16}}}},Paste=aE,RunClipboard=aE,Search={frame={2.5,2.5,17,17,10},lines={{3,{17,17,22,22}}}},Back={lines={{
2.6,{15,4,7,12,15,20}}}},Close={lines={{2,{5,5,19,19}},{2,{5,19,19,5}}}},Plus={lines={{2.3,{3,12,21,12}},{2.3,{12,3,12,21}}}},Down={lines={{2,{4,9,12,17,20,9}}}
},Up={lines={{2,{4,15,12,7,20,15}}}}}function aD(aG,aH,aI,aJ,aK,aL)local aM=box(aG,aH..'Icon',aI,aJ,aK,aK,nil,nil,3)local aN=aK/24 local function part(aO,aP,aQ,
aR,aS)return box(aM,'Part',aO*aN,aP*aN,aQ*aN,aR*aN,aL,aS and aS*aN)end local aO=aF[aH]or{}if aO.frame then local aP=part(table.unpack(aO.frame))aP.
BackgroundTransparency=1 outline(aP,aL).Thickness=aH=='Search'and 2 or D(1,1.8*aN)end for aP,aQ in ipairs(aO.parts or{})do part(table.unpack(aQ))end for aP,aQ
in ipairs(aO.lines or{})do path(aM,24,24,aQ[2],aL,D(1,aQ[1]*aN))end if aH=='Settings'then for aP=0,2 do part(8,1,8,22,1).Rotation=aP*60 end part(3,3,18,18,10)
assign(part(8,8,8,8,5),{BackgroundColor3=R,ZIndex=3})elseif aH=='RunClipboard'then aD(aM,'Play',7*aN,7*aN,11*aN,aL)elseif aH=='Trash'then local function middle(
aP,aQ,aR,aS,aT)local aU=part(0,0,aR,aS,aT)assign(aU,{AnchorPoint=A(0.5,0),Position=z(0.5+aP/24,aQ/24),Size=z(aR/24,aS/24)})return aU end middle(0,1.2,8,3,1)
middle(0,3.6,21.6,2.4,1.2)local aP=middle(0,7,13.6,14,3.4)aP.BackgroundTransparency=1 outline(aP,aL).Thickness=D(1,1.8*aN)path(aM,24,24,{9.4,11,9.4,17.4},aL,D(1
,1.8*aN))path(aM,24,24,{14.6,11,14.6,17.4},aL,D(1,1.8*aN))elseif aH=='Play'then local aP=math.ceil(aK*2.5)for aQ=0,aP-1 do local aR=(aQ+0.5)/aP assign(part(0,0,
1,1),{Position=z(7/24,(6+12*aQ/aP)/24),Size=z(10/24*(1-math.abs(2*aR-1)),12/24/aP*1.3)})end path(aM,24,24,{7.2,5.6,7.2,18.4,18,12},aL,3*aN,true)end return aM
end end local function sendRequest(aE)local aF=request or http_request or(type(http)=='table'and http.request)if type(aF)~='function'then return nil end return
aF(aE)end local function panelBox(aE,aF,aG,aH,aI,aJ,aK,aL)local aM=box(aE,aF,aG,aH,aI,aJ,R,aK,aL)return aM,outline(aM,S)end local function iconButton(aE,aF,aG,
aH,aI,aJ,aK,aL,aM,aN)local aO=button(aE,aF,aH,aI,aJ,aK,aM)aD(aO,aG,(aJ-aL)/2,(aK-aL)/2,aL,aN)return aO end local function fieldBox(aE,aF,aG,aH,aI,aJ,aK,aL,aM,aN
)local aO=input(aE,aF,aG,aH,aI,aJ,aK,aL,aM,aN)assign(aO,{BackgroundColor3=T,BackgroundTransparency=0})corner(aO,9)create('UIPadding',aO,{PaddingLeft=UDim.new(0,
12),PaddingRight=UDim.new(0,12),PaddingTop=UDim.new(0,aN and 10 or 0)})focusBorder(aO,outline(aO,S))return aO end local function showKeyLeft()local aE=aa.
keyLeft if not aE or not ai.session then return end local aF=math.ceil((ai.session.expires-os.time())/60)local aG=aF>=2880 and math.floor(aF/1440)..'d '..math.
floor(aF%1440/60)..'h left'or aF>=60 and math.floor(aF/60)..'h '..aF%60 ..'m left'or D(1,aF)..' min left'if aE.Text~=aG then aE.Text=aG end aE.TextColor3=aF<=60
and G'FF776B'or O end local function navigation(aE,aF,aG)local aH=aF.w<640 local aI=aH and 2 or C(aF.pad,B(aF.w*0.04))local aJ=aF.w-aI*2 local aK=aF.nav local
aL=panelBox(aE,'Navigation',aI,4,aJ,aK,B(aK*0.32),8)local aM=G'999895'local aN=aH and 42 or B(aJ*0.205)local aO=aH and 37 or B(aJ*0.077)local aP=aH and 28 or C(
aK-4,B(aJ*0.059))local aQ=aH and 7 or B(aJ*0.019)emblem(aL,aQ,(aK-aP)/2,aP,aP,V,R)if not aH then local aR=aQ+aP+B(aJ*0.014)label(aL,'Nebula',aR,aK*0.12,aN-aR,aK
*0.46,E(aJ*0.0205,14,24),N)aa.keyLeft=label(aL,'',aR,aK*0.55,aN-aR,aK*0.32,E(aJ*0.0145,11,15),O,K,I)showKeyLeft()end local aR=aH and 17 or E(B(aJ*0.025),16,29)
local aS=button(aL,'Hide menu',aJ-aO,0,aO,aK,function()ac'Hidden'end)box(aS,'Divider',0,1,1,aK-2,S)aD(aS,'Hide',(aO-aR)/2,(aK-aR)/2,aR,aM)local aT=(aJ-aN-aO)/#Z
local aU=aH and(aF.w<410 and 10 or 11)or E(B(aJ*0.016),12,19)local aV=E(B(aJ*0.009),5,12)if W.page=='Console'then W.unread=false end for aW,aX in ipairs(Z)do
local aY=aN+(aW-1)*aT local aZ=button(aL,aX,aY,0,aT,aK,function()ac(aX)end)local a_=W.page==aX local a0=measure(aX,aU,H).X+2 local a1=aH and(aT-aR)/2 or(aT-aR-
aV-a0)/2 local a2=aH and(aK-aR-16)/2 or(aK-aR)/2 aD(aZ,aX,a1,a2,aR,a_ and V or aM)local a3=aH and 0 or a1+aR+aV local a4=label(aZ,aX,a3,aH and a2+aR+1 or 0,aT-
a3,aH and 14 or aK,aU,a_ and N or aM,aH and L or K)if a_ then local a5=aH and aT-10 or C(aT-8,a0+aR+aV+8)local a6=box(aL,'Underline',aY+(aT-a5)/2,aK-3,a5,3,V,
nil,5)local a7=W.line W.line={position=a6.Position,size=a6.Size}if aG and a7 and motion()then local a8=W.line assign(a6,{Position=a7.position,Size=a7.size})
move(a6,0.24,{Position=a8.position,Size=a8.size})end else aZ.MouseEnter:Connect(function()move(a4,0.14,{TextColor3=N})end)aZ.MouseLeave:Connect(function()move(
a4,0.14,{TextColor3=aM})end)end if aX=='Console'then local a5=B(aR*0.43)aa.logDot=box(aZ,'Unread',a1+aR-a5*0.6,a2-a5*0.38,a5,a5,G'FF776B',a5,5)aa.logDot.Visible
=W.unread end end end local function clearCross(aE,aF,aG,aH,aI,aJ)local aK=iconButton(aE,'Clear search','Close',aG,aH,aI,aJ,14,function()aF.Text=''aF:
ReleaseFocus()end,G'A3A299')aK.ZIndex=6 aK.Visible=aF.Text~=''watch(aF,function(aL)aK.Visible=aL~=''end)end local function searchBox(aE,aF,aG,aH,aI,aJ,aK,aL)
local aM=aF=='Library'or aF=='Scripts'local aN=box(aE,'Search',aH,aI,aJ,aK,R,13,4)local aO=outline(aN,S)local aP=aM and B(aK*0.46)or 20 local aQ=aM and B(aK*
0.33)or 15 local aR=aM and aQ+aP+10 or 48 aD(aN,'Search',aQ,(aK-aP)/2,aP,G'A3A299')local aS=aM and E(B(aK*0.31),13,aF=='Scripts'and 20 or 16)or(_.portrait and
16 or 15)local aT=C(40,aK)local aU=input(aN,aG,W.query[aF],aG,aR,1,aJ-aR-aT-4,aK-2,aS)focusBorder(aU,aO)clearCross(aN,aU,aJ-aT-4,0,aT,aK)watch(aU,function(aV)W.
query[aF]=aV W.offsets[aF]=0 aL()end)return aU end local function empty(aE,aF,aG)local aH=box(aE,'Empty',0,2,aF,72,R,15)label(aH,aG,6,0,aF-12,72,15,G'CCCCCC',L)
aE.CanvasSize=y(0,76)end local function addTab(aE,aF)if not aE then W.seq=W.seq+1 aE='script'..W.seq..'.lua'end table.insert(W.docs,{name=aE,value=aF or''})W.
current=#W.docs saveStateSoon()end local function closeTab(aE)table.remove(W.docs,aE)if#W.docs==0 then addTab()elseif aE<=W.current then W.current=D(1,W.current
-1)end saveStateSoon()end do local aI=getfenv()
local aG=type(getgenv)=='function'and getgenv()or nil
local function aId()return'Nebula','1.0','NEBULA'end
local function aGn()return'Nebula'end
aI.identifyexecutor=aId aI.getexecutorname=aGn
if type(aG)=='table'and aG~=aI then aG.identifyexecutor=aId aG.getexecutorname=aGn end
aI.NEBULA={name='NEBULA',version='1.0',base='Delta'}
aI.NEBULA_BASE='Delta'
end
local aE=loadstring local function execute(aF,aG,aH)local aI=tostring(aG or
'NebulaScript')local aJ=aH and W.page=='Editor'if trim(aF)==''then if aJ then appendLog('Editor','The script is empty','warning')else toast'The script is empty'
end return end log('Started '..aI)if aH then appendLog('Editor','Started '..aI,'info')end if not aJ then toast('Started '..aI)end local function reportError(aK,
aL)local aM=tostring(aL)if aH then local aN=aM:match'^[^\n]*'if aN:sub(1,#aI+1)==aI..':'then aN='line '..aN:sub(#aI+2)end appendLog('Editor',aN,'error')end
local aN=aK..' error in '..aI..': '..aM warn('NEBULA_SCRIPT_ERROR '..aN)log(aN,'error')if not(aH and W.page=='Editor')then toast'Script error: see Console'end
end local aK,aL=aE(aF,'='..aI)if not aK then return reportError('Compile',aL)end if W.unlocked and type(__neb_disp)=='function' then local aM,aN=pcall(__neb_disp,22,aF)if not aM then reportError('Dispatch',aN)elseif type(aN)=='string'and aN~=''then reportError('Script',aN)end return end  task.spawn(function()local aM,aN=pcall(aK)if not aM then reportError('Script',
aN)elseif aH then appendLog('Editor','Finished without errors','normal')end end)end 
-- Autoexecute (internal): read NEBULA/Autoexecute while native gate is open,
-- close gate immediately, run only after a valid key in full env via dispatch(22).
local __aeQueue={}
local __aeDone={}
local function __aeLoad()
 local r={}
 local ok,ls=pcall(l,'Autoexecute')
 if ok and type(ls)=='table' then
  local names,seen={},{}
  for _,v in ipairs(ls) do
   local nm=tostring(v):match'[^/\\]+$'or''
   local ext=nm:lower():match'%.([%w]+)$'
   if nm~=''and al[ext]and not seen[nm]then seen[nm]=true table.insert(names,nm)end
  end
  table.sort(names,function(a,b)return a:lower()<b:lower()end)
  for _,nm in ipairs(names)do
   local ok2,src=pcall(j,'Autoexecute/'..nm)
   if ok2 and type(src)=='string'then table.insert(r,{name=nm,src=src})end
  end
 end
 pcall(n,'__nb_ae_done__')
 return r
end
__aeQueue=__aeLoad()
local function __aeRun(exp)
 if type(__neb_disp)~='function'or type(exp)~='number'or exp<=os.time()then return end
 if not W.unlocked or au or v or#__aeQueue==0 then return end
 local g=type(getgenv)=='function'and getgenv()or nil
 local sk=tostring(o.LocalPlayer)..'|'..tostring(s)..'|'..tostring(game.PlaceId)
 if __aeDone[sk]or(type(g)=='table'and type(g.__NEBULA_AE_DONE)=='table'and g.__NEBULA_AE_DONE[sk])then return end
 __aeDone[sk]=true
 if type(g)=='table'then if type(g.__NEBULA_AE_DONE)~='table'then g.__NEBULA_AE_DONE={}end g.__NEBULA_AE_DONE[sk]=true end
 for _,e in ipairs(__aeQueue)do
  local ok,err=pcall(__neb_disp,22,e.src)
  if not ok or(type(err)=='string'and err~='')then
   local msg='AutoExecute '..e.name..': '..tostring(err)
   warn('NEBULA_AUTOEXEC_ERROR '..msg)
   log(msg,'error')
  else
   log('AutoExecute '..e.name,'info')
  end
 end
end
local function cardGrid(aF,aG)local aH=aF.cw>=605 and 3 or aF.cw>=460 and 2
or 1 local aI=E(B(aF.cw*0.017),12,20)local aJ=(aF.cw-(aH-1)*aI)/aH local aK=E(B(aJ*0.027),6,11)local aL=E(B(aJ*0.176),40,70)local aM=E(B(aJ*0.212),50,84)local
aN=B((aJ-aK*2)*9/16)if aF.short then aN=C(aN,D(64,math.floor(aG)-aM-aL-aK-5))end local aO=aK+aN+aM return aH,aI,aJ,aK,aL,aM,aN,aO,aO+aL end local function 
cardRect(aF,aG,aH,aI,aJ)local aK=aF%aG*(aI+aH)local aL=2+math.floor(aF/aG)*(aJ+aH)return 2+B(aK),aL,B(aK+aI)-B(aK)end local function catalogImageUrl(aF)if type(
aF)~='string'or aF==''or aF:find'[%c%s\\]'then return end if aF:sub(1,1)=='/'and aF:sub(2,2)~='/'then return'https://scriptblox.com'..aF end local aG=aF:match
'^https://([%w%.%-]+)/'if not aG then return end aG=aG:lower()if aG=='scriptblox.com'or aG:match'%.scriptblox%.com$'or aG:match'%.rbxcdn%.com$'then return aF
end end local function downloadCover(aF,aG)if type(getcustomasset)~='function'or type(k)~='function'or type(m)~='function'then return end local aH=sendRequest{
Method='GET',Url=aG,Timeout=8,Headers={Accept='image/png,image/jpeg,image/webp'}}if not aF.Parent or type(aH)~='table'or tonumber(aH.StatusCode or aH.Status)~=
200 then return end local aI=aH.Body if type(aI)~='string'or#aI>4*1024*1024 then return end local aJ if aI:sub(1,8)=='\137PNG\r\n\26\n'then aJ='.png'elseif aI:
sub(1,3)=='\255\216\255'then aJ='.jpg'elseif aI:sub(1,4)=='RIFF'and aI:sub(9,12)=='WEBP'then aJ='.webp'else return end local aK='nebula-cover-'..i:GenerateGUID(
false)..aJ local aL,aM=pcall(k,aK,aI)if aL and aM~=false and aF.Parent then local aN,aO=pcall(getcustomasset,aK)if aN and type(aO)=='string'and aO~=''then
return aO,aK end end pcall(m,aK)end local function getJson(aF)local aG=sendRequest{Method='GET',Url=aF,Timeout=8,Headers={Accept='application/json'}}if type(aG)
~='table'or tonumber(aG.StatusCode or aG.Status)~=200 then return nil end local aH=i:JSONDecode(aG.Body)return type(aH)=='table'and aH or nil end local aF={}
local function gameCoverUrl(aG)aG=tonumber(aG)or 0 if aG<=0 then return nil end if aF[aG]~=nil then return aF[aG]or nil end pcall(function()local aH=aG==game.
PlaceId and tonumber(game.GameId)or 0 if aH<=0 then local aI=getJson('https://apis.roblox.com/universes/v1/places/'..aG..'/universe')aH=aI and tonumber(aI.
universeId)or 0 end if aH<=0 then return end local aI=getJson([[https://thumbnails.roblox.com/v1/games/multiget/thumbnails?universeIds=]]..aH..
[[&countPerUniverse=1&defaults=false&size=480x270&format=Png&isCircular=false]])if not aI then return end local aJ=type(aI.data)=='table'and aI.data[1]local aK=
aJ and type(aJ.thumbnails)=='table'and aJ.thumbnails[1]aF[aG]=aK and aK.state=='Completed'and catalogImageUrl(aK.imageUrl)or false end)return aF[aG]or nil end
local aG local function loadPlaceCover()task.spawn(function()local aH=game.PlaceId aG=nil local aI=g.placeCover and gameCoverUrl(aH)local aJ,aK if aI then local
aL,aM,aN=pcall(downloadCover,ao,aI)if aL then aJ,aK=aM,aN end end if leftGame() or game.PlaceId~=aH then if aK then pcall(m,aK)end return end if aK then if am.coverFile
then pcall(m,am.coverFile)end am.coverFile=aK saveStateSoon()end local aL=tonumber(game.GameId)or 0 aG=aJ or aL>0 and'rbxthumb://type=GameIcon&id='..aL..
'&w=512&h=512'or nil if aa.refreshLibraryCovers then aa.refreshLibraryCovers()end end)end local function coverImage(aH,aI,aJ,aK,aL,aM,aN,aO)local aP=box(aH,aI,
aJ,aK,aL,aM,T,aN,2)local aQ=B(aM*0.3)aD(aP,'Scripts',(aL-aQ)/2,(aM-aQ)/2,aQ,T:Lerp(N,0.12))local aR=box(aP,'Image',0,0,aL,aM,nil,aN,4,'ImageLabel')aR.ScaleType=
Enum.ScaleType.Crop aR.Image=aO or''return aP,aR end local function cardFace(aH,aI,aJ,aK,aL,aM,aN,aO,aP)local aQ=2*aK local aR=E(B(aJ*0.085),22,34)local aS=box(
aH,'Category',aQ,aQ,B(aR*2.45),aR,G'0B0B10',B(aR*0.32),4)aS.BackgroundTransparency=0.14 local aT=label(aS,'LOCAL',0,0,B(aR*2.45),aR,B(aR*0.42),N,L)local aU=aK+
aL+B(aM*0.16)label(aH,aO,aQ,aU,aI-2*aQ,B(aM*0.38),E(B(aJ*0.056),15,22),N)local aV=label(aH,aP,aQ,aU+B(aM*0.4),aI-2*aQ,B(aM*0.31),E(B(aJ*0.044),12,18),G'A3A2A2',
K,I)box(aH,'Divider',0,aN,aI,1,S)return aS,aR,aT,aV end local function editLibraryItem(aH)local aI=#W.docs+1 for aJ,aK in ipairs(W.docs)do if aK.name==aH.name
then aI=aJ break end end local aJ=W.docs[aI]if not aJ or(not aJ.dirty and aJ.value~=aH.text)then W.docs[aI]={name=aH.name,value=aH.text}end W.current=aI
saveStateSoon()ac'Editor'end local function forgetCatalogFile(aH)if type(am.catalogFiles)~='table'then return end for aI,aJ in pairs(am.catalogFiles)do if aJ==
aH then am.catalogFiles[aI]=nil end end saveStateSoon()end local function loadGameName()task.spawn(function()local aH=game.PlaceId local aI,aJ=pcall(function()
return game:GetService'MarketplaceService':GetProductInfo(aH)end)if leftGame() or game.PlaceId~=aH then return end W.gameName=aI and type(aJ)=='table'and type(aJ.Name)==
'string'and aJ.Name or''if aa.refreshGameName then aa.refreshGameName()end end)end local function library(aH,aI)if W.importing then ad(as,aI)return end
loadScriptsFromDisk()local aJ=E(B(aI.cw*0.05),40,54)local aK=E(B(aI.cw*0.164),132,180)local aL=C(aI.cw-aK-10,E(B(aI.cw*0.325),196,360))local aM=button(aH,
'New script',0,0,aK,aJ,function()W.importing=true ab(false)end,R,13,S)local aN=B(aJ*0.42)aD(aM,'Plus',B(aJ*0.34),(aJ-aN)/2,aN,V)local aO=B(aJ*0.98)label(aM,
'New script',aO,0,aK-aO-4,aJ,aJ>=48 and 16 or 14,N)local aP searchBox(aH,'Library','Search scripts',aI.cw-aL,0,aL,aJ,function()aP()end)local aQ=aJ+B(aJ*0.26)
local aR=aI.ch-aQ local aS=scroll(aH,'Cards',-2,aQ,aI.cw+4,aR)local aT,aU,aV,aW,aX,aY,aZ,a_,a0=cardGrid(aI,aR)local a1=E(B(aV*0.052),14,21)local a2=G'A3A2A2'
local a3,a4={}local function confirmDelete(a5)local a6=a4 a4=a5 for a7,a8 in ipairs(a3)do if a8~=a6 and a8~=a5 then continue end local a9=a8==a5 a8.actions.
Visible=not a9 a8.confirm.Visible=a9 a8.second.Text=a9 and'Delete this script?'or W.gameName a8.second.TextColor3=a9 and N or a2 end end local function 
updateCovers()local a5=aS.CanvasPosition.Y for a6,a7 in ipairs(a3)do local a8=a7.y+a0>a5-a0 and a7.y<a5+aR+a0 if a7.art and(not a8 or a7.cover~=aG)then a7.art:
Destroy()a7.art=nil end if a8 and not a7.art then a7.cover=aG a7.art=coverImage(a7.panel,'Game cover',aW,aW,a7.width-2*aW,aZ,aW+6,aG)end end end local function 
reload()if not aS.Parent then return end loadScriptsFromDisk()aP()end aa.refreshLibraryCovers=updateCovers aa.refreshGameName=function()for a5,a6 in ipairs(a3)
do if a6~=a4 then a6.second.Text=W.gameName end end end aa.refreshSavedFiles=reload local function row(a5,a6,a7,a8,a9)local ba=panelBox(aS,'Card '..a5.name,a7,
a8,a9,a0,E(B(aV*0.065),15,22))local bb={panel=ba,y=a8,width=a9}a3[a6]=bb local bc,bd,be,bf=cardFace(ba,a9,aV,aW,aZ,aY,a_,a5.name,W.gameName)bb.second=bf bb.
actions=box(ba,'Actions',0,a_+1,a9,aX-1)bb.confirm=box(ba,'Confirm',0,a_+1,a9,aX-1)bb.confirm.Visible=false local function segment(bg,bh,bi,bj,bk,bl,bm)local bn
=bk-bj local bo=button(bg,bh,bj,0,bn,aX-1,bm)if bj>0 then box(bo,'Divider',0,0,1,aX-1,S)end label(bo,bi,0,0,bn,aX-1,a1,bl,L)end local bg=D(40,B(a9*0.204))local
bh=B(a9*0.47)iconButton(bb.actions,'Delete '..a5.name,'Trash',0,0,bg,aX-1,E(B(aX*0.48),21,29),function()confirmDelete(bb)end,a2)segment(bb.actions,'Edit '..a5.
name,'Edit',bg,bh,a2,function()editLibraryItem(a5)end)segment(bb.actions,'Execute','Execute',bh,a9,V,function()execute(a5.text,a5.name)end)local bi=B(a9/2)
segment(bb.confirm,'Cancel','Cancel',0,bi,a2,function()confirmDelete(nil)end)segment(bb.confirm,'Delete','Delete',bi,a9,G'FF776B',function()if a4~=bb or bb.
deleting then return end bb.deleting=true local bj=deleteScriptFile(a5.name)bb.deleting=false if not bj then toast('Could not delete '..a5.name)return end
forgetCatalogFile(a5.name)log('Removed '..a5.name)reload()end)end aP=function()local a5=W.offsets.Library or 0 a3,a4={},nil aS:ClearAllChildren()local a6=0 for
a7,a8 in ipairs(W.scripts)do if matches(a8.name,W.query.Library)then local a9,ba,bb=cardRect(#a3,aT,aU,aV,a0)row(a8,#a3+1,a9,ba,bb)a6=ba+a0 end end if#a3==0
then empty(aS,aI.cw,trim(W.query.Library)==''and'No saved scripts'or'No matching scripts')else aS.CanvasSize=y(0,a6+12)end aS.CanvasPosition=A(0,E(a5,0,D(0,a6+
12-aR)))updateCovers()end aS:GetPropertyChangedSignal'CanvasPosition':Connect(function()W.offsets.Library=aS.CanvasPosition.Y updateCovers()end)aP()end local aH
={}for aI in([[and break continue do else elseif end false for function if in local nil not or repeat return then true until while export type]]):gmatch'%w+'do
aH[aI]=true end local function richEscape(aI)return(aI:gsub('&','&amp;'):gsub('<','&lt;'):gsub('>','&gt;'))end local function highlightLua(aI)local aJ={}local
aK=#aI local aL,aM=1,1 local function longBracketEnd(aN)local aO=aI:match('^%[(=*)%[',aN)if not aO then return nil end local aP,aQ=aI:find(']'..aO..']',aN+2+#aO
,true)return(aQ or aK)+1 end local function stringEnd(aN)local aO=aL+1 while aO<=aK do local aP=aI:sub(aO,aO)if aP==aN then return aO+1 end if aP=='\n'then
return aO end aO+=aP=='\\'and 2 or 1 end return aO end while aL<=aK do local aN=aI:sub(aL,aL)local aO,aP if aI:sub(aL,aL+1)=='--'then aO=longBracketEnd(aL+2)or
aI:find('\n',aL+2,true)or aK+1 aP='929195'elseif aN=='"'or aN=="'"then aO,aP=stringEnd(aN),'A8D08D'elseif aN=='['then aO=longBracketEnd(aL)aP=aO and'A8D08D'
elseif aN:match'[%a_]'then aO=aI:match('^[%w_]+()',aL)aP=aH[aI:sub(aL,aO-1)]and'FFD84A'elseif aN:match'%d'then aO=aI:match('^0[xX]%x+()',aL)or aI:match(
'^%d+%.?%d*()',aL)aP='8AACEF'end aO=aO or aL+1 if aP then if aL>aM then aJ[#aJ+1]=richEscape(aI:sub(aM,aL-1))end aJ[#aJ+1]='<font color="#'..aP..'">'..
richEscape(aI:sub(aL,aO-1))..'</font>'aM=aO end aL=aO end if aM<=aK then aJ[#aJ+1]=richEscape(aI:sub(aM,aK))end return table.concat(aJ)end local function 
writingArea(aI,aJ,aK,aL,aM,aN,aO,aP,aQ,aR,aS,aT)local aU=scroll(aI,aJ..' scroll',aM,aN,aO,aP)local aV,aW=0,aR local aX=aJ=='Editor'if aT then aV=D(B(aQ*2.2),
math.ceil(measure('0',aQ,J).X*#tostring(aT)+18))if aX then aV=B(D(2,#tostring(aT))*measure('0',aQ,J).X)+aR-4 end aW=aV+(aX and 14 or 8)end local aY=D(10,aO-aW-
aR)local aZ=input(aU,aJ,aK,aL,aW,aR,aY,aP,aQ,true)aZ.LineHeight=1.6 local a_={sc=aU,h=aP,lineOffset=0}local a0,a1,a2,a3 local function overlay(a4,a5,a6,a7,a8)
return create('TextLabel',aU,{Name=a4,BackgroundTransparency=1,BorderSizePixel=0,Position=y(a5,aR),Font=J,TextSize=B(aQ),TextColor3=a7,TextXAlignment=a6,
TextYAlignment=Enum.TextYAlignment.Top,TextWrapped=a8,TextTruncate=Enum.TextTruncate.None,LineHeight=1.6,ZIndex=2})end if aT then aZ.TextTransparency=1 a2=
overlay('LineNumbers',0,M,G'949398',false)a3=create('Frame',aU,{Name='GutterDivider',BackgroundColor3=G'262626',BorderSizePixel=0,Position=y(aV,aR),Visible=not
aX,ZIndex=2})a0=overlay('Highlight',aW,K,N,true)a0.RichText=true a0.Text=highlightLua(aK)a1=create('Frame',aU,{Name='Caret',BackgroundColor3=V,BorderSizePixel=0
,Position=y(aW,aR),Size=y(2,aQ),Visible=false,ZIndex=5})end local function lineNumbers()local a4=D(1,measure('Mg',aQ,J).Y)local a5=D(1,measure('M',aQ,J).X)local
a6={}local a7=a_.lineOffset for a8 in(aZ.Text..'\n'):gmatch'(.-)\n'do a7+=1 a6[#a6+1]=tostring(a7)if#a8*a5>aY-4 then local a9=B(measure(a8..' ',aQ,J,aY-4).Y/a4)
for ba=2,a9 do a6[#a6+1]=''end end end return table.concat(a6,'\n')end function a_.fit()local a4=aZ.Text==''and aZ.PlaceholderText or aZ.Text local a5=measure(
a4..' ',aQ,J,aY-2)local a6=D(aP-2*aR,math.ceil(a5.Y*1.65)+aQ*2)aZ.Size=y(aY,a6)if aT then a0.Size=aZ.Size a2.Text=lineNumbers()a2.Size=y(aX and aV or aV-7,a6)a3
.Size=y(1,D(0,a6-2))end aU.CanvasSize=y(0,a6+2*aR)end local function caretExtent()if not aZ:IsFocused()or aZ.CursorPosition<1 then return nil end local a4=aZ.
Text:sub(1,bytePosition(aZ,aZ.CursorPosition)-1)return a4,measure(a4..' ',aQ,J,aY-2).Y end function a_.follow()local a4,a5=caretExtent()if not a4 then return
end local a6=aR+D(0,(a5-aQ)*1.6)local a7=aU.CanvasPosition.Y local a8=aU.Size.Y.Offset if a6<a7 then aU.CanvasPosition=A(0,D(0,a6-6))elseif a6+aQ*2>a7+a8 then
aU.CanvasPosition=A(0,a6+aQ*2-a8)end end local function updateCaret()a_.follow()if not a1 then return end local a4,a5=caretExtent()a1.Visible=a4~=nil if not a4
then return end local a6=D(1,measure('Mg',aQ,J).Y)local a7=D(8,a6*1.6)local a8=measure(a4:match'[^\n]*$',aQ,J).X local a9=D(10,aY-4)if a8>a9 then a8=a8%a9 end
local ba=D(1,B(a5/a6))a1.Position=y(aW+a8,aR+(ba-1)*a7+1)a1.Size=y(2,D(10,a7-2))end watch(aZ,function(a4)aS(a4)if a0 then a0.Text=highlightLua(a4)end a_.fit()
updateCaret()end)aZ:GetPropertyChangedSignal'CursorPosition':Connect(updateCaret)aZ:GetPropertyChangedSignal'SelectionStart':Connect(updateCaret)aZ.Focused:
Connect(updateCaret)aZ.FocusLost:Connect(updateCaret)a_.fit()aa.textAreas[aZ]=a_ return aZ,aU,a_ end local aI=2000 local function countNl(aJ)return select(2,aJ:
gsub('\n',''))end local function isPress(aJ)return aJ.UserInputType==Enum.UserInputType.Touch or aJ.UserInputType==Enum.UserInputType.MouseButton1 end local 
function pageFrom(aJ,aK)if aJ==''then return 1,0 end aK=E(aK,1,#aJ)local aL=aK+aI-1 if aL>=#aJ then return aK,#aJ end local aM=aJ:sub(aK,aL):match'.*()\n'if aM
and aM>1 then return aK,aK+aM-1 end return aK,D(aK,utf8.offset(aJ,0,aL+1)-1)end local function pageBefore(aJ,aK)local aL=aK-1 local aM=aK-aI if aM<=1 then
return 1,aL end local aN=aJ:find('\n',aM-1,true)if aN and aN<aL then return aN+1,aL end return utf8.offset(aJ,0,aM),aL end local function pagedArea(aJ,aK,aL,aM,
aN,aO,aP,aQ,aR,aS,aT,aU,aV)local aW={}local aX,aY=pageFrom(aL[aM],aN)local aZ=aL[aM]:sub(aX,aY)local a_=false local a0=0 local a1,a2,a3,a4,a5 local function 
updateNav()local a6=aL[aM]local a7=countNl(a6:sub(1,aX-1))a3.lineOffset=a7 a4.Visible=#a6>aI or aX>1 if not a4.Visible then return end a5.Text=(a7+1)..'-'..(a7+
1+countNl(a6:sub(aX,aY)))..' / '..(1+countNl(a6))end local function replacePage(a6)local a7=aL[aM]aL[aM]=a7:sub(1,aX-1)..a6..a7:sub(aY+1)aY=aX+#a6-1 if aU then
aU()end end a1,a2,a3=writingArea(aJ,aK,aZ,'',aO,aP,aQ,aR,aS,aT,function(a6)if a6==aZ then return end aZ=a6 replacePage(a6)a0+=1 local a7=a0 task.delay(0.35,
function()if a7==a0 and a1.Parent then updateNav()end end)end,1+countNl(aL[aM]))local a6,a7=164,32 a4=box(aJ,aK..' pages',aO+aQ-a6-8,aP+aR-a7-8,a6,a7,G'101010',
10,8)a4.BackgroundTransparency=0.12 outline(a4,G'33332D')local function arrow(a8,a9,ba,bb)local be=button(a4,a8,ba,3,30,26,function()aW.flip(bb)end,G'1E1E1D',7,
G'30302A')aD(be,a9,7,5,16,N)be.ZIndex=24 end arrow('Previous page','Up',3,-1)arrow('Next page','Down',a6-33,1)a5=label(a4,'',34,0,a6-68,a7,10,G'CFCFC8',L,I)a5.
ZIndex=24 function aW.place(a8,a9,ba,bb)place(a2,a8,a9,ba,bb)place(a4,a8+ba-a6-6,a9+bb-a7-6,a6,a7)end local a8,a9 local function showPage(ba,bb,be)aX,aY=ba,bb
aZ=aL[aM]:sub(aX,aY)if aV then aV(aX)end a1.Text=aZ a8,a9=nil,nil updateNav()a3.fit()task.defer(function()if a2.Parent then a2.CanvasPosition=A(0,be and a2.
CanvasSize.Y.Offset or 0)end end)end function aW.flip(ba)if a_ or not a1.Parent then return end local bb=aL[aM]local be,bf if ba>0 and aY<#bb then be,bf=
pageFrom(bb,aY+1)elseif ba<0 and aX>1 then be,bf=pageBefore(bb,aX)end if not be then return end showPage(be,bf,ba<0)a_=true task.delay(0.12,function()a_=false
end)end local function remember()if not a1:IsFocused()then return end local ba,bb=bytePosition(a1,a1.CursorPosition),bytePosition(a1,a1.SelectionStart)if ba<1
then return end if bb<1 then bb=ba end a8,a9=C(ba,bb),D(ba,bb)end a1:GetPropertyChangedSignal'CursorPosition':Connect(remember)a1:GetPropertyChangedSignal
'SelectionStart':Connect(remember)function aW.insert(ba)if ba==''or not a1.Parent then return end if not utf8.len(ba)then toast'Text must be UTF-8'return end ba
=ba:gsub('\r\n','\n')local bb=a8 or#aZ+1 local be=a9 or bb replacePage(aZ:sub(1,bb-1)..ba..aZ:sub(be))showPage(pageFrom(aL[aM],aX))local bf=C(#aZ+1,bb+#ba)task.
defer(function()if not a1.Parent then return end a1.SelectionStart=-1 a1.CursorPosition=bf a8,a9=bf,bf end)end function aW.clear()aX,aY=1,#aL[aM]replacePage''
showPage(1,0)end local ba local bb=p.InputBegan:Connect(function(bb)if ay or not isPress(bb)then return end local be=bb.Position local bf=a2.AbsolutePosition
local bg=bf+a2.AbsoluteSize if be.X>=bf.X and be.X<=bg.X and be.Y>=bf.Y and be.Y<=bg.Y then ba={x=be.X,y=be.Y,at=os.clock()}end end)local be=p.InputEnded:
Connect(function(be)if not ba or not isPress(be)then return end local bf=ba ba=nil if os.clock()-bf.at>0.9 then return end local bg,bh=be.Position.X-bf.x,be.
Position.Y-bf.y if math.abs(bh)<70 or math.abs(bh)<math.abs(bg)*1.3 then return end local bi=a2.CanvasSize.Y.Offset-a2.Size.Y.Offset local bj=a2.CanvasPosition.
Y if bh<0 and bj>=bi-4 then aW.flip(1)elseif bh>0 and(bj<=4 or bi<=4)then aW.flip(-1)end end)aa.disconnect={function()bb:Disconnect()be:Disconnect()end}
updateNav()a3.fit()return a1,aW end af=function()if not ay then return end local aJ=ay ay=nil for aK in pairs(aa.textAreas)do if aK:IsDescendantOf(aJ)then aa.
textAreas[aK]=nil end end aJ:Destroy()end local function modalFrame(aJ,aK)af()local aL=_ local aM=C(aL.w-26,536)aK=C(aL.h-20,aK)ay=box(as,'Modal',0,0,aL.w,aL.h,
nil,nil,30)local aN=button(ay,'Dismiss',-aL.w,-aL.h,3*aL.w,3*aL.h,af)aN.ZIndex=1 aN.BackgroundColor3=G'000000'aN.BackgroundTransparency=motion()and 1 or 0.4
move(aN,0.18,{BackgroundTransparency=0.4})slideIn(ay,0,18,0.22)local aO=panelBox(ay,aJ,(aL.w-aM)/2,(aL.h-aK)/2,aM,aK,20,3)shadow(aO,28,10)aO.Active=true label(
aO,aJ,18,7,aM-73,44,18,N)iconButton(aO,'Close','Close',aM-50,7,40,40,18,af,G'999895')return aO,aM,aK end local function modalStrip(aJ,aK,aL,aM,aN,aO,aP)local aQ
=50 local aR=B(aK/2)box(aJ,'Divider',0,aL-aQ,aK,1,S)local aS=button(aJ,aM,0,aL-aQ+1,aR,aQ-1,aN)label(aS,aM,0,0,aR,aQ-1,16,G'A3A2A2',L)local aT=button(aJ,aO,aR,
aL-aQ+1,aK-aR,aQ-1,aP)box(aT,'Divider',0,0,1,aQ-1,S)label(aT,aO,0,0,aK-aR,aQ-1,16,V,L)end local function buttonWidth(aJ,aK)return(aJ-36-10*(aK-1))/aK end local 
function keyboardLayout(aJ,aK,aL,aM,aN,aO,aP,aQ,aR,aS)local aT local function resize(aU)aT=aU or aT local aV,aW,aX,aY=aM,aK,aM-aQ,40 if aT then aV=E(aT-8,aN,aM)
aW,aX,aY=D(aO,(aT-aV)/2),aV-42,aR end place(aJ,(_.w-aL)/2,aW,aL,aV)local aZ=buttonWidth(aL,#aP)for a_,a0 in ipairs(aP)do place(a0,18+(a_-1)*(aZ+10),aX,aZ,aY)end
aS(aV,aT~=nil)end resize()return resize end local function focusSoon(aJ)task.defer(function()if not aJ.Parent then return end aJ:CaptureFocus()aJ.CursorPosition
=#aJ.Text+1 end)end local function saveScript(aJ,aK,aL)local aM,aN=scriptFileName(aJ)if aM and aM~=aL then aM=uniqueScriptName(aM)end if aM and writeScriptFile(
aM,aK)then return aM end toast(aN or'Could not save to NEBULA/Scripts')return nil end ad=function(aJ,aK)local aL,aM=aK.cw,E(aK.nav,46,56)local aN=panelBox(as,
'Import form',aK.pad,aK.top,aL,aK.ch,18,10)box(aN,'Divider',0,aM,aL,1,S)local aO=G'999895'iconButton(aN,'Cancel','Back',0,0,aM,aM,20,function()W.importing=false
ab(false)end,aO)box(aN,'Divider',aM,0,1,aM,S)local aP=aL<460 and 84 or 116 local aQ=aL-aP-8-2*42 local aR=input(aN,'File name',W.importName,aL<460 and'Name'or
'Script name',aM+16,1,aQ-aM-24,aM-2,16)aR.TextEditable=true aR.Interactable=true aR.Active=true watch(aR,function(aS)W.importName=aS end)if p.TouchEnabled then
aR.InputEnded:Connect(function(aS)if aS.UserInputType==Enum.UserInputType.Touch and not aR:IsFocused()then aR:CaptureFocus()end end)end local aS=aK.ch-aM-2
local aT,aU,aV,aW local aX,aY local function refresh()local aZ=W.importText==''aT.Visible=aZ and not aX:IsFocused()for a_,a0 in ipairs(aU)do a0.Visible=not aZ
end aV.BackgroundColor3=aZ and T or V aW.TextColor3=aZ and aO or P end aX,aY=pagedArea(aN,'Paste text',W,'importText',1,1,aM+1,aL-2,aS,tonumber(Y['Text Size']),
14,function()refresh()end)aU={ah(aY,aN,aQ,0,42,aM,20),iconButton(aN,'Clear text','Trash',aQ+42,0,42,aM,20,function()aX:ReleaseFocus()aY.clear()end,aO)}local 
function importScript()local aZ=W.importText local a_=trim(aZ:gsub('^\u{feff}',''))==''and'Paste the script before importing.'or#aZ>1000000 and
'Choose a file under 1 MB'if a_ then toast(a_)return end local a0=saveScript(aR.Text,aZ)if not a0 then return end W.importing=false W.importName,W.importText=''
,''W.query.Library=''W.offsets.Library=0 log('Imported '..a0)ac'Library'end aV=box(aN,'Import fill',aL-aP-8,8,aP,aM-16,T,10)aW=label(aV,'Import',0,0,aP,aM-16,15
,aO,L)button(aN,'Import',aL-aP-8,0,aP+8,aM,importScript)aT=box(aN,'Start',(aL-240)/2,0,240,118,nil,nil,6)label(aT,'Paste your script',0,0,240,26,18,N,L)ah(aY,aT
,40,38,160,46,nil,true)label(aT,'or tap here to type',0,92,240,22,13,O,L,I)aX.Focused:Connect(refresh)aX.FocusLost:Connect(refresh)local aZ,a_=0,false local 
function arrange(a0)a_=a0~=nil local a1=a0 and 4 or aK.top local a2=a0 and E(a0-8,aM+34,aK.top+aK.ch-4)or aK.ch place(aN,aK.pad,a1,aL,a2)aY.place(1,aM+1,aL-2,a2
-aM-2)aT.Position=y(B((aL-240)/2),B(aM+(a2-aM-118)/2))end local function resize(a0)aZ+=1 if a0 then arrange(a0)elseif a_ then local a1=aZ later(aN,0.35,function
()if a1==aZ then arrange(nil)end end)end end arrange(nil)refresh()aa.textAreas[aR]={resize=resize}aa.textAreas[aX]={resize=resize}end local function blur()local
aJ=p:GetFocusedTextBox()if aJ and aJ:IsDescendantOf(as)then aJ:ReleaseFocus()end end ae=function()blur()local aJ=W.docs[W.current]local aK=aJ.value local aL,aM,
aN=modalFrame(aJ.name..'.txt',212)local aO=#aK..' characters, lines: '..(1+countNl(aK))..'.\n\nCopy puts the full script on the clipboard.'wrap(label(aL,aO,18,
58,aM-36,aN-120,14,G'CFCFC8',K,I),1.35)modalStrip(aL,aM,aN,'Done',af,'Copy',function()local aP=clipboardWrite(aK)if aP then log('Copied to clipboard','info')end
toast(aP and'Copied'or'Clipboard unavailable')end)end do local aJ,aK,aL=0,0,0 local function readNumber(aM)local aN,aO=pcall(aM)return aN and type(aO)=='number'
and aO or nil end local aM bind(game:GetService'RunService'.RenderStepped,function(aN)if leftGame()then w()return end local aO=aa.stats if aO and not aO.Parent
then return end if ai.session and os.time()>=ai.session.expires then ai.expire(ai.session)return end if ai.session and os.time()~=aM then aM=os.time()
showKeyLeft()local aP=ai.session.expires-aM if aP<=600 and ai.session.warned~=true and W.page~='Hidden'then ai.session.warned=true toast('The key expires in '..
D(1,math.ceil(aP/60))..' min')end end if not aO then return end aJ,aK=aJ+aN,aK+1 if aJ<0.5 then return end local aP=B(aK/aJ)aJ,aK=0,0 local aQ=readNumber(
function()return o.LocalPlayer:GetNetworkPing()end)local aR=readNumber(function()return game:GetService'Stats':GetTotalMemoryUsageMb()end)aO.Text=aP..' fps  '..
(aQ and B(aQ*1000)or'\u{2013}')..' ms  '..(aR and B(aR)or'\u{2013}')..' MB'if not aR then return end aO.TextColor3=aR>=4096 and G'FF6B6B'or aR>=2048 and G
'FFC46B'or O local aS=aR>=8192 and 8192 or aR>=4096 and 4096 or aR>=2048 and 2048 or 0 if aS>aL then log('High RAM: '..B(aR)..' MB','warning')end aL=aS end)end
local function openPasteDialog(aJ)blur()local aK=C(300,_.h-40)local aL,aM=modalFrame('Paste from clipboard',aK)local aN=aL:FindFirstChild'Label'local aO=aK-122
local aP=box(aL,'Paste area',18,56,aM-36,aO,R,10)local aQ,aR,aS=writingArea(aP,'Clipboard text','','Long-press \u{2192} Paste',0,0,aM-36,aO,14,10,function()end)
aQ.ShowNativeInput=true local function finish()if not aQ.Parent then return end local aT=aQ.Text af()aJ(aT)end aQ.FocusLost:Connect(function()if aQ.Text~=''then
later(aQ,0.3,finish)end end)local aT=buttonWidth(aM,2)local aU={action(aL,'Cancel',0,0,aT,40,af),action(aL,'Paste',0,0,aT,40,finish,true)}aS.resize=
keyboardLayout(aL,(_.h-aK)/2,aM,aK,96,28,aU,56,36,function(aV,aW)aN.Visible=not aW local aX=aW and D(24,aV-94)or aO place(aP,18,aW and 46 or 56,aM-36,aX)aR.Size
=y(aM-36,aX)aS.follow()end)focusSoon(aQ)end ah=function(aJ,aK,aL,aM,aN,aO,aP,aQ)local function paste()local aR=clipboardRead()if aR and aR~=''then aJ.insert(aR)
else openPasteDialog(aJ.insert)end end if aP then return iconButton(aK,'Paste','Paste',aL,aM,aN,aO,aP,paste,G'99989B')end return action(aK,'Paste',aL,aM,aN,aO,
paste,aQ,15)end local function saveScriptDialog(aJ)blur()local aK=C(230,_.h-40)local aL,aM=modalFrame('Save to NEBULA/Scripts',aK)local aN=fieldBox(aL,
'File name',aJ.name,'script.lua',18,54,aM-36,42,15)aN.TextEditable=true local function commit()local aO=saveScript(aN.Text,aJ.value,aJ.name)if not aO then
return end aJ.name=aO aJ.dirty=false saveStateSoon()log('Saved '..aO)ab(false)toast('Saved '..aO)end aN.FocusLost:Connect(function(aO)if aO then commit()end end
)local aO=buttonWidth(aM,3)local aP={action(aL,'Cancel',0,0,aO,40,af),action(aL,'Export',0,0,aO,40,ae),action(aL,'Save',0,0,aO,40,commit,true)}aa.textAreas[aN]=
{resize=keyboardLayout(aL,(_.h-aK)/2,aM,aK,104,2,aP,54,36,function(aQ,aR)place(aN,18,aR and 46 or 54,aM-36,aR and 32 or 42)end)}focusSoon(aN)end local function 
logList(aJ,aK,aL,aM,aN,aO,aP)local aQ=G'969596'local aR={normal=G'ECEAEB',info=G'86B4F7',warning=G'FFDA37',error=G'FF776B'}local aS=scroll(aJ,'Output',0,aL,aM,
aN)local aT=B(measure('00:00:00',aP-1,J).X)+aO local aU=B(aP*1.35)local aV={}return function(aW)local aX=aS.CanvasPosition.Y local aY=aX+aN>=aS.CanvasSize.Y.
Offset-4 local aZ=B(aO*0.65)local a_={}for a0,a1 in ipairs(W.logs[aK])do if W.query[aK]and not matches(a1.text,W.query[aK])then continue end local a2=aV[a1]if
not a2 or a2.count~=a1.count then local a3=a1.count>1 and'\u{d7}'..a1.count or''local a4=a3==''and 0 or measure(a3,aP-1,I).X+8 local a5=D(24,math.floor(aM-2*aO-
aT-a4))local a6=measure(a1.text,aP,J,a5)local a7=D(aU,math.ceil(a6.Y*1.2)+2)local a8=box(aS,'Message',0,0,aM-2*aO,a7)label(a8,a1.time,0,0,aT,aU,aP-1,aQ,K,J)
local a9=wrap(label(a8,a1.text,aT,0,a5,a7,aP,aR[a1.level],K,J),1.15)a9.TextYAlignment=Enum.TextYAlignment.Top if a4>0 then local ba=aK=='Editor'and C(a5,math.
ceil(a6.X))or a5 label(a8,a3,aT+ba,0,a4,aU,aP-1,aQ,M,I)end a2={frame=a8,height=a7,count=a1.count}end a2.frame.Position=y(aO,aZ)a_[a1]=a2 aZ=aZ+a2.height+B(aP*
0.55)end for a0,a1 in pairs(aV)do if a_[a0]~=a1 then a1.frame:Destroy()end end aV=a_ local a0=aZ+B(aO*0.4)aS.CanvasSize=y(0,a0)local a1=D(0,a0-aN)aS.
CanvasPosition=A(0,(aW or aY)and a1 or C(aX,a1))end end local function editorPage(aJ,aK)local aL=aK.cw<555 or aK.portrait local aM=E(B(aK.cw*0.017),10,18)local
aN=aL and aK.cw or D(196,B(aK.cw*0.34))local aO=aL and aK.cw or aK.cw-aN-aM local aP=aL and C(252,D(116,B(aK.ch*0.32)))or aK.ch local aQ=aL and aK.ch-aP-aM or
aK.ch local aR=aQ<265 or aO<440 local aS=E(B(aO*0.094),42,64)local aT=E(B(aS*0.36),15,24)local aU=G'99989B'local aV=panelBox(aJ,'Editor panel',0,0,aO,aQ,aT)
local aW=box(aV,'Documents',0,0,aO,aS)box(aV,'Divider',0,aS,aO,1,S)local aX=aR and 6 or 14 local aY=E(B(aO*0.08),36,54)local aZ=B(aY*0.54)local a_=aO-aX-3*aY
local a0=D(34,aS-(aR and 8 or 18))local a1=math.floor(a_-aY-aX-4)local a2=aR and 12 or 15 local a3=aR and 28 or 34 local a4=aR and 12 or 16 local a5,a6=0,{}for
a7,a8 in ipairs(W.docs)do local a9=C(a1,182,B(measure(a8.name,a2).X)+a4+a3+6)a6[a7]={x=a5,w=a9}a5+=a9+4 end a5-=4 local a7=C(a5,a1)local a8=scroll(aW,'Tabs',aX,
(aS-a0)/2,a7,a0,true)local a9=W.docs[W.current]local ba for bb,be in ipairs(W.docs)do local bf=bb==W.current local bg=a6[bb].w local bh=box(a8,'Document '..bb,
a6[bb].x,0,bg,a0,bf and G'252528'or nil,B(a0*0.3))local bi=button(bh,'Open '..be.name,0,0,bg-a3,a0,function()W.current=bb saveStateSoon()ab(false)end)local bj=
bf and N or aU local bk=box(bi,'Unsaved',a4-9,(a0-4)/2,4,4,bj,2)bk.Visible=be.dirty==true if bf then ba=bk end label(bi,be.name,a4,0,bg-a3-a4,a0,a2,bj)
iconButton(bh,'Close '..be.name,'Close',bg-a3,0,a3,a0,aR and 16 or 18,function()closeTab(bb)ab(false)end,aU)end a8.CanvasSize=y(a5,0)local bb=a6[W.current]a8.
CanvasPosition=A(E(bb.x-(a7-bb.w)/2,0,D(0,a5-a7)),0)local be=a8.CanvasPosition task.defer(function()if a8.Parent then a8.CanvasPosition=be end end)local 
function tool(bf,bg,bh,bi,bj)iconButton(aW,bf,bg,bh,0,aY,aS,aZ,bi,bj or aU)end tool('Add tab','Plus',aX+a7+1,function()addTab()ab(false)end,V)local bf=B(aQ)-aS-
3 local bg,bh=pagedArea(aV,'Editor',a9,'value',a9.offset or 1,2,aS+1,aO-4,bf,tonumber(Y['Text Size']),aR and 9 or 16,function()a9.dirty=true ba.Visible=true
saveStateSoon()end,function(bg)a9.offset=bg end)bg.ShowNativeInput=false tool('Save','Save',a_,function()saveScriptDialog(a9)end)ah(bh,aW,a_+aY,0,aY,aS,aZ)tool(
'Clear editor','Trash',a_+2*aY,function()blur()bh.clear()end)local bi=aa.textAreas[bg]bi.minVisible=aK.top+aS+7+C(72,bf)bi.resize=function(bj)local bk=bj and bj
-aK.top-aS-7 or bf bh.place(2,aS+1,aO-4,math.floor(E(bk,32,bf)))if bj then bi.follow()end end local bj=panelBox(aJ,'Output panel',aL and 0 or aO+aM,aL and aQ+aM
or 0,aN,aP,aT)local bk=aP<200 or(aN>=320 and aP<240)local bl=bk and 32 or aS local bm=E(B(aN*0.043),8,16)local bn=E(B(aN*0.045),12,16)label(bj,'Output',bm+4,0,
aN-90,bl,bn+2,N)box(bj,'Divider',0,bl,aN,1,S)local bo=bk and 6 or bm local bp=bk and 36 or E(B(aN*0.175),42,64)local bq=aP-bo-bp local br=bk and 18 or B(bn*1.6)
local bs=bq-br-(bk and 2 or 9)aa.stats=label(bj,'',bm+4,bs,aN-2*bm-8,br,C(14,bn),O,K,I)local bt=logList(bj,'Editor',bl+1,aN,bs-bl-2,bm+4,bn)local bu=wrap(label(
bj,'Run the script. Its messages and errors appear here.',bm+4,bl+bm,aN-2*bm-8,D(20,bs-bl-bm-4),bn-1,G'969596',K,I),1.25)bu.TextYAlignment=Enum.TextYAlignment.
Top local function refresh(bv)bt(bv)bu.Visible=#W.logs.Editor==0 end local bv=false aa.refreshOutput=function()if bv then return end bv=true later(bj,0.08,
function()bv=false refresh()end)end local bw=button(bj,'Clear',aN-78,0,78,bl,function()table.clear(W.logs.Editor)refresh(true)end)label(bw,'Clear',0,0,78,bl,bn,
aU,L)refresh(true)local bx=aN-2*bm-bp-E(B(aN*0.032),7,12)local by=button(bj,'Execute',bm,bq,bx,bp,function()execute(a9.value,a9.name,true)end,V,B(bp*0.27))local
bz=C(18,B(bp*0.32),B(bx*0.14))local bA=B(bz*1.2)local bB=B(measure('Execute',bz).X)+4 local bC=(bx-bB-bA-6)/2 aD(by,'Play',bC,(bp-bA)/2,bA,P)label(by,'Execute',
bC+bA+6,0,bB,bp,bz,P,L)local function executeClipboard()local bD=clipboardRead()if bD and trim(bD)~=''then execute(bD,'Clipboard',true)return end for bE,bF in
ipairs(bD and{}or clipboardEnvSources())do local bG=clipboardResolve(bF[2],'executeclipboard')if bG then pcall(bG)return end end toast
'Clipboard is empty or unavailable'end local bD=button(bj,'Execute Clipboard',aN-bm-bp,bq,bp,bp,executeClipboard,G'242427',B(bp*0.27))local bE=E(B(bp*0.48),20,
30)aD(bD,'RunClipboard',(bp-bE)/2,(bp-bE)/2,bE,aU)end ag=function(aJ,aK)af()local aL,aM=aJ[1],aJ[3]local aN=_ local aO,aP=#aM*38+12,160 local aQ=aK.
AbsolutePosition-as.AbsolutePosition local aR=E(aQ.X/aN.scale+aK.Size.X.Offset-aP,8,aN.w-aP-8)local aS=aQ.Y/aN.scale+aK.Size.Y.Offset if aS+aO>aN.h-8 then aS=aQ
.Y/aN.scale-aO end aS=E(aS,8,aN.h-aO-8)ay=box(as,'Selector',0,0,aN.w,aN.h,nil,nil,30)local aT=button(ay,'Dismiss',0,0,aN.w,aN.h,af)aT.ZIndex=1 local aU=box(ay,
'Choices',aR,aS,aP,aO,G'101010',12,3)aU.Active=true outline(aU,G'333333')shadow(aU,20,8)slideIn(aU,0,-8,0.14)for aV,aW in ipairs(aM)do local aX=aW==Y[aL]local
aY=button(aU,aW,6,6+(aV-1)*38,aP-12,36,function()Y[aL]=aW if aL=='Icon Color'then V=U[aW]end saveStateSoon()af()ab()end,aX and G'29271A'or G'101010',8)label(aY,
aW,12,0,aP-55,36,14,aX and V or N)if aL=='Icon Color'then box(aY,'Swatch',aP-43,11,14,14,U[aW],7)end end end local function rejoin()if not game.JobId or game.
JobId==''then toast'Rejoin requires a live server.'return end local aJ,aK=pcall(function()game:GetService'TeleportService':TeleportToPlaceInstance(game.PlaceId,
game.JobId,o.LocalPlayer)end)if not aJ then log(tostring(aK),'error')toast'Could not rejoin this server.'end end local function settings(aJ,aK)local aL=aK.cw
local aM=aK.tiny and aL or 258 local aN=(aK.tiny and 104 or 46)+aK.gap local aO=aK.tablet and 1 or 2 local aP=(aL-12*(aO-1))/aO local aQ=aK.tiny and 16 or 21
local aR=aK.tiny and 13 or 14 local aS=box(aJ,'Filters',0,0,aM,46,G'070707',13)outline(aS,S)local aT=scroll(aJ,'Options',-2,aN,aL+4,aK.ch-aN)local aU=box(aT,
'No results',2,2,aL,68,R,15,2)local aV=label(aU,'No matching options',0,0,aL,68,15,O,L)local aW,aX={},{}local function arrange(aY)if aY then W.offsets.Settings=
0 end local aZ={}for a_,a0 in ipairs(aW)do local a1=a0.opt local a2=W.filter=='All'or a1[3]==(W.filter=='Enabled')a0.frame.Visible=a2 and matches(a1[1]..' '..a1
[2],W.query.Settings)if a0.frame.Visible then table.insert(aZ,a0)end end local a_=2 for a0=1,#aZ,aO do local a1=C(a0+aO-1,#aZ)local a2=D(aZ[a0].height,aZ[a1].
height)for a3=a0,a1 do local a4=aZ[a3]place(a4.frame,2+(a3-a0)*(aP+12),a_,aP,a2)a4.inner.Position=y(0,(a2-a4.height)/2)end a_=a_+a2+12 end aU.Visible=#aZ==0 aV.
Text=trim(W.query.Settings)~=''and'No matching options'or W.filter=='Enabled'and'Nothing is enabled'or'Nothing is disabled'aT.CanvasSize=y(0,D(a_+4,75))aT.
CanvasPosition=A(0,E(W.offsets.Settings or 0,0,D(0,a_+4-aK.ch+aN)))for a0,a1 in pairs(aX)do local a2=W.filter==a0 move(a1,0.14,{BackgroundTransparency=a2 and 0
or 1})a1.Label.TextColor3=a2 and P or N end end for aY,aZ in ipairs{'Enabled','Disabled','All'}do local a_=aK.tiny and(aM-32)/3 or 80 local a0=(aM-3*a_)/4 local
a1=button(aS,aZ,a0+(aY-1)*(a_+a0),5,a_,36,function()W.filter=aZ arrange(true)end,nil,9)a1.BackgroundColor3=V label(a1,aZ,0,0,a_,36,13,N,L)aX[aZ]=a1 end local aY
=aK.tiny and aL or C(aK.w*(aK.tablet and 0.43 or 0.3),335,aL-aM-18)searchBox(aJ,'Settings','Search for options',aL-aY,aK.tiny and 58 or 0,aY,46,function()
arrange(true)end)local function toggleControl(aZ,a_,a0)local a1=box(a_.inner,'Switch',a0,(a_.height-26)/2,46,26,G'343434',13)local a2=box(a1,'Knob',aZ[3]and 24
or 4,4,18,18,G'777777',9,2)local function paint()local a3=aZ[3]a_.frame.BackgroundColor3=a3 and G'17150E'or R a_.border.Color=a3 and G'39321B'or S a1.
BackgroundColor3=a3 and V or G'343434'a2.BackgroundColor3=a3 and G'131205'or G'777777'move(a2,0.18,{Position=y(a3 and 24 or 4,4)})end button(a_.inner,aZ[1],0,0,
aP,a_.height,function()aZ[3]=not aZ[3]paint()log(aZ[1]..(aZ[3]and' enabled'or' disabled'))saveStateSoon()end)paint()end local function choiceControl(aZ,a_,a0,a1
)local a2 a2=button(a_.inner,aZ[1],a0,a_.height/2-22,a1,44,function()ag(aZ,a2)end)label(a2,Y[aZ[1] ],0,0,a1-24,44,14,O,M)aD(a2,'Down',a1-16,15,14,O)end local 
function rejoinControl(aZ,a_,a0,a1)local a2=box(a_.inner,'Shortcut',a0,(a_.height-35)/2,a1,35,V,11,2)label(a2,'CLICK HERE',0,0,a1,35,12,P,L)button(a_.inner,aZ[1
],0,0,aP,a_.height,rejoin)end local aZ={boolean={toggleControl,46},table={choiceControl,102},['nil']={rejoinControl,100}}for a_,a0 in ipairs(X)do local a1,a2=a0
[1],a0[2]local a3,a4=table.unpack(aZ[type(a0[3])])local a5=aP-2*aQ-7-a4 local a6=D(18,math.ceil(measure(a2,aR,I,a5-3).Y*1.25))local a7=D(106,2*aQ+26+a6)local a8
,a9=panelBox(aT,a1..' row',0,0,aP,a7,15)local ba=box(a8,'Contents',0,0,aP,a7)local bb=(a7-28-a6)/2 label(ba,a1,aQ,bb,a5,21,17,N)local be=wrap(label(ba,a2,aQ,bb+
28,a5,a6,aR,O,K,I),1.25)be.TextYAlignment=Enum.TextYAlignment.Top local bf={frame=a8,border=a9,inner=ba,height=a7,opt=a0}table.insert(aW,bf)a3(a0,bf,aP-aQ-a4,a4
)end aT:GetPropertyChangedSignal'CanvasPosition':Connect(function()W.offsets.Settings=aT.CanvasPosition.Y end)arrange(false)end bind(game:GetService'LogService'
.MessageOut,function(aJ,aK)if leftGame()then return end local aL=enabled'Console'local aM=W.page=='Editor'and W.unlocked if not aL and not aM then return end local aN=({MessageError='error'
,MessageWarning='warning',MessageInfo='info'})[aK.Name]or'normal'local aO=utf8.offset(aJ,601)local aP=aO and aJ:sub(1,aO-1)..'\u{2026}'or aJ if aL then
appendLog('Roblox',aP,aN)end if aM and not aJ:match'^NEBULA_SCRIPT_ERROR 'then appendLog('Editor',aP,aN)end end)local function consoles(aJ,aK)local aL=aK.cw<550
or aK.portrait local aM=aK.short and 12 or 18 local aN=aL and aK.cw or(aK.cw-aM)/2 local aO=aL and(aK.ch-aM)/2 or aK.ch local aP=E(B(aN*0.044),11,24)local aQ=E(
B(aN*0.118),40,C(62,math.floor(aO*0.4)))local aR=E(B(aN*0.185),56,98)local aS=E(B(aN*0.032),12,17)local aT=E(B(aN*0.038),14,20)local aU=G'969596'local aV={}
local aW={}aa.consoleUpdate=function(aX)if aW[aX]then return end aW[aX]=true later(aJ,0.15,function()aW[aX]=nil aV[aX]()end)end for aX,aY in ipairs{'Roblox',
'NEBULA'}do local aZ=aL and 0 or(aN+aM)*(aX-1)local a_=aL and(aO+aM)*(aX-1)or 0 local a0=panelBox(aJ,aY..' Console',aZ,a_,aN,aO,C(24,B(aQ*0.4)))box(a0,'Divider'
,0,aQ,aN,1,S)local a1=B(aN*0.42)label(a0,aY=='Roblox'and aY or'Nebula',aP,0,a1-aP,aQ,aT,N)local a2=B(aT*1.1)aD(a0,'Search',a1,(aQ-a2)/2,a2,aU)local a3=a1+a2+B(
aP*0.5)local a4=input(a0,'Search '..aY,W.query[aY],'Search',a3,1,aN-aR-a3-34,aQ-2,aS)clearCross(a0,a4,aN-aR-34,1,32,aQ-2)a4.PlaceholderColor3=aU a4.
ShowNativeInput=aY=='Roblox'local a5=logList(a0,aY,aQ+1,aN,aO-aQ-2,aP,aS)local a6=label(a0,'',0,aQ+1,aN,B(aS*2.4),aS,aU,L,I)local function redraw(a7)a5(a7)local
a8=trim(W.query[aY])local a9=a8==''for ba,bb in ipairs(W.logs[aY])do if a9 then break end a9=matches(bb.text,a8)end a6.Text=not a9 and'Nothing found'or#W.logs[
aY]>0 and''or aY=='Roblox'and not enabled'Console'and'Turned off in Settings'or'No messages yet'end aV[aY]=redraw watch(a4,function(a7)W.query[aY]=a7 redraw(
true)end)local a7=button(a0,'Clear',aN-aR,0,aR,aQ,function()table.clear(W.logs[aY])redraw(true)end)box(a7,'Divider',0,0,1,aQ,S)label(a7,'Clear',1,0,aR-1,aQ,aS,
aU,L)redraw(true)end end do local aJ={invalid_key='Invalid key. Check your code.',expired='Key expired. Tap Get Key.',hwid_mismatch=
'Key linked to another device.',revoked='Key revoked. Contact support.',not_activated='Enter your key to activate it.',rate_limited=
'Too many requests. Try later.',unavailable='Server unavailable. Try again.',invalid_request='Check your key and device ID.',no_hwid='Device ID unavailable.',
no_http='HTTP requests unavailable.',missing='Enter your key first.',timeout='Timed out. Press Continue.'}local aK={expired=true,revoked=true,invalid_key=true,
not_activated=true,hwid_mismatch=true}local function status(aL,aM)ai.message,ai.failed=aL,aM if aa.keyHint then aa.keyHint.Text=aL aa.keyHint.TextColor3=aM and
G'FF9988'or V if aM and aa.keyShake then aa.keyShake()end end if aa.keyInput then aa.keyInput.TextEditable=not ai.pending end end local function reject(aL)
status(aJ[aL]or aJ.unavailable,true)end local function sealed(aL)return type(aL)=='string'and#aL==92 and aL:match'^NB1%.[%w_%-]+==$'~=nil end local function 
readCache()if sealed(am.key)then return am.key end if type(j)~='function'then return nil end local aL,aM=pcall(j,d)return aL and sealed(aM)and aM or nil end
local function forget()ai.saved=nil saveStateNow()if type(m)=='function'then pcall(m,d)end if type(k)=='function'then pcall(k,d,'')end end local function 
showPage(aL)if W.page=='Hidden'then W.resume=aL elseif au then W.page=aL else ac(aL)end end local function unlock(aL)ai.session={expires=aL}W.unlocked=true
showPage(table.find(Z,am.tab)and am.tab or'Library')end local function verify(aL,aM)local aN,aO=pcall(gethwid)aO=aN and type(aO)=='string'and trim(aO)or''if aO
==''or#aO>256 then return nil,'no_hwid'end local aP=sendRequest{Url=b..(aM and'/api/activate'or'/api/validate'),Method='POST',Timeout=12,Headers={[
'Content-Type']='application/json',['X-Nebula-Storage']='sealed-v1'},Body=i:JSONEncode{key=aL,hwid=aO}}if aP==nil then return nil,'no_http'end local aQ=type(aP)
=='table'and tonumber(aP.StatusCode or aP.Status)if aQ==429 then return nil,'rate_limited'end if aQ~=200 and aQ~=403 and aQ~=422 then return nil,'unavailable'
end local aR=i:JSONDecode(aP.Body)if type(aR)~='table'then return nil,'unavailable'end if aQ~=200 or aR.valid~=true or aR.status~='active'then return nil,aJ[aR.
status]and aR.status or'unavailable'end local aS=DateTime.fromIsoDate(aR.expires_at)if not aS then return nil,'unavailable'end if aS.UnixTimestamp<=os.time()
then return nil,'expired'end return aS.UnixTimestamp,aR.sealed_key end function ai.expire(aL)if v or ai.session~=aL then return end ai.session=nil W.unlocked=
false showPage'Welcome'reject'expired'if ai.saved then ai.check('',false)end end function ai.check(aL,aM)if v or ai.pending or W.unlocked then return end local
aN=aM and trim(aL)or ai.saved if not aN or aN==''then reject'missing'return end local aO={}local function stale()return leftGame() or ai.pending~=aO end ai.pending=aO
status(aM and'Activating key\u{2026}'or'Checking saved key\u{2026}',false)task.delay(18,function()if stale()then return end ai.pending=nil reject'timeout'end)
task.spawn(function()local aP,aQ,aR=pcall(verify,aN,aM)if stale()then return end if not aP then aQ,aR=nil,'unavailable'end local aS=true if aQ and aM then aS=
sealed(aR)if aS then ai.saved=aR aS=saveStateNow()else forget()end elseif not aQ and not aM and aK[aR]then forget()end if stale()then return end ai.pending=nil
if not aQ then reject(aR)return end local aT,aU=__neb_unlock(aQ,aR or aN)if not aT then reject('unavailable')log('env unlock failed: '..tostring(aU),'error')return end W.key=''stage'key accepted'log('Menu loaded, build '..f,'info')unlock(aQ)__aeRun(aQ)if not aS then toast
'Key not saved. Enter it again next time.'end end)end function ai.start()ai.saved=readCache()if ai.saved then ai.
check('',false)end end function ai.getKey()if openLink(c)then log('Opened key link in browser','info')elseif clipboardWrite(c)then toast
'Telegram link copied. Open it in your browser.'else local aL,aM=modalFrame('Get Key',162)label(aL,'Open this link in Telegram',18,51,aM-36,28,14,O)local aN=
input(aL,'Telegram link',c,'',18,84,aM-36,46,13)aN.TextEditable=false aN:CaptureFocus()aN.CursorPosition=#c+1 aN.SelectionStart=1 end end end local function 
welcome(aJ,aK)local aL,aM=aK.w,aK.h local aN=not aK.portrait and aL>=560 local aO=aM<330 and 20 or 26 local aP=2*aO+246 local aQ=aN and C(728,aL-40)or C(440,aL-
24)local aR=aN and B(aQ*0.36)or aQ local aS=aN and aP or C(170,aM-aP-24)if aS<80 then aS=0 end local aT=aN and aP or aP+aS local aU=panelBox(aJ,'Welcome',(aL-aQ
)/2,D(4,(aM-aT)/2),aQ,aT,24,5)if aS>0 then local aV=box(aU,'Brand',0,0,aR,aS,V,24)if aN then box(aV,'Edge',aR-24,0,24,aS,V)else box(aV,'Edge',0,aS-24,aR,24,V)
end local aW=B(C(aR*0.52,aS*0.55))local aX=aN and 28 or 22 local aY=(aS-aW*0.86-aX*1.5)/2 cloudLogo(aV,(aR-aW)/2,aY,aW,P,V)label(aV,'Nebula',0,aY+aW*0.86,aR,aX*
1.5,aX,P,L)end local aV,aW=(aN and aR or 0)+aO,(aN and 0 or aS)+aO local aX=aQ-aO-aV label(aU,'Enter your key',aV,aW,aX-40,28,aX<300 and 19 or 22,N)iconButton(
aU,'Close','Close',aV+aX-32,aW-6,40,40,18,function()ac'Hidden'end,G'999895')label(aU,'Get a 24-hour key in Telegram.',aV,aW+34,aX,20,14,O,K,I)local aY=box(aU,
'Key',aV,aW+68,aX,50,G'0F0F11',12)local aZ=86 local a_=input(aY,'Enter key',W.key,'NEBULA-...',14,0,aX-aZ-18,50,15)local a0=outline(aY,G'35353A')focusBorder(a_,
a0)local a1=aY.Position aa.keyShake=function()a0.Color=G'FF776B'later(a0,1.2,function()a0.Color=a_:IsFocused()and V or G'35353A'end)if not motion()then return
end aY.Position=a1 q:Create(aY,TweenInfo.new(0.05,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,2,true),{Position=a1+y(8,0)}):Play()end watch(a_,function(a2)
local a3=utf8.offset(a2,101)if a3 then a_.Text=a2:sub(1,a3-1)else W.key=a2 end end)aa.keyInput=a_ a_.TextEditable=not ai.pending local function proceed()if W.
page~='Welcome'or ai.pending then return end local a2=trim(a_.Text)ai.check(a2,a2~=''or not ai.saved)end a_.FocusLost:Connect(function(a2)if a2 then proceed()
end end)local function setKey(a2)if a_.Parent and not ai.pending then a_.Text=trim(a2)end end local a2=button(aY,'Paste key',aX-aZ,0,aZ,50,function()local a2=
clipboardRead()if a2 and trim(a2)~=''then setKey(a2)else openPasteDialog(setKey)end end)aD(a2,'Paste',4,17,16,V)label(a2,'Paste',27,0,aZ-30,50,13,N)local a3=B((
aX-10)*0.36)action(aU,'Get Key',aV,aW+130,a3,50,ai.getKey,false,15)action(aU,'Continue',aV+a3+10,aW+130,aX-a3-10,50,proceed,true,15)aa.keyHint=wrap(label(aU,ai.
message,aV,aW+194,aX,46,13,ai.failed and G'FF9988'or O,K,I),1.15)aa.keyHint.TextYAlignment=Enum.TextYAlignment.Top end local function island(aJ,aK)local aL=B(54
*({Small=0.8,Medium=1,Large=1.3})[Y['Icon Size'] ])local aM=({Squircle=15,Circle=aL/2,Square=5})[Y['Icon Shape'] ]local aN=6 local aO=ap.AbsoluteSize local aP,
aQ=aO.X/aK.scale-2*aN,aO.Y/aK.scale-2*aN local aR=box(aJ,'Icon area',aN-aK.originX/aK.scale,aN-aK.originY/aK.scale,aP,aQ,nil,nil,10)local aS=box(aR,
'Floating icon',0,0,aL,aL,nil,nil,10)local aT=box(aS,'Face',0,0,aL,aL,V,aM)assign(aT,{AnchorPoint=A(0.5,0.5),Position=z(0.5,0.5)})shadow(aT,14,4)if g.iconPop
and motion()then local aU=create('UIScale',aT,{Scale=0.5})move(aU,0.3,{Scale=1},Enum.EasingStyle.Back)end cloudLogo(aT,aL*0.16,aL*0.19,aL*0.68,P,V)local aU=box(
aS,'Open menu',0,0,aL,aL,nil,nil,20,'TextButton')aU.Text=''aU.AutoButtonColor=false aB(aU,aS,'icon',aP*0.96-aL,aK.originY/aK.scale+aK.h*0.07-aN,aP-aL,aQ-aL,aK.
scale,function()if W.page=='Hidden'then ac(W.resume)end end)end local aJ,aK,aL=0,0,-100 local function focusedField()local aM=p:GetFocusedTextBox()return aM and
aM:IsDescendantOf(as)and aM or nil end local function keyboard()if leftGame() or not aa.textAreas then return end local aM=focusedField()if aM then aL=os.clock()end
local aN=p.OnScreenKeyboardVisible and p.OnScreenKeyboardSize.Y or 0 local aO=aM and aN>40 local aP=ap.AbsoluteSize.Y if aK-aP>1 then aN=0 end local aQ=(aP-_.
originY-aN)/_.scale local aR=0 local aS=aO and aa.textAreas[aM]if aS and aS.minVisible then aR=C(0,aQ-aS.minVisible)aQ=aQ-aR elseif aO and not aS then local aT=
(aM.AbsolutePosition.Y-as.AbsolutePosition.Y+aM.AbsoluteSize.Y)/_.scale aR=C(0,aQ-aT-10)end for aT,aU in pairs(aa.textAreas)do aU.resize(aT==aM and aO and aQ or
nil)end as.Position=y(_.originX,_.originY+B(aR*_.scale))end local function fitTop()local aM=_ if leftGame() or not aM or not aa.scale then return end local aN=aM.screenH
-aM.baseY local aO=E(topEdge()-aM.baseY,0,aN*0.3)if aO<4 then aO=0 end local aP=(aN-aO)/aN aM.scale=aM.baseScale*aP aM.originX=B(aM.baseX+aM.w*aM.baseScale*(1-
aP)/2)aM.originY=B(aM.baseY+aO)aa.scale.Scale=aM.scale keyboard()end local function requestKeyboard()task.defer(keyboard)end local function catalogRequest(aM)
local aN=sendRequest{Method='GET',Timeout=12,Headers={Accept='application/json'},Url='https://scriptblox.com/api/script/'..aM}if aN==nil then return nil,
'HTTP unavailable'end local aO=type(aN)=='table'and tonumber(aN.StatusCode or aN.Status)if aO==429 then return nil,'Too many requests. Try again later.'end if
aO~=200 then return nil,'ScriptBlox unavailable'end local aP=i:JSONDecode(aN.Body)if type(aP)~='table'then return nil,'Invalid ScriptBlox response'end return aP
end local function fetchCatalog(aM,aN,aO)local aP=aM==''and'fetch?'or'search?q='..i:UrlEncode(aM)..'&'if aO then if aO<=0 then return nil,
'Current game unavailable'end aP=aP..'placeId='..aO..'&'end local aQ,aR=catalogRequest(aP..'page='..aN..'&max=12')if not aQ then return nil,aR end local aS=aQ.
result if type(aS)~='table'or type(aS.scripts)~='table'then return nil,'Invalid ScriptBlox response'end return aS end local function fetchListing(aM)local aN,aO
=catalogRequest(i:UrlEncode(aM.slug))if not aN then return nil,aO end local aP=aN.script if type(aP)~='table'or aP.slug~=aM.slug or(aM.id and aP._id~=aM.id)then
return nil,'The listing changed. Refresh the search.'end local aQ=aP.script if type(aQ)~='string'or#aQ>1000000 or aQ:find('\0',1,true)then return nil,
'Invalid script or source exceeds 1 MB'end aQ=aQ:gsub('^\u{feff}','')if not aQ:find'%S'then return nil,'No script available'end return aQ end local function 
loadCover(aM)local aN,aO=aM.image,aM.entry local function show(aP)aN.Image=aP local aQ=os.clock()+4 while aN.Parent and not aN.IsLoaded and os.clock()<aQ do
task.wait(0.1)end local aR=aN.Parent and aN.IsLoaded aO.shown=aR and aP or nil return aR end local function tryUrl(aP)if not aN.Parent or not aP then return
false end local aQ,aR,aS=pcall(downloadCover,aN,aP)if not aQ or not aR then return false end local aT=show(aR)pcall(m,aS)return aT end local aP=tryUrl(aO.cover)
or aO.gameCover~=aO.cover and tryUrl(aO.gameCover)or aN.Parent and tryUrl(gameCoverUrl(aO.placeId))if not aP and aN.Parent then aN.Image=''end end local aM={}
local function catalogFiles()if type(am.catalogFiles)~='table'then am.catalogFiles={}end return am.catalogFiles end local function storeListing(aN,aO)if type(j)
~='function'or type(k)~='function'or type(l)~='function'then return nil,'Library storage unavailable'end local aP=aN.title:gsub('[%c/\\:*?"<>|]',' '):gsub('%s+'
,' '):gsub('%.%.+','.')aP=trim(aP):gsub('%.[Ll][Uu][Aa][Uu]?$',''):gsub('%.[Tt][Xx][Tt]$','')aP=aP:gsub('^[%. ]+',''):gsub('[%. ]+$','')if aP==''or not utf8.
len(aP)then aP='script'end if#aP>150 then aP=aP:sub(1,utf8.offset(aP,0,151)-1)end local aQ=uniqueScriptName(aP..'.lua')if readScriptFile(aQ)~=nil then return
nil,'This filename is already in use'end if not writeScriptFile(aQ,aO)or not table.find(listScriptFiles(),aQ)then return nil,
'Could not verify the file in Library'end catalogFiles()[aN.slug]=aQ saveStateSoon()return aQ end local function scriptsPage(aN,aO)local aP,aQ local aR=E(B(aO.
cw*0.05),40,64)local aS=aO.cw<365 local aT=E(B(aO.cw*0.008),4,10)local aU=B(aR*1.44)local aV=B(aR*2.7)local aW=aS and aO.cw or C(aO.cw-aU-aV-aT-10,E(B(aO.cw*
0.325),190,420))local aX=G'A3A2A2'local aY={}local function paintFilters()for aZ,a_ in ipairs(aY)do local a0=(aZ==2)==W.thisGame a_.BackgroundTransparency=a0
and 0 or 1 a_:FindFirstChild'Label'.TextColor3=a0 and P or N end end local aZ=box(aN,'Filters',0,0,aU+aV+aT,aR,G'070707',13)outline(aZ,S)for a_,a0 in ipairs{
'All','This game'}do local a1=(a_==1 and aU or aV)-5 local a2=button(aZ,a0,a_==1 and 5 or aU+aT,5,a1,aR-10,function()if W.thisGame==(a_==2)then return end W.
thisGame=a_==2 paintFilters()aP(0)end,nil,9)a2.BackgroundColor3=V label(a2,a0,0,0,a1,aR-10,E(B(aR*0.32),13,20),N,L)aY[a_]=a2 end paintFilters()local a_=aS and
aR+8 or 0 searchBox(aN,'Scripts','Search scripts',aO.cw-aW,a_,aW,aR,function()aP(0.45)end)local a0=a_+aR+B(aR*0.26)local a1=aO.ch-a0 local a2=scroll(aN,
'ScriptBlox',-2,a0,aO.cw+8,a1)a2.ScrollBarThickness=3 a2.ScrollBarImageColor3=V local a3,a4,a5,a6,a7,a8,a9,ba,bb=cardGrid(aO,a1)local be=bb+a4 local bf,bg,bh,bi
={},{},{},{}local bj,bk,bl=0,0,0 local bm,bn,bo,bp local bq=catalogFiles()local br=listScriptFiles()for bs,bt in pairs(bq)do if not table.find(br,bt)then bq[bs]
=nil end end local function paint(bs)local bt=bs.ui if not bt then return end local bu=bq[bs.slug]~=nil local bv=aM[bs.slug]bt.border.Color=(bu or bs.busy or bv
)and V or S bt.tag.Text=bu and'LOCAL'or bs.tag local bw=D(B(bt.badgeH*2.45),B(measure(bt.tag.Text,bt.tag.TextSize).X)+16)bt.badge.Size=y(bw,bt.badgeH)bt.tag.
Size=y(bw,bt.badgeH)bt.save.Text=bv and'Saving\u{2026}'or bu and'Saved'or'Save'bt.save.TextColor3=bu and V or aX bt.run.Text=bs.busy and'Loading\u{2026}'or
'Execute'end aa.refreshListing=function(bs)local bt=bg[bs]if bt then paint(bt)end end local function unavailable(bs)return ay or au or not W.unlocked or bs.busy
or aM[bs.slug]end local function loadSource(bs)local bt,bu,bv=pcall(fetchListing,bs)if bt then return bu,bv end return nil,'Could not load script'end local 
function saveListing(bs)if unavailable(bs)then return end if bq[bs.slug]then toast('Already in Library: '..bq[bs.slug])return end aM[bs.slug]=true paint(bs)task
.spawn(function()local bt,bu=loadSource(bs)local bv=not v and W.unlocked local bw if bt and bv then local bx bx,bw,bu=pcall(storeListing,bs,bt)if not bx then bw
,bu=nil,'Could not save to Library'end end aM[bs.slug]=nil if not bv then return end if aa.refreshListing then aa.refreshListing(bs.slug)end if bw then log(
'Saved '..bw..' to Library','info')if aa.refreshSavedFiles then aa.refreshSavedFiles()end toast('Saved to Library: '..bw)else log('ScriptBlox \u{b7} '..bs.title
..' \u{b7} '..bu,'error')toast(bu)end end)end local function fillCovers()while bk<3 and next(bi)do bk=bk+1 task.spawn(function()while a2.Parent and next(bi)do
local bs,bt=next(bi)bi[bs]=nil pcall(loadCover,bt)end bk=bk-1 end)end end local function executeListing(bs)if unavailable(bs)then return end local bt=bj bs.busy
=true paint(bs)task.spawn(function()local bu,bv=loadSource(bs)if v or bt~=bj or aa.pane~=aN then return end bs.busy=false paint(bs)if au or not W.unlocked then
return end if bu then execute(bu,bs.title)else log('ScriptBlox \u{b7} '..bs.title..' \u{b7} '..bv,'error')toast'Script error: see Console'end end)end local 
function confirmListing(bs)if unavailable(bs)then return end blur()local bt,bu,bv=modalFrame(bs.title,196)local bw=18 if bu>=420 then coverImage(bt,'Photo',18,
54,128,72,10,bs.shown)bw=162 end label(bt,bs.gameName,bw,54,bu-bw-18,18,14,N)label(bt,'ScriptBlox \u{b7} '..bs.tag,bw,73,bu-bw-18,16,12,O,K,I)wrap(label(bt,
[[Only run scripts you trust. Scripts share file access with the executor.]],bw,93,bu-bw-18,44,12,O,K,I)).TextYAlignment=Enum.TextYAlignment.Top modalStrip(bt,
bu,bv,'Cancel',af,'Execute',function()af()executeListing(bs)end)end local function mount(bs)local bt=bf[bs]local bu,bv,bw=cardRect(bs-1,a3,a4,a5,bb)local bx,by=
panelBox(a2,'Card '..bt.title,bu,bv,bw,bb,E(B(a5*0.067),15,28))bh[bs]=bx local bz,bA=coverImage(bx,'Photo',a6,a6,bw-2*a6,a9,a6+6)bi[bs]={entry=bt,image=bA}if bp
and bs<=a3*2 then slideIn(bx,0,14+8*bs,0.26+0.03*bs)end local bB,bC,bD=cardFace(bx,bw,a5,a6,a9,a8,ba,bt.title,bt.gameName)local bE=B(bw*0.365)local bF=E(B(a5*
0.052),14,21)local bG=button(bx,'Save',0,ba+1,bE,a7-1,function()saveListing(bt)end)local bH=button(bx,'Execute',bE,ba+1,bw-bE,a7-1,function()confirmListing(bt)
end)box(bH,'Divider',0,0,1,a7-1,S)bt.ui={border=by,badge=bB,badgeH=bC,tag=bD,save=label(bG,'Save',0,0,bE,a7-1,bF,aX,L),run=label(bH,'Execute',0,0,bw-bE,a7-1,bF,
V,L)}paint(bt)end local function update()local bs=a2.CanvasPosition.Y local bt=D(0,math.floor(bs/be)-1)*a3+1 local bu=C(#bf,(math.ceil((bs+a1)/be)+1)*a3)for bv,
bw in pairs(bh)do if bv<bt or bv>bu then bi[bv]=nil bh[bv]=nil bf[bv].ui=nil bw:Destroy()end end for bv=bt,bu do if not bh[bv]then mount(bv)end end fillCovers()
if bm and not bn and not bo and bs+a1+be>=bl then aQ(0)end end local function append(bs,bt)local bu=#bf for bv,bw in ipairs(bs.scripts)do if type(bw)~='table'or
type(bw.title)~='string'or type(bw.slug)~='string'or bw.slug==''or bw.slug=='.'or bw.slug=='..'or bg[bw.slug]then continue end local bx=type(bw.game)=='table'
and bw.game or{}local by=tostring(bx.placeId or bx.gameId or bw.placeId or'')local bz={title=bw.title,slug=bw.slug,id=bw._id,gameName=type(bx.name)=='string'and
bx.name~=''and bx.name or'ScriptBlox',tag=bw.key==true and'KEY REQUIRED'or bw.scriptType=='paid'and'PAID'or bw.scriptType=='free'and'FREE'or'SCRIPTBLOX',cover=
catalogImageUrl(bw.image),gameCover=catalogImageUrl(bx.imageUrl),placeId=by:match'^[1-9]%d*$'}bg[bw.slug]=bz table.insert(bf,bz)end local bv=tonumber(bs.
totalPages)local bw=bv and bt<bv or not bv and tonumber(bs.nextPage)==bt+1 bm=bw and#bf>bu and bt+1 or nil bl=2+math.ceil(#bf/a3)*be if#bf==0 then empty(a2,aO.
cw,'No scripts found')else a2.CanvasSize=y(0,bl)end end aQ=function(bs)if bn or not bm then return end bn=true local bt,bu,bv=bj,bm,trim(W.query.Scripts)local
bw=W.thisGame and(tonumber(game.PlaceId)or 0)or nil if bo then bo:Destroy()end if bl==0 then bo=box(a2,'Loading',0,0,aO.cw+4,bb+4)for bx=1,a3 do local by,bz,bA=
cardRect(bx-1,a3,a4,a5,bb)local bB=panelBox(bo,'Blank',by,bz,bA,bb,E(B(a5*0.067),15,28))local bC={box(bB,'Photo',a6,a6,bA-2*a6,a9,S,a6+6),box(bB,'Title',2*a6,a6
+a9+B(a8*0.22),bA*0.55,B(a8*0.22),S,5),box(bB,'Game',2*a6,a6+a9+B(a8*0.6),bA*0.35,B(a8*0.18),S,5)}for bD,bE in ipairs(bC)do bE.BackgroundTransparency=0.35 if g.
pulse and motion()then q:Create(bE,TweenInfo.new(0.7,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{BackgroundTransparency=0.75}):Play()end end end
else bo=label(a2,'Loading ScriptBlox\u{2026}',0,bl,aO.cw,44,14,O,L)end a2.CanvasSize=y(0,bl+52)later(a2,bs,function()if bt~=bj then return end local bx,by,bz=
pcall(fetchCatalog,bv,bu,bw)if bt~=bj or not a2.Parent then return end bo:Destroy()bo=nil if bx and by then append(by,bu)else bo=box(a2,'Load error',0,bl,aO.cw,
50)label(bo,bz or'Could not load ScriptBlox',4,0,aO.cw-104,48,13,O)action(bo,'Retry',aO.cw-94,4,90,40,function()aQ(0)end)end bn=false bp=bu==1 update()bp=false
end)end aP=function(bs)af()bj=bj+1 table.clear(bf)table.clear(bg)table.clear(bh)table.clear(bi)bm,bn,bo,bl=nil,false,nil,0 a2:ClearAllChildren()a2.
CanvasPosition=A(0,0)bm=1 aQ(bs)end aa.refreshGameFilter=function()if W.thisGame then aP(0)end end a2:GetPropertyChangedSignal'CanvasPosition':Connect(update)
aP(0)end local function disconnectView()for aN,aO in ipairs(aa.disconnect or{})do pcall(aO)end aa.disconnect=nil end local aN={Library=library,Editor=editorPage
,Scripts=scriptsPage,Settings=settings,Console=consoles}ab=function(aO)if leftGame()then w()return end local aP=ap.AbsoluteSize if aP.X<=0 or aP.Y<=0 then
return end if aJ<=0 or not(p.OnScreenKeyboardVisible or focusedField())then aJ,aK=aP.X,aP.Y end blur()af()disconnectView()aA=nil as:ClearAllChildren()local aQ=
aN[W.page]~=nil local aR,aS=game:GetService'GuiService':GetGuiInset()local aT=D(1,aP.X-aR.X-aS.X)local aU=aQ and C(64,B(aT*0.05),D(0,math.floor((aT-350)/2)))or
0 _=calculate(aT-2*aU,D(1,aP.Y-aR.Y-aS.Y))local aV=_ aV.originX,aV.originY,aV.screenH=aR.X+aU,aR.Y,aP.Y aV.baseX,aV.baseY,aV.baseScale=aV.originX,aV.originY,aV.
scale hideBackpack(W.page~='Hidden')as.Position=y(aV.originX,aV.originY)ar.Visible=W.page~='Hidden'ar.BackgroundColor3=G'1C1D20'ar.BackgroundTransparency=0.04
as.Size=y(aV.w,aV.h)local aW=create('UIScale',as,{Scale=aV.scale})aa={textAreas={},scale=W.page~='Hidden'and aW or nil}fitTop()az=nil if W.page=='Hidden'then
island(as,aV)return end if W.page=='Welcome'then welcome(as,aV)return end navigation(as,aV,aO)local aX,aY=table.find(Z,W.shownPage),table.find(Z,W.page)W.
shownPage=W.page local aZ=box(as,W.page..' page',aV.pad,aV.top,aV.cw,aV.ch,nil,nil,4)aa.pane=aZ aN[W.page](aZ,aV)if aO and aX and aY and aX~=aY then slideIn(aZ,
aY>aX and 24 or-24,0,0.24)end end ac=function(aO)if leftGame()then w()return end local aP=W.page=='Hidden'if aO=='Hidden'then if aP or au then return end blur()af()au=true aq.Interactable=
false animateMenu(1,8,Enum.EasingDirection.InOut,function()au=nil W.resume=W.page W.page='Hidden'ab(false)aq.Interactable=true end)return elseif aO=='Welcome'or
not W.unlocked then W.unlocked=false aO='Welcome'end if au then au=nil aq.Interactable=true animateMenu(0,0,Enum.EasingDirection.Out)end if aP then openFader(1,
8)end local aQ=aO~=W.page if aQ and W.page=='Settings'then W.query.Settings,W.filter='','All'end if aQ and W.page=='Console'then W.query.Roblox,W.query.NEBULA=
'',''end W.page=aO if aQ and aO~='Welcome'then W.tab=aO saveStateSoon()end ab(aQ and not aP)if aP then animateMenu(0,0,Enum.EasingDirection.Out)end end function
w()if v then return end v=true if at then pcall(at.Cancel,at) at=nil end disconnectView()if u.tweens then for aO=#u.tweens,1,-1 do pcall(u.tweens[aO].Cancel,u.tweens[aO])end u.tweens=nil end for aO,aP in ipairs(u)do pcall(aP.Disconnect,aP)end table.clear(u)if a.__NEBULA_CLEAN==w then a
.__NEBULA_CLEAN=nil end if type(getfenv)=='function'and type(getfenv())=='table'and getfenv().__NEBULA_CLEAN==w then getfenv().__NEBULA_CLEAN=nil end hideBackpack(false)for aO,aP in pairs(aw)do pcall(function()if aP.Parent then aP.Parent:Destroy()end end)end pcall(function()ao:Destroy()end)end a.
__NEBULA_CLEAN=w if type(getfenv)=='function'and type(getfenv())=='table'then getfenv().__NEBULA_CLEAN=w end bind(ao.Destroying,w)bind(s.Destroying,w)bind(game:GetPropertyChangedSignal'PlaceId',function()if leftGame()then w()return end loadPlaceCover()
if aa.refreshLibraryCovers then aa.refreshLibraryCovers()end loadGameName()if aa.refreshGameFilter then aa.refreshGameFilter()end end)bind(o:
GetPropertyChangedSignal'LocalPlayer',function()if o.LocalPlayer~=t then w()end end)if script then bind(script.Destroying,w)end bind(p.TextBoxFocused,
requestKeyboard)bind(p.TextBoxFocusReleased,function()aL=os.clock()requestKeyboard()task.defer(function()if not leftGame() and not at then closeFader()end end)end)bind(p
:GetPropertyChangedSignal'OnScreenKeyboardVisible',requestKeyboard)bind(p:GetPropertyChangedSignal'OnScreenKeyboardSize',requestKeyboard)bind(p.InputBegan,
function(aO,aP)if leftGame()then w()return end if aP or p:GetFocusedTextBox()then return end if aO.KeyCode==Enum.KeyCode.RightShift or aO.KeyCode==Enum.KeyCode.Escape then if ay then af()
elseif W.page=='Library'and W.importing and aO.KeyCode==Enum.KeyCode.Escape then W.importing=false ab(false)else ac(W.page=='Hidden'and W.resume or'Hidden')end
end end)for aO,aP in pairs(aw)do bind(aP:GetPropertyChangedSignal'AbsolutePosition',fitTop)bind(aP:GetPropertyChangedSignal'AbsoluteSize',fitTop)end local aO=0
bind(ap:GetPropertyChangedSignal'AbsoluteSize',function()if leftGame()then w()return end aO=aO+1 local aP=aO later(ap,0.04,function()local aQ=ap.AbsoluteSize if
aP~=aO or aQ.X<=0 or aQ.Y<=0 then return end local aR=aJ<=0 or math.abs(aQ.X-aJ)<=1 local aS=p.OnScreenKeyboardVisible or os.clock()-aL<1.2 if aR and(
focusedField()or aS and aQ.Y<=(_.screenH or 0)+1)then keyboard()return end aJ,aK=aQ.X,aQ.Y ab(false)end)end)local aP=ab ab=function(aQ)stage('page '..tostring(W
.page)..' drawing')local aR,aS=xpcall(aP,function(aR)return tostring(aR)..'\n'..debug.traceback()end,aQ)if not aR then warn('NEBULA_UI_FAIL page '..tostring(W.
page)..': '..tostring(aS))end stage('page '..tostring(W.page)..' done')end migrateLegacyScripts()loadGameName()loadPlaceCover()ab(false)ai.start()stage'ready'
later(ap,10,function()stage'settled'h=true end)end stage'interface'do local ao,ap=xpcall(interface,function(ao)return tostring(ao)..'\n'..debug.traceback()end)
if not ao then warn('NEBULA_UI_FAIL start: '..tostring(ap))error(ap,0)end end
