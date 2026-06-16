
warn("VUMODZ FIXED BUILD STARTING")

local ok,err = pcall(function()
end)

--////////////////////////////////////////////////////
-- VŨ MODZ CYBERPUNK EXTREME
-- PART 1 : CORE UI
-- Developer : Vũ Modz
-- Telegram : @hvudepzai
--////////////////////////////////////////////////////

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")
local Character = Player.Character or Player.CharacterAdded:Wait()
local RootPart = Character:WaitForChild("HumanoidRootPart")
local Humanoid = Character:WaitForChild("Humanoid")

-- BIẾN LƯU TRẠNG THÁI XUYÊN TƯỜNG --
local WallPass_Enabled = false
local WallPass_Connection = nil

------------------------------------------------------
-- CLEAN OLD
------------------------------------------------------

pcall(function()
    PlayerGui:FindFirstChild("VuModzExtreme"):Destroy()
end)

------------------------------------------------------
-- GUI
------------------------------------------------------

local Gui = Instance.new("ScreenGui")
Gui.Name = "VuModzExtreme"
Gui.Parent = PlayerGui
Gui.ResetOnSpawn = false
Gui.IgnoreGuiInset = true
Gui.DisplayOrder = 99999

------------------------------------------------------
-- MAIN
------------------------------------------------------

local Main = Instance.new("Frame")
Main.Parent = Gui
Main.AnchorPoint = Vector2.new(.5,.5)

Main.Position = UDim2.new(.5,0,.5,0)

Main.Size = UDim2.fromScale(0.9,0.8)

Main.BackgroundColor3 = Color3.fromRGB(8,8,14)
Main.BorderSizePixel = 0

------------------------------------------------------
-- SCI-FI BORDER
------------------------------------------------------

local Border = Instance.new("ImageLabel")
Border.Parent = Main

Border.BackgroundTransparency = 1
Border.Size = UDim2.fromScale(1,1)

Border.Image =
"rbxassetid://3570695787"

Border.ScaleType = Enum.ScaleType.Slice
Border.SliceCenter = Rect.new(100,100,100,100)

Border.ImageColor3 =
Color3.fromRGB(125,0,255)

Border.ImageTransparency = .25

------------------------------------------------------
-- OUTER GLOW 1
------------------------------------------------------

local Glow1 = Instance.new("ImageLabel")
Glow1.Parent = Main

Glow1.BackgroundTransparency = 1

Glow1.Position =
UDim2.new(0,-25,0,-25)

Glow1.Size =
UDim2.new(1,50,1,50)

Glow1.Image =
"rbxassetid://5028857084"

Glow1.ImageColor3 =
Color3.fromRGB(160,40,255)

Glow1.ImageTransparency = .55

------------------------------------------------------
-- OUTER GLOW 2
------------------------------------------------------

local Glow2 = Glow1:Clone()
Glow2.Parent = Main

Glow2.Position =
UDim2.new(0,-50,0,-50)

Glow2.Size =
UDim2.new(1,100,1,100)

Glow2.ImageTransparency = .75

------------------------------------------------------
-- LOGO
------------------------------------------------------

local LogoHolder = Instance.new("Frame")
LogoHolder.Parent = Main

LogoHolder.BackgroundTransparency = 1

LogoHolder.Position =
UDim2.new(0,22,0,18)

LogoHolder.Size =
UDim2.new(0,60,0,60)

local LogoCircle = Instance.new("Frame")
LogoCircle.Parent = LogoHolder

LogoCircle.Size = UDim2.fromScale(1,1)

LogoCircle.BackgroundColor3 =
Color3.fromRGB(18,18,28)

local LogoCorner =
Instance.new("UICorner")

LogoCorner.CornerRadius =
UDim.new(1,0)

LogoCorner.Parent = LogoCircle

local LogoStroke =
Instance.new("UIStroke")

LogoStroke.Parent = LogoCircle

LogoStroke.Color =
Color3.fromRGB(160,60,255)

LogoStroke.Thickness = 2

local LogoText = Instance.new("TextLabel")
LogoText.Parent = LogoCircle

LogoText.BackgroundTransparency = 1

LogoText.Size = UDim2.fromScale(1,1)

LogoText.Font =
Enum.Font.GothamBlack

LogoText.Text = "V"

LogoText.TextSize = 34

LogoText.TextColor3 =
Color3.fromRGB(220,180,255)

------------------------------------------------------
-- TITLE
------------------------------------------------------

local Title = Instance.new("TextLabel")
Title.Parent = Main

Title.BackgroundTransparency = 1

Title.Position =
UDim2.new(0,100,0,16)

Title.Size =
UDim2.new(0,320,0,40)

Title.Font =
Enum.Font.GothamBlack

Title.Text = "VŨ MODZ"

Title.TextSize = 30

Title.TextColor3 =
Color3.fromRGB(235,235,255)

Title.TextXAlignment =
Enum.TextXAlignment.Left

------------------------------------------------------
-- SUBTITLE
------------------------------------------------------

local Sub = Instance.new("TextLabel")
Sub.Parent = Main

Sub.BackgroundTransparency = 1

Sub.Position =
UDim2.new(0,100,0,50)

Sub.Size =
UDim2.new(0,300,0,20)

Sub.Font =
Enum.Font.Gotham

Sub.Text = "CYBERPUNK EXTREME"

Sub.TextSize = 13

Sub.TextColor3 =
Color3.fromRGB(150,120,220)

Sub.TextXAlignment =
Enum.TextXAlignment.Left

------------------------------------------------------
-- LEFT PANEL
------------------------------------------------------

local Left = Instance.new("Frame")
Left.Parent = Main

Left.BackgroundColor3 =
Color3.fromRGB(12,12,20)

Left.BorderSizePixel = 0

Left.Position =
UDim2.new(0,18,0,95)

Left.Size =
UDim2.new(0,150,0,250)

------------------------------------------------------
-- HOME BUTTON
------------------------------------------------------

local Home = Instance.new("TextButton")
Home.Parent = Left

Home.Size =
UDim2.new(1,-20,0,45)

Home.Position =
UDim2.new(0,10,0,12)

Home.Text = "⌂  HOME"

Home.Font =
Enum.Font.GothamBold

Home.TextSize = 16

Home.TextColor3 =
Color3.fromRGB(255,255,255)

Home.BackgroundColor3 =
Color3.fromRGB(45,25,85)

Home.BorderSizePixel = 0

------------------------------------------------------
-- INFO BUTTON
------------------------------------------------------

local Info = Home:Clone()
Info.Parent = Left

Info.Position =
UDim2.new(0,10,0,67)

Info.Text = "i  INFO"

Info.BackgroundColor3 =
Color3.fromRGB(18,18,28)

------------------------------------------------------
-- FOOTER
------------------------------------------------------

local Footer = Instance.new("Frame")
Footer.Parent = Main

Footer.BackgroundTransparency = 1

Footer.Position =
UDim2.new(0,185,1,-95)

Footer.Size =
UDim2.new(0,400,0,80)

local Dev = Instance.new("TextLabel")
Dev.Parent = Footer

Dev.BackgroundTransparency = 1

Dev.Size =
UDim2.new(1,0,0,18)

Dev.Font = Enum.Font.Gotham

Dev.Text =
"Developer : Vũ Modz"

Dev.TextSize = 14

Dev.TextColor3 =
Color3.fromRGB(220,220,255)

Dev.TextXAlignment =
Enum.TextXAlignment.Left

local Tg = Dev:Clone()
Tg.Parent = Footer

Tg.Position =
UDim2.new(0,0,0,22)

Tg.Text =
"Telegram : @hvudepzai"

local Ver = Dev:Clone()
Ver.Parent = Footer

Ver.Position =
UDim2.new(0,0,0,44)

Ver.Text =
"Build : Cyberpunk Extreme"

------------------------------------------------------
-- DRAG ANDROID
------------------------------------------------------

local Dragging = false
local DragStart
local StartPos

Main.InputBegan:Connect(function(input)

    if input.UserInputType ==
       Enum.UserInputType.Touch then

        Dragging = true
        DragStart = input.Position
        StartPos = Main.Position
    end
end)

UIS.InputChanged:Connect(function(input)

    if Dragging and
       input.UserInputType ==
       Enum.UserInputType.Touch then

        local Delta =
        input.Position - DragStart

        Main.Position =
        UDim2.new(
            StartPos.X.Scale,
            StartPos.X.Offset + Delta.X,
            StartPos.Y.Scale,
            StartPos.Y.Offset + Delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)

    if input.UserInputType ==
       Enum.UserInputType.Touch then

        Dragging = false
    end
end)

-- HÀM XỬ LÝ XUYÊN TƯỜNG --
local function ToggleWallPass()
    WallPass_Enabled = not WallPass_Enabled

    if WallPass_Enabled then
        -- BẬT XUYÊN TƯỜNG --
        if WallPass_Connection then WallPass_Connection:Disconnect() end
        WallPass_Connection = RunService.Heartbeat:Connect(function()
            if Character and RootPart then
                for _, Part in pairs(Workspace:GetDescendants()) do
                    if Part:IsA("BasePart") and Part ~= RootPart and not Part:IsAncestorOf(Character) then
                        pcall(function()
                            Part.CanCollide = false
                        end)
                    end
                end
            end
        end)
    else
        -- TẮT XUYÊN TƯỜNG --
        if WallPass_Connection then
            WallPass_Connection:Disconnect()
            WallPass_Connection = nil
        end
    end
end

print("PART 1 LOADED")
----------------------------------------------------
-- PART 2
-- HOME PANEL + INFO PANEL
----------------------------------------------------

----------------------------------------------------
-- RIGHT PANEL
----------------------------------------------------

local Right = Instance.new("Frame")
Right.Parent = Main

Right.BackgroundTransparency = 1

Right.Position =
UDim2.new(0,185,0,95)

Right.Size =
UDim2.new(0,410,0,250)

----------------------------------------------------
-- GRID BACKGROUND
----------------------------------------------------

local Grid = Instance.new("Frame")
Grid.Parent = Right

Grid.Size = UDim2.fromScale(1,1)

Grid.BackgroundColor3 =
Color3.fromRGB(10,10,18)

Grid.BorderSizePixel = 0

for i = 1,12 do

    local Line = Instance.new("Frame")
    Line.Parent = Grid

    Line.BorderSizePixel = 0

    Line.BackgroundColor3 =
    Color3.fromRGB(40,20,70)

    Line.BackgroundTransparency = .85

    Line.Size =
    UDim2.new(1,0,0,1)

    Line.Position =
    UDim2.new(
        0,
        0,
        i/12,
        0
    )
end

for i = 1,18 do

    local Line = Instance.new("Frame")
    Line.Parent = Grid

    Line.BorderSizePixel = 0

    Line.BackgroundColor3 =
    Color3.fromRGB(40,20,70)

    Line.BackgroundTransparency = .88

    Line.Size =
    UDim2.new(
        0,
        1,
        1,
        0
    )

    Line.Position =
    UDim2.new(
        i/18,
        0,
        0,
        0
    )
end

----------------------------------------------------
-- HOME PAGE
----------------------------------------------------

local HomePage = Instance.new("Frame")
HomePage.Parent = Right

HomePage.Size =
UDim2.fromScale(1,1)

HomePage.BackgroundTransparency = 1

----------------------------------------------------
-- TITLE
----------------------------------------------------

local HomeTitle = Instance.new("TextLabel")
HomeTitle.Parent = HomePage

HomeTitle.BackgroundTransparency = 1

HomeTitle.Position =
UDim2.new(0,15,0,10)

HomeTitle.Size =
UDim2.new(1,-20,0,30)

HomeTitle.Font =
Enum.Font.GothamBlack

HomeTitle.Text = "HOME"

HomeTitle.TextColor3 =
Color3.fromRGB(255,255,255)

HomeTitle.TextSize = 20

HomeTitle.TextXAlignment =
Enum.TextXAlignment.Left

----------------------------------------------------
-- STATUS
----------------------------------------------------

local StatusCard = Instance.new("Frame")
StatusCard.Parent = HomePage

StatusCard.Position =
UDim2.new(0,15,0,50)

StatusCard.Size =
UDim2.new(1,-30,0,55)

StatusCard.BackgroundColor3 =
Color3.fromRGB(15,15,25)

StatusCard.BorderSizePixel = 0

local StatusText = Instance.new("TextLabel")
StatusText.Parent = StatusCard

StatusText.BackgroundTransparency = 1

StatusText.Position =
UDim2.new(0,15,0,0)

StatusText.Size =
UDim2.new(.7,0,1,0)

StatusText.Font =
Enum.Font.GothamBold

StatusText.Text =
"STATUS : ONLINE"

StatusText.TextSize = 16

StatusText.TextColor3 =
Color3.fromRGB(120,255,160)

StatusText.TextXAlignment =
Enum.TextXAlignment.Left

----------------------------------------------------
-- WALL CARD
----------------------------------------------------

local WallCard = Instance.new("Frame")
WallCard.Parent = HomePage

WallCard.Position =
UDim2.new(0,15,0,120)

WallCard.Size =
UDim2.new(1,-30,0,90)

WallCard.BackgroundColor3 =
Color3.fromRGB(18,18,30)

WallCard.BorderSizePixel = 0

----------------------------------------------------
-- EYE ICON
----------------------------------------------------

local Eye = Instance.new("TextLabel")
Eye.Parent = WallCard

Eye.BackgroundTransparency = 1

Eye.Position =
UDim2.new(0,15,0,18)

Eye.Size =
UDim2.new(0,50,0,50)

Eye.Font =
Enum.Font.GothamBlack

Eye.Text = "◉"

Eye.TextSize = 28

Eye.TextColor3 =
Color3.fromRGB(190,120,255)

----------------------------------------------------
-- TITLE
----------------------------------------------------

local WallTitle = Instance.new("TextLabel")
WallTitle.Parent = WallCard

WallTitle.BackgroundTransparency = 1

WallTitle.Position =
UDim2.new(0,70,0,15)

WallTitle.Size =
UDim2.new(.5,0,0,24)

WallTitle.Font =
Enum.Font.GothamBold

WallTitle.Text = "XUYÊN TƯỜNG"

WallTitle.TextColor3 =
Color3.fromRGB(255,255,255)

WallTitle.TextSize = 18

WallTitle.TextXAlignment =
Enum.TextXAlignment.Left

----------------------------------------------------
-- DESC
----------------------------------------------------

local WallDesc = Instance.new("TextLabel")
WallDesc.Parent = WallCard

WallDesc.BackgroundTransparency = 1

WallDesc.Position =
UDim2.new(0,70,0,42)

WallDesc.Size =
UDim2.new(.6,0,0,20)

WallDesc.Font =
Enum.Font.Gotham

WallDesc.Text = "Feature Placeholder"

WallDesc.TextSize = 12

WallDesc.TextColor3 =
Color3.fromRGB(170,170,200)

WallDesc.TextXAlignment =
Enum.TextXAlignment.Left

----------------------------------------------------
-- TOGGLE VISUAL
----------------------------------------------------

local ToggleBG = Instance.new("Frame")
ToggleBG.Parent = WallCard

ToggleBG.Position =
UDim2.new(1,-75,.5,-12)

ToggleBG.Size =
UDim2.new(0,55,0,24)

ToggleBG.BackgroundColor3 =
Color3.fromRGB(35,35,45)

ToggleBG.BorderSizePixel = 0

local ToggleDot = Instance.new("Frame")
ToggleDot.Parent = ToggleBG

ToggleDot.Position =
UDim2.new(0,3,0,3)

ToggleDot.Size =
UDim2.new(0,18,0,18)

ToggleDot.BackgroundColor3 =
Color3.fromRGB(255,255,255)

ToggleDot.BorderSizePixel = 0

-- NÚT BẤT TẮT & KẾT NỐI CHỨC NĂNG XUYÊN TƯỜNG --
local WallToggleButton = Instance.new("TextButton")
WallToggleButton.Parent = WallCard
WallToggleButton.Size = UDim2.fromScale(1,1)
WallToggleButton.BackgroundTransparency = 1
WallToggleButton.Text = ""

-- HÀM CẬP NHẬT GIAO DIỆN KHI BẬT/TẮT --
local function UpdateWallUI()
    if WallPass_Enabled then
        -- TRẠNG THÁI BẬT --
        ToggleDot.Position = UDim2.new(1, -21, 0, 3)
        ToggleBG.BackgroundColor3 = Color3.fromRGB(80, 40, 160)
        WallDesc.Text = "Đã bật - Có thể đi xuyên vật cản"
        WallDesc.TextColor3 = Color3.fromRGB(120, 255, 160)
    else
        -- TRẠNG THÁI TẮT --
        ToggleDot.Position = UDim2.new(0, 3, 0, 3)
        ToggleBG.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
        WallDesc.Text = "Đã tắt - Va chạm bình thường"
        WallDesc.TextColor3 = Color3.fromRGB(170, 170, 200)
    end
end

-- GỌI LẦN ĐẦU ĐỂ ĐÚNG TRẠNG THÁI BAN ĐẦU --
UpdateWallUI()

-- SỰ KIỆN NHẤN NÚT --
WallToggleButton.MouseButton1Click:Connect(function()
    ToggleWallPass() -- GỌI HÀM Ở PHẦN 1 --
    UpdateWallUI()  -- CẬP NHẬT GIAO DIỆN --
end)

----------------------------------------------------
-- INFO PAGE
----------------------------------------------------

local InfoPage = Instance.new("Frame")
InfoPage.Parent = Right

InfoPage.Visible = false

InfoPage.Size =
UDim2.fromScale(1,1)

InfoPage.BackgroundTransparency = 1

----------------------------------------------------
-- INFO TITLE
----------------------------------------------------

local InfoTitle = Instance.new("TextLabel")
InfoTitle.Parent = InfoPage

InfoTitle.BackgroundTransparency = 1

InfoTitle.Position =
UDim2.new(0,15,0,10)

InfoTitle.Size =
UDim2.new(1,-20,0,30)

InfoTitle.Font =
Enum.Font.GothamBlack

InfoTitle.Text = "INFO"

InfoTitle.TextSize = 20

InfoTitle.TextColor3 =
Color3.fromRGB(255,255,255)

InfoTitle.TextXAlignment =
Enum.TextXAlignment.Left

----------------------------------------------------
-- INFO CARD
----------------------------------------------------

local InfoCard = Instance.new("Frame")
InfoCard.Parent = InfoPage

InfoCard.Position =
UDim2.new(0,15,0,55)

InfoCard.Size =
UDim2.new(1,-30,0,150)

InfoCard.BackgroundColor3 =
Color3.fromRGB(18,18,30)

InfoCard.BorderSizePixel = 0

local InfoText = Instance.new("TextLabel")
InfoText.Parent = InfoCard

InfoText.BackgroundTransparency = 1

InfoText.Position =
UDim2.new(0,15,0,15)

InfoText.Size =
UDim2.new(1,-30,1,-30)

InfoText.Font =
Enum.Font.Gotham

InfoText.TextXAlignment =
Enum.TextXAlignment.Left

InfoText.TextYAlignment = Enum.TextYAlignment.Top

InfoText.TextWrapped = true

InfoText.TextSize = 14

InfoText.TextColor3 =
Color3.fromRGB(220,220,255)

InfoText.Text =
[[Developer : Vũ Modz

Telegram : @hvudepzai

Build : Cyberpunk Extreme

Version : 2.0

Android Optimized
]]

----------------------------------------------------
-- TAB SWITCH
----------------------------------------------------

Home.MouseButton1Click:Connect(function()

    HomePage.Visible = true
    InfoPage.Visible = false

    Home.BackgroundColor3 =
    Color3.fromRGB(45,25,85)

    Info.BackgroundColor3 =
    Color3.fromRGB(18,18,28)

end)

Info.MouseButton1Click:Connect(function()

    HomePage.Visible = false
    InfoPage.Visible = true

    Info.BackgroundColor3 =
    Color3.fromRGB(45,25,85)

    Home.BackgroundColor3 =
    Color3.fromRGB(18,18,28)

end)

print("PART 2 LOADED")
----------------------------------------------------
-- PART 3
-- SCI-FI FRAME UPGRADE
----------------------------------------------------

----------------------------------------------------
-- MAIN GLASS
----------------------------------------------------

Main.BackgroundColor3 =
Color3.fromRGB(7,7,12)

local Glass = Instance.new("Frame")
Glass.Parent = Main

Glass.Size = UDim2.fromScale(1,1)

Glass.BackgroundColor3 =
Color3.fromRGB(255,255,255)

Glass.BackgroundTransparency = .96

Glass.BorderSizePixel = 0

----------------------------------------------------
-- SCI-FI CUT CORNERS
----------------------------------------------------

local function CutCorner(x,y,rot)

    local Tri = Instance.new("Frame")
    Tri.Parent = Main

    Tri.BackgroundColor3 =
    Color3.fromRGB(0,0,0)

    Tri.BorderSizePixel = 0

    Tri.Size =
    UDim2.new(0,28,0,28)

    Tri.Position =
    UDim2.new(
        x,
        0,
        y,
        0
    )

    Tri.Rotation = rot

    return Tri
end

local TL = CutCorner(0,0,45)
local TR = CutCorner(1,-1,135)
local BL = CutCorner(0,1,-45)
local BR = CutCorner(1,-1,-135)

TR.AnchorPoint = Vector2.new(1,0)
BL.AnchorPoint = Vector2.new(0,1)
BR.AnchorPoint = Vector2.new(1,1)

----------------------------------------------------
-- INNER BORDER
----------------------------------------------------

local BorderTop = Instance.new("Frame")
BorderTop.Parent = Main

BorderTop.BackgroundColor3 =
Color3.fromRGB(170,90,255)

BorderTop.BorderSizePixel = 0

BorderTop.Position =
UDim2.new(0,18,0,0)

BorderTop.Size =
UDim2.new(1,-36,0,1)

local BorderBottom = BorderTop:Clone()
BorderBottom.Parent = Main
BorderBottom.Position =
UDim2.new(0,18,1,-1)

local BorderLeft = Instance.new("Frame")
BorderLeft.Parent = Main

BorderLeft.BackgroundColor3 =
Color3.fromRGB(170,90,255)

BorderLeft.BorderSizePixel = 0

BorderLeft.Position =
UDim2.new(0,0,0,18)

BorderLeft.Size =
UDim2.new(0,1,1,-36)

local BorderRight = BorderLeft:Clone()
BorderRight.Parent = Main

BorderRight.Position =
UDim2.new(1,-1,0,18)

----------------------------------------------------
-- HEADER LINE
----------------------------------------------------

local HeaderLine = Instance.new("Frame")
HeaderLine.Parent = Main

HeaderLine.BackgroundColor3 =
Color3.fromRGB(120,60,255)

HeaderLine.BorderSizePixel = 0

HeaderLine.Position =
UDim2.new(0,18,0,78)

HeaderLine.Size =
UDim2.new(1,-36,0,1)

----------------------------------------------------
-- CLOSE BUTTON
----------------------------------------------------

local Close = Instance.new("TextButton")
Close.Parent = Main

Close.AnchorPoint =
Vector2.new(1,0)

Close.Position =
UDim2.new(1,-18,0,18)

Close.Size =
UDim2.new(0,34,0,34)

Close.Text = "×"

Close.Font =
Enum.Font.GothamBlack

Close.TextSize = 24

Close.TextColor3 =
Color3.fromRGB(255,255,255)

Close.BackgroundColor3 =
Color3.fromRGB(35,20,60)

Close.BorderSizePixel = 0

----------------------------------------------------
-- MINI LOGO
----------------------------------------------------

local MiniLogo = Instance.new("Frame")
MiniLogo.Parent = Gui

MiniLogo.Visible = false

MiniLogo.AnchorPoint =
Vector2.new(.5,.5)

MiniLogo.Position =
UDim2.new(.5,0,.5,0)

MiniLogo.Size =
UDim2.new(0,70,0,70)

MiniLogo.BackgroundColor3 =
Color3.fromRGB(12,12,20)

MiniLogo.BorderSizePixel = 0

local MiniCorner =
Instance.new("UICorner")

MiniCorner.CornerRadius =
UDim.new(1,0)

MiniCorner.Parent = MiniLogo

local MiniStroke =
Instance.new("UIStroke")

MiniStroke.Parent = MiniLogo

MiniStroke.Color =
Color3.fromRGB(180,80,255)

MiniStroke.Thickness = 2

local MiniText = Instance.new("TextLabel")
MiniText.Parent = MiniLogo

MiniText.Size =
UDim2.fromScale(1,1)

MiniText.BackgroundTransparency = 1

MiniText.Text = "V"

MiniText.Font =
Enum.Font.GothamBlack

MiniText.TextSize = 36

MiniText.TextColor3 =
Color3.fromRGB(255,255,255)

----------------------------------------------------
-- CLOSE ACTION
----------------------------------------------------

Close.MouseButton1Click:Connect(function()

    Main.Visible = false

    MiniLogo.Visible = true

end)

----------------------------------------------------
-- RESTORE ACTION
----------------------------------------------------

MiniLogo.InputBegan:Connect(function(input)

    if input.UserInputType ==
       Enum.UserInputType.Touch then

        Main.Visible = true

        MiniLogo.Visible = false
    end

end)

----------------------------------------------------
-- MINI DRAG
----------------------------------------------------

local MiniDrag = false
local MiniStart
local MiniPos

MiniLogo.InputBegan:Connect(function(input)

    if input.UserInputType ==
       Enum.UserInputType.Touch then

        MiniDrag = true

        MiniStart =
        input.Position

        MiniPos =
        MiniLogo.Position

    end
end)

UIS.InputChanged:Connect(function(input)

    if MiniDrag and
       input.UserInputType ==
       Enum.UserInputType.Touch then

        local Delta =
        input.Position - MiniStart

        MiniLogo.Position =
        UDim2.new(
            MiniPos.X.Scale,
            MiniPos.X.Offset + Delta.X,
            MiniPos.Y.Scale,
            MiniPos.Y.Offset + Delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)

    if input.UserInputType ==
       Enum.UserInputType.Touch then

        MiniDrag = false
    end
end)

----------------------------------------------------
-- LOGO PULSE
----------------------------------------------------

spawn(function()

    while true do

        TweenService:Create(
            LogoStroke,
            TweenInfo.new(
                1.2,
                Enum.EasingStyle.Sine,
                Enum.EasingDirection.InOut
            ),
            {
                Thickness = 4
            }
        ):Play()

        wait(1.2)

        TweenService:Create(
            LogoStroke,
            TweenInfo.new(
                1.2,
                Enum.EasingStyle.Sine,
                Enum.EasingDirection.InOut
            ),
            {
                Thickness = 2
            }
        ):Play()

        wait(1.2)

    end

end)

----------------------------------------------------
-- MINI GLOW
----------------------------------------------------

spawn(function()

    while true do

        TweenService:Create(
            MiniStroke,
            TweenInfo.new(1),
            {
                Thickness = 5
            }
        ):Play()

        wait(1)

        TweenService:Create(
            MiniStroke,
            TweenInfo.new(1),
            {
                Thickness = 2
            }
        ):Play()

        wait(1)

    end

end)

print("PART 3 LOADED")
----------------------------------------------------
-- PART 4
-- ELECTRIC FX + SCANLINE + PARTICLES
----------------------------------------------------

----------------------------------------------------
-- ELECTRIC CONTAINER
----------------------------------------------------

local FX = Instance.new("Folder")
FX.Name = "CyberFX"
FX.Parent = Main

----------------------------------------------------
-- ELECTRIC LINE FUNCTION
----------------------------------------------------

local function CreateElectric()

    local Line = Instance.new("Frame")
    Line.Parent = FX

    Line.BorderSizePixel = 0

    Line.BackgroundColor3 =
    Color3.fromRGB(200,120,255)

    Line.Size =
    UDim2.new(0,40,0,2)

    return Line

end

----------------------------------------------------
-- TOP ELECTRIC
----------------------------------------------------

spawn(function()

    while true do

        local E = CreateElectric()

        E.Position =
        UDim2.new(
            0,
            -50,
            0,
            8
        )

        TweenService:Create(
            E,
            TweenInfo.new(
                1.4,
                Enum.EasingStyle.Linear
            ),
            {
                Position =
                UDim2.new(
                    1,
                    50,
                    0,
                    8
                )
            }
        ):Play()

        game.Debris:AddItem(E,1.5)

        wait(.18)

    end

end)

----------------------------------------------------
-- BOTTOM ELECTRIC
----------------------------------------------------

spawn(function()

    while true do

        local E = CreateElectric()

        E.Position =
        UDim2.new(
            1,
            50,
            1,
            -8
        )

        TweenService:Create(
            E,
            TweenInfo.new(
                1.6,
                Enum.EasingStyle.Linear
            ),
            {
                Position =
                UDim2.new(
                    0,
                    -50,
                    1,
                    -8
                )
            }
        ):Play()

        game.Debris:AddItem(E,1.6)

        wait(.22)

    end

end)

----------------------------------------------------
-- LEFT ELECTRIC
----------------------------------------------------

spawn(function()

    while true do

        local E = Instance.new("Frame")

        E.Parent = FX

        E.BorderSizePixel = 0

        E.BackgroundColor3 =
        Color3.fromRGB(180,90,255)

        E.Size =
        UDim2.new(
            0,
            2,
            0,
            35
        )

        E.Position =
        UDim2.new(
            0,
            8,
            1,
            50
        )

        TweenService:Create(
            E,
            TweenInfo.new(1.3),
            {
                Position =
                UDim2.new(
                    0,
                    8,
                    0,
                    -50
                )
            }
        ):Play()

        game.Debris:AddItem(E,1.3)

        wait(.25)

    end

end)

----------------------------------------------------
-- RIGHT ELECTRIC
----------------------------------------------------

spawn(function()

    while true do

        local E = Instance.new("Frame")

        E.Parent = FX

        E.BorderSizePixel = 0

        E.BackgroundColor3 =
        Color3.fromRGB(180,90,255)

        E.Size =
        UDim2.new(
            0,
            2,
            0,
            35
        )

        E.Position =
        UDim2.new(
            1,
            -8,
            0,
            -50
        )

        TweenService:Create(
            E,
            TweenInfo.new(1.5),
            {
                Position =
                UDim2.new(
                    1,
                    -8,
                    1,
                    50
                )
            }
        ):Play()

        game.Debris:AddItem(E,1.5)

        wait(.27)

    end

end)

----------------------------------------------------
-- SCANLINE
----------------------------------------------------

local Scan = Instance.new("Frame")
Scan.Parent = Main

Scan.BackgroundColor3 =
Color3.fromRGB(255,255,255)

Scan.BackgroundTransparency = .92

Scan.BorderSizePixel = 0

Scan.Size =
UDim2.new(
    1,
    0,
    0,
    2
)

spawn(function()

    while true do

        Scan.Position =
        UDim2.new(
            0,
            0,
            0,
            -5
        )

        TweenService:Create(
            Scan,
            TweenInfo.new(
                3,
                Enum.EasingStyle.Linear
            ),
            {
                Position =
                UDim2.new(
                    0,
                    0,
                    1,
                    5
                )
            }
        ):Play()

        wait(3)

    end

end)

----------------------------------------------------
-- PARTICLES
----------------------------------------------------

local ParticleFolder =
Instance.new("Folder")

ParticleFolder.Parent = Main

----------------------------------------------------
-- CREATE DATA PARTICLE
----------------------------------------------------

local function CreateParticle()

    local P = Instance.new("Frame")

    P.Parent =
    ParticleFolder

    P.BorderSizePixel = 0

    P.BackgroundColor3 =
    Color3.fromRGB(
        180,
        120,
        255
    )

    local Size =
    math.random(2,5)

    P.Size =
    UDim2.new(
        0,
        Size,
        0,
        Size
    )

    P.Position =
    UDim2.new(
        math.random(),
        0,
        1,
        20
    )

    return P

end

----------------------------------------------------
-- PARTICLE LOOP
----------------------------------------------------

spawn(function()

    while true do

        local P =
        CreateParticle()

        TweenService:Create(
            P,
            TweenInfo.new(
                math.random(3,6),
                Enum.EasingStyle.Linear
            ),
            {
                Position =
                UDim2.new(
                    math.random(),
                    0,
                    0,
                    -20
                ),

                BackgroundTransparency = 1
            }
        ):Play()

        game.Debris:AddItem(P,6)

        wait(.1)

    end

end)

----------------------------------------------------
-- HEADER PULSE
----------------------------------------------------

spawn(function()

    while true do

        TweenService:Create(
            Title,
            TweenInfo.new(1),
            {
                TextTransparency = .25
            }
        ):Play()

        wait(1)

        TweenService:Create(
            Title,
            TweenInfo.new(1),
            {
                TextTransparency = 0
            }
        ):Play()

        wait(1)

    end

end)

----------------------------------------------------
-- SUBTITLE GLOW
----------------------------------------------------

spawn(function()

    while true do

        Sub.TextColor3 =
        Color3.fromRGB(
            200,
            120,
            255
        )

        wait(.8)

        Sub.TextColor3 =
        Color3.fromRGB(
            120,
            80,
            200
        )

        wait(.8)

    end

end)

print("PART 4 LOADED")
----------------------------------------------------
-- PART 5
-- CYBERPUNK HOME REDESIGN
----------------------------------------------------

----------------------------------------------------
-- REMOVE OLD FOOTER
----------------------------------------------------

pcall(function()
    Footer.Visible = false
end)

----------------------------------------------------
-- HUD PANEL
----------------------------------------------------

local HudPanel = Instance.new("Frame")
HudPanel.Parent = HomePage

HudPanel.Position =
UDim2.new(0,15,0,50)

HudPanel.Size =
UDim2.new(1,-30,0,175)

HudPanel.BackgroundColor3 =
Color3.fromRGB(12,12,20)

HudPanel.BorderSizePixel = 0

----------------------------------------------------
-- INNER GLOW
----------------------------------------------------

local HudStroke = Instance.new("UIStroke")
HudStroke.Parent = HudPanel

HudStroke.Color =
Color3.fromRGB(120,50,255)

HudStroke.Thickness = 1

HudStroke.Transparency = .35

----------------------------------------------------
-- HEADER TEXT
----------------------------------------------------

local HudTitle = Instance.new("TextLabel")
HudTitle.Parent = HudPanel

HudTitle.BackgroundTransparency = 1

HudTitle.Position =
UDim2.new(0,15,0,12)

HudTitle.Size =
UDim2.new(1,-20,0,25)

HudTitle.Font =
Enum.Font.GothamBold

HudTitle.Text = "MODULES"

HudTitle.TextColor3 =
Color3.fromRGB(230,230,255)

HudTitle.TextSize = 18

HudTitle.TextXAlignment =
Enum.TextXAlignment.Left

----------------------------------------------------
-- WALL CARD
----------------------------------------------------

WallCard.Parent = HudPanel

WallCard.Position =
UDim2.new(0,15,0,50)

WallCard.Size =
UDim2.new(1,-30,0,85)

WallCard.BackgroundColor3 =
Color3.fromRGB(18,18,28)

----------------------------------------------------
-- WALL STROKE
----------------------------------------------------

local WallStroke =
Instance.new("UIStroke")

WallStroke.Parent = WallCard

WallStroke.Color =
Color3.fromRGB(120,60,255)

WallStroke.Thickness = 1

WallStroke.Transparency = .5

----------------------------------------------------
-- STATUS BADGE
----------------------------------------------------

local Badge = Instance.new("TextLabel")
Badge.Parent = WallCard

Badge.AnchorPoint =
Vector2.new(1,0)

Badge.Position =
UDim2.new(1,-15,0,12)

Badge.Size =
UDim2.new(0,55,0,18)

Badge.BackgroundColor3 =
Color3.fromRGB(25,80,40)

Badge.BorderSizePixel = 0

Badge.Font =
Enum.Font.GothamBold

Badge.Text = "READY"

Badge.TextSize = 10

Badge.TextColor3 =
Color3.fromRGB(255,255,255)

----------------------------------------------------
-- ICON REWORK
----------------------------------------------------

Eye.Text = "◉"

Eye.TextColor3 =
Color3.fromRGB(
    170,
    100,
    255
)

Eye.TextSize = 32

----------------------------------------------------
-- TOGGLE REWORK
----------------------------------------------------

ToggleBG.Size =
UDim2.new(
    0,
    60,
    0,
    26
)

ToggleBG.BackgroundColor3 =
Color3.fromRGB(
    30,
    30,
    45
)

ToggleDot.Size =
UDim2.new(
    0,
    20,
    0,
    20
)

----------------------------------------------------
-- INFO REDESIGN
----------------------------------------------------

InfoCard.Size =
UDim2.new(
    1,
    -30,
    0,
    185
)

InfoCard.BackgroundColor3 =
Color3.fromRGB(
    12,
    12,
    20
)

local InfoStroke =
Instance.new("UIStroke")

InfoStroke.Parent = InfoCard

InfoStroke.Color =
Color3.fromRGB(
    120,
    60,
    255
)

InfoStroke.Transparency = .4

----------------------------------------------------
-- INFO HUD TITLE
----------------------------------------------------

local InfoHeader =
Instance.new("TextLabel")

InfoHeader.Parent = InfoCard

InfoHeader.BackgroundTransparency = 1

InfoHeader.Position = UDim2.new(
    0,
    15,
    0,
    10
)

InfoHeader.Size =
UDim2.new(
    1,
    -20,
    0,
    25
)

InfoHeader.Font =
Enum.Font.GothamBold

InfoHeader.Text = "SYSTEM INFORMATION"

InfoHeader.TextSize = 17

InfoHeader.TextColor3 =
Color3.fromRGB(
    255,
    255,
    255
)

InfoHeader.TextXAlignment = Enum.TextXAlignment.Left

----------------------------------------------------
-- TELEGRAM
----------------------------------------------------

local TgCard =
Instance.new("Frame")

TgCard.Parent = InfoCard

TgCard.Position =
UDim2.new(
    0,
    15,
    0,
    45
)

TgCard.Size =
UDim2.new(
    1,
    -30,
    0,
    30
)

TgCard.BackgroundColor3 =
Color3.fromRGB(
    18,
    18,
    28
)

TgCard.BorderSizePixel = 0

local TgText =
Instance.new("TextLabel")

TgText.Parent = TgCard

TgText.BackgroundTransparency = 1

TgText.Size = UDim2.fromScale(
    1,
    1
)

TgText.Font =
Enum.Font.Gotham

TgText.Text =
"Telegram : @hvudepzai"

TgText.TextColor3 =
Color3.fromRGB(
    220,
    220,
    255
)

TgText.TextSize = 13

----------------------------------------------------
-- DEV
----------------------------------------------------

local DevCard =
TgCard:Clone()

DevCard.Parent =
InfoCard

DevCard.Position =
UDim2.new(
    0,
    15,
    0,
    82
)

DevCard.Text = ""

local DevLabel =
TgText:Clone()

DevLabel.Parent =
DevCard

DevLabel.Text =
"Developer : Vũ Modz"

----------------------------------------------------
-- VERSION
----------------------------------------------------

local VersionCard =
TgCard:Clone()

VersionCard.Parent =
InfoCard

VersionCard.Position =
UDim2.new(
    0,
    15,
    0,
    119
)

local VersionLabel =
TgText:Clone()

VersionLabel.Parent = VersionCard

VersionLabel.Text =
"Version : 2.0"

----------------------------------------------------
-- BUILD
----------------------------------------------------

local BuildCard =
TgCard:Clone()

BuildCard.Parent =
InfoCard

BuildCard.Position =
UDim2.new(
    0,
    15,
    0,
    156
)

local BuildLabel =
TgText:Clone()

BuildLabel.Parent =
BuildCard

BuildLabel.Text =
"Build : Cyberpunk Extreme"

----------------------------------------------------
-- HOME BUTTON STYLE
----------------------------------------------------

Home.Text = "⌂"

Home.TextSize = 22

Home.Size =
UDim2.new(
    1,
    -20,
    0,
    52
)

----------------------------------------------------
-- INFO BUTTON STYLE
----------------------------------------------------

Info.Text = "i"

Info.TextSize = 22

Info.Size =
UDim2.new(
    1,
    -20,
    0,
    52
)

Info.Position =
UDim2.new(
    0,
    10,
    0,
    74
)

----------------------------------------------------
-- SIDEBAR TITLE
----------------------------------------------------

local SideTitle =
Instance.new("TextLabel")

SideTitle.Parent =
Left

SideTitle.BackgroundTransparency = 1

SideTitle.Position =
UDim2.new(
    0,
    10,
    1,
    -40
)

SideTitle.Size =
UDim2.new(
    1,
    -20,
    0,
    20
)

SideTitle.Font =
Enum.Font.Gotham

SideTitle.Text = "HUD"

SideTitle.TextColor3 =
Color3.fromRGB(
    140,
    120,
    220
)

SideTitle.TextSize = 11

print("PART 5 LOADED")
----------------------------------------------------
-- PART 6
-- CYBERPUNK EXTREME VISUALS
----------------------------------------------------

----------------------------------------------------
-- LOGO HOLOGRAM
----------------------------------------------------

local Holo1 = LogoText:Clone()
Holo1.Parent = LogoCircle

Holo1.TextColor3 =
Color3.fromRGB(120,255,255)

Holo1.Position =
UDim2.new(0,-2,0,0)

Holo1.TextTransparency = .75

local Holo2 = LogoText:Clone()
Holo2.Parent = LogoCircle

Holo2.TextColor3 =
Color3.fromRGB(255,120,255)

Holo2.Position =
UDim2.new(0,2,0,0)

Holo2.TextTransparency = .75

spawn(function()

    while true do

        Holo1.Visible = true
        wait(.05)

        Holo1.Visible = false
        wait(.03)

        Holo1.Visible = true
        wait(.07)

    end

end)

spawn(function()

    while true do

        Holo2.Visible = true
        wait(.04)

        Holo2.Visible = false
        wait(.06)

        Holo2.Visible = true
        wait(.04)

    end

end)

----------------------------------------------------
-- DATA DOTS
----------------------------------------------------

local DotFolder =
Instance.new("Folder")

DotFolder.Parent = Main

local function SpawnDot()

    local Dot =
    Instance.new("Frame")

    Dot.Parent =
    DotFolder

    Dot.Size =
    UDim2.new(
        0,
        2,
        0,
        2
    )

    Dot.BorderSizePixel = 0

    Dot.BackgroundColor3 =
    Color3.fromRGB(
        170,
        100,
        255
    )

    Dot.Position =
    UDim2.new(
        math.random(),
        0,
        math.random(),
        0
    )

    TweenService:Create(
        Dot,
        TweenInfo.new(
            math.random(2,5)
        ),
        {
            BackgroundTransparency = 1
        }
    ):Play()

    game.Debris:AddItem(
        Dot,
        5
    )

end

spawn(function()

    while true do

        SpawnDot()

        wait(.05)

    end

end)

----------------------------------------------------
-- ELECTRIC BORDER V3
----------------------------------------------------

local ElectricFolder =
Instance.new("Folder")

ElectricFolder.Parent = Main

local function Spark()

    local S =
    Instance.new("Frame")

    S.Parent =
    ElectricFolder

    S.BorderSizePixel = 0

    S.BackgroundColor3 =
    Color3.fromRGB(
        220,
        180,
        255
    )

    local Side =
    math.random(1,4)

    if Side == 1 then

        S.Size =
        UDim2.new(
            0,
            35,
            0,
            2
        )

        S.Position =
        UDim2.new(
            math.random(),
            0,
            0,
            0
        )

    elseif Side == 2 then

        S.Size =
        UDim2.new(
            0,
            35,
            0,
            2
        )

        S.Position =
        UDim2.new(
            math.random(),
            0,
            1,
            -2
        )

    elseif Side == 3 then

        S.Size =
        UDim2.new(
            0,
            2,
            0,
            35
        )

        S.Position =
        UDim2.new(
            0,
            0,
            math.random(),
            0
        )

    else

        S.Size =
        UDim2.new(
            0,
            2,
            0,
            35
        )

        S.Position =
        UDim2.new(
            1,
            -2,
            math.random(),
            0
        )

    end

    TweenService:Create(
        S,
        TweenInfo.new(.25),
        {
            BackgroundTransparency = 1
        }
    ):Play()

    game.Debris:AddItem(
        S,
        .3
    )

end

spawn(function()

    while true do

        Spark()

        wait(.07)

    end

end)

----------------------------------------------------
-- GLASS OVERLAY
----------------------------------------------------

local GlassOverlay =
Instance.new("Frame")

GlassOverlay.Parent =
Main

GlassOverlay.ZIndex = 2

GlassOverlay.Size =
UDim2.fromScale(1,1)

GlassOverlay.BackgroundColor3 =
Color3.fromRGB(
    255,
    255,
    255
)

GlassOverlay.BackgroundTransparency =
.985

GlassOverlay.BorderSizePixel = 0

----------------------------------------------------
-- CYBER LINES
----------------------------------------------------

for i = 1,8 do

    local Line =
    Instance.new("Frame")

    Line.Parent =
    Main

    Line.BorderSizePixel = 0

    Line.BackgroundColor3 =
    Color3.fromRGB(
        120,
        60,
        255
    )

    Line.BackgroundTransparency =
    .92

    Line.Size =
    UDim2.new(
        1,
        0,
        0,
        1
    )

    Line.Position =
    UDim2.new(
        0,
        0,
        i/8,
        0
    )

end

----------------------------------------------------
-- HEADER GLOW
----------------------------------------------------

spawn(function()

    while true do

        Title.TextColor3 =
        Color3.fromRGB(
            255,
            255,
            255
        )

        wait(.5)

        Title.TextColor3 =
        Color3.fromRGB(
            200,
            160,
            255
        )

        wait(.5)

    end

end)

----------------------------------------------------
-- HOME GLOW
----------------------------------------------------

spawn(function()

    while true do

        Home.BackgroundColor3 =
        Color3.fromRGB(
            60,
            35,
            120
        )

        wait(.8)

        Home.BackgroundColor3 =
        Color3.fromRGB(
            45,
            25,
            85
        )

        wait(.8)

    end

end)

----------------------------------------------------
-- MINI LOGO IMPROVE
----------------------------------------------------

local MiniGlow =
Instance.new("UIStroke")

MiniGlow.Parent =
MiniLogo

MiniGlow.Color =
Color3.fromRGB(
    180,
    100,
    255
)

MiniGlow.Thickness = 4

MiniGlow.Transparency = .6

----------------------------------------------------
-- FOOTER HUD
----------------------------------------------------

local FooterHUD =
Instance.new("TextLabel")

FooterHUD.Parent =
Main

FooterHUD.BackgroundTransparency = 1

FooterHUD.Position =
UDim2.new(
    0,
    18,
    1,
    -22
)

FooterHUD.Size =
UDim2.new(
    1,
    -36,
    0,
    16
)

FooterHUD.Font =
Enum.Font.Code

FooterHUD.Text =
"VŨ MODZ // CYBERPUNK EXTREME // @hvudepzai"

FooterHUD.TextSize = 11

FooterHUD.TextColor3 =
Color3.fromRGB(
    130,
    110,
    220
)

FooterHUD.TextXAlignment = Enum.TextXAlignment.Left

print("PART 6 LOADED")


