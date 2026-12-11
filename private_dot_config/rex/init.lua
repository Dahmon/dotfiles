-- Rex configuration, migrated from tmux (~/.tmux.conf), Ghostty and WezTerm.

-- tmux prefix ctrl+a: pass it through to programs (~/.tmux.conf:23)
rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })

-- Pane resize (~/.tmux.conf:25-28)
rex.bind("ctrl+a>ctrl+up", "pane.resize", { amount = 5, direction = "up" })
rex.bind("ctrl+a>ctrl+down", "pane.resize", { amount = 5, direction = "down" })
rex.bind("ctrl+a>ctrl+left", "pane.resize", { amount = 5, direction = "left" })
rex.bind("ctrl+a>ctrl+right", "pane.resize", { amount = 5, direction = "right" })

-- Splits (~/.tmux.conf:31,33)
rex.bind("ctrl+a>shift+\\", "pane.split", { direction = "right" })
rex.bind("ctrl+a>-", "pane.split", { direction = "down" })

-- Repeat mode stands in for tmux's bind -r: ctrl+a r enters, enter or escape leaves
rex.mode("repeat", { exclusive = true })
rex.bind("ctrl+a>r", "client.mode.enter", { name = "repeat" })
rex.bind("repeat/enter", "client.mode.exit")
rex.bind("repeat/escape", "client.mode.exit")
rex.bind("repeat/ctrl+up", "pane.resize", { amount = 5, direction = "up" })
rex.bind("repeat/ctrl+down", "pane.resize", { amount = 5, direction = "down" })
rex.bind("repeat/ctrl+left", "pane.resize", { amount = 5, direction = "left" })
rex.bind("repeat/ctrl+right", "pane.resize", { amount = 5, direction = "right" })

-- Pane focus, from the vim-tmux-navigator plugin (~/.tmux.conf:41)
rex.bind("ctrl+h", "pane.focus", { direction = "left", wrap = true })
rex.bind("ctrl+j", "pane.focus", { direction = "down", wrap = true })
rex.bind("ctrl+k", "pane.focus", { direction = "up", wrap = true })
rex.bind("ctrl+l", "pane.focus", { direction = "right", wrap = true })

-- Zoom, from tmux's built-in default prefix z
rex.bind("ctrl+a>z", "pane.zoom")
