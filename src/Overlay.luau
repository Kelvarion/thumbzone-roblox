--!strict
--[[
	Draws the mobile control zones over a container (a ScreenGui over the viewport, or a Frame).
	Everything is in points measured from the container's edges, as Roblox places its controls.
]]

local Zones = require(script.Parent.Zones)

local WHITE = Color3.fromRGB(248, 250, 252)
local RED = Color3.fromRGB(239, 68, 68)
local SLATE = Color3.fromRGB(15, 23, 42)

local Overlay = {}

local function make(className: string, props: { [string]: any }, parent: Instance?): any
	local inst = Instance.new(className)
	for key, value in props do
		(inst :: any)[key] = value
	end
	inst.Parent = parent
	return inst
end

local function place(
	parent: Instance,
	name: string,
	rect: Zones.Rect,
	props: { [string]: any }
): any
	local frame = make("Frame", {
		Name = name,
		Position = UDim2.fromOffset(rect.X, rect.Y),
		Size = UDim2.fromOffset(rect.W, rect.H),
		BorderSizePixel = 0,
		BackgroundColor3 = RED,
	}, parent)
	for key, value in props do
		(frame :: any)[key] = value
	end
	return frame
end

local function label(parent: Instance, content: string, props: { [string]: any })
	local text = make("TextLabel", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		TextColor3 = WHITE,
		TextStrokeTransparency = 0.4,
		TextSize = 13,
		TextWrapped = true,
		Text = content,
	}, parent)
	for key, value in props do
		(text :: any)[key] = value
	end
end

local function corner(parent: Instance, radius: UDim)
	make("UICorner", { CornerRadius = radius }, parent)
end

-- Replaces anything previously drawn in the container.
function Overlay.Draw(container: GuiBase2d)
	local old = container:FindFirstChild("ThumbZone")
	if old then
		old:Destroy()
	end

	local size = container.AbsoluteSize
	local layout = Zones.Layout(size.X, size.Y)
	local root = make("Frame", {
		Name = "ThumbZone",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		ZIndex = 100,
	}, container)

	local touch = place(root, "TouchArea", layout.TouchArea, { BackgroundTransparency = 1 })
	make("UIStroke", { Color = RED, Thickness = 2, Transparency = 0.45 }, touch)
	label(touch, "a touch here that misses a button moves the player", {
		Position = UDim2.fromOffset(8, 4),
		Size = UDim2.new(1, -16, 0, 34),
		TextSize = 11,
		TextXAlignment = Enum.TextXAlignment.Left,
	})

	for name, rect in
		{
			Thumbstick = layout.Zones.Thumbstick,
			Jump = layout.Zones.Jump,
			TopBar = layout.Zones.TopBar,
		}
	do
		local zone = place(root, name, rect, { BackgroundTransparency = 0.68, ZIndex = 2 })
		corner(zone, UDim.new(0, 12))
		label(zone, if name == "TopBar" then "Roblox buttons" else name, {
			TextYAlignment = Enum.TextYAlignment.Top,
			-- hugs the top edge so the control circle does not cover it
			Position = UDim2.fromOffset(0, if name == "TopBar" then 20 else 1),
		})
	end

	for name, rect in layout.Controls :: { [string]: Zones.Rect } do
		local control =
			place(root, name .. "Control", rect, { BackgroundTransparency = 0.35, ZIndex = 3 })
		corner(control, UDim.new(0.5, 0))
		make("UIStroke", { Color = WHITE, Thickness = 2 }, control)
	end

	local chip = make("TextLabel", {
		Name = "Info",
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 40, 0, 6),
		Size = UDim2.fromOffset(300, 36),
		BackgroundColor3 = SLATE,
		BackgroundTransparency = 0.15,
		Font = Enum.Font.Gotham,
		TextColor3 = WHITE,
		TextSize = 11,
		Text = string.format(
			"ThumbZone: %s controls, %d×%d\nChecks your UI for you: search ThumbSafe",
			layout.Kind,
			math.round(size.X),
			math.round(size.Y)
		),
		ZIndex = 4,
	}, root)
	corner(chip, UDim.new(0, 8))
end

return Overlay
