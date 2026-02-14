function Core.Modules.UI:CreateMain()

	-- BOTÃO DE TOGGLE
	local toggle = Instance.new("TextButton")
	toggle.Size = UDim2.new(0,120,0,35)
	toggle.Position = UDim2.new(0,15,0,15)
	toggle.Text = "Open Menu"
	toggle.BackgroundColor3 = Color3.fromRGB(30,30,30)
	toggle.TextColor3 = Color3.new(1,1,1)
	toggle.Parent = Core.Player.PlayerGui
	
	Instance.new("UICorner", toggle).CornerRadius = UDim.new(0,8)

	-- GUI PRINCIPAL
	local gui = Instance.new("ScreenGui")
	gui.Name = "UniversalCore"
	gui.Parent = Core.Player.PlayerGui
	
	local frame = Instance.new("Frame", gui)
	frame.Size = UDim2.new(0,300,0,350)
	frame.Position = UDim2.new(0.5,-150,0.5,-175)
	frame.BackgroundColor3 = Color3.fromRGB(25,25,25)
	frame.Active = true
	frame.Draggable = true
	frame.Visible = false
	
	Instance.new("UICorner", frame).CornerRadius = UDim.new(0,12)

	self.Frame = frame

	-- ABRIR / FECHAR
	toggle.MouseButton1Click:Connect(function()
		frame.Visible = not frame.Visible
		toggle.Text = frame.Visible and "Close Menu" or "Open Menu"
	end)
end
