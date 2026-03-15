function FOVSystem(color, size)

    local players = game:GetService("Players")
    local camera = workspace.CurrentCamera
    local lpr = players.LocalPlayer
    local runservice = game:GetService("RunService")

    local circle = Drawing.new("Circle")
    circle.Visible = false
    circle.Thickness = 2
    circle.Color = color
    circle.Radius = size
    circle.Filled = false
    circle.NumSides = 100
    circle.Transparency = 1

    runservice.RenderStepped:Connect(function()
        circle.Position = Vector2.new(
            camera.ViewportSize.X/2,
            camera.ViewportSize.Y/2
        )
    end)

    local fov = {}

    function fov:SetVisible(v)
        circle.Visible = v
    end

    function fov:SetColor(c)
        circle.Color = c
    end

    function fov:SetSize(s)
        circle.Radius = s
    end

    function fov:GetClosest()

        local closest = nil
        local closestDist = math.huge
        local center = Vector2.new(camera.ViewportSize.X/2,camera.ViewportSize.Y/2)

        for _,player in pairs(players:GetPlayers()) do

            if player ~= lpr
            and player.Character
            and player.Character:FindFirstChild("HumanoidRootPart") then

                local pos, visible = camera:WorldToViewportPoint(player.Character.HumanoidRootPart.Position)

                if visible then

                    local dist = (Vector2.new(pos.X,pos.Y) - center).Magnitude

                    if dist < circle.Radius and dist < closestDist then
                        closestDist = dist
                        closest = player
                    end

                end

            end
        end

        return closest
    end

    return fov
end
