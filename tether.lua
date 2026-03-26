--[[
    Universal Tether & Fly Tool
    Designed for: Private Server / Own Game Testing
    Instructions: Click a player to attach rope and fly. Click again to stop.
--]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LP = Players.LocalPlayer
local Mouse = LP:GetMouse()

local Tool = Instance.new("Tool")
Tool.Name = "FlyTether_v1"
Tool.RequiresHandle = false
Tool.Parent = LP.Backpack

local isFlying = false
local rope = nil
local bodyVelocity = nil
local attachment0 = nil
local attachment1 = nil

Tool.Activated:Connect(function()
    local target = Mouse.Target
    if not isFlying then
        if target and target.Parent:FindFirstChild("Humanoid") and target.Parent:FindFirstChild("HumanoidRootPart") then
            isFlying = true
            local targetPart = target.Parent.HumanoidRootPart
            local myPart = LP.Character.HumanoidRootPart

            -- Create Attachments for the Rope
            attachment0 = Instance.new("Attachment", myPart)
            attachment1 = Instance.new("Attachment", targetPart)

            -- Create the Visual Rope
            rope = Instance.new("RopeConstraint")
            rope.Attachment0 = attachment0
            rope.Attachment1 = attachment1
            rope.Length = 12
            rope.Visible = true
            rope.Color = BrickColor.new("Really red")
            rope.Thickness = 0.1
            rope.Parent = myPart

            -- Create the Flight Force
            bodyVelocity = Instance.new("BodyVelocity")
            bodyVelocity.MaxForce = Vector3.new(1e6, 1e6, 1e6)
            bodyVelocity.Velocity = Vector3.new(0, 50, 0) -- Upward speed
            bodyVelocity.Parent = myPart

            -- Update velocity based on where you look
            task.spawn(function()
                while isFlying do
                    bodyVelocity.Velocity = (Mouse.Hit.Position - myPart.Position).Unit * 100
                    task.wait()
                end
            end)
        end
    else
        -- Cleanup / Stop Flying
        isFlying = false
        if rope then rope:Destroy() end
        if bodyVelocity then bodyVelocity:Destroy() end
        if attachment0 then attachment0:Destroy() end
        if attachment1 then attachment1:Destroy() end
    end
end)
