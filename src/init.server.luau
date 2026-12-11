--!strict
--[[
	ThumbZone — free mobile zone overlay for Roblox Studio.
	One toolbar button shows where the thumbstick, jump button and top bar sit over the viewport.
	Draws in CoreGui only, so it adds nothing to the game.
]]

local CoreGui = game:GetService("CoreGui")

local Overlay = require(script:WaitForChild("Overlay"))

local toolbar = plugin:CreateToolbar("ThumbZone")
local toggle = toolbar:CreateButton(
	"ThumbZoneToggle",
	"Show where mobile controls sit over your UI",
	"",
	"Mobile zones"
)
toggle.ClickableWhenViewportHidden = true

local gui: ScreenGui? = nil

local function hide()
	if gui then
		gui:Destroy()
		gui = nil
	end
	toggle:SetActive(false)
end

local function show()
	hide()
	local screen = Instance.new("ScreenGui")
	screen.Name = "ThumbZoneOverlay"
	screen.DisplayOrder = 1000
	screen.IgnoreGuiInset = true
	screen.Parent = CoreGui
	gui = screen
	-- redraw when the viewport changes, such as when the Device Emulator is switched
	screen:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		Overlay.Draw(screen)
	end)
	Overlay.Draw(screen)
	toggle:SetActive(true)
end

toggle.Click:Connect(function()
	if gui then
		hide()
	else
		show()
	end
end)
plugin.Unloading:Connect(hide)
