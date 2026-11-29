local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")

local Library = {}
Library.__index = Library

local Window = {}
Window.__index = Window

local Tab = {}
Tab.__index = Tab

local SubTab = {}
SubTab.__index = SubTab

local Theme = {
    Background = Color3.fromRGB(10, 12, 18),
    Surface = Color3.fromRGB(17, 20, 29),
    Surface2 = Color3.fromRGB(23, 27, 38),
    Surface3 = Color3.fromRGB(30, 35, 48),
    Border = Color3.fromRGB(47, 55, 72),
    Text = Color3.fromRGB(241, 245, 255),
    Muted = Color3.fromRGB(139, 151, 174),
    Accent = Color3.fromRGB(205, 212, 224),
    Accent2 = Color3.fromRGB(145, 154, 170),
    Good = Color3.fromRGB(210, 220, 230),
    Bad = Color3.fromRGB(190, 195, 205)
}

local function create(className, properties, parent)
    local object = Instance.new(className)
    for key, value in pairs(properties or {}) do
        object[key] = value
    end
    object.Parent = parent
    return object
end

local function corner(parent, radius)
    return create("UICorner", { CornerRadius = UDim.new(0, radius or 8) }, parent)
end

local function stroke(parent, color, transparency)
    return create("UIStroke", {
        Color = color or Theme.Border,
        Transparency = transparency or 0,
        Thickness = 1
    }, parent)
end

local function tween(object, duration, properties)
    local info = TweenInfo.new(duration or 0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
    local animation = TweenService:Create(object, info, properties)
    animation:Play()
    return animation
end

local function safeCallback(callback, ...)
    if type(callback) ~= "function" then
        return
    end
    task.spawn(function(...)
        local ok, err = pcall(callback, ...)
        if not ok then
            warn("[CodexUI] Callback error: " .. tostring(err))
        end
    end, ...)
end

local function cleanName(value)
    local result = tostring(value or "Config"):gsub("[^%w_%-]", "_")
    if result == "" then
        result = "Config"
    end
    return result
end

local function getGuiParent()
    if type(gethui) == "function" then
        local ok, result = pcall(gethui)
        if ok and result then
            return result
        end
    end
    local player = Players.LocalPlayer
    if player then
        return player:WaitForChild("PlayerGui")
    end
    return game:GetService("CoreGui")
end

local function makeText(parent, text, size, color, font)
    return create("TextLabel", {
        BackgroundTransparency = 1,
        Text = tostring(text or ""),
        TextColor3 = color or Theme.Text,
        TextSize = size or 13,
        Font = font or Enum.Font.GothamMedium,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        Size = UDim2.new(1, 0, 1, 0)
    }, parent)
end

local function applyHover(button, normal, hovered)
    button.AutoButtonColor = false
    button.MouseEnter:Connect(function()
        tween(button, 0.14, { BackgroundColor3 = hovered })
    end)
    button.MouseLeave:Connect(function()
        tween(button, 0.14, { BackgroundColor3 = normal })
    end)
end

function Library:CreateWindow(options)
    options = options or {}

    local parent = getGuiParent()
    local guiName = cleanName(options.GuiName or "CodexUILibrary")
    local oldGui = parent:FindFirstChild(guiName)
    if oldGui then
        oldGui:Destroy()
    end

    local configName = cleanName(options.ConfigName or options.Title or "CodexUI")
    local folderName = cleanName(options.ConfigFolder or "CodexConfigs")
    local configPath = folderName .. "/" .. configName .. ".json"
    local adapter = options.ConfigAdapter

    local self = setmetatable({}, Window)
    self.Options = options
    self.Theme = options.Theme or Theme
    self.Theme = setmetatable({ Accent = Color3.fromRGB(205, 212, 224), Accent2 = Color3.fromRGB(145, 154, 170), Good = Color3.fromRGB(210, 220, 230), Bad = Color3.fromRGB(190, 195, 205) }, { __index = self.Theme })
    self.Side = string.lower(options.Side or "Left") == "right" and "Right" or "Left"
    self.AutoSave = options.AutoSave ~= false
    self.ConfigPath = configPath
    self.ConfigAdapter = adapter
    self.Config = {}
    self.Controls = {}
    self.Tabs = {}
    self.Connections = {}
    self.Destroyed = false
    self.Collapsed = false
    self._saveToken = 0
    self._controlCount = 0
    local camera = workspace.CurrentCamera
    local viewport = camera and camera.ViewportSize or Vector2.new(1280, 720)
    local available = Vector2.new(math.max(280, viewport.X - 24), math.max(220, viewport.Y - 24))
    local initialSidebarWidth = viewport.X < 600 and 104 or 142
    self.IsMobile = UserInputService.TouchEnabled -- retained only for API compatibility
    self.MinSize = Vector2.new(math.min(options.MinSize and options.MinSize.X or 300, available.X), math.min(options.MinSize and options.MinSize.Y or 230, available.Y))
    self.MaxSize = Vector2.new(math.min(options.MaxSize and options.MaxSize.X or 760, available.X), math.min(options.MaxSize and options.MaxSize.Y or 620, available.Y))
    local requestedSize = options.Size or Vector2.new(620, 430)
    self._lastSize = Vector2.new(
        math.clamp(requestedSize.X, self.MinSize.X, self.MaxSize.X),
        math.clamp(requestedSize.Y, self.MinSize.Y, self.MaxSize.Y)
    )

    self:_readConfig()

    self.Gui = create("ScreenGui", {
        Name = guiName,
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        DisplayOrder = options.DisplayOrder or 900
    }, parent)

    self.Main = create("Frame", {
        Name = "Window",
        AnchorPoint = self.Side == "Right" and Vector2.new(1, 0.5) or Vector2.new(0, 0.5),
        Position = self.Side == "Right" and UDim2.new(1, -18, 0.5, 0) or UDim2.new(0, 18, 0.5, 0),
        Size = UDim2.fromOffset(self._lastSize.X, self._lastSize.Y),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BorderSizePixel = 0,
        ClipsDescendants = true
    }, self.Gui)
    corner(self.Main, 12)
    stroke(self.Main, self.Theme.Border, 0.08)

    self.BackgroundGradient = create("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(8, 9, 12)),
            ColorSequenceKeypoint.new(0.30, Color3.fromRGB(36, 39, 46)),
            ColorSequenceKeypoint.new(0.52, Color3.fromRGB(75, 80, 91)),
            ColorSequenceKeypoint.new(0.76, Color3.fromRGB(29, 32, 39)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(8, 9, 12))
        }),
        Rotation = 0,
        Offset = Vector2.new(-1, 0)
    }, self.Main)
    self._gradientTweens = {}
    local function animateGradient(gradient, duration)
        local animation = TweenService:Create(
            gradient,
            TweenInfo.new(duration, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, true),
            { Offset = Vector2.new(1, 0) }
        )
        table.insert(self._gradientTweens, animation)
        animation:Play()
        return animation
    end
    self.BackgroundGradientTween = animateGradient(self.BackgroundGradient, options.GradientSpeed or 18)

    self.Header = create("Frame", {
        Name = "Header",
        Size = UDim2.new(1, 0, 0, 50),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BorderSizePixel = 0
    }, self.Main)
    local headerGradient = create("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(17, 19, 24)),
            ColorSequenceKeypoint.new(0.48, Color3.fromRGB(76, 82, 94)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(20, 22, 28))
        }),
        Rotation = 0,
        Offset = Vector2.new(-1, 0)
    }, self.Header)
    animateGradient(headerGradient, options.GradientSpeed or 12)

    local accentLine = create("Frame", {
        Name = "AccentLine",
        Position = UDim2.new(0, 0, 1, -2),
        Size = UDim2.new(1, 0, 0, 2),
        BackgroundColor3 = self.Theme.Accent,
        BorderSizePixel = 0
    }, self.Header)
    local accentPulse = TweenService:Create(accentLine, TweenInfo.new(1.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
        BackgroundTransparency = 0.42
    })
    table.insert(self._gradientTweens, accentPulse)
    accentPulse:Play()
    local accentGradient = create("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(115, 122, 136)),
            ColorSequenceKeypoint.new(0.5, self.Theme.Accent),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(238, 241, 246))
        }),
        Offset = Vector2.new(-1, 0)
    }, accentLine)
    local accentGradientTween = TweenService:Create(accentGradient, TweenInfo.new(3.8, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, true), {
        Offset = Vector2.new(1, 0)
    })
    table.insert(self._gradientTweens, accentGradientTween)
    accentGradientTween:Play()

    local title = makeText(self.Header, options.Title or "CODEX UI", 15, self.Theme.Text, Enum.Font.GothamBold)
    title.Position = UDim2.fromOffset(17, 5)
    title.Size = UDim2.new(1, -150, 0, 23)
    title.ZIndex = 6

    local subtitle = makeText(self.Header, options.Subtitle or "ADVANCED INTERFACE", 9, self.Theme.Muted, Enum.Font.GothamBold)
    subtitle.Position = UDim2.fromOffset(18, 27)
    subtitle.Size = UDim2.new(1, -150, 0, 13)
    subtitle.TextXAlignment = Enum.TextXAlignment.Left
    subtitle.ZIndex = 6

    self.DragArea = create("TextButton", {
        Name = "DragArea",
        Position = UDim2.fromOffset(0, 0),
        Size = UDim2.new(1, -88, 1, 0),
        BackgroundTransparency = 1,
        Text = "",
        AutoButtonColor = false,
        ZIndex = 5
    }, self.Header)

    self.CollapseButton = create("TextButton", {
        Name = "Collapse",
        Position = UDim2.new(1, -82, 0, 8),
        Size = UDim2.fromOffset(32, 30),
        BackgroundColor3 = self.Theme.Surface3,
        Text = "—",
        TextColor3 = self.Theme.Text,
        TextSize = 16,
        Font = Enum.Font.GothamBold,
        BorderSizePixel = 0
    }, self.Header)
    self.CollapseButton.ZIndex = 10
    corner(self.CollapseButton, 7)
    applyHover(self.CollapseButton, self.Theme.Surface3, self.Theme.Border)

    self.CloseButton = create("TextButton", {
        Name = "Close",
        Position = UDim2.new(1, -43, 0, 8),
        Size = UDim2.fromOffset(32, 30),
        BackgroundColor3 = Color3.fromRGB(70, 31, 43),
        Text = "×",
        TextColor3 = self.Theme.Bad,
        TextSize = 18,
        Font = Enum.Font.GothamBold,
        BorderSizePixel = 0
    }, self.Header)
    self.CloseButton.ZIndex = 10
    corner(self.CloseButton, 7)
    applyHover(self.CloseButton, Color3.fromRGB(70, 31, 43), Color3.fromRGB(100, 39, 55))

    self.FloatingToggle = create("TextButton", {
        Name = "CodexFloatingToggle",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0, 42, 0.5, 0),
        Size = UDim2.fromOffset(54, 54),
        BackgroundColor3 = Color3.fromRGB(20, 23, 31),
        BackgroundTransparency = 0.04,
        Text = "C",
        TextColor3 = self.Theme.Text,
        TextSize = 22,
        Font = Enum.Font.GothamBlack,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Visible = false,
        ZIndex = 100
    }, self.Gui)
    corner(self.FloatingToggle, 18)
    stroke(self.FloatingToggle, self.Theme.Accent, 0.12)
    local floatingGradient = create("UIGradient", {
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(18, 20, 27)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(95, 101, 114)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(23, 26, 34))
    }),
    Rotation = 35
}, self.FloatingToggle)

    self.Body = create("Frame", {
        Name = "Body",
        Position = UDim2.fromOffset(0, 50),
        Size = UDim2.new(1, 0, 1, -50),
        BackgroundTransparency = 1
    }, self.Main)

    self.Sidebar = create("ScrollingFrame", {
        Name = "MainTabs",
        Size = UDim2.new(0, initialSidebarWidth, 1, 0),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BorderSizePixel = 0,
        ScrollBarThickness = 2,
        ScrollBarImageColor3 = self.Theme.Accent,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollingDirection = Enum.ScrollingDirection.Y
    }, self.Body)
    local sidebarGradient = create("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(14, 18, 30)),
            ColorSequenceKeypoint.new(0.55, Color3.fromRGB(61, 68, 91)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(15, 17, 29))
        }),
        Rotation = 90,
        Offset = Vector2.new(0, -1)
    }, self.Sidebar)
    local sidebarTween = TweenService:Create(sidebarGradient, TweenInfo.new(options.GradientSpeed or 12, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, true), { Offset = Vector2.new(0, 1) })
    table.insert(self._gradientTweens, sidebarTween)
    sidebarTween:Play()
    create("UIPadding", {
        PaddingTop = UDim.new(0, 13),
        PaddingBottom = UDim.new(0, 76),
        PaddingLeft = UDim.new(0, 10),
        PaddingRight = UDim.new(0, 10)
    }, self.Sidebar)
    self.SidebarList = create("UIListLayout", {
        Padding = UDim.new(0, 7),
        SortOrder = Enum.SortOrder.LayoutOrder
    }, self.Sidebar)
    self.ProfilePanel = create("Frame", {
        Name = "FloatingUserIdentity",
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new(0, 7, 1, -10),
        Size = UDim2.fromOffset(initialSidebarWidth - 14, 54),
        BackgroundColor3 = Color3.fromRGB(25, 28, 35),
        BackgroundTransparency = 0.08,
        BorderSizePixel = 0,
        ZIndex = 30
    }, self.Body)
    corner(self.ProfilePanel, 9)
    stroke(self.ProfilePanel, self.Theme.Border, 0.18)
    local localPlayer = Players.LocalPlayer
    local avatar = create("ImageLabel", {
        Name = "Avatar",
        Position = UDim2.fromOffset(8, 8),
        Size = UDim2.fromOffset(36, 36),
        BackgroundColor3 = self.Theme.Surface3,
        Image = "",
        BorderSizePixel = 0,
        ZIndex = 31
    }, self.ProfilePanel)
    corner(avatar, 18)
    local identityName = makeText(self.ProfilePanel, localPlayer and localPlayer.DisplayName or "Player", 10, self.Theme.Text, Enum.Font.GothamBold)
    identityName.Position = UDim2.fromOffset(51, 8)
    identityName.Size = UDim2.new(1, -57, 0, 17)
    identityName.TextTruncate = Enum.TextTruncate.AtEnd
    identityName.ZIndex = 31
    local identityTag = makeText(self.ProfilePanel, localPlayer and ("@" .. localPlayer.Name) or "CODEX USER", 8, self.Theme.Muted)
    identityTag.Position = UDim2.fromOffset(51, 25)
    identityTag.Size = UDim2.new(1, -57, 0, 14)
    identityTag.TextTruncate = Enum.TextTruncate.AtEnd
    identityTag.ZIndex = 31
    if localPlayer then
        task.spawn(function()
            local ok, image = pcall(function()
                return Players:GetUserThumbnailAsync(localPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
            end)
            if ok and avatar.Parent then avatar.Image = image end
        end)
    end
    self.ProfilePanel.Visible = true

    self.Content = create("Frame", {
        Name = "Content",
        Position = UDim2.new(0, initialSidebarWidth, 0, 0),
        Size = UDim2.new(1, -initialSidebarWidth, 1, 0),
        BackgroundTransparency = 1
    }, self.Body)

    self.SubTabBar = create("ScrollingFrame", {
        Name = "SubTabs",
        Position = UDim2.fromOffset(13, 10),
        Size = UDim2.new(1, -26, 0, 37),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 2,
        ScrollBarImageColor3 = self.Theme.Accent,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.X,
        ScrollingDirection = Enum.ScrollingDirection.X
    }, self.Content)
    self.SubTabList = create("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        Padding = UDim.new(0, 7),
        SortOrder = Enum.SortOrder.LayoutOrder
    }, self.SubTabBar)

    self.Pages = create("Frame", {
        Name = "Pages",
        Position = UDim2.new(0, 0, 0, 49),
        Size = UDim2.new(1, 0, 1, -49),
        BackgroundTransparency = 1
    }, self.Content)

    self.ResizeHandle = create("TextButton", {
        Name = "ResizeHandle",
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.new(1, -3, 1, -3),
        Size = UDim2.fromOffset(30, 30),
        BackgroundTransparency = 1,
        Text = "◢",
        TextColor3 = self.Theme.Muted,
        TextSize = 18,
        Font = Enum.Font.GothamBold,
        AutoButtonColor = false,
        ZIndex = 20
    }, self.Main)

    self:_bindWindowInput()
    self.OpenScale = create("UIScale", { Scale = 0.90 }, self.Main)
    self.Main.BackgroundTransparency = 0.08
    tween(self.OpenScale, 0.32, { Scale = 1 })
    tween(self.Main, 0.32, { BackgroundTransparency = 0 })
    if workspace.CurrentCamera then
        table.insert(self.Connections, workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
            if self.Destroyed then return end
            local size = workspace.CurrentCamera.ViewportSize
            local availableWidth = math.max(280, size.X - 24)
            local availableHeight = math.max(220, size.Y - 24)
            self.MaxSize = Vector2.new(math.min(options.MaxSize and options.MaxSize.X or 760, availableWidth), math.min(options.MaxSize and options.MaxSize.Y or 620, availableHeight))
            self.MinSize = Vector2.new(math.min(options.MinSize and options.MinSize.X or 300, self.MaxSize.X), math.min(options.MinSize and options.MinSize.Y or 230, self.MaxSize.Y))
            local compact = size.X < 520
            local sideWidth = compact and 104 or 142
            self.Sidebar.Size = UDim2.new(0, sideWidth, 1, 0)
            self.Content.Position = UDim2.new(0, sideWidth, 0, 0)
            self.Content.Size = UDim2.new(1, -sideWidth, 1, 0)
            self.ProfilePanel.Size = UDim2.fromOffset(sideWidth - 14, 54)
            self.ProfilePanel.Position = UDim2.new(0, 7, 1, -10)
            avatar.Visible = not compact
            identityName.Visible = not compact
            identityTag.Visible = not compact
            self:SetSize(math.min(self.Main.AbsoluteSize.X, self.MaxSize.X), math.min(self.Main.AbsoluteSize.Y, self.MaxSize.Y))
        end))
    end
    self.CollapseButton.MouseButton1Click:Connect(function()
        self:ToggleCollapse()
    end)
    self.CloseButton.MouseButton1Click:Connect(function()
        self:CollapseToFloating()
    end)
    self:_bindFloatingToggle()

    return self
end

function Window:_bindFloatingToggle()
    local button = self.FloatingToggle
    local dragging, moved = false, false
    local activeInput, startInput, startPosition
    local function pointer(input)
        return input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
    end
    button.InputBegan:Connect(function(input)
        if not pointer(input) then return end
        dragging = true
        moved = false
        activeInput = input
        startInput = input.Position
        startPosition = button.Position
    end)
    table.insert(self.Connections, UserInputService.InputChanged:Connect(function(input)
        if not dragging then return end
        if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then return end
        local delta = input.Position - startInput
        if delta.Magnitude > 6 then moved = true end
        if moved then
            local camera = workspace.CurrentCamera
            local viewport = camera and camera.ViewportSize or Vector2.new(1280, 720)
            local halfX, halfY = button.AbsoluteSize.X / 2, button.AbsoluteSize.Y / 2
            local x = math.clamp(startPosition.X.Offset + delta.X, halfX, viewport.X - halfX)
            local y = math.clamp(startPosition.Y.Offset + delta.Y, halfY, viewport.Y - halfY)
            button.Position = UDim2.fromOffset(x, y)
        end
    end))
    table.insert(self.Connections, UserInputService.InputEnded:Connect(function(input)
        if not dragging or (input ~= activeInput and input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch) then return end
        dragging = false
        activeInput = nil
        if not moved then self:RestoreFromFloating() end
    end))
end

function Window:CollapseToFloating()
    if self.Destroyed or self.Floating then return self end
    self._lastSize = self.Main.AbsoluteSize
    self.Floating = true
    local start = self.Main.AbsolutePosition
    self.FloatingToggle.Position = UDim2.fromOffset(start.X + self.Main.AbsoluteSize.X / 2, start.Y + self.Main.AbsoluteSize.Y / 2)
    self.FloatingToggle.Visible = true
    self.FloatingToggle.Size = UDim2.fromOffset(20, 20)
    self.FloatingToggle.BackgroundTransparency = 1
    tween(self.Main, 0.24, {BackgroundTransparency = 1, Size = UDim2.fromOffset(40, 40)})
    tween(self.FloatingToggle, 0.28, {Size = UDim2.fromOffset(54, 54), BackgroundTransparency = 0.04})
    task.delay(0.25, function()
        if self.Floating and not self.Destroyed then self.Main.Visible = false end
    end)
    return self
end

function Window:RestoreFromFloating()
    if self.Destroyed or not self.Floating then return self end
    self.Floating = false
    self.Main.Visible = true
    self.Main.Size = UDim2.fromOffset(40, 40)
    self.Main.BackgroundTransparency = 1
    self.FloatingToggle.Visible = false
    tween(self.Main, 0.28, {Size = UDim2.fromOffset(self._lastSize.X, self._lastSize.Y), BackgroundTransparency = 0})
    return self
end

function Window:SetFloatingVisible(visible)
    if visible then return self:CollapseToFloating() end
    return self:RestoreFromFloating()
end

function Window:_readConfig()
    if type(self.ConfigAdapter) == "table" and type(self.ConfigAdapter.Read) == "function" then
        local ok, data = pcall(self.ConfigAdapter.Read)
        if ok and type(data) == "table" then
            self.Config = data
        end
        return
    end

    if type(readfile) == "function" then
        local ok, raw = pcall(function()
            if type(isfile) == "function" and not isfile(self.ConfigPath) then
                return nil
            end
            return readfile(self.ConfigPath)
        end)
        if ok and type(raw) == "string" and raw ~= "" then
            local decoded, data = pcall(function()
                return HttpService:JSONDecode(raw)
            end)
            if decoded and type(data) == "table" then
                self.Config = data
            end
        end
    end
end

function Window:_writeConfig(data)
    if type(self.ConfigAdapter) == "table" and type(self.ConfigAdapter.Write) == "function" then
        local ok, result = pcall(self.ConfigAdapter.Write, data)
        return ok and result ~= false
    end

    if type(writefile) ~= "function" then
        return false
    end

    local ok = pcall(function()
        if type(isfolder) == "function" and type(makefolder) == "function" and not isfolder(self.ConfigPath:match("^(.+)/")) then
            makefolder(self.ConfigPath:match("^(.+)/"))
        elseif type(makefolder) == "function" and type(isfolder) ~= "function" then
            pcall(makefolder, self.ConfigPath:match("^(.+)/"))
        end
        writefile(self.ConfigPath, HttpService:JSONEncode(data))
    end)
    return ok
end

function Window:SaveConfig()
    local data = {}
    for flag, control in pairs(self.Controls) do
        if control.Value ~= nil then
            local value = control.Value
            if typeof(value) == "Color3" then
                data[flag] = { __type = "Color3", r = value.R, g = value.G, b = value.B }
            else
                data[flag] = value
            end
        end
    end
    self.Config = data
    local ok = self:_writeConfig(data)
    if not ok then
        warn("[CodexUI] AutoSave requires readfile/writefile or a ConfigAdapter")
    end
    return ok
end

function Window:LoadConfig()
    self:_readConfig()
    for flag, control in pairs(self.Controls) do
        local value = self.Config[flag]
        if value ~= nil and type(control.Set) == "function" then
            control:Set(value, true)
        end
    end
    return true
end

function Window:_markDirty()
    if not self.AutoSave or self.Destroyed then
        return
    end
    self._saveToken += 1
    local token = self._saveToken
    task.delay(0.45, function()
        if not self.Destroyed and token == self._saveToken then
            self:SaveConfig()
        end
    end)
end

function Window:_register(flag, defaultValue, setter)
    self._controlCount += 1
    local finalFlag = cleanName(flag or ("Control_" .. self._controlCount))
    if self.Controls[finalFlag] then
        warn("[CodexUI] Duplicate control flag: " .. finalFlag)
    end
    local savedValue = self.Config[finalFlag]
    local initialValue = defaultValue
    if savedValue ~= nil then
        initialValue = savedValue
    end
    local control = {
        Flag = finalFlag,
        Value = initialValue,
        Set = setter
    }
    self.Controls[finalFlag] = control
    return control, initialValue
end

function Window:_bindWindowInput()
    local dragging = false
    local resizing = false
    local dragStart
    local startPosition
    local resizeStart
    local startSize
    local activeInput

    local function isPointer(input)
        return input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch
    end

    self.DragArea.InputBegan:Connect(function(input)
        if isPointer(input) and not self.Collapsed then
            dragging = true
            activeInput = input
            dragStart = input.Position
            startPosition = self.Main.Position
        end
    end)

    self.ResizeHandle.InputBegan:Connect(function(input)
        if isPointer(input) and not self.Collapsed then
            resizing = true
            activeInput = input
            resizeStart = input.Position
            startSize = self.Main.AbsoluteSize
        end
    end)

    table.insert(self.Connections, UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            local camera = workspace.CurrentCamera
            local viewport = camera and camera.ViewportSize or Vector2.new(1280, 720)
            local size = self.Main.AbsoluteSize
            local anchor = self.Main.AnchorPoint
            local startLeft = startPosition.X.Scale * viewport.X + startPosition.X.Offset - anchor.X * size.X
            local startTop = startPosition.Y.Scale * viewport.Y + startPosition.Y.Offset - anchor.Y * size.Y
            local left = math.clamp(startLeft + delta.X, 0, math.max(0, viewport.X - size.X))
            local top = math.clamp(startTop + delta.Y, 0, math.max(0, viewport.Y - (self.Collapsed and 50 or size.Y)))
            self.Main.Position = UDim2.fromOffset(left + anchor.X * size.X, top + anchor.Y * size.Y)
        elseif resizing and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - resizeStart
            self:SetSize(startSize.X + delta.X, startSize.Y + delta.Y)
        end
    end))

    table.insert(self.Connections, UserInputService.InputEnded:Connect(function(input)
        if input == activeInput or input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
            resizing = false
            activeInput = nil
            if not self.Collapsed then
                self._lastSize = self.Main.AbsoluteSize
            end
        end
    end))
end

function Window:SetSize(width, height)
    local x = math.clamp(tonumber(width) or self._lastSize.X, self.MinSize.X, self.MaxSize.X)
    local y = math.clamp(tonumber(height) or self._lastSize.Y, self.MinSize.Y, self.MaxSize.Y)
    self._lastSize = Vector2.new(x, y)
    if not self.Collapsed then
        self.Main.Size = UDim2.fromOffset(x, y)
    end
    return self
end

function Window:SetSide(side)
    self.Side = string.lower(tostring(side)) == "right" and "Right" or "Left"
    local targetAnchor = self.Side == "Right" and Vector2.new(1, 0.5) or Vector2.new(0, 0.5)
    local targetPosition = self.Side == "Right" and UDim2.new(1, -18, 0.5, 0) or UDim2.new(0, 18, 0.5, 0)
    self.Main.AnchorPoint = targetAnchor
    tween(self.Main, 0.28, { Position = targetPosition })
    return self
end

function Window:SetDock(side)
    return self:SetSide(side)
end

function Window:SetProfileVisible(visible)
    if self.ProfilePanel then self.ProfilePanel.Visible = visible == true end
    return self
end

function Window:ToggleCollapse()
    if self.Destroyed then
        return self
    end
    if self.Collapsed then
        self.Collapsed = false
        self.Body.Visible = true
        self.ResizeHandle.Visible = true
        self.CollapseButton.Text = "—"
        tween(self.Main, 0.22, { Size = UDim2.fromOffset(self._lastSize.X, self._lastSize.Y) })
    else
        self._lastSize = self.Main.AbsoluteSize
        self.Collapsed = true
        self.ResizeHandle.Visible = false
        self.CollapseButton.Text = "□"
        tween(self.Main, 0.2, { Size = UDim2.fromOffset(self._lastSize.X, 50) }).Completed:Connect(function()
            if self.Collapsed and not self.Destroyed then
                self.Body.Visible = false
            end
        end)
    end
    return self
end

function Window:Destroy()
    if self.Destroyed then
        return
    end
    self.Destroyed = true
    for _, animation in ipairs(self._gradientTweens or {}) do
        pcall(function() animation:Cancel() end)
    end
    for _, connection in ipairs(self.Connections) do
        pcall(function()
            connection:Disconnect()
        end)
    end
    if self.Gui then
        self.Gui:Destroy()
    end
end

function Window:_selectMain(tab)
    if self.Destroyed or not tab then
        return
    end

    self.ActiveTab = tab

    -- Main tabs share one content area: hide all pages before showing
    -- the selected tab's active subtab to prevent stacked pages.
    for _, item in ipairs(self.Tabs) do
        local active = item == tab
        tween(item.Button, 0.13, {
            BackgroundColor3 = active and self.Theme.Surface3 or self.Theme.Surface,
            TextColor3 = active and self.Theme.Text or self.Theme.Muted
        })
        item.ButtonBar.Visible = active

        for _, sub in ipairs(item.SubTabs) do
            sub.Page.Visible = false
            sub.Button.Visible = active
            tween(sub.Button, 0.13, {
                BackgroundColor3 = self.Theme.Surface2,
                TextColor3 = self.Theme.Muted
            })
        end
    end

    local activeSub = tab.ActiveSubTab or tab.DefaultSubTab
    if activeSub then
        self:_selectSub(tab, activeSub)
    end

    self.SubTabBar.CanvasPosition = Vector2.new(0, 0)
end

function Window:_selectSub(tab, sub)
    if self.Destroyed or not tab or not sub then
        return
    end

    tab.ActiveSubTab = sub
    for _, item in ipairs(tab.SubTabs) do
        local active = item == sub
        item.Page.Visible = active
        item.Button.Visible = tab == self.ActiveTab
        if active then
            item.Page.BackgroundTransparency = 1
            tween(item.Page, 0.20, { BackgroundTransparency = 1 })
        end
        tween(item.Button, 0.13, {
            BackgroundColor3 = active and self.Theme.Surface3 or self.Theme.Surface2,
            TextColor3 = active and self.Theme.Accent or self.Theme.Muted
        })
    end
end

function Window:AddTab(name, icon)
    local tab = setmetatable({
        Window = self,
        Name = tostring(name or "Tab"),
        Icon = icon,
        SubTabs = {}
    }, Tab)

    local button = create("TextButton", {
        Name = cleanName(name),
        Size = UDim2.new(1, 0, 0, 39),
        BackgroundColor3 = self.Theme.Surface,
        Text = (icon and tostring(icon) .. "   " or "") .. tostring(name or "Tab"),
        TextTruncate = Enum.TextTruncate.AtEnd,
        TextWrapped = false,
        TextColor3 = self.Theme.Muted,
        TextSize = 12,
        Font = Enum.Font.GothamSemibold,
        TextXAlignment = Enum.TextXAlignment.Left,
        BorderSizePixel = 0,
        AutoButtonColor = false
    }, self.Sidebar)
    corner(button, 8)
    local buttonPadding = create("UIPadding", {
        PaddingLeft = UDim.new(0, 18),
        PaddingRight = UDim.new(0, 9)
    }, button)
    local buttonBar = create("Frame", {
        Name = "ActiveBar",
        Position = UDim2.new(0, 5, 0.18, 0),
        Size = UDim2.new(0, 3, 0.64, 0),
        BackgroundColor3 = self.Theme.Accent,
        BorderSizePixel = 0,
        Visible = false
    }, button)
    corner(buttonBar, 3)

    tab.Button = button
    tab.ButtonBar = buttonBar
    button.MouseButton1Click:Connect(function()
        self:_selectMain(tab)
    end)
    button.MouseEnter:Connect(function()
        if self.ActiveTab ~= tab then
            tween(button, 0.13, { BackgroundColor3 = self.Theme.Surface2 })
        end
    end)
    button.MouseLeave:Connect(function()
        if self.ActiveTab ~= tab then
            tween(button, 0.13, { BackgroundColor3 = self.Theme.Surface })
        end
    end)

    table.insert(self.Tabs, tab)
    tab.DefaultSubTab = tab:AddSubTab("General")
    tab.ActiveSubTab = tab.DefaultSubTab
    if #self.Tabs == 1 then
        self:_selectMain(tab)
    end
    return tab
end

function Tab:AddSubTab(name)
    local window = self.Window
    local sub = setmetatable({
        Window = window,
        Tab = self,
        Name = tostring(name or "Section"),
        _cardCount = 0
    }, SubTab)

    local button = create("TextButton", {
        Name = cleanName(name),
        Size = UDim2.fromOffset(math.clamp(utf8.len(tostring(name or "Section")) * 7 + 30, 84, 148), 30),
        BackgroundColor3 = window.Theme.Surface2,
        Text = tostring(name or "Section"),
        TextColor3 = window.Theme.Muted,
        TextSize = 11,
        Font = Enum.Font.GothamSemibold,
        BorderSizePixel = 0,
        AutoButtonColor = false
    }, window.SubTabBar)
    corner(button, 7)

    local page = create("ScrollingFrame", {
        Name = cleanName(name) .. "Page",
        Size = UDim2.new(1, -22, 1, -10),
        Position = UDim2.fromOffset(11, 3),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        ScrollBarImageColor3 = window.Theme.Accent,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        Visible = false
    }, window.Pages)
    create("UIPadding", {
        PaddingTop = UDim.new(0, 4),
        PaddingBottom = UDim.new(0, 12),
        PaddingLeft = UDim.new(0, 2),
        PaddingRight = UDim.new(0, 7)
    }, page)
    create("UIListLayout", {
        Padding = UDim.new(0, 9),
        SortOrder = Enum.SortOrder.LayoutOrder
    }, page)

    sub.Button = button
    sub.Page = page
    button.MouseButton1Click:Connect(function()
        window:_selectMain(self)
        window:_selectSub(self, sub)
    end)

    table.insert(self.SubTabs, sub)
    if not self.DefaultSubTab then
        self.DefaultSubTab = sub
    end

    button.Visible = window.ActiveTab == self
    if window.ActiveTab == self then
        window:_selectSub(self, self.ActiveSubTab or self.DefaultSubTab)
    else
        page.Visible = false
    end
    return sub
end

function Tab:_active()
    return self.ActiveSubTab or self.DefaultSubTab
end

function Tab:AddToggle(config)
    return self:_active():AddToggle(config)
end
function Tab:AddButton(config)
    return self:_active():AddButton(config)
end
function Tab:AddSelect(config)
    return self:_active():AddSelect(config)
end
function Tab:AddSlider(config)
    return self:_active():AddSlider(config)
end
function Tab:AddTextbox(config)
    return self:_active():AddTextbox(config)
end
function Tab:AddText(config)
    return self:_active():AddText(config)
end
function Tab:AddBox(config)
    return self:_active():AddBox(config)
end
function Tab:AddColorBar(config)
    return self:_active():AddColorBar(config)
end

function SubTab:_card(height)
    self._cardCount += 1
    local frame = create("Frame", {
        Name = "ControlCard_" .. self._cardCount,
        LayoutOrder = self._cardCount,
        Size = UDim2.new(1, -6, 0, height),
        BackgroundColor3 = self.Window.Theme.Surface,
        BackgroundTransparency = 0.04,
        BorderSizePixel = 0,
        ClipsDescendants = true
    }, self.Page)
    corner(frame, 9)
    stroke(frame, self.Window.Theme.Border, 0.34)
    return frame
end

function SubTab:_label(parent, text, y, size, color)
    local label = makeText(parent, text, size or 12, color or self.Window.Theme.Text)
    label.Position = UDim2.fromOffset(12, y)
    label.Size = UDim2.new(1, -24, 0, 18)
    return label
end

function SubTab:AddToggle(config)
    config = config or {}
    local window = self.Window
    local card = self:_card(54)
    self:_label(card, config.Name or "Toggle", 7, 12)
    if config.Description then
        local description = makeText(card, config.Description, 9, window.Theme.Muted)
        description.Position = UDim2.fromOffset(12, 27)
        description.Size = UDim2.new(1, -90, 0, 15)
    end

    local switch = create("TextButton", {
        Position = UDim2.new(1, -58, 0, 14),
        Size = UDim2.fromOffset(43, 24),
        BackgroundColor3 = window.Theme.Surface3,
        Text = "",
        BorderSizePixel = 0,
        AutoButtonColor = false
    }, card)
    corner(switch, 12)
    local knob = create("Frame", {
        Position = UDim2.fromOffset(3, 3),
        Size = UDim2.fromOffset(18, 18),
        BackgroundColor3 = window.Theme.Muted,
        BorderSizePixel = 0
    }, switch)
    corner(knob, 10)

    local control
    local function setValue(value, silent)
        value = value == true
        control.Value = value
        tween(switch, 0.15, { BackgroundColor3 = value and window.Theme.Accent or window.Theme.Surface3 })
        tween(knob, 0.15, {
            Position = value and UDim2.fromOffset(22, 3) or UDim2.fromOffset(3, 3),
            BackgroundColor3 = value and Color3.new(1, 1, 1) or window.Theme.Muted
        })
        if not silent then
            safeCallback(config.Callback, value)
            window:_markDirty()
        end
    end
    control = window:_register(config.Flag, config.Default or false, setValue)
    control.Set = setValue
    setValue(control.Value, true)
    switch.MouseButton1Click:Connect(function()
        setValue(not control.Value, false)
    end)
    return control
end

function SubTab:AddButton(config)
    config = config or {}
    local window = self.Window
    local card = self:_card(56)
    local button = create("TextButton", {
        Position = UDim2.fromOffset(8, 7),
        Size = UDim2.new(1, -16, 1, -14),
        BackgroundColor3 = window.Theme.Surface2,
        Text = tostring(config.Name or "Button") .. "    ›",
        TextColor3 = window.Theme.Text,
        TextSize = 12,
        Font = Enum.Font.GothamSemibold,
        BorderSizePixel = 0,
        AutoButtonColor = false
    }, card)
    corner(button, 7)
    stroke(button, window.Theme.Border, 0.5)
    applyHover(button, window.Theme.Surface2, window.Theme.Surface3)
    button.MouseButton1Click:Connect(function()
        tween(button, 0.07, { BackgroundColor3 = window.Theme.Accent2 })
        task.delay(0.09, function()
            if button.Parent then
                tween(button, 0.14, { BackgroundColor3 = window.Theme.Surface2 })
            end
        end)
        safeCallback(config.Callback)
    end)
    return button
end

function SubTab:AddSelect(config)
    config = config or {}
    local window = self.Window
    local options = config.Options or {}
    local multi = config.Multi == true
    local card = self:_card(68)
    self:_label(card, config.Name or "Select", 5, 11)

    local selectedText = create("TextLabel", {
        Position = UDim2.fromOffset(11, 29),
        Size = UDim2.new(1, -22, 0, 29),
        BackgroundColor3 = window.Theme.Surface2,
        Text = "",
        TextColor3 = window.Theme.Text,
        TextSize = 11,
        Font = Enum.Font.GothamMedium,
        TextXAlignment = Enum.TextXAlignment.Left,
        BorderSizePixel = 0
    }, card)
    corner(selectedText, 6)
    create("UIPadding", { PaddingLeft = UDim.new(0, 9), PaddingRight = UDim.new(0, 24) }, selectedText)
    local arrow = makeText(selectedText, "⌄", 15, window.Theme.Accent, Enum.Font.GothamBold)
    arrow.Size = UDim2.fromOffset(20, 29)
    arrow.Position = UDim2.new(1, -23, 0, 0)
    arrow.TextXAlignment = Enum.TextXAlignment.Center

    local list = create("ScrollingFrame", {
        Position = UDim2.fromOffset(11, 68),
        Size = UDim2.new(1, -22, 0, 0),
        BackgroundColor3 = window.Theme.Surface2,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        ScrollBarImageColor3 = window.Theme.Accent,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        Visible = false
    }, card)
    corner(list, 7)
    stroke(list, window.Theme.Border, 0.2)
    create("UIPadding", {
        PaddingTop = UDim.new(0, 5),
        PaddingBottom = UDim.new(0, 5),
        PaddingLeft = UDim.new(0, 5),
        PaddingRight = UDim.new(0, 5)
    }, list)
    create("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }, list)

    local control
    local expanded = false
    local optionButtons = {}
    local function contains(value, values)
        for _, item in ipairs(values) do
            if item == value then
                return true
            end
        end
        return false
    end
    local function displayValue(value)
        if multi then
            if #value == 0 then
                return config.Placeholder or "Select options..."
            end
            local shown = {}
            for index, item in ipairs(value) do
                if index > 3 then
                    table.insert(shown, "...")
                    break
                end
                table.insert(shown, tostring(item))
            end
            return table.concat(shown, ", ")
        end
        return value == nil and (config.Placeholder or "Choose an option...") or tostring(value)
    end
    local function updateOptionStyles()
        for value, button in pairs(optionButtons) do
            local active = multi and contains(value, control.Value) or (not multi and control.Value == value)
            button.TextColor3 = active and window.Theme.Accent or window.Theme.Text
            button.BackgroundColor3 = active and window.Theme.Surface3 or window.Theme.Surface2
        end
    end
    local function setValue(value, silent)
        if multi then
            if type(value) ~= "table" then
                value = {}
            end
            local clean = {}
            for _, item in ipairs(value) do
                if contains(item, options) and not contains(item, clean) then
                    table.insert(clean, item)
                end
            end
            value = clean
        elseif value ~= nil and not contains(value, options) then
            value = nil
        end
        control.Value = value
        selectedText.Text = displayValue(value)
        updateOptionStyles()
        if not silent then
            safeCallback(config.Callback, value)
            window:_markDirty()
        end
    end

    local defaultValue = config.Default
    if defaultValue == nil then
        defaultValue = multi and {} or options[1]
    end
    control = window:_register(config.Flag, defaultValue, setValue)
    control.Set = setValue

    for index, value in ipairs(options) do
        local optionButton = create("TextButton", {
            Name = "Option" .. index,
            Size = UDim2.new(1, 0, 0, 30),
            BackgroundColor3 = window.Theme.Surface2,
            Text = tostring(value),
            TextColor3 = window.Theme.Text,
            TextSize = 11,
            Font = Enum.Font.GothamMedium,
            TextXAlignment = Enum.TextXAlignment.Left,
            BorderSizePixel = 0,
            AutoButtonColor = false,
            LayoutOrder = index
        }, list)
        corner(optionButton, 5)
        create("UIPadding", { PaddingLeft = UDim.new(0, 8) }, optionButton)
        optionButtons[value] = optionButton
        optionButton.MouseButton1Click:Connect(function()
            if multi then
                local nextValue = table.clone(control.Value)
                local found = table.find(nextValue, value)
                if found then
                    table.remove(nextValue, found)
                else
                    table.insert(nextValue, value)
                end
                setValue(nextValue, false)
            else
                setValue(value, false)
                expanded = false
                list.Visible = false
                card.Size = UDim2.new(1, -6, 0, 68)
                arrow.Text = "⌄"
            end
        end)
        optionButton.MouseEnter:Connect(function()
            if not contains(value, multi and control.Value or { control.Value }) then
                tween(optionButton, 0.1, { BackgroundColor3 = window.Theme.Surface3 })
            end
        end)
        optionButton.MouseLeave:Connect(function()
            updateOptionStyles()
        end)
    end

    local function toggleList()
        expanded = not expanded
        list.Visible = expanded
        arrow.Text = expanded and "⌃" or "⌄"
        if expanded then
            local listHeight = math.clamp(#options * 34 + 10, 48, 176)
            list.Size = UDim2.new(1, -22, 0, listHeight)
            card.Size = UDim2.new(1, -6, 0, 76 + listHeight)
        else
            card.Size = UDim2.new(1, -6, 0, 68)
        end
    end
    local clickCatcher = create("TextButton", {
        BackgroundTransparency = 1,
        Text = "",
        Size = UDim2.fromScale(1, 1),
        AutoButtonColor = false,
        ZIndex = selectedText.ZIndex + 1
    }, selectedText)
    clickCatcher.MouseButton1Click:Connect(toggleList)

    setValue(control.Value, true)
    return control
end

function SubTab:AddSlider(config)
    config = config or {}
    local window = self.Window
    local min = tonumber(config.Min) or 0
    local max = tonumber(config.Max) or 100
    if max <= min then
        max = min + 1
    end
    local decimals = math.clamp(tonumber(config.Decimals) or 0, 0, 4)
    local multiplier = 10 ^ decimals
    local card = self:_card(78)
    self:_label(card, config.Name or "Slider", 7, 11)
    local valueLabel = makeText(card, "", 10, window.Theme.Accent, Enum.Font.GothamBold)
    valueLabel.Position = UDim2.new(1, -100, 0, 6)
    valueLabel.Size = UDim2.fromOffset(87, 18)
    valueLabel.TextXAlignment = Enum.TextXAlignment.Right

    local track = create("Frame", {
        Position = UDim2.fromOffset(12, 42),
        Size = UDim2.new(1, -24, 0, 7),
        BackgroundColor3 = window.Theme.Surface3,
        BorderSizePixel = 0
    }, card)
    corner(track, 5)
    local fill = create("Frame", {
        Size = UDim2.new(0, 0, 1, 0),
        BackgroundColor3 = window.Theme.Accent,
        BorderSizePixel = 0
    }, track)
    corner(fill, 5)
    local knob = create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0, 0, 0.5, 0),
        Size = UDim2.fromOffset(15, 15),
        BackgroundColor3 = window.Theme.Text,
        BorderSizePixel = 0
    }, track)
    corner(knob, 9)
    stroke(knob, window.Theme.Accent, 0)

    local control
    local dragging = false
    local function format(value)
        return string.format("%0." .. decimals .. "f", value) .. tostring(config.Suffix or "")
    end
    local function setValue(value, silent)
        value = math.clamp(tonumber(value) or min, min, max)
        value = math.floor(value * multiplier + 0.5) / multiplier
        control.Value = value
        local alpha = (value - min) / (max - min)
        fill.Size = UDim2.new(alpha, 0, 1, 0)
        knob.Position = UDim2.new(alpha, 0, 0.5, 0)
        valueLabel.Text = format(value)
        if not silent then
            safeCallback(config.Callback, value)
            window:_markDirty()
        end
    end
    control = window:_register(config.Flag, config.Default == nil and min or config.Default, setValue)
    control.Set = setValue
    setValue(control.Value, true)

    local function update(input)
        local alpha = math.clamp((input.Position.X - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
        setValue(min + (max - min) * alpha, false)
    end
    track.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            update(input)
        end
    end)
    table.insert(window.Connections, UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            update(input)
        end
    end))
    table.insert(window.Connections, UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end))
    return control
end

function SubTab:AddTextbox(config)
    config = config or {}
    local window = self.Window
    local card = self:_card(76)
    self:_label(card, config.Name or "Textbox", 6, 11)
    local input = create("TextBox", {
        Position = UDim2.fromOffset(10, 31),
        Size = UDim2.new(1, -20, 0, 33),
        BackgroundColor3 = window.Theme.Surface2,
        Text = "",
        PlaceholderText = config.Placeholder or "Type something...",
        PlaceholderColor3 = window.Theme.Muted,
        TextColor3 = window.Theme.Text,
        TextSize = 11,
        Font = Enum.Font.Gotham,
        TextXAlignment = Enum.TextXAlignment.Left,
        ClearTextOnFocus = config.ClearOnFocus == true,
        BorderSizePixel = 0
    }, card)
    corner(input, 6)
    create("UIPadding", { PaddingLeft = UDim.new(0, 9), PaddingRight = UDim.new(0, 9) }, input)

    local control
    local function setValue(value, silent)
        value = tostring(value or "")
        control.Value = value
        input.Text = value
        if not silent then
            safeCallback(config.Callback, value)
            window:_markDirty()
        end
    end
    control = window:_register(config.Flag, config.Default or "", setValue)
    control.Set = setValue
    setValue(control.Value, true)
    input.FocusLost:Connect(function(enterPressed)
        setValue(input.Text, false)
        if enterPressed then
            safeCallback(config.Entered, input.Text)
        end
    end)
    return control
end

function SubTab:AddText(config)
    config = type(config) == "table" and config or { Text = config }
    local card = self:_card(config.Height or 38)
    local label = makeText(card, config.Text or "Text", config.TextSize or 11, config.Color or self.Window.Theme.Muted, config.Font or Enum.Font.GothamMedium)
    label.Position = UDim2.fromOffset(12, 4)
    label.Size = UDim2.new(1, -24, 1, -8)
    label.TextWrapped = config.Wrapped ~= false
    label.TextYAlignment = Enum.TextYAlignment.Center
    return card
end

function SubTab:AddBox(config)
    config = type(config) == "table" and config or { Text = config }
    local card = self:_card(config.Height or 78)
    local accent = create("Frame", {
        Position = UDim2.fromOffset(0, 9),
        Size = UDim2.new(0, 3, 1, -18),
        BackgroundColor3 = config.Accent or self.Window.Theme.Accent2,
        BorderSizePixel = 0
    }, card)
    corner(accent, 3)
    local title = makeText(card, config.Title or "INFO", 11, self.Window.Theme.Text, Enum.Font.GothamBold)
    title.Position = UDim2.fromOffset(13, 8)
    title.Size = UDim2.new(1, -25, 0, 18)
    local body = makeText(card, config.Text or config.Description or "", 10, self.Window.Theme.Muted, Enum.Font.Gotham)
    body.Position = UDim2.fromOffset(13, 28)
    body.Size = UDim2.new(1, -25, 1, -34)
    body.TextWrapped = true
    body.TextYAlignment = Enum.TextYAlignment.Top
    return card
end

function SubTab:AddColorBar(config)
    config = config or {}
    local window = self.Window
    local card = self:_card(82)
    self:_label(card, config.Name or "Color Bar", 6, 11)
    local bar = create("Frame", {
        Position = UDim2.fromOffset(12, 38),
        Size = UDim2.new(1, -24, 0, 16),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BorderSizePixel = 0
    }, card)
    corner(bar, 6)
    create("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromHSV(0, 1, 1)),
            ColorSequenceKeypoint.new(0.17, Color3.fromHSV(0.17, 1, 1)),
            ColorSequenceKeypoint.new(0.34, Color3.fromHSV(0.34, 1, 1)),
            ColorSequenceKeypoint.new(0.51, Color3.fromHSV(0.51, 1, 1)),
            ColorSequenceKeypoint.new(0.68, Color3.fromHSV(0.68, 1, 1)),
            ColorSequenceKeypoint.new(0.85, Color3.fromHSV(0.85, 1, 1)),
            ColorSequenceKeypoint.new(1, Color3.fromHSV(1, 1, 1))
        })
    }, bar)
    local indicator = create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0, 0, 0.5, 0),
        Size = UDim2.fromOffset(5, 22),
        BackgroundColor3 = window.Theme.Text,
        BorderSizePixel = 0
    }, bar)
    corner(indicator, 3)
    stroke(indicator, window.Theme.Background, 0)
    local preview = create("Frame", {
        Position = UDim2.new(1, -37, 0, 7),
        Size = UDim2.fromOffset(25, 18),
        BackgroundColor3 = Color3.fromHSV(0.55, 1, 1),
        BorderSizePixel = 0
    }, card)
    corner(preview, 5)

    local control
    local function setValue(value, silent)
        local hue
        if typeof(value) == "Color3" then
            hue = select(1, value:ToHSV())
        elseif type(value) == "table" and value.__type == "Color3" then
            local restored = Color3.new(
                math.clamp(tonumber(value.r) or 0, 0, 1),
                math.clamp(tonumber(value.g) or 0, 0, 1),
                math.clamp(tonumber(value.b) or 0, 0, 1)
            )
            hue = select(1, restored:ToHSV())
        else
            hue = math.clamp(tonumber(value) or 0.55, 0, 1)
        end
        hue = math.clamp(hue, 0, 1)
        local color = Color3.fromHSV(hue, config.Saturation or 1, config.Value or 1)
        control.Value = color
        indicator.Position = UDim2.new(hue, 0, 0.5, 0)
        preview.BackgroundColor3 = color
        if not silent then
            safeCallback(config.Callback, color, hue)
            window:_markDirty()
        end
    end
    local defaultColor = config.Default or Color3.fromHSV(0.55, 1, 1)
    control = window:_register(config.Flag, defaultColor, setValue)
    control.Set = setValue
    setValue(control.Value, true)

    local dragging = false
    local function update(input)
        local hue = math.clamp((input.Position.X - bar.AbsolutePosition.X) / math.max(bar.AbsoluteSize.X, 1), 0, 1)
        setValue(hue, false)
    end
    bar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            update(input)
        end
    end)
    table.insert(window.Connections, UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            update(input)
        end
    end))
    table.insert(window.Connections, UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end))
    return control
end

Library.Theme = Theme
Library.Version = "2.0.0-Ethereal-Silver"
return Library
