-- NEBULA mini menu (standalone reconstruction from decompiled payload)
-- Works when executed as a normal script in an executor (Delta/NEBULA).
-- UI layout/colors/positions match the original payload.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local StarterGui = game:GetService("StarterGui")

local LocalPlayer = Players.LocalPlayer
while not LocalPlayer do
    task.wait(0.05)
    LocalPlayer = Players.LocalPlayer
end
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local old = PlayerGui:FindFirstChild("NEBULA")
if old then
    old:Destroy()
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "NEBULA"
screenGui.ResetOnSpawn = false
screenGui.Enabled = true
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.DisplayOrder = 99999
screenGui.Parent = PlayerGui

------------------------------------------------------------------------
-- Main panel
------------------------------------------------------------------------
local main = Instance.new("Frame")
main.Name = "main"
main.Active = true
main.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
main.BorderColor3 = Color3.fromRGB(0, 0, 0)
main.BorderSizePixel = 0
main.ClipsDescendants = true
main.Position = UDim2.new(0.41519475, 0, 0.40186125, 0)
main.Size = UDim2.new(0.193179697, 0, 0.183587149, 0)
main.Parent = screenGui

local exitBtn = Instance.new("TextButton")
exitBtn.Name = "exit"
exitBtn.Parent = main
exitBtn.ZIndex = 5
exitBtn.Active = true
exitBtn.BackgroundColor3 = Color3.fromRGB(0x7F, 0, 2)
exitBtn.BorderColor3 = Color3.fromRGB(0, 0, 0)
exitBtn.BorderSizePixel = 0
exitBtn.Position = UDim2.new(0.883154929, 0, -0.062087927, 0)
exitBtn.Rotation = 45
exitBtn.Size = UDim2.new(0.192590803, 0, 0.197740108, 0)
exitBtn.Font = Enum.Font.SourceSans
exitBtn.Text = ""
exitBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
exitBtn.TextSize = 14

local textBox = Instance.new("TextBox")
textBox.Name = "script"
textBox.Parent = main
textBox.Active = true
textBox.BackgroundColor3 = Color3.fromRGB(0xFF, 0xFF, 0xFF)
textBox.BackgroundTransparency = 1
textBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
textBox.BorderSizePixel = 0
textBox.Position = UDim2.new(0.0171919763, 0, 0.0338983051, 0)
textBox.Size = UDim2.new(0.858765543, 0, 0.734463274, 0)
textBox.Font = Enum.Font.SourceSans
textBox.AutoLocalize = false
textBox.PlaceholderColor3 = Color3.fromRGB(0x7F, 0x7F, 0x7F)
textBox.PlaceholderText = "Hello NEBULA"
textBox.Text = ""
textBox.TextColor3 = Color3.fromRGB(0x7F, 0x7F, 0x7F)
textBox.TextSize = 19
textBox.TextXAlignment = Enum.TextXAlignment.Left
textBox.TextYAlignment = Enum.TextYAlignment.Top
textBox.MultiLine = true
textBox.ClearTextOnFocus = false

local runBtn = Instance.new("TextButton")
runBtn.Name = "ex"
runBtn.Parent = main
runBtn.Active = true
runBtn.BackgroundColor3 = Color3.fromRGB(0x7F, 0x7F, 0x7F)
runBtn.BackgroundTransparency = 0.9
runBtn.BorderColor3 = Color3.fromRGB(0, 0, 0)
runBtn.BorderSizePixel = 0
runBtn.Position = UDim2.new(0, 0, 0.785310745, 0)
runBtn.Size = UDim2.new(0.446991384, 0, 0.21468927, 0)
runBtn.Font = Enum.Font.SourceSans
runBtn.AutoLocalize = false
runBtn.Text = "Execute"
runBtn.TextColor3 = Color3.fromRGB(0x7F, 0x7F, 0x7F)
runBtn.TextScaled = true
runBtn.TextSize = 25
runBtn.TextWrapped = true
local runConstraint = Instance.new("UITextSizeConstraint")
runConstraint.MaxTextSize = 25
runConstraint.Parent = runBtn

local clipBtn = Instance.new("TextButton")
clipBtn.Name = "exc"
clipBtn.Parent = main
clipBtn.Active = true
clipBtn.BackgroundColor3 = Color3.fromRGB(0x7F, 0x7F, 0x7F)
clipBtn.BackgroundTransparency = 0.9
clipBtn.BorderColor3 = Color3.fromRGB(0, 0, 0)
clipBtn.BorderSizePixel = 0
clipBtn.Position = UDim2.new(0.46418339, 0, 0.785310745, 0)
clipBtn.Size = UDim2.new(0.532951295, 0, 0.21468927, 0)
clipBtn.Font = Enum.Font.SourceSans
clipBtn.AutoLocalize = false
clipBtn.Text = "Execute clipboard"
clipBtn.TextColor3 = Color3.fromRGB(0x7F, 0x7F, 0x7F)
clipBtn.TextScaled = true
clipBtn.TextSize = 25
clipBtn.TextWrapped = true
local clipConstraint = Instance.new("UITextSizeConstraint")
clipConstraint.MaxTextSize = 25
clipConstraint.Parent = clipBtn

local consoleBtn = Instance.new("TextButton")
consoleBtn.Name = "con"
consoleBtn.Parent = main
consoleBtn.Active = true
consoleBtn.BackgroundColor3 = Color3.fromRGB(0x7F, 0x7F, 0x7F)
consoleBtn.BackgroundTransparency = 1
consoleBtn.BorderColor3 = Color3.fromRGB(0, 0, 0)
consoleBtn.BorderSizePixel = 0
consoleBtn.Position = UDim2.new(0.847554088, 0, 0.449152529, 0)
consoleBtn.Rotation = 90
consoleBtn.Size = UDim2.new(0.240687683, 0, 0.124293782, 0)
consoleBtn.Font = Enum.Font.SourceSans
consoleBtn.AutoLocalize = false
consoleBtn.Text = "Console"
consoleBtn.TextColor3 = Color3.fromRGB(0x7F, 0x7F, 0x7F)
consoleBtn.TextScaled = true
consoleBtn.TextSize = 25
consoleBtn.TextWrapped = true
local consoleConstraint = Instance.new("UITextSizeConstraint")
consoleConstraint.MaxTextSize = 25
consoleConstraint.Parent = consoleBtn

------------------------------------------------------------------------
-- Mini button (shown when panel is collapsed)
------------------------------------------------------------------------
local mini = Instance.new("Frame")
mini.Name = "mini"
mini.Parent = screenGui
mini.Active = true
mini.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
mini.BorderColor3 = Color3.fromRGB(0, 0, 0)
mini.BorderSizePixel = 0
mini.Position = UDim2.new(0.727887869, 0, 0.442470402, 0)
mini.Size = UDim2.new(0.0304745324, 0, 0.0592216589, 0)
mini.Visible = false

local openBtn = Instance.new("TextButton")
openBtn.Name = "open"
openBtn.Parent = mini
openBtn.Active = true
openBtn.BackgroundColor3 = Color3.fromRGB(0xFF, 0xFF, 0xFF)
openBtn.BackgroundTransparency = 1
openBtn.BorderColor3 = Color3.fromRGB(0, 0, 0)
openBtn.BorderSizePixel = 0
openBtn.Size = UDim2.new(1, 0, 1, 0)
openBtn.Font = Enum.Font.Unknown
openBtn.AutoLocalize = false
openBtn.Text = "\206\163"
openBtn.TextColor3 = Color3.fromRGB(0x7F, 0x7F, 0x7F)
openBtn.TextScaled = true
openBtn.TextSize = 14
openBtn.TextWrapped = true

------------------------------------------------------------------------
-- Execute helpers
------------------------------------------------------------------------
local function executeCode(code)
    if type(code) ~= "string" or code == "" then
        return
    end
    local ok, err = pcall(function()
        local fn, loadErr = loadstring(code)
        if not fn then
            error(loadErr)
        end
        return fn()
    end)
    if not ok then
        warn("NEBULA_EXEC_ERR " .. tostring(err))
    end
end

local function runFromBox()
    executeCode(textBox.Text)
end

local function runClipboard()
    local ok, res = pcall(function()
        if type(getclipboard) == "function" then
            return getclipboard()
        end
        return nil
    end)
    if not ok then
        warn("NEBULA_CLIP_ERR " .. tostring(res))
        return
    end
    if type(res) ~= "string" then
        warn("NEBULA_CLIP_ERR clipboard unavailable")
        return
    end
    executeCode(res)
end

runBtn.MouseButton1Click:Connect(runFromBox)
clipBtn.MouseButton1Click:Connect(runClipboard)

local consoleVisible = false
consoleBtn.MouseButton1Click:Connect(function()
    consoleVisible = not consoleVisible
    local ok, err = pcall(function()
        StarterGui:SetCore("DevConsoleVisible", consoleVisible)
    end)
    if not ok then
        warn("NEBULA_CONSOLE_ERR " .. tostring(err))
    end
end)

------------------------------------------------------------------------
-- Collapse / expand
------------------------------------------------------------------------
exitBtn.MouseButton1Click:Connect(function()
    mini.Position = main.Position
    main.Visible = false
    mini.Visible = true
end)

openBtn.MouseButton1Click:Connect(function()
    main.Position = mini.Position
    main.Visible = true
    mini.Visible = false
end)

------------------------------------------------------------------------
-- Dragging (main panel + mini button)
------------------------------------------------------------------------
local function makeDraggable(frame, handle)
    handle = handle or frame
    local dragging = false
    local dragInput = nil
    local dragStart = nil
    local startPos = nil

    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragInput = input
            dragStart = input.Position
            startPos = frame.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if dragging and input == dragInput and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            frame.Position = UDim2.new(
                startPos.X.Scale,
                startPos.X.Offset + delta.X,
                startPos.Y.Scale,
                startPos.Y.Offset + delta.Y
            )
        end
    end)
end

makeDraggable(main)
makeDraggable(mini, openBtn)

warn("NEBULA_MENU_READY")
