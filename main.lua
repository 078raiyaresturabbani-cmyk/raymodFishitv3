-- RAYMOD FISH IT V3 - WRAPPER + HIDE BLESSED GUI

local Players = game:GetService("Players")
local lp = Players.LocalPlayer

getgenv().RAY_BLESSED = {
    AutoLoad = false,   -- true = auto jalan pas script ke-load
    HideDelay = 2       -- detik setelah load sebelum nyoba hapus GUI dia
}

local function loadBlessed()
    pcall(function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/mynamewendel-ctrl/Blessed-Hub-X-/refs/heads/main/Fish%20it"))()
    end)

    -- coba sembunyiin GUI dia setelah delay
    task.delay(getgenv().RAY_BLESSED.HideDelay, function()
        local pg = lp:FindFirstChild("PlayerGui")
        if not pg then return end

        for _, gui in ipairs(pg:GetChildren()) do
            if gui:IsA("ScreenGui") then
                local lowerName = string.lower(gui.Name)
                if string.find(lowerName, "blessed") or string.find(lowerName, "hub") then
                    gui:Destroy()
                end
            end
        end
    end)
end

-- GUI RAYMOD
local gui = Instance.new("ScreenGui", lp:WaitForChild("PlayerGui"))
gui.Name = "RAYMOD_FISHIT_GUI"
gui.ResetOnSpawn = false

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0, 260, 0, 130)
frame.Position = UDim2.new(0.5, -130, 0.4, -65)
frame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)

local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1, 0, 0, 28)
title.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
title.Text = "RAYMOD FISH IT V3"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 14

local loadBtn = Instance.new("TextButton", frame)
loadBtn.Size = UDim2.new(0, 220, 0, 36)
loadBtn.Position = UDim2.new(0, 20, 0, 40)
loadBtn.BackgroundColor3 = Color3.fromRGB(50, 120, 50)
loadBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
loadBtn.Font = Enum.Font.GothamBold
loadBtn.TextSize = 14
loadBtn.Text = "LOAD AUTO FARM"

local info = Instance.new("TextLabel", frame)
info.Size = UDim2.new(1, -10, 0, 40)
info.Position = UDim2.new(0, 5, 1, -40)
info.BackgroundTransparency = 1
info.TextColor3 = Color3.fromRGB(200, 200, 200)
info.Font = Enum.Font.Gotham
info.TextSize = 12
info.TextWrapped = true
info.Text = "RAYMOD wrapper. Klik tombol di atas, GUI asli hub bakal disembunyiin."

-- draggable
local UIS = game:GetService("UserInputService")
local dragging, dragStart, startPos
frame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = frame.Position
    end
end)
frame.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)
UIS.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        frame.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end
end)

loadBtn.MouseButton1Click:Connect(function()
    loadBtn.Text = "LOADING..."
    loadBtn.BackgroundColor3 = Color3.fromRGB(120, 120, 40)
    loadBlessed()
    loadBtn.Text = "LOADED (RAYMOD ENGINE)"
    loadBtn.BackgroundColor3 = Color3.fromRGB(40, 120, 40)
end)

if getgenv().RAY_BLESSED.AutoLoad then
    loadBlessed()
end

print("[RAYMOD] Fish It V3 wrapper loaded.")
