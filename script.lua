-- [[ MODIFIED VERSION ]] --
-- Keek AP Spam GUI

local Players          = game:GetService("Players")
local HttpService      = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local RunService       = game:GetService("RunService")
local TweenService     = game:GetService("TweenService")
local TeleportService  = game:GetService("TeleportService")

-- Anti rerun
if game:FindFirstChild("dejavu") then return end
local Guard = Instance.new("IntValue")
Guard.Name = "dejavu"
Guard.Value = 2035486653
Guard.Parent = game

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "keek ap spam"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = PlayerGui

-- Main Frame
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0,240,0,40)
MainFrame.Position = UDim2.new(0.5,-120,0.5,-100)
MainFrame.BackgroundColor3 = Color3.fromRGB(200,0,0)
MainFrame.ClipsDescendants = true
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0,10)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(255,255,255)
MainStroke.Thickness = 2
MainStroke.Parent = MainFrame

-- Header
local HeaderButton = Instance.new("TextButton")
HeaderButton.Size = UDim2.new(1,0,0,40)
HeaderButton.BackgroundColor3 = Color3.fromRGB(180,0,0)
HeaderButton.Text = ""
HeaderButton.Parent = MainFrame

local HeaderCorner = Instance.new("UICorner")
HeaderCorner.CornerRadius = UDim.new(0,10)
HeaderCorner.Parent = HeaderButton

local HeaderStroke = Instance.new("UIStroke")
HeaderStroke.Color = Color3.fromRGB(255,255,255)
HeaderStroke.Thickness = 2
HeaderStroke.Parent = HeaderButton

-- Title
local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(0.6,0,0.6,0)
TitleLabel.Position = UDim2.new(0,8,0,4)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "KEEK AP SPAM"
TitleLabel.Font = Enum.Font.GothamBlack
TitleLabel.TextSize = 14
TitleLabel.TextColor3 = Color3.fromRGB(255,255,255)
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = HeaderButton

-- Subtitle
local SubtitleLabel = Instance.new("TextLabel")
SubtitleLabel.Size = UDim2.new(0.8,0,0.4,0)
SubtitleLabel.Position = UDim2.new(0,8,0,22)
SubtitleLabel.BackgroundTransparency = 1
SubtitleLabel.Text = "PLAYER SPAMMER"
SubtitleLabel.Font = Enum.Font.Gotham
SubtitleLabel.TextSize = 9
SubtitleLabel.TextColor3 = Color3.fromRGB(255,255,255)
SubtitleLabel.TextXAlignment = Enum.TextXAlignment.Left
SubtitleLabel.Parent = HeaderButton

-- Content
local ContentFrame = Instance.new("Frame")
ContentFrame.Size = UDim2.new(1,-12,1,-50)
ContentFrame.Position = UDim2.new(0,6,0,45)
ContentFrame.BackgroundTransparency = 1
ContentFrame.Parent = MainFrame

local SectionLabel = Instance.new("TextLabel")
SectionLabel.Size = UDim2.new(1,0,0,22)
SectionLabel.BackgroundTransparency = 1
SectionLabel.Text = "SELECT PLAYER"
SectionLabel.Font = Enum.Font.GothamMedium
SectionLabel.TextSize = 11
SectionLabel.TextColor3 = Color3.fromRGB(255,255,255)
SectionLabel.TextXAlignment = Enum.TextXAlignment.Left
SectionLabel.Parent = ContentFrame

-- List container
local ListContainer = Instance.new("Frame")
ListContainer.Size = UDim2.new(1,0,1,-27)
ListContainer.Position = UDim2.new(0,0,0,27)
ListContainer.BackgroundColor3 = Color3.fromRGB(170,0,0)
ListContainer.Parent = ContentFrame

local ListCorner = Instance.new("UICorner")
ListCorner.CornerRadius = UDim.new(0,8)
ListCorner.Parent = ListContainer

local ListStroke = Instance.new("UIStroke")
ListStroke.Color = Color3.fromRGB(255,255,255)
ListStroke.Thickness = 2
ListStroke.Parent = ListContainer

-- Scroll
local PlayerScroll = Instance.new("ScrollingFrame")
PlayerScroll.Size = UDim2.new(1,-4,1,-4)
PlayerScroll.Position = UDim2.new(0,2,0,2)
PlayerScroll.BackgroundTransparency = 1
PlayerScroll.ScrollBarThickness = 3
PlayerScroll.Parent = ListContainer

local ScrollLayout = Instance.new("UIListLayout")
ScrollLayout.Padding = UDim.new(0,6)
ScrollLayout.Parent = PlayerScroll

-- Drag system
local dragging=false
local dragStart
local frameStart

HeaderButton.MouseButton1Down:Connect(function(x,y)
dragging=true
dragStart=Vector2.new(x,y)
frameStart=MainFrame.Position
end)

UserInputService.InputEnded:Connect(function(input)
if input.UserInputType==Enum.UserInputType.MouseButton1 then
dragging=false
end
end)

RunService.Heartbeat:Connect(function()
if dragging then
local delta=UserInputService:GetMouseLocation()-dragStart
MainFrame.Position=UDim2.new(
frameStart.X.Scale,
frameStart.X.Offset+delta.X,
frameStart.Y.Scale,
frameStart.Y.Offset+delta.Y
)
end
end)

-- Expand toggle
local EXPANDED=false
local SIZE_SMALL=UDim2.new(0,240,0,40)
local SIZE_LARGE=UDim2.new(0,240,0,70)

HeaderButton.MouseButton1Click:Connect(function()
EXPANDED=not EXPANDED
TweenService:Create(MainFrame,TweenInfo.new(0.25),{
Size=EXPANDED and SIZE_LARGE or SIZE_SMALL
}):Play()
end)

-- Player button
local function createPlayerButton(player)

local Btn=Instance.new("TextButton")
Btn.Name=player.Name
Btn.Size=UDim2.new(1,0,0,28)
Btn.BackgroundColor3=Color3.fromRGB(150,0,0)
Btn.Text=player.Name
Btn.Font=Enum.Font.GothamMedium
Btn.TextSize=11
Btn.TextColor3=Color3.fromRGB(255,255,255)
Btn.Parent=PlayerScroll

local BtnCorner=Instance.new("UICorner")
BtnCorner.CornerRadius=UDim.new(0,6)
BtnCorner.Parent=Btn

local BtnStroke=Instance.new("UIStroke")
BtnStroke.Color=Color3.fromRGB(255,255,255)
BtnStroke.Thickness=1.5
BtnStroke.Parent=Btn

Btn.MouseButton1Click:Connect(function()
print("[Keek AP Spam] Target:",player.Name)
end)

end

local function refreshPlayerList()
for _,child in ipairs(PlayerScroll:GetChildren()) do
if child:IsA("TextButton") then
child:Destroy()
end
end

for _,player in ipairs(Players:GetPlayers()) do
if player~=LocalPlayer then
createPlayerButton(player)
end
end
end

refreshPlayerList()

Players.PlayerAdded:Connect(function(player)
if player~=LocalPlayer then
createPlayerButton(player)
end
end)

Players.PlayerRemoving:Connect(function(player)
local btn=PlayerScroll:FindFirstChild(player.Name)
if btn then btn:Destroy() end
end)

MainFrame.Size=SIZE_SMALL
