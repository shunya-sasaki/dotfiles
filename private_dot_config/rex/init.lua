-- Rex configuration migrated from tmux, Herdr, Ghostty, WezTerm, zellij and iTerm2.

-- Prefix keys still reach programs when pressed twice.
rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })
rex.bind("ctrl+b>ctrl+b", "pane.send_key", { key = "ctrl+b" })

------------------------------------------------------------------------
-- Herdr (~/.config/herdr/config.toml); wins every key it shares with tmux
------------------------------------------------------------------------
rex.bind("ctrl+a>,", "client.config.reload")
rex.bind("ctrl+a>shift+s", "session.new")
rex.bind("ctrl+a>w", "session.switch")
rex.bind("ctrl+a>shift+r", "session.rename")
rex.bind("ctrl+a>t", "client.tab.new")
rex.bind("ctrl+a>r", "client.tab.rename")
rex.bind("ctrl+a>[", "client.tab.previous")
rex.bind("ctrl+a>]", "client.tab.next")
rex.bind("ctrl+a>1", "client.tab.goto", { index = 1 })
rex.bind("ctrl+a>2", "client.tab.goto", { index = 2 })
rex.bind("ctrl+a>3", "client.tab.goto", { index = 3 })
rex.bind("ctrl+a>4", "client.tab.goto", { index = 4 })
rex.bind("ctrl+a>5", "client.tab.goto", { index = 5 })
rex.bind("ctrl+a>6", "client.tab.goto", { index = 6 })
rex.bind("ctrl+a>7", "client.tab.goto", { index = 7 })
rex.bind("ctrl+a>8", "client.tab.goto", { index = 8 })
rex.bind("ctrl+a>9", "client.tab.goto", { index = 9 })
rex.bind("ctrl+a>shift+q", "client.tab.close")
rex.bind("ctrl+a>h", "pane.focus", { direction = "left" })
rex.bind("ctrl+a>j", "pane.focus", { direction = "down" })
rex.bind("ctrl+a>k", "pane.focus", { direction = "up" })
rex.bind("ctrl+a>l", "pane.focus", { direction = "right" })
rex.bind("ctrl+a>shift+\\", "pane.split", { direction = "right" })
rex.bind("ctrl+a>-", "pane.split", { direction = "down" })
rex.bind("ctrl+a>q", "pane.close")
rex.bind("ctrl+a>z", "pane.zoom")
rex.bind("ctrl+a>b", "client.sidebar.toggle")

-- Herdr's resize mode
rex.mode("resize", { exclusive = true })
rex.bind("resize/enter", "client.mode.exit")
rex.bind("resize/escape", "client.mode.exit")
rex.bind("ctrl+a>a", "client.mode.enter", { name = "resize" })
rex.bind("resize/left", "pane.resize", { direction = "left" })
rex.bind("resize/down", "pane.resize", { direction = "down" })
rex.bind("resize/up", "pane.resize", { direction = "up" })
rex.bind("resize/right", "pane.resize", { direction = "right" })

rex.mode("repeat", { exclusive = true })
rex.bind("ctrl+a>ctrl+r", "client.mode.enter", { name = "repeat" })
rex.bind("repeat/enter", "client.mode.exit")
rex.bind("repeat/escape", "client.mode.exit")

------------------------------------------------------------------------
-- Ghostty (~/.config/ghostty/config); wins every key it shares with WezTerm
------------------------------------------------------------------------
rex.bind("ctrl+b>shift+\\", "pane.split", { direction = "right" })
rex.bind("ctrl+b>-", "pane.split", { direction = "down" })
rex.bind("ctrl+b>l", "pane.focus", { direction = "right" })
rex.bind("ctrl+b>h", "pane.focus", { direction = "left" })
rex.bind("ctrl+b>j", "pane.focus", { direction = "down" })
rex.bind("ctrl+b>k", "pane.focus", { direction = "up" })
rex.bind("ctrl+b>t", "client.tab.new")
rex.bind("ctrl+b>[", "client.tab.previous")
rex.bind("ctrl+b>]", "client.tab.next")
rex.bind("ctrl+b>1", "client.tab.goto", { index = 1 })
rex.bind("ctrl+b>2", "client.tab.goto", { index = 2 })
rex.bind("ctrl+b>3", "client.tab.goto", { index = 3 })
rex.bind("ctrl+b>4", "client.tab.goto", { index = 4 })
rex.bind("ctrl+b>5", "client.tab.goto", { index = 5 })
rex.bind("ctrl+b>6", "client.tab.goto", { index = 6 })
rex.bind("ctrl+b>7", "client.tab.goto", { index = 7 })
rex.bind("ctrl+b>8", "client.tab.goto", { index = 8 })
rex.bind("ctrl+b>9", "client.tab.goto", { index = 9 })
rex.bind("ctrl+b>q", "client.tab.close")
rex.bind("ctrl+b>shift+q", "client.window.close")

-------------------------------------------------------------------------------
-- Lazygit
-------------------------------------------------------------------------------

rex.action({
	name = "lazygit",
	title = "Open Lazygit",
	run = function(ctx)
		local cwd = os.getenv("HOME")
		if ctx and ctx.block_id then
			local proc = rex.block.call("com.superlogical.terminal", "process", { block_id = ctx.block_id })
			if proc and proc.foreground and proc.foreground.cwd then
				cwd = proc.foreground.cwd
			end
		end

		local _, err = rex.session.new_layer({
			bounds = { 0.05, 0.05, 0.9, 0.9 },
			focus = true,
			layout = rex.layout.block({
				flavor = "com.superlogical.terminal.shell",
				options = {
					cwd = cwd,
					command = {
						"/usr/bin/env",
						"XDG_CONFIG_HOME=" .. os.getenv("HOME") .. "/.config",
						"zsh",
						"-lc",
						'export PATH="$HOME/.bin:$HOME/.local/bin:$HOME/.cargo/bin:/opt/homebrew/bin:$PATH"; exec lazygit',
					},
				},
			}),
		})
		if err ~= nil then
			error(err, 0)
		end
	end,
})

rex.bind("ctrl+a>g", "lazygit")
