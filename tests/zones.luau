-- Run with Lune: lune run tests/zones
local Zones = require("../src/Zones")

local function check(name: string, ok: boolean)
	if not ok then
		error("FAILED: " .. name)
	end
	print("ok  " .. name)
end

local phone = Zones.Layout(844, 390)
check("small landscape screens are phones", phone.Kind == "phone")
check("phone jump button", phone.Controls.Jump.X == 844 - 95 and phone.Controls.Jump.Y == 390 - 90 and phone.Controls.Jump.W == 70)
check("phone thumbstick", phone.Controls.Thumbstick.X == 66 - 37 and phone.Controls.Thumbstick.W == 74)
check("phone touch area", phone.TouchArea.W == 844 * 0.4 and phone.TouchArea.H == 390 * 2 / 3)

local tablet = Zones.Layout(1180, 820)
check("large screens are tablets", tablet.Kind == "tablet")
check("tablet jump button", tablet.Controls.Jump.X == 1180 - 170 and tablet.Controls.Jump.Y == 820 - 210 and tablet.Controls.Jump.W == 120)
check("portrait touch area spans the width", Zones.Layout(390, 844).TouchArea.W == 390)

for _, size in { { 844, 390 }, { 1180, 820 } } do
	local layout = Zones.Layout(size[1], size[2])
	for _, name in { "Thumbstick", "Jump" } do
		local zone, control = (layout.Zones :: any)[name], (layout.Controls :: any)[name]
		check(
			name .. " zone contains its control at " .. size[1] .. "x" .. size[2],
			zone.X <= control.X and zone.Y <= control.Y and zone.X + zone.W >= control.X + control.W and zone.Y + zone.H >= control.Y + control.H
		)
	end
end
print("all passed")
