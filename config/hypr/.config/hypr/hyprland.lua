-- ============================================================================
-- Hyprland configuration (Lua format, Hyprland 0.57+)
-- Migrated from the legacy `hyprland.conf` format.
-- ----------------------------------------------------------------------------
-- NOTE: `hyprland.conf` (legacy format) is kept in this repo as a fallback
-- for Hyprland versions that do not support Lua config yet. On Hyprland 0.57+
-- only this `hyprland.lua` file is read.
-- ============================================================================

-- ============== environment variables (Chinese input / fcitx5) ==============

hl.env("GTK_IM_MODULE", "fcitx")
hl.env("QT_IM_MODULE",  "fcitx")
hl.env("XMODIFIERS",    "@im=fcitx")
hl.env("SDL_IM_MODULE", "fcitx")

-- ============== monitors ==============
-- 空 output = 匹配所有显示器，自动用各自原生分辨率；换屏/换机无需修改
hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = 1,
})

-- ============== workspaces ==============

hl.workspace_rule({ workspace = "1", monitor = "0" })
hl.workspace_rule({ workspace = "2", monitor = "0" })

-- ============== look & feel ==============

hl.config({
    general = {
        border_size = 2,
        gaps_in     = 5,
        gaps_out    = 10,
        layout      = "dwindle",
        col = {
            active_border   = "rgba(33ccffee)",
            inactive_border = "rgba(555555ff)",
        },
    },

    decoration = {
        rounding = 12,
        blur = {
            enabled  = true,
            size     = 1,
            passes   = 3,
            contrast = 1.0,
        },
        shadow = {
            enabled        = true,
            color          = "rgba(0000005f)",
            color_inactive = "rgba(0000003f)",
            range          = 25,
        },
    },

    animations = {
        enabled = true,
    },

    input = {
        kb_layout    = "cn,us",
        kb_variant   = "",
        kb_model     = "",
        kb_options   = "grp:alt_shift_toggle",
        follow_mouse = 0,
        touchpad = {
            natural_scroll = true,
            tap_to_click   = true,
        },
    },

    misc = {
        disable_hyprland_logo = true,
    },
})

-- ============== animations ==============

hl.curve("myBezier", { type = "bezier", points = { {0.05, 0.9}, {0.1, 1.05} } })

hl.animation({ leaf = "windows",    enabled = true, speed = 7,  bezier = "myBezier" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 7,  bezier = "default", style = "popin 80%" })
hl.animation({ leaf = "border",     enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "fade",       enabled = true, speed = 7,  bezier = "default" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 6,  bezier = "default" })

-- ============== window rules ==============

-- Fix some dragging issues with XWayland
hl.window_rule({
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

-- MIGRATE: 微信文件选择框（Qt xcb + XWayland 定位异常）如需强制放到外接屏，参考：
-- hl.window_rule({
--     name    = "wechat-file-dialog",
--     match   = { class = "^(wechat)$", title = "^(Open)$" },
--     monitor = "HDMI-A-1",
--     center  = true,
--     float   = true,
-- })

-- ============== autostart ==============

hl.on("hyprland.start", function()
    hl.exec_cmd("fcitx5 -d")
    hl.exec_cmd("waybar")
    hl.exec_cmd("mako")
    hl.exec_cmd("hypridle")
    -- MIGRATE: update monitor outputs and wallpaper path if needed
    hl.exec_cmd("swaybg -i ~/.config/wallpaper/wuwa_mengzhou.png -m fill")
end)

-- ============== keybindings ==============

local mainMod = "SUPER"

-- apps
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd("kitty"))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd("rofi -show drun"))
-- MIGRATE: update WeChat path or comment out if not installed
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("env QT_QPA_PLATFORM=xcb ~/Downloads/WeChatLinux_x86_64.AppImage"))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("google-chrome-stable"))
hl.bind(mainMod .. " + F", hl.dsp.exec_cmd("thunar"))
hl.bind(mainMod .. " + S", hl.dsp.exec_cmd("grim - | wl-copy"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd('grim -g "$(slurp)" - | wl-copy'))

-- window actions
hl.bind(mainMod .. " + C", hl.dsp.window.close())
hl.bind(mainMod .. " + M", hl.dsp.exit())
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen({ action = "toggle" }))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + SHIFT + P", hl.dsp.exec_cmd("~/.config/hypr/scripts/etx-menubar-pin.sh"))

-- layout
hl.bind(mainMod .. " + T", hl.dsp.layout("togglesplit"))

-- focus
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- move window
hl.bind(mainMod .. " + SHIFT + left",  hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + up",    hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + down",  hl.dsp.window.move({ direction = "down" }))

-- resize window
hl.bind(mainMod .. " + CTRL + left",  hl.dsp.window.resize({ x = -80, y = 0,   relative = true }))
hl.bind(mainMod .. " + CTRL + right", hl.dsp.window.resize({ x = 80,  y = 0,   relative = true }))
hl.bind(mainMod .. " + CTRL + up",    hl.dsp.window.resize({ x = 0,   y = -80, relative = true }))
hl.bind(mainMod .. " + CTRL + down",  hl.dsp.window.resize({ x = 0,   y = 80,  relative = true }))

-- workspaces 1-6
for i = 1, 6 do
    hl.bind(mainMod .. " + " .. i,         hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }))
end

-- move current workspace to monitor
hl.bind(mainMod .. " + SHIFT + comma",  hl.dsp.workspace.move({ monitor = "l" }))
hl.bind(mainMod .. " + SHIFT + period", hl.dsp.workspace.move({ monitor = "r" }))

-- mouse binds
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- lock
hl.bind("ALT + L", hl.dsp.exec_cmd("pidof hyprlock || hyprlock"))

-- multimedia keys (volume + media playback)
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })
