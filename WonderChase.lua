local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/oxireun/User/refs/heads/main/Oxireunuilibrary.lua"))()

local Window = Library:NewWindow("Wonder chase")

local KillingCheats = Window:NewSection("Main")

-- ================= DUPE SCORE =================
local toggleState = false
local running = false

KillingCheats:CreateToggle("dupe score", false, function(value)
    toggleState = value
    if toggleState and not running then
        running = true
        task.spawn(function()
            while toggleState do
                local args = {
                    60,
                    10000
                }
                pcall(function()
                    game:GetService("ReplicatedStorage")
                        :WaitForChild("Packages")
                        :WaitForChild("Knit")
                        :WaitForChild("Services")
                        :WaitForChild("ObbyService")
                        :WaitForChild("RF")
                        :WaitForChild("UpdatePlayerScore")
                        :InvokeServer(unpack(args))
                end)
                task.wait()
            end
            running = false
        end)
    end
end)

-- ================= ANTI AFK =================
local antiAFKEnabled = false
local antiAFKConnection
local antiAFKGUI

KillingCheats:CreateButton("anti afk", function()
    local player = game:GetService("Players").LocalPlayer
    local runService = game:GetService("RunService")
    
    if antiAFKEnabled then
        if antiAFKConnection then 
            antiAFKConnection:Disconnect() 
        end
        if antiAFKGUI then 
            antiAFKGUI:Destroy() 
        end
        antiAFKEnabled = false
        return
    end
    
    antiAFKConnection = runService.Heartbeat:Connect(function()
        if player.Character and player.Character:FindFirstChild("Humanoid") then
            player.Character.Humanoid:Move(Vector3.new(0.01, 0, 0), false)
        end
    end)
    
    antiAFKGUI = Instance.new("ScreenGui", player.PlayerGui)
    antiAFKGUI.Name = "AntiAFKIndicator"
    local frame = Instance.new("Frame", antiAFKGUI)
    frame.Size = UDim2.new(0, 100, 0, 30)
    frame.Position = UDim2.new(1, -110, 0, 10)
    frame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    frame.BorderSizePixel = 0
    
    local label = Instance.new("TextLabel", frame)
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = "Anti-AFK: ON"
    label.TextColor3 = Color3.fromRGB(0, 255, 0)
    label.Font = Enum.Font.SourceSansBold
    label.TextSize = 16
    
    antiAFKEnabled = true
end)

-- ================= TUTORIAL =================
KillingCheats:CreateButton("Tutorial on yt", function()
    setclipboard("https://youtube.com/@oxireun?si=dnaRt4zcDvmnrUu_")
    game.StarterGui:SetCore("SendNotification", {
        Title = "Copied!";
        Text = "Video link copied";
        Duration = 2;
    })
end)

KillingCheats:CreateButton("infinity yield", function()

loadstring(game:HttpGet(('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'),true))()

end)

local CreditsSection = Window:NewSection("Credits")

CreditsSection:CreateButton("Copy YouTube", function()
    setclipboard("https://youtube.com/@oxireun?si=dnaRt4zcDvmnrUu_")
end)

CreditsSection:CreateButton("Copy Discord", function()
    setclipboard("https://discord.gg/M2Xq55wC8Z")
end)
