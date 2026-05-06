-- [[ DOUBLE JUMP V1 - FULL HAITAY EDITION ]] --
local LP = game:GetService("Players").LocalPlayer 
local RS = game:GetService("RunService") 
local TS = game:GetService("TweenService") 
local Lighting = game:GetService("Lighting") 
local UIS = game:GetService("UserInputService") 

-- Thiết lập mặc định
local Settings = { 
    Enabled = false, 
    JumpPower = 50, 
    HasDoubleJumped = false, 
    CanJumpAgain = false, 
    HoldLock = false 
} 

-- Dọn dẹp script cũ nếu đang chạy
pcall(function() 
    if LP.PlayerGui:FindFirstChild("HT_Visual_Final") then 
        LP.PlayerGui.HT_Visual_Final:Destroy() 
    end 
    if Lighting:FindFirstChild("HT_Blur_Final") then 
        Lighting.HT_Blur_Final:Destroy() 
    end 
end) 

-- Tạo ScreenGui chính
local Gui = Instance.new("ScreenGui") 
Gui.Name = "HT_Visual_Final"
Gui.ResetOnSpawn = false 
Gui.DisplayOrder = 2147483647 -- Đè lên tất cả các loại thông báo của Roblox
Gui.IgnoreGuiInset = true     -- Hiện tràn qua cả thanh công cụ phía trên
Gui.Parent = LP:WaitForChild("PlayerGui") 

-- Bảng màu RGB xoay vòng
local ColorSeq = ColorSequence.new({ 
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)), 
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 255, 0)), 
    ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 255)) 
}) 

-- Khung viền RGB bên ngoài
local RGBWall = Instance.new("Frame", Gui) 
RGBWall.Size = UDim2.new(0, 160, 0, 175)
RGBWall.Position = UDim2.new(0.5, -80, 0.4, 0)
RGBWall.BorderSizePixel = 0
RGBWall.Visible = false 
Instance.new("UICorner", RGBWall).CornerRadius = UDim.new(0, 9) 
local RGBGrad = Instance.new("UIGradient", RGBWall)
RGBGrad.Color = ColorSeq 

-- Khung nền đen bên trong
local Main = Instance.new("Frame", RGBWall) 
Main.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
Main.Position = UDim2.new(0, 2, 0, 2)
Main.Size = UDim2.new(1, -4, 1, -4)
Main.BorderSizePixel = 0 
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 8) 
RGBWall.Active = true
RGBWall.Draggable = true 

-- Thanh tiêu đề phía trên
local TopRGB = Instance.new("Frame", Main) 
TopRGB.Size = UDim2.new(0, 144, 0, 24)
TopRGB.Position = UDim2.new(0.5, -72, 0, -25)
TopRGB.BorderSizePixel = 0 
Instance.new("UICorner", TopRGB).CornerRadius = UDim.new(0, 6) 
local TGrad = Instance.new("UIGradient", TopRGB)
TGrad.Color = ColorSeq 

local TBar = Instance.new("Frame", TopRGB)
TBar.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
TBar.Position = UDim2.new(0, 2, 0, 2)
TBar.Size = UDim2.new(0, 140, 0, 20)
TBar.BorderSizePixel = 0 
Instance.new("UICorner", TBar).CornerRadius = UDim.new(0, 5) 

local Title = Instance.new("TextLabel", TBar)
Title.Size = UDim2.new(1, 0, 1, 0)
Title.BackgroundTransparency = 1 
Title.Font = Enum.Font.GothamBold
Title.Text = "DOUBLE JUMP V1"
Title.TextSize = 11 
Title.TextColor3 = Color3.fromRGB(255, 255, 255) 
local TitleRGB = Instance.new("UIGradient", Title)
TitleRGB.Color = ColorSeq 

-- Tên tác giả (Auth)
local AuthF = Instance.new("Frame", Main)
AuthF.Size = UDim2.new(0, 100, 0, 20)
AuthF.Position = UDim2.new(0.5, -50, 0.12, 0)
AuthF.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
AuthF.BorderSizePixel = 0 
Instance.new("UICorner", AuthF).CornerRadius = UDim.new(0, 10) 
local AuthStroke = Instance.new("UIStroke", AuthF)
AuthStroke.Color = Color3.fromRGB(255, 215, 0) 

local Author = Instance.new("TextLabel", AuthF)
Author.Size = UDim2.new(1, 0, 1, 0)
Author.BackgroundTransparency = 1 
Author.Font = Enum.Font.GothamBold
Author.Text = "by:haitay"
Author.TextColor3 = Color3.fromRGB(0, 180, 255)
Author.TextSize = 11 

-- Nút bấm Bật/Tắt
local BtnRGB = Instance.new("Frame", Main) 
BtnRGB.Size = UDim2.new(0, 134, 0, 44)
BtnRGB.Position = UDim2.new(0.5, -67, 0.32, 0)
BtnRGB.BorderSizePixel = 0 
Instance.new("UICorner", BtnRGB).CornerRadius = UDim.new(0, 8) 
local BGrad = Instance.new("UIGradient", BtnRGB)
BGrad.Color = ColorSeq 

local Btn = Instance.new("TextButton", BtnRGB) 
Btn.Size = UDim2.new(0, 130, 0, 40)
Btn.Position = UDim2.new(0, 2, 0, 2)
Btn.BackgroundColor3 = Color3.fromRGB(170, 0, 0) 
Btn.Font = Enum.Font.SourceSansBold
Btn.Text = "STATUS: OFF"
Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
Btn.TextSize = 16 
Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 7) 

-- Ô nhập lực nhảy
local PowerBox = Instance.new("TextBox", Main) 
PowerBox.Size = UDim2.new(0, 130, 0, 35)
PowerBox.Position = UDim2.new(0.5, -65, 0.72, 0)
PowerBox.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
PowerBox.Font = Enum.Font.Code
PowerBox.Text = "50"
PowerBox.TextColor3 = Color3.fromRGB(255, 255, 255)
PowerBox.TextSize = 16 
Instance.new("UICorner", PowerBox) 

local P_Label = Instance.new("TextLabel", Main)
P_Label.Size = UDim2.new(1,0,0,15)
P_Label.Position = UDim2.new(0,0,0.63,0)
P_Label.Text = "JUMP POWER"
P_Label.TextColor3 = Color3.new(0.7,0.7,0.7)
P_Label.Font = Enum.Font.GothamBold
P_Label.TextSize = 9 
P_Label.BackgroundTransparency = 1 

-- --- HÀM XỬ LÝ NHẢY ---
local function Jump() 
    if not Settings.Enabled then return end 
    local Char = LP.Character
    local Hum = Char and Char:FindFirstChildOfClass("Humanoid")
    local Root = Char and Char:FindFirstChild("HumanoidRootPart") 
    
    if Hum and Root and Hum.FloorMaterial == Enum.Material.Air and Settings.CanJumpAgain and not Settings.HasDoubleJumped then 
        Settings.HasDoubleJumped = true
        Settings.CanJumpAgain = false 
        Root.Velocity = Vector3.new(Root.Velocity.X, Settings.JumpPower, Root.Velocity.Z) 
        Hum:ChangeState(Enum.HumanoidStateType.Jumping) 
    end 
end 

-- Hỗ trợ nút nhảy trên điện thoại
task.spawn(function() 
    while true do 
        local JumpButton = LP.PlayerGui:FindFirstChild("JumpButton", true) 
        if JumpButton then 
            JumpButton.InputBegan:Connect(function(input) 
                if (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1) and not Settings.HoldLock then 
                    Settings.HoldLock = true
                    Jump() 
                end 
            end) 
            JumpButton.InputEnded:Connect(function() 
                Settings.HoldLock = false 
            end) 
            break 
        end 
        task.wait(1) 
    end 
end) 

-- Xử lý trạng thái nhân vật
local function SetChar(Character) 
    local Humanoid = Character:WaitForChild("Humanoid")
    Humanoid.StateChanged:Connect(function(_, newState) 
        if newState == Enum.HumanoidStateType.Landed then 
            Settings.CanJumpAgain = false
            Settings.HasDoubleJumped = false 
        elseif newState == Enum.HumanoidStateType.Jumping then 
            Settings.CanJumpAgain = true 
        end 
    end) 
end 

if LP.Character then SetChar(LP.Character) end
LP.CharacterAdded:Connect(SetChar) 

-- Cập nhật lực nhảy khi nhập số
PowerBox.FocusLost:Connect(function() 
    local val = tonumber(PowerBox.Text) 
    if val then 
        Settings.JumpPower = val 
    else 
        PowerBox.Text = tostring(Settings.JumpPower) 
    end 
end) 

-- Hiệu ứng khởi động (Blur & Text)
local function Start() 
    local Blur = Instance.new("BlurEffect", Lighting)
    Blur.Name = "HT_Blur_Final"
    Blur.Size = 0 
    
    local Txt = Instance.new("TextLabel", Gui)
    Txt.Size = UDim2.new(1, 0, 0.2, 0)
    Txt.Position = UDim2.new(0, 0, 0.4, 0)
    Txt.BackgroundTransparency = 1 
    Txt.Font = Enum.Font.GothamBold
    Txt.Text = "KÍCH HOẠT MENU DOUBLE JUMP THÀNH CÔNG"
    Txt.TextColor3 = Color3.fromRGB(255, 255, 255)
    Txt.TextSize = 25 
    Txt.TextTransparency = 1 
    
    local Str = Instance.new("UIStroke", Txt)
    Str.Thickness = 3 
    Str.Transparency = 1 
    local G = Instance.new("UIGradient", Txt)
    G.Color = ColorSeq 
    
    TS:Create(Blur, TweenInfo.new(0.6), {Size = 20}):Play()
    TS:Create(Txt, TweenInfo.new(0.6), {TextTransparency = 0}):Play()
    TS:Create(Str, TweenInfo.new(0.6), {Transparency = 0}):Play() 
    
    task.wait(2.5) 
    
    TS:Create(Txt, TweenInfo.new(0.6), {TextTransparency = 1}):Play()
    TS:Create(Str, TweenInfo.new(0.6), {Transparency = 1}):Play()
    TS:Create(Blur, TweenInfo.new(0.6), {Size = 0}):Play() 
    
    task.wait(0.7)
    Txt:Destroy()
    Blur:Destroy()
    RGBWall.Visible = true 
end 

-- Xoay màu RGB liên tục
RS.RenderStepped:Connect(function() 
    local rotation = tick()*180%360 
    RGBGrad.Rotation = rotation
    TGrad.Rotation = rotation
    BGrad.Rotation = rotation
    TitleRGB.Rotation = rotation 
end) 

-- Kết nối nút bấm Status
Btn.MouseButton1Click:Connect(function() 
    Settings.Enabled = not Settings.Enabled 
    Btn.Text = Settings.Enabled and "STATUS: ON" or "STATUS: OFF" 
    Btn.BackgroundColor3 = Settings.Enabled and Color3.fromRGB(0, 170, 0) or Color3.fromRGB(170, 0, 0) 
end) 

-- Phím tắt Space cho PC
UIS.InputBegan:Connect(function(input, processed) 
    if not processed and input.KeyCode == Enum.KeyCode.Space then 
        Jump() 
    end 
end) 

-- Chạy intro
task.spawn(Start)
