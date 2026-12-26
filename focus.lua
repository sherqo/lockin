-- Focus mode: keys, the notes window, and telling `focus` when something changes. The rules are there.
local focus = "~/.local/bin/focus"
local state = os.getenv("HOME") .. "/.cache/focus.json"

hl.bind("SUPER + period", hl.dsp.exec_cmd(focus), { description = "Focus mode: start, or stop early" })
hl.bind("SUPER + SHIFT + period", hl.dsp.exec_cmd(focus .. " note"), { description = "Focus mode: notes" })
hl.window_rule({ match = { class = "focus-notes" }, float = true, center = true, size = { 900, 600 } })

local function tell(what)
    local f = io.open(state) -- only during a session
    if f then
        f:close()
        hl.exec_cmd(focus .. " " .. what)
    end
end

local function window(w)
    if w then tell("window " .. w.address) end
end

hl.on("workspace.active", function() tell("workspace") end)
hl.on("window.open", window)
hl.on("window.move_to_workspace", window)
