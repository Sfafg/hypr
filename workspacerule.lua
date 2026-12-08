local monitors = {}
for _, monitor in ipairs(hl.get_monitors()) do
	monitors[monitor.name] = true
end

for i = 1, 10 do
	hl.workspace_rule({
		workspace = "special:magic" .. i,
		gaps_out = 40,
		gaps_in = 10,
	})

	local monitor = i % 2 == 0 and "HDMI-A-2" or "DP-1"
	if monitors[monitor] then
		hl.workspace_rule({
			workspace = tostring(i),
			monitor = monitor,
		})
	end
end

if monitors["DP-1"] then
	hl.workspace_rule({
		workspace = "1",
		layout = "master",
		monitor = "DP-1",
		default = true,
	})
end

if monitors["HDMI-A-2"] then
	hl.workspace_rule({
		workspace = "2",
		layout = "scrolling",
		monitor = "HDMI-A-2",
		default = true,
	})
end
