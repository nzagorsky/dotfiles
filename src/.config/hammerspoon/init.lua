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

hs.pathwatcher.new(os.getenv("HOME") .. "/.config/hammerspoon/", hs.reload):start()
hs.alert.show("Config loaded")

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

-- --- App switcher
-- local pinned = {}
--
-- for i = 0, 9 do
-- 	-- Pin window to a slot on the current desktop
-- 	hs.hotkey.bind({ "shift", "alt" }, tostring(i), function()
-- 		local win = hs.window.focusedWindow()
-- 		local space = hs.spaces.focusedSpace()
-- 		if win and space then
-- 			pinned[space] = pinned[space] or {}
-- 			pinned[space][i] = win
-- 			hs.alert.show("Pinned to " .. i)
-- 		end
-- 	end)
--
-- 	-- Jump to a pinned window on the current desktop
-- 	hs.hotkey.bind({ "alt" }, tostring(i), function()
-- 		local space = hs.spaces.focusedSpace()
-- 		local win = pinned[space] and pinned[space][i]
-- 		local id = win and win:id()
-- 		if not id then
-- 			return
-- 		end
-- 		for _, member in ipairs(hs.spaces.windowSpaces(id) or {}) do
-- 			if member == space then
-- 				win:focus()
-- 				return
-- 			end
-- 		end
-- 	end)
-- end
