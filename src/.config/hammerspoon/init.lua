local alacritty = "/opt/homebrew/bin/alacritty"

hs.hotkey.bind({ "alt" }, "return", function()
	hs.task
		.new(alacritty, function(exitCode)
			if exitCode ~= 0 then
				hs.application.launchOrFocus("Alacritty")
			end
		end, { "msg", "create-window" })
		:start()
end)

hs.hotkey.bind({ "alt" }, "e", function()
	hs.execute("open ~")
end)

hs.pathwatcher.new(os.getenv("HOME") .. "/.hammerspoon/", hs.reload):start()

hs.hotkey.bind("alt", "j", function()
	hs.window.focusedWindow():focusWindowSouth(nil, false)
end)
hs.hotkey.bind("alt", "k", function()
	hs.window.focusedWindow():focusWindowNorth(nil, false)
end)
hs.hotkey.bind("alt", "h", function()
	hs.window.focusedWindow():focusWindowWest(nil, false)
end)
hs.hotkey.bind("alt", "l", function()
	hs.window.focusedWindow():focusWindowEast(nil, false)
end)

--- App switcher
local pinned = {}

local function currentPins()
	local space = hs.spaces.focusedSpace()
	pinned[space] = pinned[space] or {}
	return pinned[space]
end

for i = 0, 9 do
	-- Pin window to a slot on the current desktop
	hs.hotkey.bind({ "shift", "alt" }, tostring(i), function()
		local win = hs.window.focusedWindow()
		if win then
			currentPins()[i] = win:id()
			hs.alert.show("Pinned to " .. i)
		end
	end)

	-- Jump to a pinned window on the current desktop
	hs.hotkey.bind({ "alt" }, tostring(i), function()
		local id = currentPins()[i]
		local win = id and hs.window.get(id)

		if win then
			local spaces = hs.spaces.windowSpaces(win) or {}

			for _, space in ipairs(spaces) do
				if space == hs.spaces.focusedSpace() then
					win:focus()
					return
				end
			end
		end
	end)
end
