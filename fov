function createFOVCircle(color, size)

    local camera = workspace.CurrentCamera
    local runservice = game:GetService("RunService")

    local circle = Drawing.new("Circle")
    circle.Visible = true
    circle.Thickness = 2
    circle.Color = color
    circle.Radius = size
    circle.Filled = false
    circle.NumSides = 100
    circle.Transparency = 1

    runservice.RenderStepped:Connect(function()
        circle.Position = Vector2.new(
            camera.ViewportSize.X / 2,
            camera.ViewportSize.Y / 2
        )
    end)

    return circle
end
