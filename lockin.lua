-- Lockin: keys, the notes window, and telling `lockin` when something changes. The rules are there.
local lockin = "~/.local/bin/lockin"
local state = os.getenv("HOME") .. "/.cache/lockin.json"

hl.bind("SUPER + period", hl.dsp.exec_cmd(lockin), { description = "Lockin: start, or stop early" })
hl.bind("SUPER + SHIFT + period", hl.dsp.exec_cmd(lockin .. " note"), { description = "Lockin: notes" })
hl.window_rule({ match = { class = "lockin-notes" }, float = true, center = true, size = { 900, 600 } })

local function tell(what)
    local f = io.open(state) -- only during a session
    if f then
        f:close()
        hl.exec_cmd(lockin .. " " .. what)
    end
end

local function window(w)
    if w then tell("window " .. w.address) end
end

hl.on("workspace.active", function() tell("workspace") end)
hl.on("window.open", window)
hl.on("window.move_to_workspace", window)
