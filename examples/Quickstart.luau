local MainUI = assert(loadstring(game:HttpGet("https://raw.githubusercontent.com/feath3red/MainUI/7bd72bb6f9776a8c8aa9b7148e9e84ebf1f3e6d6/MainUI.luau")))()
local app = MainUI.new({ Title = "MainUI", Theme = "Ink", Hotkey = "RightShift" })
local home = app:Tab("Studio", "Home")
local mix = app:Tab("Audio", "Music")

home:Section("Workspace")
local focus = home:Toggle({
    Id = "focus",
    Name = "Focus mode",
    Default = true,
    Callback = function(on)
        app:Notify(on and "Focus on" or "Focus off")
    end,
})
home:Slider({
    Id = "fov",
    Name = "Field of view",
    Min = 40,
    Max = 100,
    Default = 70,
    Callback = function(v)
        workspace.CurrentCamera.FieldOfView = v
    end,
})
home:Dropdown({ Id = "quality", Name = "Quality", Items = { "Balanced", "High", "Low" } })
home:Input({ Id = "name", Name = "Project name", Placeholder = "Untitled" })
home:Keybind({
    Id = "shortcut",
    Name = "Toggle focus",
    Default = "F",
    OnPress = function()
        focus:Set(not focus:Get())
    end,
})
home:Button({
    Name = "Preview",
    Icon = "Play",
    Primary = true,
    Callback = function()
        local title = app:Get("name"):Get()
        app:Notify((title == "" and "Untitled" or title) .. " / " .. app:Get("quality"):Get())
    end,
})
mix:Section("Mixer")
for _, name in ipairs({ "Music", "Effects", "Ambience" }) do
    mix:Slider({ Id = name, Name = name, Min = 0, Max = 100, Step = 5, Default = 75, Suffix = "%" })
end
mix:Toggle({ Id = "mute", Name = "Mute all" })
mix:Label("Demo controls. Connect a Callback to each sound group in your experience.")
