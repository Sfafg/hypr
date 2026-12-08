local suppressMaximizeRule = hl.window_rule({
	name = "suppress-maximize-events",
	match = { class = ".*" },

	suppress_event = "maximize",
})

hl.window_rule({
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},

	no_focus = true,
})

hl.window_rule({
	name = "move-hyprland-run",
	match = { class = "hyprland-run" },

	move = "20 monitor_h-120",
	float = true,
})

hl.window_rule({
	match = { class = "quickshell" },
	opacity = "0.1",
})

hl.window_rule({
	match = { title = "VRendererTest" },
	float = true,
})

hl.window_rule({
	match = { title = "Vulkan" },
	float = true,
})

hl.window_rule({
	match = { title = "bwtimer" },
	float = true,
	pin = true,
	move = { "monitor_w -window_w ", "0" },
})
