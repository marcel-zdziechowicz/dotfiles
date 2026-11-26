hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})

hl.window_rule({
		match = { focus = true },
		idle_inhibit = "fullscreen"
})

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

-- Hyprland-run windowrule
hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})

hl.window_rule({
	name = "borders-on-floating-windows",
	match = { float = true },
	rounding = 6,
	rounding_power = 2,
	border_size = 2,
})

local floating_windows = {
	{ name = "xdg-desktop-portal-gtk", size = { 720, 480 } },
	{ name = "blueman-manager", size = { 720, 480 } },
	{ name = "qalculate-gtk", size = { 480, 500 } },
	{ name = "cmake-gui", size = { 800, 500 } },
	{ name = "nwg-look", size = { 660, 650 } },
	{ name = "qt6ct", size = { 660, 650 } },
	{ name = "org.gnome.FileRoller" },
	{ name = "nm-connection-editor" },
	{ name = "system-config-printer" },
	{ name = "org.gnome.eog" },
	{ name = "virt-manager" },
	{ name = "thunar" },
}

for i, window in ipairs(floating_windows) do
	hl.window_rule({
		match = { class = window.name },
		float = true,
	})
end

hl.layer_rule({
	blur = true,
	match = { namespace = "gtk-layer-shell" }
})
