hl.config({
    decoration = {
        blur = {
            enabled = true,
            size = 3,
            passes = 2,
        },
        rounding=12,
    },
    animations = {
        enabled = true,
        hl.curve("overshoot", { type = "bezier", points = { {0.05, 0.5}, {0.1, 1.1} } }),
        hl.animation({ leaf = "windows", enabled = true, speed = 1, bezier = "overshoot", style = "popin" }),
        hl.animation({ leaf = "workspaces", enabled = true, speed = 1, bezier = "overshoot" }),
    }
})

-- Removes the border on floating windows
hl.window_rule({
    border_size = 1,
    match = {
        float = true
    }
})

hl.window_rule({
    name = "browser-ws2",
    match = { class = "^(org\\.mozilla\\.firefox|firefox)$"},
    workspace = "2"
})

hl.window_rule({
    name = "discord",
    match = {class = "^(discord)$"},
    workspace = "3"
})
hl.window_rule({
    name = "steam",
    match = {class = "^(steam)$"},
    workspace = "5"
})
hl.window_rule({
    name = "steam",
    match = {class = "^(steam)$"},
    workspace = "3"
})


hl.window_rule({
    name = "chromium-pinned-pip-mode",
    match = {title = "Picture in picture"},
    float = true,
    pin = true,
    max_size = {952, 542}
})

hl.window_rule({
    name = "firefox-pinned-pip-mode",
    match = {class="org\\.mozilla\\.firefox|firefox", title = "Picture-in-Picture"},
    float = true,
    pin = true,
    max_size = {952, 542}
})

hl.window_rule({
    name = "floaty-terminal",
    match = {class="terminal-float"},
    float = true,
    move = {"415", "240"},
    size = {1050, 640}
})

hl.window_rule({ match = { float = false, workspace = "w[tv1]s[false]" }, border_size = 0 })
hl.window_rule({ match = { float = false, workspace = "f[1]s[false]" },   border_size = 0 })
