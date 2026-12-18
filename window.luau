local TERN_CLASS = "so.stencil.tern"

-- Tern has no close-window call, so ask the compositor (Hyprland) to close
-- the focused window, provided it is a Tern window.
tern.on("tab_closed", function(_ev, cx)
	local ok, err = pcall(function()
		if #cx.session:tabs() > 0 or #cx.sessions:list() > 1 then return end
		tern.process.run({ "hyprctl", "activewindow", "-j" }, { timeout_ms = 3000 }, function(res, cx2)
			if res.status ~= 0 or not cx2 then return end
			local okj, win = pcall(tern.json.decode, res.stdout)
			if not okj or type(win) ~= "table" or win.class ~= TERN_CLASS then return end
			if #cx2.session:tabs() > 0 then return end
			tern.process.run({ "hyprctl", "dispatch", string.format("hl.dsp.window.close({ window = \"address:%s\" })", win.address) }, { timeout_ms = 3000 }, function(r)
			end)
		end)
	end)
end)
