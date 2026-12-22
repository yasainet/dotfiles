-- Cmd+P in Ghostty pastes the clipboard as a markdown quote.
-- Runs on the local machine, so it works for local and remote herdr panes alike.

local GHOSTTY_BUNDLE = "com.mitchellh.ghostty"
local RESTORE_DELAY = 0.3

local function quote(text)
	local lines = {}
	for line in (text:gsub("\n$", "") .. "\n"):gmatch("(.-)\n") do
		-- Claude Code indents its output by two spaces.
		line = line:gsub("^  ", "")
		lines[#lines + 1] = line == "" and ">" or "> " .. line
	end
	-- End with a blank line so the cursor lands where the reply starts.
	return table.concat(lines, "\n") .. "\n\n"
end

local hotkey = hs.hotkey.new({ "cmd" }, "p", function()
	local original = hs.pasteboard.getContents()
	if not original or original == "" then
		return
	end
	hs.pasteboard.setContents(quote(original))
	hs.eventtap.keyStroke({ "cmd" }, "v", 0)
	hs.timer.doAfter(RESTORE_DELAY, function()
		hs.pasteboard.setContents(original)
	end)
end)

local watcher = hs.application.watcher.new(function(_, event, app)
	if not app or app:bundleID() ~= GHOSTTY_BUNDLE then
		return
	end
	if event == hs.application.watcher.activated then
		hotkey:enable()
	elseif event == hs.application.watcher.deactivated then
		hotkey:disable()
	end
end)
watcher:start()

local frontmost = hs.application.frontmostApplication()
if frontmost and frontmost:bundleID() == GHOSTTY_BUNDLE then
	hotkey:enable()
end

return { hotkey = hotkey, watcher = watcher, quote = quote }
