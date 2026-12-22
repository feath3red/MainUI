<div align="center">
<img src="assets/cover.svg" alt="MainUI desktop and touch layout concept" width="100%">

**[Quickstart](#quickstart) · [Controls](#controls) · [Profiles](#profiles) · [Icons](#icons) · [Studio](#studio) · [MIT](LICENSE)**
</div>

MainUI is a single Luau module for Roblox. It builds its icons from rounded line segments, keeps each window's state independent and switches between a draggable sidebar layout and a touch layout with a bottom dock. The cover is an illustration.

## Quickstart

Run the [demo](examples/Quickstart.luau) in a client environment that exposes both `game:HttpGet` and `loadstring`. Standard Roblox LocalScripts don't expose this pair. Review remote code before running it. The example pins both files to specific commits.

```lua
assert(loadstring(game:HttpGet("https://raw.githubusercontent.com/feath3red/MainUI/bfacefae36576e2a77fa97c9a940d17b97dd30d8/examples/Quickstart.luau")))()
```

Press **RightShift** to hide or restore the window. On touch, tap the minimize button and use the floating logo to return. Press **F** to toggle focus. The FOV slider changes the local camera. The mixer is an example of control state, ready to wire to your audio system.

### Build your own

```lua
local MainUI = assert(loadstring(game:HttpGet("https://raw.githubusercontent.com/feath3red/MainUI/7bd72bb6f9776a8c8aa9b7148e9e84ebf1f3e6d6/MainUI.luau")))()
local app = MainUI.new({
    Title = "Afterhours",
    Theme = "Tide",
    Hotkey = "RightShift",
    Motion = true,
    Intro = true
})

local page = app:Tab("View", "Sun")
page:Section("Camera")
local wide = page:Toggle({
    Id = "wide", Name = "Wide angle",
    Callback = function(on)
        workspace.CurrentCamera.FieldOfView = on and 90 or 70
    end
})
page:Keybind({
    Id = "flip", Name = "Switch lens", Default = "G",
    OnPress = function() wide:Set(not wide:Get()) end
})
page:Button({
    Name = "Restore", Icon = "Check", Primary = true,
    Callback = function()
        app:Reset()
        app:Notify("Defaults restored")
    end
})
```

## Controls

Each value control needs a unique string `Id` and a visible `Name`. Reserve the `ui.` prefix for settings. Initial values are silent. A changed value runs `Callback(value)` asynchronously.

| Method | Fields beyond Name and Id | Result |
| --- | --- | --- |
| `page:Toggle(o)` | `Default = false` | boolean |
| `page:Slider(o)` | `Min = 0, Max = 100, Step = 1, Default = 50, Suffix = "%"` | number on the step grid |
| `page:Dropdown(o)` | `Items = {"Low", "High"}, Default = "Low"` | selected string |
| `page:Input(o)` | `Placeholder = "Title", MaxBytes = 256` | string on focus loss |
| `page:Keybind(o)` | `Default = "F", OnPress = function() end` | key name |
| `page:Button(o)` | `Icon = "Play", Primary = true, Callback = fn` | TextButton, no Id needed |
| `page:Section(text)` | heading | TextLabel |
| `page:Label(text)` | wrapping text | TextLabel |

Click a key name and press a new keyboard key. Escape cancels capture. Key names match Roblox KeyCode names. Bindings stay active while minimized and pause while typing. Keys shared by several actions trigger each action.

```lua
local control = app:Get("wide")
control:Set(true)
control:Set(false, true)
print(control:Get())
page:Select()
app:Show(false)
app:Show(true)
app:Notify("Connected", 3)
```

Call `app:Destroy()` to remove the window and disconnect input listeners. `app.Gui` is the ScreenGui. Pass `Parent` or `DisplayOrder` to override PlayerGui or layer 10.

## Appearance

| Theme | Surface | Accent |
| --- | --- | --- |
| Ink | graphite | lavender |
| Tide | deep teal | mint |
| Ember | espresso | apricot |
| Paper | cool white | violet |

Use `app:SetTheme("Paper")` or open Settings. Pass `Layout = "Touch"` or `Layout = "Desktop"` to force a layout. Auto mode uses the available width and touch/keyboard capabilities. Extra tabs scroll horizontally on phones. Disable startup animation with `Intro = false` or all transitions with `Motion = false`.

## Profiles

Settings includes Personal, Studio and Travel slots. By default they last for the window's lifetime. Pass a shared table as `Profiles` to reuse them across windows. Export after registering all controls.

```lua
local snapshot = app:Export()
local ok, field = app:Import(snapshot)
if not ok then warn(field) end
```

Import validates known fields before applying changes. Unknown IDs are ignored. Missing IDs keep their current values. Pass `true` as the second argument to silence callbacks. Profiles include text inputs, theme, animations and shortcuts. Keep private data out of controls.

For persistent Roblox storage install [Profiles.server.luau](examples/Profiles.server.luau) in ServerScriptService and use these options in your client. The sample limits requests to one per player every three seconds and saves up to 8 KiB per slot.

```lua
local remote = game:GetService("ReplicatedStorage"):WaitForChild("MainUIProfiles")
local app = MainUI.new({
    Save = function(slot, json) return remote:InvokeServer("save", slot, json) end,
    Load = function(slot) return remote:InvokeServer("load", slot) end
})
```

### Optional access screen

Supply your own RemoteFunction. Return exactly true to open the window. The key field is visible and excluded from profiles. Enforce permissions and rate limits on the server for every protected action. A client window alone cannot secure access.

```lua
local check = game:GetService("ReplicatedStorage"):WaitForChild("CheckAccess")
local app = MainUI.new({
    ValidateKey = function(value) return check:InvokeServer(value) end,
    OnUnlock = function() print("Welcome") end
})
```

## Icons

<img src="assets/logo.svg" width="56" align="right" alt="MainUI mark">

Main · Home · Settings · Search · Check · Close · Down · Minus · Plus · Bolt · Key · Play · User · Save · Sun · Code · Music · Heart · Grid · Info · Folder · Game

Each path is a series of x,y pairs on a 24 × 24 grid. Create separate paths for disconnected strokes. Set the size at construction. No icon fonts, image IDs or external assets are required.

```lua
MainUI.Icons.Peak = {{2, 20, 10, 5, 16, 15}, {13, 20, 18, 11, 23, 20}}
local mark = MainUI.Icon(parentFrame, "Peak", 24, Color3.fromHex("66E6CA"), 2)
mark.Position = UDim2.fromOffset(12, 12)
```

## Studio

Import [MainUI.rbxmx](MainUI.rbxmx) into ReplicatedStorage and place [Demo.client.luau](examples/Demo.client.luau) in StarterPlayerScripts as a LocalScript. Alternatively run the reviewed [installer](examples/Install.studio.luau) in the Studio Command Bar in Edit mode with HTTP requests enabled.

```lua
local MainUI = require(game:GetService("ReplicatedStorage"):WaitForChild("MainUI"))
```

[feath3red](https://github.com/feath3red) · [MIT License](LICENSE)
