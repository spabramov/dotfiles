rex.bind("ctrl+[KeyD]", "pane.send_key", { key = "ctrl+d" })

-- Tmux-style prefix: one command per Ctrl+B, with unbound keys ignored.
-- Physical US key positions keep bindings consistent across keyboard layouts.
rex.mode("tmux", { exclusive = true })
rex.bind("ctrl+[KeyB]", "client.mode.enter", { name = "tmux", once = true })
rex.bind("tmux/ctrl+[KeyB]", "pane.send_key", { key = "ctrl+b" })

rex.bind("tmux/[KeyC]", "client.tab.new")
rex.bind("tmux/[KeyN]", "client.tab.next")
rex.bind("tmux/[KeyP]", "client.tab.previous")
rex.bind("tmux/[Comma]", "client.tab.rename")

-- Physical US Shift+5 (%) and Shift+Quote (") positions, regardless of layout.
rex.bind("tmux/shift+[Digit5]", "pane.split", { direction = "right" })
rex.bind("tmux/shift+[Quote]", "pane.split", { direction = "down" })
rex.bind("tmux/[KeyZ]", "pane.zoom")
rex.bind("tmux/[KeyX]", "pane.close")
rex.bind("tmux/[KeyO]", "pane.focus_next")
rex.bind("tmux/[Equal]", "pane.balance")

rex.bind("tmux/[KeyS]", "session.switch")
rex.bind("tmux/[KeyD]", "session.switch")
rex.bind("tmux/shift+[Digit4]", "session.rename") -- Physical US Shift+4 ($) position.

rex.bind("tmux/up", "pane.focus", { direction = "up" })
rex.bind("tmux/down", "pane.focus", { direction = "down" })
rex.bind("tmux/left", "pane.focus", { direction = "left" })
rex.bind("tmux/right", "pane.focus", { direction = "right" })

rex.bind("tmux/ctrl+up", "pane.resize", { direction = "up" })
rex.bind("tmux/ctrl+down", "pane.resize", { direction = "down" })
rex.bind("tmux/ctrl+left", "pane.resize", { direction = "left" })
rex.bind("tmux/ctrl+right", "pane.resize", { direction = "right" })

rex.bind("tmux/[Digit1]", "client.tab.goto", { index = 1 })
rex.bind("tmux/[Digit2]", "client.tab.goto", { index = 2 })
rex.bind("tmux/[Digit3]", "client.tab.goto", { index = 3 })
rex.bind("tmux/[Digit4]", "client.tab.goto", { index = 4 })
rex.bind("tmux/[Digit5]", "client.tab.goto", { index = 5 })
rex.bind("tmux/[Digit6]", "client.tab.goto", { index = 6 })
rex.bind("tmux/[Digit7]", "client.tab.goto", { index = 7 })
rex.bind("tmux/[Digit8]", "client.tab.goto", { index = 8 })
rex.bind("tmux/[Digit9]", "client.tab.goto", { index = -1 })

-- symbols
-- Write literal characters instead of forwarding layout-dependent key presses.
local symbols = {
	{ "Backquote", "`", "~" },
	-- { "Minus", "-", "_" },
	-- { "Equal", "=", "+" },
	-- { "BracketLeft", "[", "{" },
	-- { "BracketRight", "]", "}" },
	-- { "Backslash", "\\", "|" },
	-- { "Semicolon", ";", ":" },
	-- { "Quote", "'", '"' },
	-- { "Comma", ",", "<" },
	-- { "Period", ".", ">" },
	-- { "Slash", "/", "?" },
}

for _, symbol in ipairs(symbols) do
	local key, plain, shifted = symbol[1], symbol[2], symbol[3]
	rex.bind("ctrl+alt+[" .. key .. "]", "com.superlogical.terminal.write", { data = plain })
	rex.bind("ctrl+alt+shift+[" .. key .. "]", "com.superlogical.terminal.write", { data = shifted })
end

local digit_symbols = {
	-- { "Digit1", "!" },
	-- { "Digit2", "@" },
	-- { "Digit3", "#" },
	-- { "Digit4", "$" },
	-- { "Digit5", "%" },
	-- { "Digit6", "^" },
	-- { "Digit7", "&" },
	-- { "Digit8", "*" },
	-- { "Digit9", "(" },
	-- { "Digit0", ")" },
}

for _, symbol in ipairs(digit_symbols) do
	rex.bind("shift+[" .. symbol[1] .. "]", "com.superlogical.terminal.write", { data = symbol[2] })
end
