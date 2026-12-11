--!strict
--[[
	Where Roblox's mobile controls sit, in points. Pure Luau so it is unit-tested in Lune.

	The control rects follow the PlayerModule's TouchJump and DynamicThumbstick scripts (read
	Dec 2026, avatar abilities off). The zones add margin around them and match ThumbSafe's.
]]

export type Rect = { X: number, Y: number, W: number, H: number }
export type Layout = {
	Kind: "phone" | "tablet",
	Controls: { Thumbstick: Rect, Jump: Rect },
	Zones: { Thumbstick: Rect, Jump: Rect, TopBar: Rect },
	-- a touch here that misses every button starts the thumbstick
	TouchArea: Rect,
}

local Zones = {}

function Zones.Layout(width: number, height: number): Layout
	local small = math.min(width, height) <= 500

	local jump = if small then 70 else 120
	local ring = if small then 20 else 40
	local stick = ring * 3.7

	return {
		Kind = if small then "phone" else "tablet",
		Controls = {
			Thumbstick = {
				X = ring * 3.3 - stick / 2,
				Y = height - ring * 2.8 - stick / 2,
				W = stick,
				H = stick,
			},
			Jump = {
				X = width - (jump * 1.5 - 10),
				Y = height - (if small then jump + 20 else jump * 1.75),
				W = jump,
				H = jump,
			},
		},
		Zones = {
			Thumbstick = if small
				then { X = 0, Y = height - 170, W = 190, H = 170 }
				else { X = 0, Y = height - 200, W = 220, H = 200 },
			Jump = if small
				then { X = width - 130, Y = height - 130, W = 130, H = 130 }
				else { X = width - 190, Y = height - 230, W = 190, H = 230 },
			TopBar = { X = 0, Y = 0, W = 220, H = 58 },
		},
		TouchArea = if width < height
			then { X = 0, Y = height * 0.6, W = width, H = height * 0.4 }
			else { X = 0, Y = height - height * 2 / 3, W = width * 0.4, H = height * 2 / 3 },
	}
end

return Zones
