hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })

hl.config({
    general = {
        layout = "scrolling",
        gaps_in = 4,
        gaps_out = 8,
        border_size = 2,
    },
    scrolling = {
        column_width = 1.0,
        explicit_column_widths = "0.333, 0.5, 0.667, 1.0",
    },
    input = {
        kb_layout = "us",
    },
    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo = true,
        allow_session_lock_restore = true,
    },
})

hl.animation({ leaf = "global", enabled = true, speed = 2.5, bezier = "default" })

for workspace = 1, 5 do
    hl.workspace_rule({ workspace = tostring(workspace), persistent = true })
end

hl.window_rule({
    match = { class = "dev.noctalia.Noctalia" },
    float = true,
    size = "monitor_w*0.5625 monitor_h*0.85",
})

hl.on("hyprland.start", function()
    hl.exec_cmd("noctalia")
end)

local function run(command)
    return hl.dsp.exec_cmd(command)
end

local function noctalia(command)
    return run("noctalia msg " .. command)
end

hl.bind("ALT + Return", run("ghostty"))
hl.bind("ALT + Space", noctalia("panel-toggle launcher"))
hl.bind("ALT + S", noctalia("panel-toggle control-center"))
hl.bind("ALT + V", noctalia("panel-toggle clipboard"))
hl.bind("ALT + SHIFT + S", noctalia("screenshot-region"))
hl.bind("SUPER + L", run("pidof hyprlock || hyprlock"))
hl.bind("ALT + B", run("zen-beta"))
hl.bind("ALT + Q", hl.dsp.window.close())
hl.bind("ALT + SHIFT + Escape", noctalia("panel-toggle session"))

hl.bind("ALT + H", hl.dsp.focus({ direction = "left" }))
hl.bind("ALT + J", hl.dsp.focus({ direction = "down" }))
hl.bind("ALT + K", hl.dsp.focus({ direction = "up" }))
hl.bind("ALT + L", hl.dsp.focus({ direction = "right" }))

hl.bind("ALT + SHIFT + H", hl.dsp.layout("swapcol l"))
hl.bind("ALT + SHIFT + J", hl.dsp.window.move({ direction = "down" }))
hl.bind("ALT + SHIFT + K", hl.dsp.window.move({ direction = "up" }))
hl.bind("ALT + SHIFT + L", hl.dsp.layout("swapcol r"))

hl.bind("ALT + comma", hl.dsp.layout("consume_or_expel prev"))
hl.bind("ALT + period", hl.dsp.layout("consume_or_expel next"))

hl.bind("ALT + F", hl.dsp.window.fullscreen())
hl.bind("ALT + SHIFT + F", hl.dsp.window.float({ action = "toggle" }))
hl.bind("ALT + minus", hl.dsp.layout("colresize -conf"))
hl.bind("ALT + equal", hl.dsp.layout("colresize +conf"))

for workspace, key in ipairs({ "Y", "U", "I", "O", "P" }) do
    hl.bind("ALT + " .. key, hl.dsp.focus({ workspace = workspace }))
    hl.bind("ALT + SHIFT + " .. key, hl.dsp.window.move({ workspace = workspace }))
end

hl.bind("ALT + Tab", hl.dsp.focus({ workspace = "previous" }))
hl.bind("ALT + SHIFT + Tab", hl.dsp.workspace.move({ monitor = "+1" }))

hl.bind("ALT + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind("ALT + mouse:273", hl.dsp.window.resize(), { mouse = true })

local held = { locked = true, repeating = true }
hl.bind("XF86AudioRaiseVolume", run("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), held)
hl.bind("XF86AudioLowerVolume", run("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), held)
hl.bind("XF86AudioMute", run("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true })
