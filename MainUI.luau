local Players = game:GetService("Players")
local Input = game:GetService("UserInputService")
local Tween = game:GetService("TweenService")
local Http = game:GetService("HttpService")
local UI = { Version = "1.0.0" }
local px, box = UDim2.fromOffset, UDim2.new
local function new(kind, parent, props)
    local obj = Instance.new(kind)
    for k, v in pairs(props or {}) do
        obj[k] = v
    end
    obj.Parent = parent
    return obj
end
local function round(obj, r)
    new("UICorner", obj, { CornerRadius = UDim.new(0, r) })
    return obj
end
local function circle(x, y, r)
    local points = {}
    for i = 0, 16 do
        local a = i * math.pi / 8
        table.insert(points, x + r * math.cos(a))
        table.insert(points, y + r * math.sin(a))
    end
    return points
end
local icons = {
    Main = { { 3, 19, 3, 5, 12, 15, 21, 5, 21, 19 }, { 8, 19, 12, 23, 16, 19 } },
    Home = { { 3, 10, 12, 3, 21, 10, 21, 21, 15, 21, 15, 14, 9, 14, 9, 21, 3, 21, 3, 10 } },
    Settings = { { 3, 6, 9, 6 }, { 15, 6, 21, 6 }, circle(12, 6, 3), { 3, 17, 5, 17 }, { 11, 17, 21, 17 }, circle(
        8,
        17,
        3
    ) },
    Search = { circle(10, 10, 7), { 15, 15, 21, 21 } },
    Check = { { 4, 12, 10, 18, 21, 6 } },
    Close = { { 5, 5, 19, 19 }, { 19, 5, 5, 19 } },
    Down = { { 5, 9, 12, 16, 19, 9 } },
    Minus = { { 4, 12, 20, 12 } },
    Plus = { { 4, 12, 20, 12 }, { 12, 4, 12, 20 } },
    Bolt = { { 14, 2, 4, 14, 11, 14, 10, 22, 20, 10, 13, 10, 14, 2 } },
    Key = { circle(8, 8, 5), { 12, 12, 21, 21 }, { 18, 18, 21, 15 } },
    Play = { { 6, 3, 21, 12, 6, 21, 6, 3 } },
    User = { circle(12, 7, 4), { 4, 21, 4, 18, 7, 15, 17, 15, 20, 18, 20, 21 } },
    Save = { { 4, 3, 17, 3, 21, 7, 21, 21, 4, 21, 4, 3 }, { 8, 3, 8, 9, 16, 9, 16, 3 }, { 8, 21, 8, 15, 16, 15, 16, 21 } },
    Sun = {
        circle(12, 12, 5),
        { 12, 1, 12, 3 },
        { 12, 21, 12, 23 },
        { 1, 12, 3, 12 },
        { 21, 12, 23, 12 },
        { 4, 4, 6, 6 },
        { 18, 18, 20, 20 },
        { 4, 20, 6, 18 },
        { 18, 6, 20, 4 },
    },
    Code = { { 8, 6, 2, 12, 8, 18 }, { 16, 6, 22, 12, 16, 18 }, { 14, 3, 10, 21 } },
    Music = { { 9, 17, 9, 5, 21, 3, 21, 15 }, circle(6, 17, 3), circle(18, 15, 3) },
    Heart = { { 12, 21, 3, 12, 2, 7, 5, 4, 9, 4, 12, 7, 15, 4, 19, 4, 22, 7, 21, 12, 12, 21 } },
    Grid = {},
    Info = { circle(12, 12, 10), { 12, 11, 12, 17 }, { 12, 7, 12, 7.5 } },
    Folder = { { 3, 5, 10, 5, 13, 8, 21, 8, 21, 20, 3, 20, 3, 5 } },
    Game = { { 3, 9, 6, 6, 18, 6, 21, 9, 23, 18, 20, 20, 15, 15, 9, 15, 4, 20, 1, 18, 3, 9 }, { 6, 11, 10, 11 }, {
        8,
        9,
        8,
        13,
    }, {
        16,
        11,
        17,
        11,
    } },
}
for _, x in ipairs({ 3, 14 }) do
    for _, y in ipairs({ 3, 14 }) do
        table.insert(icons.Grid, { x, y, x + 7, y, x + 7, y + 7, x, y + 7, x, y })
    end
end
UI.Icons = icons
function UI.Icon(parent, name, size, color, weight)
    size = size or 20
    local holder = new("Frame", parent, { Name = name, Size = px(size, size), BackgroundTransparency = 1 })
    for _, p in ipairs(assert(icons[name], "Unknown icon: " .. name)) do
        for i = 1, #p - 2, 2 do
            local x, y, u, v = p[i], p[i + 1], p[i + 2], p[i + 3]
            local dx, dy = u - x, v - y
            local w = weight or math.max(1.6, size / 11)
            round(
                new(
                    "Frame",
                    holder,
                    {
                        BorderSizePixel = 0,
                        BackgroundColor3 = color or Color3.new(1, 1, 1),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = box((x + u) / 48, 0, (y + v) / 48, 0),
                        Size = px(math.sqrt(dx * dx + dy * dy) * size / 24 + w * 0.65, w),
                        Rotation = math.deg(math.atan2(dy, dx)),
                    }
                ),
                10
            )
        end
    end
    return holder
end
local palettes = {
    Ink = { "101218", "191C24", "262B37", "F4F5FA", "ACB3C5", "B5ABFF" },
    Tide = { "091719", "122528", "213A3C", "EFFDFC", "9CBFC1", "66E6CA" },
    Ember = { "1B1516", "281F21", "3D3032", "FFF4EE", "CBB3AE", "FFAA82" },
    Paper = { "EFF1F6", "FFFFFF", "DFE4EE", "151C2B", "535E71", "5743CA" },
}
local themes = { "Ink", "Tide", "Ember", "Paper" }
local function contains(list, v)
    return table.find(list, v) ~= nil
end
local function call(fn, ...)
    if fn then
        task.spawn(fn, ...)
    end
end
function UI.new(opts)
    opts = opts or {}
    local app, tabs, registry, ordered, links = {}, {}, {}, {}, {}
    local bindings = setmetatable({}, { __mode = "k" })
    local colors, current, capture, drag, toast
    local unlocked = not opts.ValidateKey
    local motion, alive = opts.Motion ~= false, true
    local theme = opts.Theme or "Ink"
    local function palette()
        colors = {}
        for i, v in ipairs(assert(palettes[theme], "Unknown theme")) do
            colors[i] = Color3.fromHex(v)
        end
    end
    palette()
    local function animate(obj, props, time)
        if motion then
            Tween:Create(obj, TweenInfo.new(time or 0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), props)
                :Play()
        else
            for k, v in pairs(props) do
                obj[k] = v
            end
        end
    end
    local function paint(obj, index, prop, smooth)
        prop = prop or "BackgroundColor3"
        bindings[obj] = bindings[obj] or {}
        bindings[obj][prop] = index
        if smooth then
            animate(obj, { [prop] = colors[index] })
        else
            obj[prop] = colors[index]
        end
        return obj
    end
    local function frame(parent, pos, size, bg, r, kind)
        local f = new(
            kind or "Frame",
            parent,
            { Position = pos, Size = size, BorderSizePixel = 0, BackgroundTransparency = bg and 0 or 1 }
        )
        if bg then
            paint(f, bg)
        end
        if r then
            round(f, r)
        end
        return f
    end
    local function label(parent, text, pos, size, n, tone, bold, center, kind)
        local l = new(
            kind or "TextLabel",
            parent,
            {
                BackgroundTransparency = 1,
                Position = pos,
                Size = size,
                Text = text,
                Font = bold and Enum.Font.GothamBold or Enum.Font.Gotham,
                TextSize = n,
                TextTruncate = Enum.TextTruncate.AtEnd,
                TextXAlignment = center and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left,
            }
        )
        return paint(l, tone or 4, "TextColor3")
    end
    local function button(parent, text, pos, size, bg, fn)
        local b = round(label(parent, text, pos, size, 14, bg == 6 and 1 or 4, true, true, "TextButton"), 10)
        b.AutoButtonColor = false
        if bg then
            b.BackgroundTransparency = 0
            paint(b, bg)
        end
        local scale = new("UIScale", b, { Scale = 1 })
        b.InputBegan:Connect(function(i)
            if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
                animate(scale, { Scale = 0.97 }, 0.09)
            end
        end)
        b.InputEnded:Connect(function()
            animate(scale, { Scale = 1 })
        end)
        b.Activated:Connect(fn)
        return b
    end
    local function icon(parent, name, pos, n, tone)
        local f = UI.Icon(parent, name, n, colors[tone])
        f.Position = pos
        for _, s in ipairs(f:GetChildren()) do
            paint(s, tone)
        end
        return f
    end
    local function list(parent, gap)
        return new("UIListLayout", parent, { Padding = UDim.new(0, gap), SortOrder = Enum.SortOrder.LayoutOrder })
    end
    local function scroll(parent)
        local f = frame(parent, px(0, 0), box(1, 0, 1, 0), nil, nil, "ScrollingFrame")
        f.CanvasSize = px(0, 0)
        f.AutomaticCanvasSize = Enum.AutomaticSize.Y
        f.ScrollBarThickness = 2
        f.ScrollBarImageTransparency = 0.6
        f.ScrollingDirection = Enum.ScrollingDirection.Y
        return f
    end
    local gui = new("ScreenGui", opts.Parent or Players.LocalPlayer:WaitForChild("PlayerGui"), {
        Name = "MainUI",
        ResetOnSpawn = false,
        DisplayOrder = opts.DisplayOrder or 10,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    })
    app.Gui = gui
    local surface = frame(gui, px(0, 0), box(1, 0, 1, 0))
    local win = frame(surface, box(0.5, 0, 0.5, 0), px(740, 480), 1, 18)
    win.AnchorPoint = Vector2.new(0.5, 0.5)
    local head = frame(win, px(0, 0), box(1, 0, 0, 60))
    icon(head, "Main", px(18, 16), 26, 6)
    label(head, opts.Title or "MainUI", px(56, 0), box(1, -116, 1, 0), 18, 4, true)
    icon(
        button(head, "", box(1, -54, 0, 8), px(44, 44), nil, function()
            app:Show(false)
        end),
        "Minus",
        px(12, 12),
        20,
        5
    )
    local open = button(surface, "", box(0, 12, 0.5, -24), px(48, 48), 2, function()
        app:Show(true)
    end)
    icon(open, "Main", px(11, 11), 26, 6)
    open.Visible = false
    local nav = scroll(win)
    local layout = list(nav, 5)
    local body = frame(win, px(0, 0), px(0, 0))
    local mobile
    local function resize()
        local s = surface.AbsoluteSize
        mobile = opts.Layout == "Touch"
            or (opts.Layout ~= "Desktop" and (s.X < 660 or Input.TouchEnabled and not Input.KeyboardEnabled))
        win.Size = px(math.min(780, s.X - 20), math.min(536, s.Y - 20))
        win.Position = box(0.5, 0, 0.5, 0)
        nav.Position = mobile and box(0, 12, 1, -65) or px(14, 64)
        nav.Size = mobile and box(1, -24, 0, 60) or box(0, 164, 1, -80)
        layout.FillDirection = mobile and Enum.FillDirection.Horizontal or Enum.FillDirection.Vertical
        nav.ScrollingDirection = mobile and Enum.ScrollingDirection.X or Enum.ScrollingDirection.Y
        nav.AutomaticCanvasSize = mobile and Enum.AutomaticSize.X or Enum.AutomaticSize.Y
        nav.CanvasPosition = Vector2.zero
        body.Position = mobile and px(12, 58) or px(194, 64)
        body.Size = mobile and box(1, -24, 1, -132) or box(1, -210, 1, -80)
        for _, t in ipairs(tabs) do
            t.b.Size = mobile and px(math.clamp(math.floor((s.X - 54) / #tabs), 74, 120), 54) or box(1, -4, 0, 46)
            t.mark.Position = mobile and box(0.5, -10, 0, 6) or px(12, 13)
            t.title.Position = mobile and px(2, 27) or px(44, 0)
            t.title.Size = mobile and box(1, -4, 0, 24) or box(1, -48, 1, 0)
            t.title.TextSize = mobile and 12 or 14
            t.title.TextXAlignment = mobile and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left
        end
    end
    surface:GetPropertyChangedSignal("AbsoluteSize"):Connect(resize)
    local function track(signal, fn)
        table.insert(links, signal:Connect(fn))
    end
    local function pointer(obj, begin)
        obj.InputBegan:Connect(function(i)
            if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
                drag = { input = i, move = begin(i.Position) }
            end
        end)
    end
    pointer(head, function(p)
        local origin = win.AbsolutePosition - surface.AbsolutePosition + win.AbsoluteSize / 2
        return function(q)
            if mobile then
                return
            end
            local h = win.AbsoluteSize / 2
            local m = surface.AbsoluteSize - h
            win.Position = px(math.clamp(origin.X + q.X - p.X, h.X, m.X), math.clamp(origin.Y + q.Y - p.Y, h.Y, m.Y))
        end
    end)
    track(Input.InputChanged, function(i)
        if
            drag
            and drag.move
            and (
                i == drag.input
                or i.UserInputType == Enum.UserInputType.MouseMovement
                    and drag.input.UserInputType == Enum.UserInputType.MouseButton1
            )
        then
            drag.move(i.Position)
        end
    end)
    track(Input.InputEnded, function(i)
        if drag and (i == drag.input or i.UserInputType == Enum.UserInputType.MouseButton1) then
            drag = nil
        end
    end)
    function app:Show(show)
        win.Visible = show
        open.Visible = not show
        drag = nil
        if capture then
            capture.draw()
            capture = nil
        end
    end
    function app:Notify(message, seconds)
        if not alive then
            return
        end
        if toast then
            toast:Destroy()
        end
        local f = frame(surface, box(0.5, 0, 0, -52), px(math.min(320, surface.AbsoluteSize.X - 28), 44), 3, 12)
        toast = f
        f.AnchorPoint = Vector2.new(0.5, 0)
        f.ZIndex = 10
        label(f, message, px(10, 0), box(1, -20, 1, 0), 14, 4, true, true)
        animate(f, { Position = box(0.5, 0, 0, 8) })
        task.delay(seconds or 2, function()
            if alive and toast == f then
                f:Destroy()
                toast = nil
            end
        end)
    end
    function app:Destroy()
        gui:Destroy()
    end
    gui.Destroying:Connect(function()
        alive = false
        for _, c in ipairs(links) do
            c:Disconnect()
        end
    end)
    local function bind(o, valid, render, default)
        assert(type(o.Id) == "string" and #o.Id > 0 and not registry[o.Id], "Missing or duplicate Id")
        local c = { id = o.Id, valid = valid, callback = o.Callback, default = default }
        function c:Get()
            return self.value
        end
        function c.draw()
            render(c.value)
        end
        function c:Set(v, silent)
            assert(valid(v), "Invalid value: " .. self.id)
            local changed = self.value ~= v
            self.value = v
            render(v)
            if changed and not silent then
                call(self.callback, v)
            end
            return self
        end
        c:Set(default, true)
        registry[o.Id] = c
        table.insert(ordered, c)
        return c
    end
    function app:Get(id)
        return assert(registry[id], "Unknown control")
    end
    function app:Export()
        local data = {}
        for _, c in ipairs(ordered) do
            data[c.id] = c.value
        end
        return Http:JSONEncode({ version = 1, values = data })
    end
    function app:Import(json, silent)
        local ok, d = pcall(Http.JSONDecode, Http, json)
        if not ok or type(d) ~= "table" or d.version ~= 1 or type(d.values) ~= "table" then
            return false, "Invalid profile"
        end
        local changed = {}
        for _, c in ipairs(ordered) do
            local v = d.values[c.id]
            if v ~= nil and not c.valid(v) then
                return false, c.id
            end
            if v ~= nil and v ~= c.value then
                table.insert(changed, c)
            end
        end
        for _, c in ipairs(changed) do
            c:Set(d.values[c.id], true)
        end
        if not silent then
            for _, c in ipairs(changed) do
                call(c.callback, c.value)
            end
        end
        return true
    end
    function app:Reset()
        for _, c in ipairs(ordered) do
            c:Set(c.default)
        end
    end
    function app:SetTheme(name)
        registry["ui.theme"]:Set(name)
    end
    function app:Tab(name, symbol)
        local t = {}
        t.b = button(nav, "", px(0, 0), px(0, 0), 3, function()
            t:Select()
        end)
        t.b.LayoutOrder = #tabs + 1
        t.mark = icon(t.b, symbol or "Grid", px(0, 0), 20, 5)
        t.title = label(t.b, name, px(0, 0), px(0, 0), 14, 5, true)
        t.page = scroll(body)
        t.page.Visible = false
        list(t.page, 8)
        table.insert(tabs, t)
        function t:Select()
            current = self
            for _, a in ipairs(tabs) do
                local active = a == self
                a.page.Visible = active
                animate(a.b, { BackgroundTransparency = active and 0 or 1 })
                paint(a.title, active and 4 or 5, "TextColor3", true)
                for _, s in ipairs(a.mark:GetChildren()) do
                    paint(s, active and 6 or 5, nil, true)
                end
            end
            self.page.Position = px(0, 9)
            animate(self.page, { Position = px(0, 0) }, 0.25)
        end
        local function row(text, h, right)
            local r = frame(t.page, px(0, 0), box(1, -5, 0, h or 56), 2, 12)
            if text then
                label(r, text, px(16, 0), box(1, -(right or 86), 0, 56), 14, 4, true)
            end
            return r
        end
        function t:Section(text)
            return label(t.page, text, px(0, 0), box(1, -6, 0, 30), 13, 5, true)
        end
        function t:Label(text)
            local r = row(nil, 0)
            r.AutomaticSize = Enum.AutomaticSize.Y
            local l = label(r, text, px(14, 0), box(1, -28, 0, 0), 14, 5)
            l.TextWrapped = true
            l.TextTruncate = Enum.TextTruncate.None
            l.AutomaticSize = Enum.AutomaticSize.Y
            new("UIPadding", r, { PaddingTop = UDim.new(0, 14), PaddingBottom = UDim.new(0, 14) })
            return l
        end
        function t:Button(o)
            local b = button(t.page, "", px(0, 0), box(1, -5, 0, 52), o.Primary and 6 or 2, function()
                call(o.Callback)
            end)
            label(b, o.Name, px(16, 0), box(1, -60, 1, 0), 14, o.Primary and 1 or 4, true)
            icon(b, o.Icon or "Play", box(1, -36, 0.5, -10), 20, o.Primary and 1 or 6)
            return b
        end
        function t:Toggle(o)
            local r = row(o.Name)
            local rail = frame(r, box(1, -60, 0.5, -13), px(44, 26), 3, 14)
            local knob = frame(rail, px(4, 4), px(18, 18), 5, 10)
            local c = bind(o, function(v)
                return type(v) == "boolean"
            end, function(v)
                paint(rail, v and 6 or 3, nil, true)
                paint(knob, v and 1 or 5, nil, true)
                animate(knob, { Position = px(v and 22 or 4, 4) })
                if o.Id == "ui.motion" then
                    motion = v
                end
            end, o.Default == true)
            button(r, "", px(0, 0), box(1, 0, 1, 0), nil, function()
                c:Set(not c:Get())
            end)
            return c
        end
        function t:Slider(o)
            local lo, hi, step = o.Min or 0, o.Max or 100, o.Step or 1
            assert(hi > lo and step > 0, "Invalid slider range")
            local r = row(o.Name, 86, 108)
            local value = label(r, "", box(1, -100, 0, 0), px(84, 56), 14, 6, true)
            value.TextXAlignment = Enum.TextXAlignment.Right
            local hit = frame(r, px(0, 40), box(1, 0, 0, 46))
            hit.Active = true
            local rail = frame(hit, px(20, 19), box(1, -40, 0, 6), 3, 4)
            local fill = frame(rail, px(0, 0), px(0, 6), 6, 4)
            local dot = frame(rail, px(0, 0), px(16, 16), 6, 9)
            local function snap(x)
                if x >= hi then
                    return hi
                end
                return math.clamp(lo + math.round((x - lo) / step) * step, lo, hi)
            end
            local c = bind(o, function(v)
                return type(v) == "number" and v >= lo and v <= hi and math.abs(v - snap(v)) < 1e-7
            end, function(v)
                local a = (v - lo) / (hi - lo)
                value.Text = string.format("%.7g", v) .. (o.Suffix or "")
                animate(fill, { Size = box(a, 0, 1, 0) }, 0.09)
                animate(dot, { Position = box(a, -8, 0.5, -8) }, 0.09)
            end, o.Default or lo)
            pointer(hit, function(p)
                local function move(q)
                    local a = math.clamp((q.X - rail.AbsolutePosition.X) / math.max(1, rail.AbsoluteSize.X), 0, 1)
                    c:Set(snap(lo + a * (hi - lo)))
                end
                move(p)
                return move
            end)
            return c
        end
        function t:Dropdown(o)
            local items = o.Items
            assert(#items > 0, "Empty dropdown")
            local r = row(o.Name, 56, 158)
            local val = label(r, "", box(1, -148, 0, 0), px(104, 56), 14, 6, true)
            val.TextXAlignment = Enum.TextXAlignment.Right
            local arrow = icon(r, "Down", box(1, -34, 0, 19), 18, 5)
            local menu = frame(r, px(8, 56), box(1, -16, 1, -62))
            menu.Visible = false
            list(menu, 3)
            local function expand(on)
                menu.Visible = on
                r.Size = box(1, -5, 0, on and 62 + #items * 47 or 56)
                animate(arrow, { Rotation = on and 180 or 0 })
            end
            local c = bind(o, function(v)
                return type(v) == "string" and contains(items, v)
            end, function(v)
                val.Text = v
                if o.Id == "ui.theme" then
                    theme = v
                    palette()
                    for obj, props in pairs(bindings) do
                        for prop, index in pairs(props) do
                            animate(obj, { [prop] = colors[index] })
                        end
                    end
                end
            end, o.Default or items[1])
            button(r, "", px(0, 0), box(1, 0, 0, 56), nil, function()
                expand(not menu.Visible)
            end)
            for _, v in ipairs(items) do
                button(menu, v, px(0, 0), box(1, 0, 0, 44), 3, function()
                    expand(false)
                    c:Set(v)
                end)
            end
            return c
        end
        function t:Input(o)
            local r = row(nil, 92)
            label(r, o.Name, px(14, 0), box(1, -28, 0, 36), 14, 4, true)
            local b = round(label(r, "", px(10, 36), box(1, -20, 0, 46), 14, 4, false, true, "TextBox"), 9)
            b.ClearTextOnFocus = false
            b.PlaceholderText = o.Placeholder or ""
            b.BackgroundTransparency = 0
            paint(b, 3)
            local c = bind(o, function(v)
                return type(v) == "string" and #v <= (o.MaxBytes or 256)
            end, function(v)
                b.Text = v
            end, o.Default or "")
            b.FocusLost:Connect(function()
                if c.valid(b.Text) then
                    c:Set(b.Text)
                else
                    c.draw()
                    app:Notify("Text too long")
                end
            end)
            return c
        end
        function t:Keybind(o)
            local r = row(o.Name, 56, 136)
            local c
            local b = button(r, "", box(1, -116, 0, 6), px(108, 44), 3, function()
                if capture then
                    capture.draw()
                end
                capture = c
                c.button.Text = "Press key"
            end)
            local keys = Enum.KeyCode:GetEnumItems()
            local function valid(v)
                for _, k in ipairs(keys) do
                    if k.Name == v and k ~= Enum.KeyCode.Unknown and k ~= Enum.KeyCode.Escape then
                        return true
                    end
                end
                return false
            end
            c = bind(o, valid, function(v)
                b.Text = v
            end, o.Default or "F")
            c.button = b
            c.press = o.OnPress
            return c
        end
        resize()
        if not current or current == app.Settings then
            t:Select()
        else
            t.b.BackgroundTransparency = 1
        end
        return t
    end
    local settings = app:Tab("Settings", "Settings")
    app.Settings = settings
    settings.b.LayoutOrder = 10000
    settings:Section("Appearance")
    settings:Dropdown({ Name = "Theme", Id = "ui.theme", Items = themes, Default = theme })
    settings:Toggle({ Name = "Animations", Id = "ui.motion", Default = motion })
    settings:Keybind({
        Name = "Show / hide",
        Id = "ui.key",
        Default = opts.Hotkey or "RightShift",
        OnPress = function()
            app:Show(not win.Visible)
        end,
    })
    track(Input.InputBegan, function(i, processed)
        if not unlocked or Input:GetFocusedTextBox() or i.UserInputType ~= Enum.UserInputType.Keyboard then
            return
        end
        local key = i.KeyCode.Name
        if capture then
            local c = capture
            capture = nil
            if c.valid(key) then
                c:Set(key)
            else
                c.draw()
            end
        elseif not processed then
            for _, c in ipairs(ordered) do
                if c.press and c.value == key then
                    call(c.press)
                end
            end
        end
    end)
    local profiles = opts.Profiles or {}
    settings:Section("Profiles")
    local slot = settings:Dropdown({ Name = "Slot", Id = "ui.slot", Items = { "Personal", "Studio", "Travel" } })
    settings:Button({
        Name = "Save profile",
        Icon = "Save",
        Callback = function()
            local data = app:Export()
            local name = slot:Get()
            if opts.Save then
                local ok, result = pcall(opts.Save, name, data)
                if not ok or result == false then
                    app:Notify("Save failed")
                    return
                end
            end
            profiles[name] = data
            app:Notify(opts.Save and "Profile saved" or "Saved for this session")
        end,
    })
    settings:Button({
        Name = "Load profile",
        Icon = "Folder",
        Callback = function()
            local name = slot:Get()
            local data = profiles[name]
            if opts.Load then
                local ok, result = pcall(opts.Load, name)
                if not ok then
                    app:Notify("Load failed")
                    return
                end
                data = result
            end
            if alive then
                app:Notify(data and app:Import(data) and "Profile loaded" or "No valid profile")
            end
        end,
    })
    settings:Button({
        Name = "Restore defaults",
        Icon = "Settings",
        Callback = function()
            app:Reset()
        end,
    })
    settings:Section("MainUI   /   " .. UI.Version)
    settings:Label("github.com/feath3red/MainUI")
    if opts.ValidateKey then
        local gate = frame(win, px(0, 0), box(1, 0, 1, 0), 1, 18)
        gate.Active = true
        gate.ZIndex = 4
        head.Visible = false
        body.Visible = false
        nav.Visible = false
        icon(gate, "Key", box(0.5, -14, 0.5, -91), 28, 6)
        local entry =
            round(label(gate, "", box(0.1, 0, 0.5, -40), box(0.8, 0, 0, 48), 16, 4, false, true, "TextBox"), 10)
        entry.BackgroundTransparency = 0
        paint(entry, 3)
        entry.PlaceholderText = "Access key"
        local busy = false
        button(gate, "Unlock", box(0.1, 0, 0.5, 20), box(0.8, 0, 0, 48), 6, function()
            if busy then
                return
            end
            busy = true
            local key = entry.Text
            entry.Text = ""
            local ok, accepted = pcall(opts.ValidateKey, key)
            busy = false
            if not alive then
                return
            end
            if ok and accepted == true then
                gate:Destroy()
                unlocked = true
                head.Visible = true
                body.Visible = true
                nav.Visible = true
                call(opts.OnUnlock)
            else
                app:Notify("Access denied")
            end
        end)
    end
    if motion and opts.Intro ~= false then
        local intro = frame(win, px(0, 0), box(1, 0, 1, 0), 1, 18)
        intro.ZIndex = 6
        intro.Active = true
        local mark = icon(intro, "Main", box(0.5, -21, 0.5, -16), 42, 6)
        animate(mark, { Position = box(0.5, -21, 0.5, -38) }, 0.5)
        local rail = frame(intro, box(0.5, -64, 0.5, 30), px(128, 4), 3, 3)
        local bar = frame(rail, px(0, 0), px(0, 4), 6, 3)
        animate(bar, { Size = box(1, 0, 1, 0) }, 0.76)
        task.delay(0.8, function()
            if alive then
                intro:Destroy()
            end
        end)
    end
    return app
end
return UI
