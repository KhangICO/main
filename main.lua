if getgenv()._NOUSIGI_MAIN then
    return
end
getgenv()._NOUSIGI_MAIN = true

-- ===== SERVICES =====
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local VirtualUser = game:GetService("VirtualUser")
local LocalPlayer = Players.LocalPlayer

-- ===== CONFIG =====
getgenv().HubSettings = {
    AntiAFK = true,
    FPSCap = 15,
    BlackScreen = true
}

-- ===== NOTIFY =====
pcall(function()
    game.StarterGui:SetCore("SendNotification", {
        Title = "Nousigi Hub",
        Text = "Hub loaded successfully",
        Duration = 5
    })
end)

-- ===== ANTI AFK =====
if getgenv().HubSettings.AntiAFK then
    LocalPlayer.Idled:Connect(function()
        VirtualUser:Button2Down(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
        task.wait(1)
        VirtualUser:Button2Up(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
    end)
end

-- ===== FPS CAP =====
pcall(function()
    if setfpscap then
        setfpscap(getgenv().HubSettings.FPSCap)
    end
end)

-- ===== BLACK SCREEN (PERFORMANCE) =====
if getgenv().HubSettings.BlackScreen then
    task.spawn(function()
        for _,v in pairs(workspace:GetDescendants()) do
            if v:IsA("BasePart") then
                v.Material = Enum.Material.SmoothPlastic
                v.Reflectance = 0
            elseif v:IsA("Decal") or v:IsA("Texture") then
                v:Destroy()
            end
        end
        for _,l in pairs(game:GetService("Lighting"):GetChildren()) do
            l:Destroy()
        end
    end)
end