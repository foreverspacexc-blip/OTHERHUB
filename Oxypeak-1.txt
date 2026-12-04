local controlValueA = 3238
local controlValueB = 1420
local controlFlagA = true
local controlFlagB = true
do
    do
        do
            do
                do
                    do
                        do
                            do
                                do
                                    local secondaryValue
                                    do
                                        if _G.oxymod then
                                            return
                                        end
                                        _G.oxymod = true
                                        cloneref = cloneref or function(inputValue)
                                            return inputValue
                                        end
                                        do
                                            local cloneReference = cloneref
                                            createInstance = Instance.new
                                            createTweenInfo = TweenInfo.new
                                            createUDim = UDim.new
                                            createUDim2 = UDim2.new
                                            fromOffset = UDim2.fromOffset
                                            createVector2 = Vector2.new
                                            createVector3 = Vector3.new
                                            createCFrame = CFrame.new
                                            colorFromRGB = Color3.fromRGB
                                            formatString = string.format
                                            clampValue = math.clamp
                                            floorValue = math.floor
                                            maxValue = math.max
                                            minValue = math.min
                                            arcSin = math.asin
                                            toRadians = math.rad
                                            randomValue = math.random
                                            bitwiseXor = bit32.bxor
                                            clearTable = table.clear
                                            concatTable = table.concat
                                            createTable = table.create
                                            findInTable = table.find
                                            insertIntoTable = table.insert
                                            stringByte = string.byte
                                            stringChar = string.char
                                            spawnTask = task.spawn
                                            delayTask = task.delay
                                            deferTask = task.defer
                                            waitTask = task.wait
                                            globalEnvironment = getgenv()
                                            ReplicatedStorage = cloneReference(game:GetService("ReplicatedStorage"))
                                            UserInputService = cloneReference(game:GetService("UserInputService"))
                                            httpService = cloneReference(game:GetService("HttpService"))
                                            local runService = cloneReference(game:GetService("RunService"))
                                            TweenService = cloneReference(game:GetService("TweenService"))
                                            Players = cloneReference(game:GetService("Players"))
                                            Debris = cloneReference(game:GetService("Debris"))
                                            local statsService = cloneReference(game:GetService("Stats"))
                                            Workspace = cloneReference(game:GetService("Workspace"))
                                            createTween = TweenService.Create
                                            teleportService = cloneReference(game:GetService("TeleportService"))
                                            repeat
                                                waitTask()
                                            until game:IsLoaded()
                                            localPlayer = Players.LocalPlayer
                                            name = localPlayer.Name
                                            currentCamera = Workspace.CurrentCamera
                                            Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
                                                currentCamera = Workspace.CurrentCamera
                                            end)
                                            remotes = ReplicatedStorage:WaitForChild("Remotes", 10)
                                            packages = ReplicatedStorage.Packages
                                            controllers = ReplicatedStorage.Controllers
                                            balls = Workspace.Balls
                                            alive = Workspace.Alive
                                            runtime = Workspace.Runtime
                                            dataPing = statsService.Network.ServerStatsItem["Data Ping"]
                                            heartbeat = runService.Heartbeat
                                            preSimulation = runService.PreSimulation
                                            postSimulation = runService.PostSimulation
                                        end
                                    end
                                    swordEventConnections = {
                                        parry_connections = {
                                        },
                                        fire_sword_connections = {
                                        },
                                        play_parry = nil,
                                        sword_fn = nil,
                                    }
                                    if remotes and type(getconnections) == "function" then
                                        do
                                            local parrySuccessAll = remotes:WaitForChild("ParrySuccessAll", 10)
                                            if parrySuccessAll then
                                                local tertiaryValue, quaternaryValue = pcall(getconnections, parrySuccessAll.OnClientEvent)
                                                if tertiaryValue and type(quaternaryValue) == "table" then
                                                    for _, auxiliaryValue in quaternaryValue, nil, nil do
                                                        do
                                                            local candidateValue, resultValue = pcall(function()
                                                                return auxiliaryValue.Function
                                                            end)
                                                            if candidateValue and type(resultValue) == "function" then
                                                                insertIntoTable(swordEventConnections.parry_connections, auxiliaryValue)
                                                                swordEventConnections.play_parry = resultValue
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                        local tertiaryValue = remotes:WaitForChild("FireSwordInfo", 10)
                                        if tertiaryValue then
                                            local quaternaryValue, auxiliaryValue = pcall(getconnections, tertiaryValue.OnClientEvent)
                                            if quaternaryValue and type(auxiliaryValue) == "table" then
                                                for _, candidateValue in auxiliaryValue, nil, nil do
                                                    local resultValue, errorValue = pcall(function()
                                                        return candidateValue.Function
                                                    end)
                                                    if resultValue and type(errorValue) == "function" then
                                                        insertIntoTable(swordEventConnections.fire_sword_connections, candidateValue)
                                                        swordEventConnections.sword_fn = errorValue
                                                    end
                                                end
                                            end
                                        end
                                    end
                                    configStorage = {
                                        folder = "oxymod",
                                    }
                                    configStorage.storage_ok = type(readfile) == "function" and type(writefile) == "function"
                                    configStorage.last_saved = {
                                    }
                                    configStorage.has_saved = false
                                    configStorage.defaults = {
                                        accuracy = 100,
                                        curve_keybind = false,
                                        manual_notify = false,
                                        curve_notify = false,
                                        curve_method = "camera",
                                        manual_spam = "E",
                                        mobile_triggerbot_button = false,
                                        mobile_manual_spam_button = false,
                                        ability_esp = false,
                                        auto_parry = false,
                                        ball_debug = false,
                                        ball_trail = false,
                                        auto_spam = false,
                                        random_target = false,
                                        unlock_all = false,
                                        last_equipped_sword = "",
                                        last_equipped_explosion = "",
                                        favorite_swords = {
                                        },
                                        favorite_explosions = {
                                        },
                                        deleted_swords = {
                                        },
                                        deleted_explosions = {
                                        },
                                        fflag_profile = "default",
                                        fflag_json = "",
                                        fflag_auto_load = false,
                                        antilag = false,
                                        no_render = false,
                                        device_spoof_type = "PC",
                                    }
                                    configStorage.path = configStorage.folder .. "/config.json"
                                    configStorage.fflag_folder = configStorage.folder .. "/fflags"
                                    configStorage.trim = function(inputValue)
                                        return tostring(inputValue or ""):match("^%s*(.-)%s*$")
                                    end
                                    configStorage.ensure_folder = function()
                                        local tertiaryValue = "function"
                                        if type(makefolder) ~= tertiaryValue then
                                            return
                                        end
                                        local quaternaryValue = "function"
                                        local conditionFlagA = false
                                        if type(isfolder) == quaternaryValue then
                                            local auxiliaryValue
                                            auxiliaryValue, conditionFlagA = pcall(isfolder, configStorage.folder)
                                            conditionFlagA = auxiliaryValue and conditionFlagA
                                        end
                                        if not conditionFlagA then
                                            pcall(makefolder, configStorage.folder)
                                        end
                                    end
                                    configStorage.ensure_fflag_folder = function()
                                        configStorage.ensure_folder()
                                        if type(makefolder) ~= "function" then
                                            return
                                        end
                                        local tertiaryValue = "function"
                                        local conditionFlagA = false
                                        if type(isfolder) == tertiaryValue then
                                            local quaternaryValue
                                            quaternaryValue, conditionFlagA = pcall(isfolder, configStorage.fflag_folder)
                                            conditionFlagA = quaternaryValue and conditionFlagA
                                        end
                                        if not conditionFlagA then
                                            pcall(makefolder, configStorage.fflag_folder)
                                        end
                                    end
                                    configStorage.copy = function(inputValue)
                                        local tertiaryValue = "table"
                                        if type(inputValue) ~= tertiaryValue then
                                            return inputValue
                                        end
                                        local ballState = {
                                        }
                                        for k, quaternaryValue in inputValue, nil, nil do
                                            ballState[k] = configStorage.copy(quaternaryValue)
                                        end
                                        return ballState
                                    end
                                    configStorage.equal = function(inputValue, secondaryInput)
                                        if inputValue == secondaryInput then
                                            return true
                                        end
                                        local tertiaryValue = "table"
                                        if type(inputValue) ~= tertiaryValue or type(secondaryInput) ~= "table" then
                                            return false
                                        end
                                        for k, quaternaryValue in inputValue, nil, nil do
                                            local auxiliaryValue = "table"
                                            if type(quaternaryValue) == auxiliaryValue then
                                                if not configStorage.equal(quaternaryValue, secondaryInput[k]) then
                                                    return false
                                                end
                                                continue
                                            end
                                            if secondaryInput[k] ~= quaternaryValue then
                                                return false
                                            end
                                        end
                                        for k in secondaryInput, nil, nil do
                                            if inputValue[k] == nil then
                                                return false
                                            end
                                        end
                                        return true
                                    end
                                    configStorage.valid_key = function(inputValue)
                                        if type(inputValue) ~= "string" then
                                            return false
                                        end
                                        local tertiaryValue, quaternaryValue = pcall(function()
                                            return Enum.KeyCode[inputValue]
                                        end)
                                        return tertiaryValue and quaternaryValue ~= nil
                                    end
                                    curveMethods = {
                                        "camera",
                                        "dot",
                                        "backwards",
                                        "slow",
                                        "upwards",
                                        "left",
                                        "right",
                                        "random",
                                    }
                                    configStorage.normalize = function(inputValue)
                                        local ballState = {
                                        }
                                        for k, tertiaryValue in configStorage.defaults, nil, nil do
                                            local conditionFlagA = type(inputValue) == "table" and inputValue[k] or nil
                                            local quaternaryValue = "table"
                                            if type(tertiaryValue) == quaternaryValue then
                                                ballState[k] = type(conditionFlagA) == "table" and configStorage.copy(conditionFlagA) or configStorage.copy(tertiaryValue)
                                            else
                                                ballState[k] = type(conditionFlagA) == type(tertiaryValue) and conditionFlagA or tertiaryValue
                                            end
                                        end
                                        ballState.accuracy = clampValue(floorValue(ballState.accuracy + 0.5), 1, 100)
                                        if not findInTable(curveMethods, ballState.curve_method) then
                                            ballState.curve_method = configStorage.defaults.curve_method
                                        end
                                        if not configStorage.valid_key(ballState.manual_spam) then
                                            ballState.manual_spam = configStorage.defaults.manual_spam
                                        end
                                        ballState.fflag_profile = configStorage.trim(ballState.fflag_profile)
                                        if ballState.fflag_profile == "" then
                                            ballState.fflag_profile = configStorage.defaults.fflag_profile
                                        end
                                        return ballState
                                    end
                                    do
                                        local data = nil
                                        if configStorage.storage_ok then
                                            configStorage.ensure_folder()
                                            pcall(function()
                                                data = httpService:JSONDecode(readfile(configStorage.path))
                                            end)
                                        end
                                        _G.config = configStorage.normalize(data)
                                    end
                                    config = _G.config
                                    configStorage.changed = function()
                                        if not configStorage.has_saved then
                                            return true
                                        end
                                        for k in configStorage.defaults, nil, nil do
                                            local tertiaryValue = configStorage.last_saved[k]
                                            local quaternaryValue = config[k]
                                            if type(tertiaryValue) == "table" or type(quaternaryValue) == "table" then
                                                if not configStorage.equal(tertiaryValue, quaternaryValue) then
                                                    return true
                                                end
                                                continue
                                            end
                                            if tertiaryValue ~= quaternaryValue then
                                                return true
                                            end
                                        end
                                        return false
                                    end
                                    configStorage.save = function()
                                        if not (not configStorage.storage_ok or not configStorage.changed()) then
                                            local ballState = {
                                            }
                                            for k, tertiaryValue in configStorage.defaults, nil, nil do
                                                local quaternaryValue = config[k]
                                                if type(tertiaryValue) == "table" then
                                                    ballState[k] = type(quaternaryValue) == "table" and configStorage.copy(quaternaryValue) or configStorage.copy(tertiaryValue)
                                                else
                                                    ballState[k] = type(quaternaryValue) == type(tertiaryValue) and quaternaryValue or tertiaryValue
                                                end
                                            end
                                            local tertiaryValue, quaternaryValue = pcall(function()
                                                return httpService:JSONEncode(ballState)
                                            end)
                                            if not tertiaryValue then
                                                return
                                            end
                                            configStorage.ensure_folder()
                                            if not pcall(writefile, configStorage.path, quaternaryValue) then
                                                return
                                            end
                                            for k in configStorage.defaults, nil, nil do
                                                local auxiliaryValue = ballState[k]
                                                configStorage.last_saved[k] = type(auxiliaryValue) == "table" and configStorage.copy(auxiliaryValue) or auxiliaryValue
                                            end
                                            configStorage.has_saved = true
                                            return
                                        end
                                        if not (controlValueA <= 3227) then
                                            return
                                        end
                                        while true do

                                        end
                                    end
                                    fflagProfiles = {
                                        dropdown = nil,
                                        path = function(inputValue)
                                            local tertiaryValue = configStorage.trim(inputValue)
                                            if tertiaryValue == "" then
                                                return nil, "profile name is empty"
                                            end
                                            local sanitizedProfileName = tertiaryValue:gsub("[<>:\"/\\|%?%*%c]", "_"):sub(1, 64)
                                            return configStorage.fflag_folder .. "/" .. sanitizedProfileName .. ".json", nil, sanitizedProfileName
                                        end,
                                        decode = function(inputValue)
                                            if type(inputValue) ~= "string" or configStorage.trim(inputValue) == "" then
                                                return nil, "fflags json is empty"
                                            end
                                            local tertiaryValue, quaternaryValue = pcall(function()
                                                return httpService:JSONDecode(inputValue)
                                            end)
                                            if not tertiaryValue or type(quaternaryValue) ~= "table" then
                                                return nil, "invalid fflags json"
                                            end
                                            local ballState = {
                                            }
                                            local auxiliaryValue = 0
                                            for k, candidateValue in quaternaryValue, nil, nil do
                                                local resultValue = "string"
                                                if type(k) ~= resultValue or configStorage.trim(k) == "" then
                                                    return nil, "every fflag needs a valid string name"
                                                end
                                                local errorValue = "string"
                                                if type(candidateValue) ~= errorValue and type(candidateValue) ~= "number" and type(candidateValue) ~= "boolean" then
                                                    return nil, "fflag values must be strings, numbers, or booleans"
                                                end
                                                ballState[k] = tostring(candidateValue)
                                                auxiliaryValue = auxiliaryValue + 1
                                            end
                                            if auxiliaryValue == 0 then
                                                return nil, "fflags json has no flags"
                                            end
                                            return ballState, nil, auxiliaryValue
                                        end,
                                        apply = function(inputValue)
                                            if type(setfflag) ~= "function" then
                                                return false, "setfflag is unavailable in this executor"
                                            end
                                            local tertiaryValue, quaternaryValue, auxiliaryValue = fflagProfiles.decode(inputValue)
                                            if not tertiaryValue then
                                                return false, quaternaryValue
                                            end
                                            local ballState = {
                                            }
                                            for k, candidateValue in tertiaryValue, nil, nil do
                                                if not pcall(setfflag, k, candidateValue) then
                                                    insertIntoTable(ballState, k)
                                                end
                                            end
                                            if #ballState > 0 then
                                                table.sort(ballState)
                                                return false, formatString("failed to apply %d/%d fflags: %s", #ballState, auxiliaryValue, concatTable(ballState, ", "))
                                            end
                                            return true, formatString("applied %d fflags", auxiliaryValue)
                                        end,
                                        save_profile = function(inputValue, secondaryInput)
                                            if not configStorage.storage_ok then
                                                return false, "file storage is unavailable"
                                            end
                                            local tertiaryValue, quaternaryValue = fflagProfiles.decode(secondaryInput)
                                            if not tertiaryValue then
                                                if true then
                                                    return false, quaternaryValue
                                                end
                                                while true do

                                                end
                                            end
                                            local auxiliaryValue, candidateValue, resultValue = fflagProfiles.path(inputValue)
                                            if not auxiliaryValue then
                                                return false, candidateValue
                                            end
                                            local errorValue, encodedValue = pcall(function()
                                                return httpService:JSONEncode(tertiaryValue)
                                            end)
                                            if not errorValue then
                                                return false, "could not encode the fflags profile"
                                            end
                                            configStorage.ensure_fflag_folder()
                                            if not pcall(writefile, auxiliaryValue, encodedValue) then
                                                return false, "could not save the fflags profile"
                                            end
                                            return true, encodedValue, resultValue
                                        end,
                                        load_profile = function(inputValue)
                                            if not configStorage.storage_ok then
                                                return false, "file storage is unavailable"
                                            end
                                            local tertiaryValue, quaternaryValue = fflagProfiles.path(inputValue)
                                            if not tertiaryValue then
                                                return false, quaternaryValue
                                            end
                                            local auxiliaryValue, candidateValue = pcall(readfile, tertiaryValue)
                                            if not auxiliaryValue or type(candidateValue) ~= "string" then
                                                return false, "fflags profile was not found"
                                            end
                                            local resultValue, errorValue = fflagProfiles.decode(candidateValue)
                                            if not resultValue then
                                                return false, errorValue
                                            end
                                            return true, candidateValue
                                        end,
                                        list = function()
                                            local tertiaryValue = "function"
                                            if type(listfiles) ~= tertiaryValue then
                                                return nil, "listfiles is unavailable in this executor"
                                            end
                                            configStorage.ensure_fflag_folder()
                                            local quaternaryValue, auxiliaryValue = pcall(listfiles, configStorage.fflag_folder)
                                            if not quaternaryValue or type(auxiliaryValue) ~= "table" then
                                                return nil, "could not list the fflags profiles"
                                            end
                                            local ballState = {
                                            }
                                            local spamController = {
                                            }
                                            for _, candidateValue in auxiliaryValue, nil, nil do
                                                local match = tostring(candidateValue):gsub("\\", "/"):match("([^/]+)%.json$")
                                                if match and not spamController[match] then
                                                    spamController[match] = true
                                                    insertIntoTable(ballState, match)
                                                end
                                            end
                                            table.sort(ballState, function(inputValue, secondaryInput)
                                                return inputValue:lower() < secondaryInput:lower()
                                            end)
                                            return ballState
                                        end,
                                        delete = function(inputValue)
                                            if type(delfile) ~= "function" then
                                                return false, "delfile is unavailable in this executor"
                                            end
                                            local tertiaryValue, quaternaryValue = fflagProfiles.path(inputValue)
                                            if not tertiaryValue then
                                                return false, quaternaryValue
                                            end
                                            if not pcall(delfile, tertiaryValue) then
                                                return false, "could not delete the fflags profile"
                                            end
                                            return true
                                        end,
                                    }
                                end
                            end
                            runtimeConnections = nil
                            if config.fflag_auto_load then
                                local secondaryValue
                                do
                                    local fflagJson = config.fflag_json
                                    local tertiaryValue
                                    tertiaryValue, secondaryValue = fflagProfiles.load_profile(config.fflag_profile)
                                    if tertiaryValue then
                                        config.fflag_json = secondaryValue
                                    else
                                        secondaryValue = fflagJson
                                    end
                                end
                                local tertiaryValue, quaternaryValue = fflagProfiles.apply(secondaryValue)
                                runtimeConnections = {
                                    ok = tertiaryValue,
                                    message = quaternaryValue,
                                }
                            end
                            configStorage.save()
                            spawnTask(function()
                                while _G.oxymod do
                                    waitTask(1)
                                    configStorage.save()
                                end
                            end)
                            lib = loadstring(game:HttpGet("https://raw.githubusercontent.com/riqegopeek/NeverLose/refs/heads/main/src/interface.luau"))()
                            lib:Theme("white")
                            do
                                local oxyWindow = lib:AddWindow("Oxy Mod", "Oxy Mod")
                                local combat = oxyWindow:AddTab("combat", "rbxassetid://10734951847")
                                local visual2 = oxyWindow:AddTab("visual", "rbxassetid://10723346959")
                                local misc2 = oxyWindow:AddTab("misc", "rbxassetid://10709797985")
                                fflagsTab = oxyWindow:AddTab("fflags", "rbxassetid://10723364435")
                                parrySection = combat:AddSection("parry", "left")
                                curve = combat:AddSection("curve", "right")
                                spam = combat:AddSection("spam", "left")
                                hotkeys = combat:AddSection("hotkeys", "right")
                                visual = visual2:AddSection("visual", "left")
                                misc = misc2:AddSection("misc", "left")
                            end
                        end
                        local profile, fflagsSection, profileNameInput, flagsJsonInput
                        do
                            do
                                profile = fflagsTab:AddSection("profile", "left")
                                fflagsSection = fflagsTab:AddSection("fflags json", "right")
                                do
                                    local auxiliaryValue = lib:Notification()
                                    notificationService = {
                                        notify = function(inputValue, secondaryInput)
                                            auxiliaryValue:Notify("info", secondaryInput.title, secondaryInput.content, secondaryInput.duration)
                                        end,
                                    }
                                end
                            end
                            createGuiInstance = function(inputValue, secondaryInput)
                                local auxiliaryValue = createInstance(inputValue)
                                for k, candidateValue in secondaryInput, nil, nil do
                                    if k ~= "Parent" then
                                        auxiliaryValue[k] = candidateValue
                                    end
                                end
                                auxiliaryValue.Parent = secondaryInput.Parent
                                return auxiliaryValue
                            end
                            do
                                local function helperFunction(inputValue)
                                    for _, auxiliaryValue in inputValue, nil, nil do
                                        if type(auxiliaryValue) == "function" then
                                            local candidateValue, resultValue = pcall(debug.getupvalues, auxiliaryValue)
                                            if candidateValue then
                                                for _, errorValue in resultValue, nil, nil do
                                                    if typeof(errorValue) == "Instance" and errorValue:IsA("Frame") and errorValue.Name == "Section" then
                                                        return errorValue
                                                    end
                                                end
                                            end
                                        end
                                    end
                                    return nil
                                end
                                local function createTextInput(inputValue, secondaryInput, tertiaryInput, quaternaryInput, fifthInput, sixthInput)
                                    local auxiliaryValue = helperFunction(inputValue)
                                    assert(auxiliaryValue, "could not resolve the section frame for an input")
                                    local calculationA = fifthInput and 142 or 52
                                    local calculationB = fifthInput and 120 or 30
                                    local Frame = createGuiInstance("Frame", {
                                        Name = "Input",
                                        BackgroundTransparency = 1,
                                        BorderSizePixel = 0,
                                        Size = createUDim2(0.9, 0, 0, calculationA),
                                        ZIndex = 5,
                                        Parent = auxiliaryValue,
                                    })
                                    createGuiInstance("TextLabel", {
                                        Name = "LabelText",
                                        BackgroundTransparency = 1,
                                        BorderSizePixel = 0,
                                        Size = createUDim2(1, 0, 0, 17),
                                        ZIndex = 6,
                                        Font = Enum.Font.SourceSansSemibold,
                                        Text = secondaryInput,
                                        TextColor3 = colorFromRGB(255, 255, 255),
                                        TextSize = 14,
                                        TextTransparency = 0.3,
                                        TextXAlignment = Enum.TextXAlignment.Left,
                                        Parent = Frame,
                                    })
                                    local candidateValue = createGuiInstance("TextBox", {
                                        Name = "TextBox",
                                        BackgroundColor3 = colorFromRGB(13, 13, 13),
                                        BorderSizePixel = 0,
                                        Position = createUDim2(0, 0, 0, 21),
                                        Size = createUDim2(1, 0, 0, calculationB),
                                        ZIndex = 6,
                                        ClearTextOnFocus = false,
                                        Font = Enum.Font.Code,
                                        MultiLine = fifthInput,
                                        PlaceholderColor3 = colorFromRGB(130, 130, 130),
                                        PlaceholderText = tertiaryInput,
                                        Text = tostring(quaternaryInput or ""),
                                        TextColor3 = colorFromRGB(255, 255, 255),
                                        TextSize = fifthInput and 12 or 14,
                                        TextTransparency = 0.1,
                                        TextWrapped = fifthInput,
                                        TextXAlignment = Enum.TextXAlignment.Left,
                                        TextYAlignment = fifthInput and Enum.TextYAlignment.Top or Enum.TextYAlignment.Center,
                                        Parent = Frame,
                                    })
                                    local UIPadding = createGuiInstance("UIPadding", {
                                        Parent = candidateValue,
                                    })
                                    UIPadding.PaddingLeft = createUDim(0, 8)
                                    UIPadding.PaddingRight = createUDim(0, 8)
                                    UIPadding.PaddingTop = createUDim(0, fifthInput and 6 or 0)
                                    UIPadding.PaddingBottom = createUDim(0, fifthInput and 6 or 0)
                                    createGuiInstance("UICorner", {
                                        CornerRadius = createUDim(0, 3),
                                        Parent = candidateValue,
                                    })
                                    local UIStroke = createGuiInstance("UIStroke", {
                                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                                        Color = colorFromRGB(50, 50, 50),
                                        Thickness = 1,
                                        Parent = candidateValue,
                                    })
                                    candidateValue.Focused:Connect(function()
                                        createTween(TweenService, UIStroke, createTweenInfo(0.15), {
                                            Color = colorFromRGB(255, 255, 255),
                                        }):Play()
                                    end)
                                    candidateValue.FocusLost:Connect(function()
                                        createTween(TweenService, UIStroke, createTweenInfo(0.1), {
                                            Color = colorFromRGB(50, 50, 50),
                                        }):Play()
                                        sixthInput(candidateValue.Text)
                                    end)
                                    return {
                                        get = function()
                                            return candidateValue.Text
                                        end,
                                        set = function(seventhInput, eighthInput, ninthInput)
                                            candidateValue.Text = tostring(eighthInput or "")
                                            if ninthInput then
                                                sixthInput(candidateValue.Text)
                                            end
                                        end,
                                    }
                                end
                                fflagProfiles.notify_result = function(inputValue, secondaryInput)
                                    notificationService:notify({
                                        title = inputValue and "fflags" or "fflags error",
                                        content = secondaryInput,
                                        duration = inputValue and 4 or 6,
                                    })
                                end
                                fflagProfiles.is_option = function(inputValue)
                                    return type(inputValue) == "string" and inputValue ~= "(no saved profiles)" and inputValue ~= "(profile listing unavailable)"
                                end
                                fflagProfiles.options = function()
                                    local auxiliaryValue, candidateValue = fflagProfiles.list()
                                    if not auxiliaryValue then
                                        return {
                                            "(profile listing unavailable)",
                                        }, candidateValue
                                    end
                                    if #auxiliaryValue == 0 then
                                        return {
                                            "(no saved profiles)",
                                        }
                                    end
                                    return auxiliaryValue
                                end
                                profileNameInput = createTextInput(profile, "profile name", "default", config.fflag_profile, false, function(inputValue)
                                    config.fflag_profile = configStorage.trim(inputValue)
                                end)
                                flagsJsonInput = createTextInput(fflagsSection, "fflags json", "{\"DFIntTaskSchedulerTargetFps\":\"240\"}", config.fflag_json, true, function(fflagJson)
                                    config.fflag_json = fflagJson
                                end)
                            end
                        end
                        do
                            fflagProfiles.load_into_editor = function(inputValue)
                                local auxiliaryValue, candidateValue, resultValue = fflagProfiles.path(inputValue)
                                if not resultValue then
                                    return false, candidateValue
                                end
                                local errorValue, encodedValue = fflagProfiles.load_profile(resultValue)
                                if not errorValue then
                                    return false, encodedValue
                                end
                                config.fflag_profile = resultValue
                                config.fflag_json = encodedValue
                                profileNameInput:set(resultValue, false)
                                flagsJsonInput:set(encodedValue, false)
                                configStorage.save()
                                return true, resultValue
                            end
                            fflagProfiles.refresh_dropdown = function(inputValue)
                                local auxiliaryValue = fflagProfiles.options()
                                fflagProfiles.dropdown:Refresh(auxiliaryValue)
                                fflagProfiles.dropdown:Value(findInTable(auxiliaryValue, inputValue) and inputValue or auxiliaryValue[1])
                            end
                            do
                                local auxiliaryValue, candidateValue = fflagProfiles.options()
                                fflagProfiles.dropdown = profile:AddDropdown("saved profiles", auxiliaryValue, findInTable(auxiliaryValue, config.fflag_profile) and config.fflag_profile or auxiliaryValue[1], function(inputValue)
                                    if not fflagProfiles.is_option(inputValue) then
                                        return
                                    end
                                    local resultValue, errorValue = fflagProfiles.load_into_editor(inputValue)
                                    if not resultValue then
                                        fflagProfiles.notify_result(false, errorValue)
                                    end
                                end)
                                if candidateValue then
                                    deferTask(function()
                                        fflagProfiles.notify_result(false, candidateValue)
                                    end)
                                end
                            end
                        end
                        profile:AddButton("save profile", function()
                            local get = flagsJsonInput.get
                            local auxiliaryValue, candidateValue, resultValue = fflagProfiles.save_profile(configStorage.trim(profileNameInput:get()), get(flagsJsonInput))
                            if auxiliaryValue then
                                config.fflag_profile = resultValue
                                config.fflag_json = candidateValue
                                profileNameInput:set(resultValue, false)
                                flagsJsonInput:set(candidateValue, false)
                                configStorage.save()
                                fflagProfiles.refresh_dropdown(resultValue)
                                fflagProfiles.notify_result(true, formatString("saved profile '%s'", resultValue))
                            else
                                fflagProfiles.notify_result(false, candidateValue)
                            end
                        end)
                        profile:AddButton("load profile", function()
                            local loadIntoEditor = fflagProfiles.load_into_editor
                            local auxiliaryValue = table.pack(configStorage.trim(profileNameInput:get()))
                            auxiliaryValue.n = 1 + auxiliaryValue.n - 1
                            table.move(auxiliaryValue, 1, auxiliaryValue.n, 1, auxiliaryValue)
                            local candidateValue, resultValue = loadIntoEditor(table.unpack(auxiliaryValue, 1, auxiliaryValue.n))
                            if candidateValue then
                                if true then
                                    fflagProfiles.refresh_dropdown(resultValue)
                                    fflagProfiles.notify_result(true, formatString("loaded profile '%s'", resultValue))
                                else
                                    while true do

                                    end
                                end
                            else
                                fflagProfiles.notify_result(false, resultValue)
                            end
                        end)
                        do
                            local auxiliaryValue = profile:AddToggle("auto load", config.fflag_auto_load, function(fflagAutoLoad)
                                config.fflag_auto_load = fflagAutoLoad
                                configStorage.save()
                            end)
                            profile:AddButton("set selected as auto load", function()
                                local candidateValue = fflagProfiles.dropdown:Get()
                                if not fflagProfiles.is_option(candidateValue) then
                                    fflagProfiles.notify_result(false, "select a saved profile first")
                                    return
                                end
                                local resultValue, errorValue = fflagProfiles.load_into_editor(candidateValue)
                                if not resultValue then
                                    fflagProfiles.notify_result(false, errorValue)
                                    return
                                end
                                auxiliaryValue:Value(true)
                                fflagProfiles.notify_result(true, formatString("auto load set to '%s'", errorValue))
                            end)
                            profile:AddButton("delete selected profile", function()
                                local candidateValue = fflagProfiles.dropdown:Get()
                                if not fflagProfiles.is_option(candidateValue) then
                                    fflagProfiles.notify_result(false, "select a saved profile first")
                                    return
                                end
                                local resultValue, errorValue = fflagProfiles.delete(candidateValue)
                                if not resultValue then
                                    fflagProfiles.notify_result(false, errorValue)
                                    return
                                end
                                if config.fflag_profile == candidateValue then
                                    config.fflag_profile = configStorage.defaults.fflag_profile
                                    config.fflag_json = ""
                                    profileNameInput:set(configStorage.defaults.fflag_profile, false)
                                    flagsJsonInput:set("", false)
                                    auxiliaryValue:Value(false)
                                end
                                fflagProfiles.refresh_dropdown()
                                configStorage.save()
                                fflagProfiles.notify_result(true, formatString("deleted profile '%s'", candidateValue))
                            end)
                        end
                        fflagsSection:AddLabel("format: {\"FFlagName\":\"value\"}")
                        fflagsSection:AddButton("apply fflags", function()
                            config.fflag_profile = configStorage.trim(profileNameInput:get())
                            config.fflag_json = flagsJsonInput:get()
                            configStorage.save()
                            local auxiliaryValue, candidateValue = fflagProfiles.apply(config.fflag_json)
                            fflagProfiles.notify_result(auxiliaryValue, candidateValue)
                        end)
                        if runtimeConnections then
                            deferTask(function()
                                fflagProfiles.notify_result(runtimeConnections.ok, runtimeConnections.message)
                            end)
                        end
                    end
                    local runtimeConnections, ballState, touchEnabled, keyboardEnabled, gamepadEnabled, spamController, abilityEspState, triggerbotState
                    do
                        local inventoryUnlockManager, curveController, swordAnimationState, parryController, helperFunction
                        do
                            local eventCapture
                            do
                                runtimeConnections = {
                                }
                                inventoryUnlockManager = {
                                    current = nil,
                                    visited = {
                                    },
                                }
                                curveController = {
                                    methods = curveMethods,
                                    dropdown = nil,
                                    syncing = false,
                                }
                                swordAnimationState = {
                                    active = nil,
                                    cache = {
                                    },
                                    tracks = {
                                    },
                                    api = nil,
                                    generation = 0,
                                    last_spam = 0,
                                    cancel_delay = 0.12,
                                    cancel_fraction = 0.35,
                                }
                                parryController = {
                                    count = 0,
                                    first_signal = nil,
                                }
                                pcall(function()
                                    swordAnimationState.api = require(ReplicatedStorage.Shared.SwordAPI)
                                end)
                                localPlayer.CharacterAdded:Connect(function()
                                    clearTable(swordAnimationState.tracks)
                                    swordAnimationState.active = nil
                                    swordAnimationState.generation = swordAnimationState.generation + 1
                                    swordAnimationState.last_spam = 0
                                end)
                                ballState = {
                                    state = {
                                        AerodynamicTime = tick(),
                                        LastWarping = tick(),
                                        LerpRadians = 0,
                                        Curving = tick(),
                                    },
                                    positions = {
                                    },
                                    replicator = nil,
                                }
                                helperFunction = function(inputValue, secondaryInput, tertiaryInput)
                                    return inputValue + (secondaryInput - inputValue) * tertiaryInput
                                end
                                eventCapture = {
                                    captured = {
                                    },
                                    hooked = {
                                    },
                                    originals = {
                                    },
                                    token_fn = nil,
                                }
                                for _, primaryValue in getgc(true) do
                                    if type(primaryValue) ~= "function" or not debug.info(primaryValue, "s"):find("PRY", 1, true) then
                                        continue
                                    else
                                        for _, secondaryValue in debug.getupvalues(primaryValue) do
                                            local tertiaryValue = "function"
                                            if type(secondaryValue) == tertiaryValue then
                                                print("found.")
                                                eventCapture.token_fn = secondaryValue
                                                break
                                            end
                                        end
                                        if not eventCapture.token_fn then
                                            continue
                                        end
                                    end
                                    break
                                end
                                eventCapture.polygon = function(inputValue)
                                    local primaryValue = 100
                                    local secondaryValue = tostring(floorValue(Workspace:GetServerTimeNow() * primaryValue))
                                    local tertiaryValue = eventCapture.token_fn(inputValue, "TIME")
                                    local quaternaryValue = createTable(#secondaryValue)
                                    for i = 1, #secondaryValue do
                                        local auxiliaryValue = 256
                                        quaternaryValue[i] = stringChar(bitwiseXor((stringByte(secondaryValue, i) + i) % auxiliaryValue, stringByte(tertiaryValue, (i - 1) % #tertiaryValue + 1)))
                                    end
                                    return concatTable(quaternaryValue)
                                end
                                eventCapture.unhook = function()
                                    for k, primaryValue in eventCapture.originals, nil, nil do
                                        pcall(function()
                                            setreadonly(k, false)
                                            k.__index = primaryValue
                                            setreadonly(k, true)
                                        end)
                                    end
                                    clearTable(eventCapture.hooked)
                                    clearTable(eventCapture.originals)
                                end
                                eventCapture.valid_args = function(inputValue)
                                    return #inputValue == 8 and type(inputValue[2]) == "string" and type(inputValue[3]) == "string" and type(inputValue[4]) == "number" and typeof(inputValue[5]) == "CFrame" and type(inputValue[6]) == "table" and type(inputValue[7]) == "table" and type(inputValue[8]) == "boolean"
                                end
                                eventCapture.hook = function(inputValue)
                                    if next(eventCapture.captured) ~= nil then
                                        return
                                    end
                                    local primaryValue = getrawmetatable(inputValue)
                                    if eventCapture.hooked[primaryValue] then
                                        return
                                    end
                                    eventCapture.hooked[primaryValue] = true
                                    setreadonly(primaryValue, false)
                                    local index = primaryValue.__index
                                    eventCapture.originals[primaryValue] = index
                                    primaryValue.__index = function(secondaryInput, tertiaryInput)
                                        if tertiaryInput == "FireServer" and secondaryInput:IsA("RemoteEvent") or tertiaryInput == "InvokeServer" and secondaryInput:IsA("RemoteFunction") then
                                            return function(quaternaryInput, ...)
                                                local temporaryList = {
                                                    ...,
                                                }
                                                if eventCapture.valid_args(temporaryList) then
                                                    eventCapture.captured[secondaryInput] = temporaryList
                                                    eventCapture.unhook()
                                                end
                                                return index(secondaryInput, tertiaryInput)(quaternaryInput, unpack(temporaryList))
                                            end
                                        end
                                        return index(secondaryInput, tertiaryInput)
                                    end
                                    setreadonly(primaryValue, true)
                                end
                                for _, primaryValue in ReplicatedStorage:GetDescendants() do
                                    if primaryValue:IsA("RemoteEvent") or primaryValue:IsA("RemoteFunction") then
                                        eventCapture.hook(primaryValue)
                                    end
                                end
                                ballState.get = function()
                                    for _, primaryValue in balls:GetChildren() do
                                        if primaryValue:GetAttribute("realBall") then
                                            return primaryValue
                                        end
                                    end
                                    return nil
                                end
                                ballState.get_all = function()
                                    local temporaryList = {
                                    }
                                    for _, primaryValue in balls:GetChildren() do
                                        if primaryValue:GetAttribute("realBall") then
                                            insertIntoTable(temporaryList, primaryValue)
                                        end
                                    end
                                    return temporaryList
                                end
                                do
                                    local net = ReplicatedStorage:FindFirstChild("Packages") and ReplicatedStorage.Packages:FindFirstChild("_Index") and ReplicatedStorage.Packages._Index:FindFirstChild("sleitnick_net@0.1.0") and ReplicatedStorage.Packages._Index["sleitnick_net@0.1.0"]:FindFirstChild("net")
                                    if net then
                                        if controlValueA <= 3223 then
                                            while true do

                                            end
                                        else
                                            for _, primaryValue in net:GetChildren() do
                                                if primaryValue:IsA("UnreliableRemoteEvent") and primaryValue.Name ~= "URE/ReplicateBallPosition" then
                                                    ballState.replicator = primaryValue
                                                    break
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                            if ballState.replicator then
                                ballState.replicator.OnClientEvent:Connect(function(inputValue, secondaryInput)
                                    if inputValue and inputValue.Parent == balls and inputValue:GetAttribute("realBall") == true then
                                        ballState.positions[inputValue] = secondaryInput
                                    end
                                end)
                            end
                            ballState.position = function(inputValue)
                                local primaryValue = inputValue or ballState.get()
                                if primaryValue then
                                    return ballState.positions[primaryValue] or primaryValue.Position
                                end
                                return Vector3.zero
                            end
                            inventoryUnlockManager.pick_random = function()
                                local temporaryList = {
                                }
                                for _, primaryValue in alive:GetChildren() do
                                    if primaryValue.Name ~= name and primaryValue.PrimaryPart then
                                        insertIntoTable(temporaryList, primaryValue)
                                    end
                                end
                                if #temporaryList == 0 then
                                    inventoryUnlockManager.current = nil
                                    return
                                end
                                if #temporaryList == 1 then
                                    inventoryUnlockManager.current = temporaryList[1]
                                    return
                                end
                                local temporaryMap = {
                                }
                                for _, primaryValue in temporaryList, nil, nil do
                                    if not inventoryUnlockManager.visited[primaryValue.Name] then
                                        insertIntoTable(temporaryMap, primaryValue)
                                    end
                                end
                                if #temporaryMap == 0 then
                                    inventoryUnlockManager.visited = {
                                    }
                                    for _, primaryValue in temporaryList, nil, nil do
                                        if not inventoryUnlockManager.current or primaryValue.Name ~= inventoryUnlockManager.current.Name then
                                            insertIntoTable(temporaryMap, primaryValue)
                                        end
                                    end
                                    if #temporaryMap == 0 then
                                        temporaryMap = temporaryList
                                    end
                                end
                                local primaryValue = temporaryMap[randomValue(1, #temporaryMap)]
                                inventoryUnlockManager.visited[primaryValue.Name] = true
                                inventoryUnlockManager.current = primaryValue
                            end
                            touchEnabled = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
                            do
                                local mouseEnabled = UserInputService.MouseEnabled or not touchEnabled
                                keyboardEnabled = UserInputService.KeyboardEnabled or not touchEnabled
                                gamepadEnabled = UserInputService.GamepadEnabled
                                inventoryUnlockManager.by_mouse = function()
                                    local temporaryList = {
                                    }
                                    for _, primaryValue in alive:GetChildren() do
                                        if primaryValue.Name ~= name and primaryValue.PrimaryPart then
                                            insertIntoTable(temporaryList, primaryValue)
                                        end
                                    end
                                    if #temporaryList == 0 then
                                        inventoryUnlockManager.current = nil
                                        return nil
                                    end
                                    local currentCamera2 = currentCamera or Workspace.CurrentCamera
                                    local cFrame = currentCamera2.CFrame
                                    local position = cFrame.Position
                                    local lookVector = cFrame.LookVector
                                    local direction
                                    if mouseEnabled then
                                        local mouseLocation = UserInputService:GetMouseLocation()
                                        direction = currentCamera2:ScreenPointToRay(mouseLocation.X, mouseLocation.Y).Direction
                                    else
                                        local viewportSize = currentCamera2.ViewportSize
                                        direction = currentCamera2:ViewportPointToRay(viewportSize.X * 0.5, viewportSize.Y * 0.5).Direction
                                    end
                                    local calculationA = -math.huge
                                    local primaryValue = nil
                                    for _, secondaryValue in temporaryList, nil, nil do
                                        local calculationB = secondaryValue.PrimaryPart.Position - position
                                        if calculationB.Magnitude > 0 then
                                            local unit = calculationB.Unit
                                            if lookVector:Dot(unit) > 0 then
                                                local tertiaryValue = direction:Dot(unit)
                                                if calculationA < tertiaryValue then
                                                    calculationA = tertiaryValue
                                                    primaryValue = secondaryValue
                                                end
                                            end
                                        end
                                    end
                                    primaryValue = primaryValue or temporaryList[1]
                                    inventoryUnlockManager.current = primaryValue
                                    return primaryValue
                                end
                                inventoryUnlockManager.closest = function()
                                    if config.random_target then
                                        if not inventoryUnlockManager.current then
                                            inventoryUnlockManager.pick_random()
                                        end
                                        return inventoryUnlockManager.current
                                    end
                                    return inventoryUnlockManager.by_mouse()
                                end
                                curveController.get_cframe = function()
                                    local cam = currentCamera or Workspace.CurrentCamera
                                    local camCF = cam and cam.CFrame or CFrame.new()
                                    local character = localPlayer.Character
                                    local hrp = character and character:FindFirstChild("HumanoidRootPart")
                                    if not hrp then
                                        return camCF
                                    end
                                    local origin = hrp.Position
                                    if not config.random_target then
                                        inventoryUnlockManager.by_mouse()
                                    end
                                    if not inventoryUnlockManager.current or not inventoryUnlockManager.current.PrimaryPart then
                                        inventoryUnlockManager.closest()
                                    end
                                    local current = inventoryUnlockManager.current
                                    local targetPos
                                    if current and current.Parent and current.PrimaryPart then
                                        targetPos = current.PrimaryPart.Position
                                    else
                                        targetPos = origin + camCF.LookVector * 120
                                    end
                                    local toTarget = targetPos - origin
                                    if toTarget.Magnitude < 0.05 then
                                        toTarget = camCF.LookVector * 120
                                        targetPos = origin + toTarget
                                    end
                                    local unit = toTarget.Unit
                                    local right = camCF.RightVector
                                    local method = config.curve_method or "camera"
                                    if method == "dot" then
                                        return CFrame.lookAt(origin, targetPos + Vector3.new(0, 2, 0))
                                    elseif method == "backwards" then
                                        return CFrame.lookAt(origin, origin - unit * 500)
                                    elseif method == "slow" then
                                        return CFrame.lookAt(origin, origin + Vector3.new(0, -450, 0))
                                    elseif method == "upwards" then
                                        return CFrame.lookAt(origin, origin + Vector3.new(0, 450, 0))
                                    elseif method == "left" then
                                        return CFrame.lookAt(origin, origin + right * -500 + unit * 50)
                                    elseif method == "right" then
                                        return CFrame.lookAt(origin, origin + right * 500 + unit * 50)
                                    elseif method == "random" then
                                        local picks = {
                                            function() return CFrame.lookAt(origin, targetPos + Vector3.new(0, 2, 0)) end,
                                            function() return CFrame.lookAt(origin, origin - unit * 500) end,
                                            function() return CFrame.lookAt(origin, origin + Vector3.new(0, 450, 0)) end,
                                            function() return CFrame.lookAt(origin, origin + right * -500 + unit * 50) end,
                                            function() return CFrame.lookAt(origin, origin + right * 500 + unit * 50) end,
                                            function() return CFrame.lookAt(origin, targetPos + Vector3.new(randomValue(-700, 700), randomValue(50, 600), randomValue(-700, 700))) end,
                                        }
                                        return picks[randomValue(1, #picks)]()
                                    end
                                    return CFrame.lookAt(origin, origin + camCF.LookVector * 250)
                                end
                                curveController.sync_dropdown = function(inputValue)
                                    curveController.syncing = true
                                    curveController.dropdown:Value(inputValue)
                                    curveController.syncing = false
                                end
                                swordAnimationState.find = function(inputValue)
                                    local grabParry = inputValue:FindFirstChild("GrabParry") or inputValue:FindFirstChild("Parry") or inputValue:FindFirstChild("Grab")
                                    if grabParry then
                                        return grabParry
                                    end
                                    local base = inputValue:FindFirstChild("Base")
                                    if base then
                                        return base:FindFirstChild("GrabParry") or base:FindFirstChild("Parry") or base:FindFirstChild("Grab")
                                    end
                                    return nil
                                end
                                swordAnimationState.resolve = function(inputValue, secondaryInput)
                                    if not secondaryInput then
                                        return nil
                                    end
                                    if swordAnimationState.cache[secondaryInput] and swordAnimationState.cache[secondaryInput].Parent then
                                        return swordAnimationState.cache[secondaryInput]
                                    end
                                    local primaryValue = ReplicatedStorage:FindFirstChild("Shared")
                                    if not primaryValue then
                                        return nil
                                    end
                                    local swords = primaryValue:FindFirstChild("ReplicatedInstances")
                                    swords = swords and swords:FindFirstChild("Swords")
                                    local secondaryValue = swords and swords:FindFirstChild("GetSword")
                                    local tertiaryValue = nil
                                    if secondaryValue then
                                        pcall(function()
                                            tertiaryValue = secondaryValue:Invoke(secondaryInput)
                                        end)
                                    end
                                    local animationType = tertiaryValue and tertiaryValue.AnimationType or "Single"
                                    local swordType = tertiaryValue and tertiaryValue.SwordType or "Single"
                                    if swordAnimationState.api and type(swordAnimationState.api.GetAnimations) == "function" then
                                        local quaternaryValue, auxiliaryValue = pcall(function()
                                            return swordAnimationState.api:GetAnimations(inputValue, {
                                                "Parry",
                                                "GrabParry",
                                            }, animationType, swordType)
                                        end)
                                        if quaternaryValue and type(auxiliaryValue) == "table" and auxiliaryValue[1] then
                                            swordAnimationState.cache[secondaryInput] = auxiliaryValue[1]
                                            return auxiliaryValue[1]
                                        end
                                    end
                                    local swordAPI = primaryValue:FindFirstChild("SwordAPI")
                                    if swordAPI then
                                        swordAPI = swordAPI:FindFirstChild("Collection") or swordAPI
                                    end
                                    if swordAPI then
                                        local quaternaryValue = swordAPI:FindFirstChild(animationType)
                                        if quaternaryValue then
                                            local auxiliaryValue = swordAnimationState.find(quaternaryValue)
                                            if auxiliaryValue then
                                                swordAnimationState.cache[secondaryInput] = auxiliaryValue
                                                return auxiliaryValue
                                            end
                                        end
                                        local default = swordAPI:FindFirstChild("Default")
                                        if default then
                                            local auxiliaryValue = swordAnimationState.find(default)
                                            if auxiliaryValue then
                                                swordAnimationState.cache[secondaryInput] = auxiliaryValue
                                                return auxiliaryValue
                                            end
                                        end
                                    end
                                    return nil
                                end
                                swordAnimationState.grab = function(inputValue)
                                    local character = localPlayer.Character
                                    if not character then
                                        return false
                                    end
                                    local primaryValue = character:FindFirstChildOfClass("Humanoid")
                                    local animator = primaryValue and primaryValue:FindFirstChildOfClass("Animator")
                                    if not primaryValue or not animator then
                                        return false
                                    end
                                    local swordAnimations
                                    if globalEnvironment and globalEnvironment.skinChangerEnabled and globalEnvironment.swordAnimations then
                                        swordAnimations = globalEnvironment.swordAnimations
                                    else
                                        swordAnimations = character:GetAttribute("CurrentlyEquippedSword") or "Base Sword"
                                    end
                                    local secondaryValue = swordAnimationState.resolve(character, swordAnimations)
                                    if not secondaryValue then
                                        return false
                                    end
                                    local temporaryList = swordAnimationState.tracks[animator]
                                    if not temporaryList then
                                        temporaryList = {
                                        }
                                        swordAnimationState.tracks[animator] = temporaryList
                                    end
                                    local tertiaryValue = temporaryList[secondaryValue]
                                    if not tertiaryValue or not tertiaryValue.Parent or tertiaryValue.Parent ~= animator then
                                        local quaternaryValue
                                        quaternaryValue, tertiaryValue = pcall(function()
                                            return animator:LoadAnimation(secondaryValue)
                                        end)
                                        if not quaternaryValue or not tertiaryValue then
                                            return false
                                        end
                                        for k, auxiliaryValue in secondaryValue:GetAttributes() do
                                            tertiaryValue:SetAttribute(k, auxiliaryValue)
                                        end
                                        tertiaryValue:SetAttribute("GrabParry", true)
                                        tertiaryValue.Priority = Enum.AnimationPriority.Action4
                                        temporaryList[secondaryValue] = tertiaryValue
                                    end
                                    if inputValue then
                                        local quaternaryValue = tick()
                                        if quaternaryValue - swordAnimationState.last_spam < swordAnimationState.cancel_delay then
                                            local conditionFlagA = false
                                            if swordAnimationState.active then
                                                pcall(function()
                                                    conditionFlagA = swordAnimationState.active.IsPlaying
                                                end)
                                            end
                                            if conditionFlagA then
                                                character:SetAttribute("ParryTime", maxValue(character:GetAttribute("ParryTime") or 0, swordAnimationState.active.Length ~= 0 and swordAnimationState.active.Length or 1))
                                                return true
                                            end
                                        end
                                        swordAnimationState.last_spam = quaternaryValue
                                    else
                                        swordAnimationState.last_spam = 0
                                    end
                                    swordAnimationState.generation = swordAnimationState.generation + 1
                                    local generation = swordAnimationState.generation
                                    for _, quaternaryValue in animator:GetPlayingAnimationTracks() do
                                        if quaternaryValue:GetAttribute("GrabParry") or quaternaryValue:GetAttribute("Parry") or quaternaryValue:GetAttribute("SuccessParry") then
                                            pcall(quaternaryValue.Stop, quaternaryValue, quaternaryValue:GetAttribute("StopFadeTime") or 0.05)
                                        end
                                    end
                                    local attribute = secondaryValue:GetAttribute("PlayFadeTime") or 0.05
                                    local attribute2 = secondaryValue:GetAttribute("PlayWeight") or 1
                                    local attribute3 = secondaryValue:GetAttribute("PlaySpeed") or 1
                                    tertiaryValue.TimePosition = 0
                                    tertiaryValue:Play(attribute, attribute2, attribute3)
                                    swordAnimationState.active = tertiaryValue
                                    character:SetAttribute("ParryTime", maxValue(character:GetAttribute("ParryTime") or 0, tertiaryValue.Length ~= 0 and (tertiaryValue.Length - tertiaryValue.TimePosition) * attribute3 or 1))
                                    if inputValue then
                                        local cancelDelay = swordAnimationState.cancel_delay
                                        local length = tertiaryValue.Length or 0
                                        local calculationA
                                        if not (length > 0) then
                                            calculationA = cancelDelay
                                        else
                                            calculationA = minValue(cancelDelay, length * swordAnimationState.cancel_fraction)
                                        end
                                        if calculationA < 0.05 then
                                            calculationA = 0.05
                                        end
                                        local quaternaryValue = tertiaryValue
                                        local attribute4 = secondaryValue:GetAttribute("StopFadeTime") or 0.05
                                        delayTask(calculationA, function()
                                            if generation ~= swordAnimationState.generation or swordAnimationState.active ~= quaternaryValue then
                                                return
                                            end
                                            pcall(quaternaryValue.Stop, quaternaryValue, attribute4)
                                        end)
                                    end
                                    return true
                                end
                                parryController.fire = function(inputValue)
                                    local cam = currentCamera or Workspace.CurrentCamera
                                    if config.random_target then
                                        if not inventoryUnlockManager.current then
                                            inventoryUnlockManager.pick_random()
                                        end
                                    else
                                        inventoryUnlockManager.by_mouse()
                                    end
                                    if not inventoryUnlockManager.current or not inventoryUnlockManager.current.PrimaryPart then
                                        inventoryUnlockManager.closest()
                                    end
                                    local curveCFrame = curveController.get_cframe()
                                    local primaryPart = inventoryUnlockManager.current and inventoryUnlockManager.current.PrimaryPart
                                    local coordinates
                                    if primaryPart then
                                        local pt = cam:WorldToViewportPoint(primaryPart.Position)
                                        coordinates = { pt.X, pt.Y }
                                    elseif not touchEnabled then
                                        local ml = UserInputService:GetMouseLocation()
                                        coordinates = { ml.X, ml.Y }
                                    else
                                        local vs = cam.ViewportSize
                                        coordinates = { vs.X * 0.5, vs.Y * 0.5 }
                                    end
                                    local targets = {}
                                    for _, ch in alive:GetChildren() do
                                        local pp = ch.PrimaryPart
                                        if pp then
                                            local pt3, vis = cam:WorldToScreenPoint(pp.Position)
                                            if vis or pt3.Z > 0 then
                                                targets[ch.Name] = pt3
                                            end
                                        end
                                    end
                                    local fired = false
                                    if next(eventCapture.captured) ~= nil then
                                        swordAnimationState.grab(inputValue)
                                        for remote, captured in eventCapture.captured, nil, nil do
                                            local seed = captured[2]
                                            local token = eventCapture.polygon(seed)
                                            local args = { captured[1], seed, token, 0.5, curveCFrame, targets, coordinates, false }
                                            local ok
                                            if remote:IsA("RemoteEvent") then
                                                ok = pcall(function() remote:FireServer(unpack(args)) end)
                                            elseif remote:IsA("RemoteFunction") then
                                                ok = pcall(function() remote:InvokeServer(unpack(args)) end)
                                            end
                                            if ok then fired = true end
                                        end
                                    end
                                    if not fired then
                                        if not parryController.first_signal then
                                            local controllers2 = ReplicatedStorage:FindFirstChild("Controllers")
                                            if controllers2 then
                                                for _, ctrl in controllers2:GetChildren() do
                                                    if ctrl.Name:find("SwordsController", 1, true) == 1 then
                                                        local pry = ctrl:FindFirstChild("PRY")
                                                        if pry then
                                                            local ok2, fn = pcall(require, pry)
                                                            if ok2 and type(fn) == "function" then
                                                                parryController.first_signal = require(packages.Signal).new()
                                                                parryController.first_signal:Connect(fn)
                                                                break
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                        if parryController.first_signal then
                                            parryController.first_signal:Fire(0.5, curveCFrame, targets, coordinates, false)
                                            if inputValue then swordAnimationState.grab(true) end
                                        end
                                    end
                                    if parryController.count > 7 then
                                        return false
                                    end
                                    parryController.count = parryController.count + 1
                                    delayTask(0.5, function()
                                        if parryController.count > 0 then
                                            parryController.count = parryController.count - 1
                                        end
                                    end)
                                end
                            end
                        end
                        spamController = {
                            distance = 0,
                            last_auto = 0,
                            manual_on = false,
                            manual_key = Enum.KeyCode.E,
                            mobile_button = nil,
                        }
                        do
                            local parryState = {
                                debounce = false,
                                until_at = 0,
                                accuracy = 1.5,
                            }
                            abilityEspState = {
                                labels = {
                                },
                            }
                            triggerbotState = {
                                on = false,
                                busy = false,
                                key = Enum.KeyCode.T,
                                button = nil,
                            }
                            ballState.curved = function(inputValue)
                                local ball = inputValue or ballState.get()
                                if not ball then
                                    return false
                                end
                                local zoomies = ball:FindFirstChild("zoomies")
                                if not zoomies then
                                    return false
                                end
                                local character = localPlayer.Character
                                local root = character and character.PrimaryPart
                                if not root then
                                    return false
                                end
                                local now = tick()
                                local ping = dataPing:GetValue()
                                local vel = zoomies.VectorVelocity
                                local speed = vel.Magnitude
                                if speed < 18 then
                                    return false
                                end
                                local ballPos = ballState.position(ball)
                                local toPlayer = root.Position - ballPos
                                local dist = toPlayer.Magnitude
                                if dist < 0.15 then
                                    return false
                                end
                                local toPlayerUnit = toPlayer.Unit
                                local velUnit = vel.Unit
                                local dot = toPlayerUnit:Dot(velUnit)
                                local lateral = (vel - toPlayerUnit * vel:Dot(toPlayerUnit)).Magnitude
                                local lateralRatio = lateral / speed
                                local tth = dist / speed - ping / 1000
                                ballState.state.LerpRadians = helperFunction(ballState.state.LerpRadians, toRadians(arcSin(clampValue(dot, -1, 1))), 0.7)

                                -- HUGE curve: always detect, even close (anticurve cases)
                                if lateralRatio > 0.58 and dot < 0.25 then
                                    return true
                                end
                                if lateralRatio > 0.65 then
                                    return true
                                end
                                if speed > 80 and math.abs(vel.Y) > speed * 0.55 and dist > 5 then
                                    return true
                                end

                                -- mild curve: only mid/far to avoid FP in normal close trades
                                if dist < 8 then
                                    return false
                                end
                                if now - (ballState.state.Curving or 0) < clampValue(tth * 0.8, 0.12, 0.32) and lateralRatio > 0.30 and dot < 0.42 then
                                    return true
                                end
                                if ballState.state.LerpRadians < 0.014 and lateralRatio > 0.38 and dist > 10 then
                                    ballState.state.LastWarping = now
                                    return true
                                end
                                if lateralRatio > 0.48 and dot < 0.30 and dist > 10 then
                                    return true
                                end
                                if dot < (0.42 - ping / 1500) and lateralRatio > 0.36 and dist > 11 then
                                    return true
                                end
                                return false
                            end
                            ballState.props = function()
                                local primaryValue = ballState.get()
                                local vector3 = Vector3.zero
                                local unit = (localPlayer.Character.PrimaryPart.Position - ballState.position(primaryValue)).Unit
                                return {
                                    Velocity = vector3,
                                    Direction = unit,
                                    Distance = (localPlayer.Character.PrimaryPart.Position - ballState.position(primaryValue)).Magnitude,
                                    Dot = unit:Dot(vector3.Unit),
                                }
                            end
                            inventoryUnlockManager.props = function()
                                local current = inventoryUnlockManager.current or inventoryUnlockManager.closest()
                                if not current or not current.PrimaryPart then
                                    return false
                                end
                                local position = localPlayer.Character.PrimaryPart.Position
                                return {
                                    velocity = current.PrimaryPart.Velocity,
                                    direction = (position - current.PrimaryPart.Position).Unit,
                                    distance = (position - current.PrimaryPart.Position).Magnitude,
                                }
                            end
                            spamController.perform = function(inputValue)
                                local primaryValue = ballState.get()
                                local current = inventoryUnlockManager.current or inventoryUnlockManager.closest()
                                if not primaryValue then
                                    return false
                                end
                                if not current or not current.PrimaryPart then
                                    return false
                                end
                                local assemblyLinearVelocity = primaryValue.AssemblyLinearVelocity
                                local magnitude = assemblyLinearVelocity.Magnitude
                                local secondaryValue = (localPlayer.Character.PrimaryPart.Position - ballState.position(primaryValue)).Unit:Dot(assemblyLinearVelocity.Unit)
                                local tertiaryValue = localPlayer:DistanceFromCharacter(current.PrimaryPart.Position)
                                local calculationA = inputValue.Ping + minValue(magnitude / 6, 95)
                                if inputValue.Entity_Properties.distance > calculationA then
                                    return spamController.distance
                                end
                                if calculationA < inputValue.Ball_Properties.Distance then
                                    return spamController.distance
                                end
                                if calculationA < tertiaryValue then
                                    return spamController.distance
                                end
                                spamController.distance = calculationA - clampValue(secondaryValue, -1, 0) * (5 - minValue(magnitude / 5, 5))
                                return spamController.distance
                            end
                            ballState.bind = function(inputValue)
                                spawnTask(function()
                                    if not inputValue:GetAttribute("realBall") and not inputValue:WaitForChild("zoomies", 3) then
                                        return
                                    end
                                    inputValue:GetAttributeChangedSignal("target"):Connect(function()
                                        parryState.debounce = false
                                        parryState.until_at = 0
                                        if config.random_target then
                                            inventoryUnlockManager.pick_random()
                                        end
                                    end)
                                end)
                            end
                            balls.ChildAdded:Connect(function()
                                if config.random_target then
                                    inventoryUnlockManager.pick_random()
                                end
                            end)
                            balls.ChildAdded:Connect(ballState.bind)
                            for _, primaryValue in balls:GetChildren() do
                                ballState.bind(primaryValue)
                            end
                            abilityEspState.init = function()
                                local function createTextInput(inputValue)
                                    local character = inputValue.Character
                                    while not character or not character.Parent do
                                        waitTask()
                                        character = inputValue.Character
                                    end
                                    local head = character:WaitForChild("Head")
                                    local BillboardGui = createGuiInstance("BillboardGui", {
                                        Adornee = head,
                                        Size = createUDim2(0, 200, 0, 50),
                                        StudsOffset = createVector3(0, 3, 0),
                                        AlwaysOnTop = true,
                                        Parent = head,
                                    })
                                    local TextLabel = createGuiInstance("TextLabel", {
                                        Size = createUDim2(1, 0, 1, 0),
                                        TextColor3 = colorFromRGB(255, 255, 255),
                                        TextSize = 10,
                                        TextWrapped = false,
                                        BackgroundTransparency = 1,
                                        TextXAlignment = Enum.TextXAlignment.Center,
                                        TextYAlignment = Enum.TextYAlignment.Center,
                                        Parent = BillboardGui,
                                    })
                                    abilityEspState.labels[inputValue] = TextLabel
                                    local humanoid = character:FindFirstChild("Humanoid")
                                    if humanoid then
                                        humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
                                    end
                                    local function updateAbilityLabel()
                                        local attribute = inputValue:GetAttribute("EquippedAbility")
                                        TextLabel.Text = attribute and inputValue.DisplayName .. " [" .. attribute .. "]" or inputValue.DisplayName
                                        TextLabel.Visible = config.ability_esp or false
                                    end
                                    updateAbilityLabel()
                                    local connection = inputValue:GetAttributeChangedSignal("EquippedAbility"):Connect(updateAbilityLabel)
                                    local connection2 = nil
                                    connection2 = heartbeat:Connect(function()
                                        if not character or not character.Parent then
                                            connection2:Disconnect()
                                            if connection then
                                                connection:Disconnect()
                                            end
                                            BillboardGui:Destroy()
                                            abilityEspState.labels[inputValue] = nil
                                            return
                                        end
                                        TextLabel.Visible = config.ability_esp or false
                                    end)
                                end
                                for _, primaryValue in Players:GetPlayers() do
                                    if primaryValue ~= localPlayer then
                                        primaryValue.CharacterAdded:Connect(function()
                                            createTextInput(primaryValue)
                                        end)
                                        createTextInput(primaryValue)
                                    end
                                end
                                Players.PlayerAdded:Connect(function(player)
                                    player.CharacterAdded:Connect(function()
                                        createTextInput(player)
                                    end)
                                end)
                            end
                            abilityEspState.init()
                            parryState.check = function()
                                if triggerbotState.busy then
                                    return
                                end
                                local character = localPlayer.Character
                                character = character and character.PrimaryPart
                                if not character then
                                    return
                                end
                                local now = tick()
                                if parryState.debounce or now < parryState.until_at then
                                    return
                                end
                                local position = character.Position
                                local ping = dataPing:GetValue()
                                local pingStuds = clampValue(ping / 100, 5, 18)
                                local tornado = runtime:FindFirstChild("Tornado")
                                local tornadoTime = tornado and (tornado:GetAttribute("TornadoTime") or 1)
                                local slider = clampValue(config.accuracy or 100, 1, 100)
                                local loose = 1 - (slider / 100)
                                local acc = 0.7 + (slider / 100) * 0.9
                                for _, ball in ballState.get_all() do
                                    if ball then
                                        local zoomies = ball:FindFirstChild("zoomies")
                                        if zoomies then
                                            local targetAttr = ball:GetAttribute("target")
                                            if targetAttr == name then
                                                local speed = zoomies.VectorVelocity.Magnitude
                                                if speed < 1 then
                                                    speed = maxValue(ball.AssemblyLinearVelocity.Magnitude, 1)
                                                end
                                                local ballPos = ballState.position(ball)
                                                local dist = (position - ballPos).Magnitude
                                                if ball:FindFirstChild("AeroDynamicSlashVFX") then
                                                    Debris:AddItem(ball.AeroDynamicSlashVFX, 0)
                                                    ballState.state.AerodynamicTime = now
                                                end
                                                if not (tornado and now - ballState.state.AerodynamicTime < (tornadoTime or 1) + 0.314159) then
                                                    local isCurve = ballState.curved(ball)
                                                    local speedFactor = (2.4 + minValue(maxValue(speed - 9.5, 0), 650) * 0.002) * acc
                                                    local reach = pingStuds + maxValue(speed / maxValue(speedFactor, 0.35), 9.5)
                                                    reach = reach + loose * 4.5

                                                    if isCurve then
                                                        local toPlayer = position - ballPos
                                                        local lat = 0
                                                        local v = zoomies.VectorVelocity
                                                        if toPlayer.Magnitude > 0.1 and v.Magnitude > 1 then
                                                            local u = toPlayer.Unit
                                                            lat = (v - u * v:Dot(u)).Magnitude / v.Magnitude
                                                        end
                                                        -- bigger curve => later parry (stronger anticurve)
                                                        local curveMul = 0.34 + (slider / 100) * 0.14
                                                        if lat > 0.55 then
                                                            curveMul = curveMul * 0.72
                                                        elseif lat > 0.45 then
                                                            curveMul = curveMul * 0.82
                                                        end
                                                        -- close + huge curve: even later
                                                        if dist < 12 and lat > 0.5 then
                                                            curveMul = curveMul * 0.75
                                                        end
                                                        reach = reach * curveMul
                                                        if dist <= reach then
                                                            parryController.fire()
                                                            parryState.debounce = true
                                                            parryState.until_at = now + 1
                                                            return
                                                        end
                                                    else
                                                        if dist <= reach then
                                                            parryController.fire()
                                                            parryState.debounce = true
                                                            parryState.until_at = now + 1
                                                            return
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                            parryState.set = function(autoParry)
                                config.auto_parry = autoParry
                                if autoParry then
                                    runtimeConnections.auto_parry = postSimulation:Connect(parryState.check)
                                elseif runtimeConnections.auto_parry then
                                    runtimeConnections.auto_parry:Disconnect()
                                    runtimeConnections.auto_parry = nil
                                end
                            end
                            parrySection:AddToggle("auto parry", config.auto_parry or false, parryState.set)
                            remotes.ParrySuccessAll.OnClientEvent:Connect(function(inputValue, secondaryInput)
                                if secondaryInput.Parent and secondaryInput.Parent ~= localPlayer.Character and secondaryInput.Parent.Parent ~= alive then
                                    return
                                end
                                inventoryUnlockManager.closest()
                                if not inventoryUnlockManager.current or not inventoryUnlockManager.current.PrimaryPart then
                                    return
                                end
                                local primaryValue = ballState.get()
                                if not primaryValue then
                                    return
                                end
                                local position = localPlayer.Character.PrimaryPart.Position
                                local magnitude = (position - inventoryUnlockManager.current.PrimaryPart.Position).Magnitude
                                local calculationA = position - ballState.position(primaryValue)
                                local magnitude2 = calculationA.Magnitude
                                local secondaryValue = calculationA.Unit:Dot(primaryValue.AssemblyLinearVelocity.Unit)
                                local tertiaryValue = ballState.curved()
                                if magnitude < 15 and magnitude2 < 15 and secondaryValue > -0.25 and tertiaryValue then
                                    parryController.fire()
                                end
                            end)
                            remotes.ParrySuccess.OnClientEvent:Connect(function()
                                if spamController and spamController.note_success then
                                    pcall(spamController.note_success)
                                end
                                local character = localPlayer.Character
                                if not character or not character:IsDescendantOf(Workspace) then
                                    return
                                end
                                local humanoid = character:FindFirstChildOfClass("Humanoid")
                                humanoid = humanoid and humanoid:FindFirstChildOfClass("Animator")
                                if not humanoid then
                                    return
                                end
                                swordAnimationState.generation = swordAnimationState.generation + 1
                                swordAnimationState.last_spam = 0
                                for _, primaryValue in humanoid:GetPlayingAnimationTracks() do
                                    if primaryValue:GetAttribute("GrabParry") or primaryValue:GetAttribute("Parry") then
                                        primaryValue:Stop(primaryValue:GetAttribute("StopFadeTime"))
                                    end
                                end
                            end)
                            balls.ChildAdded:Connect(function()
                                parryState.debounce = false
                                parryState.until_at = 0
                            end)
                            balls.ChildRemoved:Connect(function(child)
                                ballState.positions[child] = nil
                                parryController.count = 0
                                parryState.debounce = false
                                parryState.until_at = 0
                                inventoryUnlockManager.current = nil
                                inventoryUnlockManager.visited = {
                                }
                                if runtimeConnections.target_change then
                                    runtimeConnections.target_change:Disconnect()
                                    runtimeConnections.target_change = nil
                                end
                            end)
                            remotes.ParrySuccessAll.OnClientEvent:Connect(function(inputValue, secondaryInput)
                                local position = localPlayer.Character.PrimaryPart.Position
                                local primaryValue = ballState.get()
                                if not primaryValue then
                                    return
                                end
                                local zoomies = primaryValue:FindFirstChild("zoomies")
                                if not zoomies then
                                    return
                                end
                                local magnitude = zoomies.VectorVelocity.Magnitude
                                local magnitude2 = (position - ballState.position(primaryValue)).Magnitude
                                local value = dataPing:GetValue()
                                local calculationA = magnitude2 / magnitude - value / 1000
                                local calculationB = 15 - minValue(magnitude2 / 1000, 15) + minValue(magnitude / 100, 40)
                                if magnitude > 100 and calculationA > value / 10 then
                                    calculationB = maxValue(calculationB - 15, 15)
                                end
                                if secondaryInput ~= localPlayer.Character.PrimaryPart and magnitude2 > calculationB then
                                    ballState.state.Curving = tick()
                                end
                            end)
                            parrySection:AddSlider("accuracy", 1, 100, config.accuracy or 100, function(accuracy)
                                parryState.accuracy = 0.35 + (accuracy / 100) * 1.15
                                config.accuracy = accuracy
                            end)
                            parryState.accuracy = 0.35 + ((config.accuracy or 100) / 100) * 1.15
                        end
                        parrySection:AddToggle("random target", config.random_target or false, function(randomTarget)
                            spawnTask(function()
                                config.random_target = randomTarget
                                inventoryUnlockManager.current = nil
                                inventoryUnlockManager.visited = {
                                }
                                if randomTarget then
                                    inventoryUnlockManager.pick_random()
                                end
                            end)
                        end)
                        curveController.hotkeys = {
                            [Enum.KeyCode.One] = "camera",
                            [Enum.KeyCode.Two] = "dot",
                            [Enum.KeyCode.Three] = "backwards",
                            [Enum.KeyCode.Four] = "slow",
                            [Enum.KeyCode.Five] = "upwards",
                            [Enum.KeyCode.Six] = "left",
                            [Enum.KeyCode.Seven] = "right",
                            [Enum.KeyCode.Eight] = "random",
                        }
                        curveController.dropdown = curve:AddDropdown("curve method", {
                            "camera",
                            "dot",
                            "backwards",
                            "slow",
                            "upwards",
                            "left",
                            "right",
                            "random",
                        }, config.curve_method or "camera", function(curveMethod)
                            local syncing = curveController.syncing
                            spawnTask(function()
                                local primaryValue = syncing
                                local conditionFlagA
                                if syncing then
                                    conditionFlagA = primaryValue
                                else
                                    conditionFlagA = config.curve_method == curveMethod
                                end
                                if conditionFlagA then
                                    if config.curve_notify and not syncing then
                                        notificationService:notify({
                                            title = "curve method",
                                            content = "already " .. curveMethod,
                                            duration = 3,
                                        })
                                    end
                                    return
                                end
                                config.curve_method = curveMethod
                                if config.curve_notify then
                                    notificationService:notify({
                                        title = "curve method",
                                        content = "curve method is now " .. curveMethod,
                                        duration = 3,
                                    })
                                end
                            end)
                        end)
                        UserInputService.InputBegan:Connect(function(input, gameProcessed)
                            if gameProcessed or not config.curve_keybind then
                                return
                            end
                            local primaryValue = curveController.hotkeys[input.KeyCode]
                            if not primaryValue then
                                return
                            end
                            if config.curve_method == primaryValue then
                                if config.curve_notify then
                                    notificationService:notify({
                                        title = "curve method",
                                        content = ("already ") .. primaryValue,
                                        duration = 3,
                                    })
                                end
                                return
                            end
                            config.curve_method = primaryValue
                            curveController.sync_dropdown(primaryValue)
                            if config.curve_notify then
                                notificationService:notify({
                                    title = "curve method",
                                    content = "curve method is now " .. primaryValue,
                                    duration = 3,
                                })
                            end
                        end)
                        hotkeys:AddToggle("hotkey curve", config.curve_keybind or false, function(curveKeybind)
                            spawnTask(function()
                                config.curve_keybind = curveKeybind
                            end)
                        end)
                        hotkeys:AddToggle("hotkey notify", config.curve_notify or false, function(curveNotify)
                            spawnTask(function()
                                config.curve_notify = curveNotify
                            end)
                        end)
                        triggerbotState.fire = function(inputValue)
                            if triggerbotState.busy then
                                return
                            end
                            triggerbotState.busy = true
                            parryController.fire()
                            inputValue:GetAttributeChangedSignal("target"):Once(function()
                                triggerbotState.busy = false
                            end)
                            local primaryValue = tick()
                            spawnTask(function()
                                while true do
                                    preSimulation:Wait()
                                    if not (tick() - primaryValue >= 1 or not triggerbotState.busy) then
                                        continue
                                    end
                                    break
                                end
                                triggerbotState.busy = false
                            end)
                        end
                        triggerbotState.update_button = function()
                            if triggerbotState.button then
                                triggerbotState.button.Text = triggerbotState.on and "TB ON" or "TB OFF"
                            end
                        end
                        triggerbotState.set = function(inputValue)
                            local on = inputValue == true
                            if triggerbotState.on == on then
                                triggerbotState.update_button()
                                return
                            end
                            triggerbotState.on = on
                            _G.triggerbot = on
                            notificationService:notify({
                                title = "triggerbot",
                                content = on and "on" or "off",
                                duration = 2,
                            })
                            if on then
                                runtimeConnections.triggerbot = preSimulation:Connect(function()
                                    local primaryValue = ballState.get()
                                    if primaryValue and primaryValue:GetAttribute("target") == name then
                                        triggerbotState.fire(primaryValue)
                                    end
                                end)
                            elseif runtimeConnections.triggerbot then
                                runtimeConnections.triggerbot:Disconnect()
                                runtimeConnections.triggerbot = nil
                            end
                            triggerbotState.update_button()
                        end
                        if touchEnabled then
                            hotkeys:AddToggle("triggerbot button", config.mobile_triggerbot_button or false, function(mobileTriggerbotButton)
                                config.mobile_triggerbot_button = mobileTriggerbotButton
                                if triggerbotState.button then
                                    triggerbotState.button.Visible = mobileTriggerbotButton
                                end
                                if not mobileTriggerbotButton then
                                    triggerbotState.set(false)
                                end
                            end)
                        end
                        spamController.lastAutoFire = 0
                        spamController.lastTick = 0
                        spamController.prevBallDist = math.huge
                        spamController.lastVel = Vector3.zero
                        spamController.clashUntil = 0
                        spamController.nextFireAt = 0
                        spamController.successTimes = {}
                        spamController.successCount = 0

                        spamController.note_success = function()
                            local now = tick()
                            local t = spamController.successTimes
                            insertIntoTable(t, now)
                            local i = 1
                            while i <= #t do
                                if now - t[i] > 0.55 then
                                    table.remove(t, i)
                                else
                                    i = i + 1
                                end
                            end
                            spamController.successCount = #t
                        end

                        spamController.auto_check = function()
                            local ball = ballState.get()
                            if not ball then
                                spamController.clashUntil = 0
                                spamController.nextFireAt = 0
                                spamController.prevBallDist = math.huge
                                return
                            end

                            local zoomies = ball:FindFirstChild("zoomies")
                            if not zoomies then return end

                            local character = localPlayer.Character
                            local root = character and character.PrimaryPart
                            if not root then return end
                            if character:GetAttribute("Pulsed") then return end

                            local attr = ball:GetAttribute("target")
                            if not attr then return end

                            local now = tick()
                            local dt = now - (spamController.lastTick > 0 and spamController.lastTick or now)
                            if dt <= 0 then dt = 0.016 end
                            if dt > 0.2 then dt = 0.05 end
                            spamController.lastTick = now

                            local ballPos = ballState.position(ball)
                            local rootPos = root.Position
                            local offset = rootPos - ballPos
                            local ballDist = offset.Magnitude
                            local isTarget = (attr == name)
                            local isCurve = ballState.curved(ball)

                            inventoryUnlockManager.closest()
                            local target = inventoryUnlockManager.current
                            local enemyDist = 999
                            if target and target.PrimaryPart then
                                enemyDist = localPlayer:DistanceFromCharacter(target.PrimaryPart.Position)
                            end

                            local st = spamController.successTimes
                            local si = 1
                            while si <= #st do
                                if now - st[si] > 0.55 then
                                    table.remove(st, si)
                                else
                                    si = si + 1
                                end
                            end
                            spamController.successCount = #st
                            local highCpsClose = spamController.successCount >= 3 and enemyDist <= 20 and ballDist <= 8.5

                            if ballDist > 10 then
                                spamController.clashUntil = 0
                                spamController.nextFireAt = 0
                                spamController.prevBallDist = math.huge
                                spamController.lastVel = Vector3.zero
                                return
                            end

                            local vel = ball.AssemblyLinearVelocity
                            local speed = vel.Magnitude
                            if speed < 1 then
                                vel = zoomies.VectorVelocity
                                speed = vel.Magnitude
                            end
                            if speed < 5 then return end

                            local dirUnit = offset.Magnitude > 0.001 and offset.Unit or Vector3.zero
                            local dot = dirUnit:Dot(vel.Unit)
                            local radialSpeed = speed * math.max(dot, 0.04)
                            local closingRate = 0
                            if spamController.prevBallDist < math.huge then
                                closingRate = (spamController.prevBallDist - ballDist) / dt
                            end
                            spamController.prevBallDist = ballDist

                            local pingSec = clampValue(dataPing:GetValue() / 1000, 0.004, 0.30)
                            local predictedDist = ballDist - radialSpeed * (pingSec + 0.014)
                            spamController.lastVel = vel

                            -- curve-aware dynamic thresholds
                            local maxDist, maxPred, minDot, minClose, fireCd
                            if isCurve and not highCpsClose then
                                maxDist = 5.2 + clampValue(speed / 500, 0, 1.2) + pingSec * 3
                                maxPred = 4.4 + clampValue(speed / 550, 0, 1.0) + pingSec * 3.5
                                minDot = 0.12
                                minClose = 0.55
                                fireCd = 0.016
                            else
                                maxDist = 8.5 + clampValue(speed / 300, 0, 2.0) + pingSec * 6
                                maxPred = 7.8 + clampValue(speed / 340, 0, 2.0) + pingSec * 7
                                minDot = 0.0
                                minClose = 0.05
                                fireCd = highCpsClose and 0.008 or 0.010
                            end

                            if isTarget then
                                spamController.clashUntil = now + (isCurve and 0.35 or 0.50)
                            elseif spamController.lastAutoFire > 0 and (now - spamController.lastAutoFire) < 0.40 then
                                spamController.clashUntil = math.max(spamController.clashUntil, now + 0.35)
                            end

                            local inClash = now < spamController.clashUntil

                            if inClash then
                                if ballDist > 10 then
                                    spamController.clashUntil = 0
                                    spamController.nextFireAt = 0
                                    return
                                end
                                if isCurve and not highCpsClose and ballDist > maxDist then
                                    return
                                end
                                if not highCpsClose and not isTarget and ballDist > 6 and dot < -0.05 then
                                    spamController.clashUntil = 0
                                    spamController.nextFireAt = 0
                                    return
                                end
                                if now < spamController.nextFireAt then return end
                                if not target or not target.PrimaryPart then return end
                                spamController.lastAutoFire = now
                                spamController.last_auto = now
                                spamController.nextFireAt = now + fireCd
                                spamController.clashUntil = math.max(spamController.clashUntil, now + 0.40)
                                parryController.fire(true)
                                return
                            end

                            if not isTarget then return end
                            if ballDist > maxDist then return end
                            if predictedDist > maxPred then return end
                            if dot < minDot then return end
                            if closingRate < minClose and ballDist > 5 then return end
                            if enemyDist > 40 then return end

                            local timeToHit = radialSpeed > 1 and (math.max(predictedDist, 0.1) / radialSpeed) or math.huge
                            local reactMul = isCurve and 1.15 or 2.0
                            if timeToHit > (pingSec + 0.012) * reactMul and ballDist > (isCurve and 3.5 or 4.0) then return end

                            if now - spamController.lastAutoFire < fireCd then return end

                            spamController.lastAutoFire = now
                            spamController.last_auto = now
                            spamController.clashUntil = now + (isCurve and 0.35 or 0.50)
                            spamController.nextFireAt = now + fireCd
                            parryController.fire(true)
                        end

                        spamController.set_auto = function(autoSpam)
                            config.auto_spam = autoSpam
                            if autoSpam then
                                runtimeConnections.auto_spam = heartbeat:Connect(spamController.auto_check)
                            elseif runtimeConnections.auto_spam then
                                runtimeConnections.auto_spam:Disconnect()
                                runtimeConnections.auto_spam = nil
                            end
                        end
                        spam:AddToggle("auto spam", config.auto_spam or false, spamController.set_auto)

                        UserInputService.InputBegan:Connect(function(input, gameProcessed)
                            if gameProcessed then
                                return
                            end
                            if input.KeyCode == Enum.KeyCode.E then
                                _G.manual_spam = not _G.manual_spam
                            end
                        end)
                        if type(config.manual_spam) == "string" and Enum.KeyCode[config.manual_spam] then
                            spamController.manual_key = Enum.KeyCode[config.manual_spam]
                        end
                        spamController.update_button = function()
                            if spamController.mobile_button then
                                spamController.mobile_button.Text = spamController.manual_on and "SPAM ON" or "SPAM OFF"
                            end
                        end
                        spamController.set_manual = function(inputValue)
                            local manualOn = inputValue == true
                            if spamController.manual_on == manualOn then
                                spamController.update_button()
                                return
                            end
                            spamController.manual_on = manualOn
                            if runtimeConnections.manual_spam then
                                runtimeConnections.manual_spam:Disconnect()
                                runtimeConnections.manual_spam = nil
                            end
                            if manualOn then
                                local primaryValue = 0
                                runtimeConnections.manual_spam = preSimulation:Connect(function()
                                    local secondaryValue = tick()
                                    if secondaryValue - primaryValue < 0.001 then
                                        return
                                    end
                                    primaryValue = secondaryValue
                                    parryController.fire(true)
                                end)
                            end
                            spamController.update_button()
                            if config.manual_notify then
                                notificationService:notify({
                                    title = "manual spam",
                                    content = manualOn and "on" or "off",
                                    duration = 4,
                                })
                            end
                        end
                    end
                    do
                        if touchEnabled then
                            hotkeys:AddToggle("manual spam button", config.mobile_manual_spam_button or false, function(mobileManualSpamButton)
                                config.mobile_manual_spam_button = mobileManualSpamButton
                                if spamController.mobile_button then
                                    spamController.mobile_button.Visible = mobileManualSpamButton
                                end
                                if not mobileManualSpamButton then
                                    spamController.set_manual(false)
                                end
                            end)
                        end
                        do
                            local conditionFlagA = false
                            local function helperFunction()
                                if conditionFlagA or not keyboardEnabled and not gamepadEnabled then
                                    return
                                end
                                conditionFlagA = true
                                hotkeys:AddKeybind("triggerbot", triggerbotState.key, function(key)
                                    if key ~= triggerbotState.key then
                                        triggerbotState.key = key
                                    end
                                end)
                                hotkeys:AddKeybind("manual spam", spamController.manual_key, function(manualKey)
                                    if manualKey ~= spamController.manual_key then
                                        spamController.manual_key = manualKey
                                        config.manual_spam = manualKey.Name
                                    end
                                end)
                            end
                            helperFunction()
                            UserInputService.GamepadConnected:Connect(function()
                                gamepadEnabled = true
                                helperFunction()
                            end)
                            UserInputService:GetPropertyChangedSignal("KeyboardEnabled"):Connect(function()
                                keyboardEnabled = UserInputService.KeyboardEnabled
                                helperFunction()
                            end)
                            UserInputService:GetPropertyChangedSignal("GamepadEnabled"):Connect(function()
                                gamepadEnabled = UserInputService.GamepadEnabled
                                helperFunction()
                            end)
                        end
                    end
                    do
                        UserInputService.InputBegan:Connect(function(input, gameProcessed)
                            if gameProcessed then
                                return
                            end
                            if input.KeyCode == triggerbotState.key then
                                triggerbotState.set(not triggerbotState.on)
                            end
                            if input.KeyCode == spamController.manual_key then
                                spamController.set_manual(not spamController.manual_on)
                            end
                        end)
                        if touchEnabled then
                            do
                                local ScreenGui = createGuiInstance("ScreenGui", {
                                    Name = "polaris_mobile",
                                    ResetOnSpawn = false,
                                    IgnoreGuiInset = true,
                                    DisplayOrder = 50,
                                    Parent = localPlayer:WaitForChild("PlayerGui"),
                                })
                                local function helperFunction(inputValue, secondaryInput, tertiaryInput)
                                    local primaryValue = createGuiInstance("TextButton", {
                                        Name = inputValue,
                                        AnchorPoint = createVector2(1, 0.5),
                                        Position = secondaryInput,
                                        Size = fromOffset(150, 48),
                                        BackgroundColor3 = colorFromRGB(22, 22, 22),
                                        BorderSizePixel = 0,
                                        AutoButtonColor = false,
                                        FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal),
                                        TextColor3 = colorFromRGB(255, 255, 255),
                                        TextSize = 13,
                                        TextScaled = true,
                                        TextWrapped = true,
                                        ZIndex = 2,
                                        Parent = ScreenGui,
                                    })
                                    createGuiInstance("UICorner", {
                                        CornerRadius = createUDim(0, 8),
                                        Parent = primaryValue,
                                    })
                                    createGuiInstance("UIStroke", {
                                        Color = colorFromRGB(35, 35, 35),
                                        Thickness = 1,
                                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                                        Parent = primaryValue,
                                    })
                                    local conditionFlagA = false
                                    local conditionFlagB = false
                                    local secondaryValue = nil
                                    local position = nil
                                    local position2 = nil
                                    primaryValue.InputBegan:Connect(function(input)
                                        local userInputType = input.UserInputType
                                        if userInputType ~= Enum.UserInputType.Touch and userInputType ~= Enum.UserInputType.MouseButton1 then
                                            return
                                        end
                                        conditionFlagA = true
                                        conditionFlagB = false
                                        secondaryValue = input
                                        position = input.Position
                                        position2 = primaryValue.Position
                                    end)
                                    UserInputService.InputChanged:Connect(function(input)
                                        if not conditionFlagA or input ~= secondaryValue and input.UserInputType ~= Enum.UserInputType.MouseMovement then
                                            return
                                        end
                                        local calculationA = input.Position - position
                                        if not (controlValueB > 1424) then
                                            if calculationA.Magnitude > 4 then
                                                conditionFlagB = true
                                            end
                                            primaryValue.Position = createUDim2(position2.X.Scale, position2.X.Offset + calculationA.X, position2.Y.Scale, position2.Y.Offset + calculationA.Y)
                                            return
                                        end
                                        while true do

                                        end
                                    end)
                                    UserInputService.InputEnded:Connect(function(input)
                                        if input == secondaryValue then
                                            conditionFlagA = false
                                            secondaryValue = nil
                                        end
                                    end)
                                    primaryValue.MouseButton1Click:Connect(function()
                                        if conditionFlagB then
                                            conditionFlagB = false
                                            return
                                        end
                                        tertiaryInput()
                                        primaryValue.BackgroundColor3 = colorFromRGB(40, 40, 40)
                                        createTween(TweenService, primaryValue, createTweenInfo(0.2), {
                                            BackgroundColor3 = colorFromRGB(22, 22, 22),
                                        }):Play()
                                    end)
                                    return primaryValue
                                end
                                triggerbotState.button = helperFunction("Triggerbot", createUDim2(1, -320, 0.5, 0), function()
                                    triggerbotState.set(not triggerbotState.on)
                                end)
                                triggerbotState.button.Visible = config.mobile_triggerbot_button
                                spamController.mobile_button = helperFunction("ManualSpam", createUDim2(1, -160, 0.5, 0), function()
                                    spamController.set_manual(not spamController.manual_on)
                                end)
                            end
                            spamController.mobile_button.Visible = config.mobile_manual_spam_button
                            triggerbotState.update_button()
                            spamController.update_button()
                        end
                        spam:AddToggle("manual notify", config.manual_notify or false, function(manualNotify)
                            config.manual_notify = manualNotify
                        end)
                        visual:AddToggle("ability esp", config.ability_esp or false, function(abilityEsp)
                            config.ability_esp = abilityEsp
                            for k, primaryValue in abilityEspState.labels, nil, nil do
                                if primaryValue and primaryValue.Parent then
                                    local attribute = k:GetAttribute("EquippedAbility")
                                    primaryValue.Text = attribute and k.DisplayName .. " [" .. attribute .. "]" or k.DisplayName
                                    primaryValue.Visible = abilityEsp
                                end
                            end
                        end)
                        do
                            local inventoryUnlockManager = {
                                enabled = config.unlock_all or false,
                                ready = false,
                                shop_controller = nil,
                                shop_api = nil,
                                shop = nil,
                                swords = nil,
                                sword_fn = swordEventConnections.sword_fn,
                                selected_sword = nil,
                                original_sword = nil,
                                explosion_module = nil,
                                explosion_original = nil,
                                explosion_hooked = false,
                                selected_explosion = nil,
                            }
                            inventoryUnlockManager.unlock_originals = setmetatable({
                            }, {
                                __mode = "k",
                            })
                            inventoryUnlockManager.unlocked = {
                            }
                            inventoryUnlockManager.shadow_connections = setmetatable({
                            }, {
                                __mode = "k",
                            })
                            inventoryUnlockManager.page_connections = {
                            }
                            inventoryUnlockManager.refresh_generation = {
                            }
                            inventoryUnlockManager.modern_originals = setmetatable({
                            }, {
                                __mode = "k",
                            })
                            inventoryUnlockManager.modern_tag = "polaris_unlock_all"
                            inventoryUnlockManager.original_set_equipped = nil
                            inventoryUnlockManager.original_buy_fns = {
                            }
                            inventoryUnlockManager.parry_connections = swordEventConnections.parry_connections
                            inventoryUnlockManager.fire_connections = swordEventConnections.fire_sword_connections
                            inventoryUnlockManager.play_parry = swordEventConnections.play_parry
                            inventoryUnlockManager.chroma_bound = false
                            inventoryUnlockManager.character_connection = nil
                            inventoryUnlockManager.added_connection = nil
                            inventoryUnlockManager.sword_attr_connection = nil
                            local function helperFunction(inputValue, secondaryInput)
                                pcall(function()
                                    if secondaryInput then
                                        inputValue:Enable()
                                    else
                                        inputValue:Disable()
                                    end
                                end)
                            end
                            inventoryUnlockManager.set_sword_override = function(inputValue, secondaryInput)
                                for _, primaryValue in inputValue.parry_connections, nil, nil do
                                    helperFunction(primaryValue, not secondaryInput)
                                end
                                for _, primaryValue in inputValue.fire_connections, nil, nil do
                                    helperFunction(primaryValue, not secondaryInput)
                                end
                            end
                            inventoryUnlockManager.apply_chroma = function(inputValue, secondaryInput, tertiaryInput)
                                local colorConfig = tertiaryInput.ColorConfig or tertiaryInput.TweenColorConfig
                                local conditionFlagA = not colorConfig
                                local pos
                                if conditionFlagA then
                                    pos = tertiaryInput.Name:find("Chroma") or tertiaryInput.Name:find("Rainbow")
                                else
                                    pos = conditionFlagA
                                end
                                if pos then
                                    colorConfig = "Chroma"
                                end
                                if colorConfig then
                                    secondaryInput:SetAttribute("ColorConfig", colorConfig)
                                    secondaryInput:AddTag("TweenColor")
                                end
                            end
                            inventoryUnlockManager.slot_fav_visual = function(inputValue, secondaryInput, tertiaryInput)
                                if not tertiaryInput or not tertiaryInput:IsA("GuiObject") then
                                    return
                                end
                                local attribute = tertiaryInput:GetAttribute("Name")
                                if not attribute or attribute == "" then
                                    return
                                end
                                local primaryValue = inputValue:is_fav(secondaryInput, attribute)
                                local favorited = tertiaryInput:FindFirstChild("Favorited")
                                if favorited and favorited:IsA("ImageLabel") then
                                    favorited.Visible = primaryValue
                                    if primaryValue then
                                        favorited.Image = "rbxassetid://15697987058"
                                    end
                                end
                                local shadow = tertiaryInput:FindFirstChild("Shadow")
                                if shadow and inputValue.unlocked[secondaryInput] then
                                    shadow.Enabled = false
                                end
                            end
                            inventoryUnlockManager.native_fav_map = function(inputValue)
                                if inputValue.native_map then
                                    return inputValue.native_map
                                end
                                if not inputValue.shop_controller or type(inputValue.shop_controller._inventoryPages) ~= "table" then
                                    return nil
                                end
                                for _, primaryValue in inputValue.shop_controller._inventoryPages, nil, nil do
                                    if type(primaryValue) ~= "table" or type(primaryValue.MarkDirty) ~= "function" then
                                        continue
                                    end
                                    local secondaryValue, tertiaryValue = pcall(debug.getupvalues, primaryValue.MarkDirty)
                                    if not secondaryValue or type(tertiaryValue) ~= "table" then
                                        continue
                                    end
                                    for _, quaternaryValue in tertiaryValue, nil, nil do
                                        if type(quaternaryValue) ~= "function" then
                                            continue
                                        end
                                        local auxiliaryValue, candidateValue = pcall(debug.getupvalues, quaternaryValue)
                                        if not auxiliaryValue or type(candidateValue) ~= "table" then
                                            continue
                                        end
                                        for _, resultValue in candidateValue, nil, nil do
                                            if type(resultValue) ~= "function" then
                                                continue
                                            end
                                            local errorValue, encodedValue = pcall(debug.getupvalues, resultValue)
                                            if not errorValue or type(encodedValue) ~= "table" then
                                                continue
                                            end
                                            for _, fallbackValue in encodedValue, nil, nil do
                                                if type(fallbackValue) == "table" and fallbackValue.Sword ~= nil and fallbackValue.Explosion ~= nil and not fallbackValue._virtualItems then
                                                    inputValue.native_map = fallbackValue
                                                    return fallbackValue
                                                end
                                            end
                                        end
                                    end
                                end
                                return nil
                            end
                            inventoryUnlockManager.sync_fav_map = function(inputValue, secondaryInput)
                                local primaryValue = inputValue:native_fav_map()
                                if not primaryValue then
                                    return
                                end
                                local secondaryValue = primaryValue[secondaryInput]
                                if type(secondaryValue) ~= "table" then
                                    return
                                end
                                local favoriteSwords = secondaryInput == "Sword" and config.favorite_swords or secondaryInput == "Explosion" and config.favorite_explosions or {
                                }
                                for k in secondaryValue, nil, nil do
                                    if not favoriteSwords[k] then
                                        secondaryValue[k] = nil
                                    end
                                end
                                for k, tertiaryValue in favoriteSwords, nil, nil do
                                    tertiaryValue = tertiaryValue and true
                                    secondaryValue[k] = tertiaryValue or nil
                                end
                            end
                            inventoryUnlockManager.is_fav = function(inputValue, secondaryInput, tertiaryInput)
                                if secondaryInput == "Sword" then
                                    return config.favorite_swords and config.favorite_swords[tertiaryInput] == true
                                end
                                if secondaryInput == "Explosion" then
                                    if false then
                                        while true do

                                        end
                                    end
                                    return config.favorite_explosions and config.favorite_explosions[tertiaryInput] == true
                                end
                                return false
                            end
                            inventoryUnlockManager.is_deleted = function(inputValue, secondaryInput, tertiaryInput)
                                if secondaryInput == "Sword" then
                                    return config.deleted_swords and config.deleted_swords[tertiaryInput] == true
                                end
                                if secondaryInput == "Explosion" then
                                    return config.deleted_explosions and config.deleted_explosions[tertiaryInput] == true
                                end
                                return false
                            end
                            inventoryUnlockManager.refresh_shop_item = function(inputValue, secondaryInput, tertiaryInput, quaternaryInput)
                                local shopController = inputValue.shop_controller and inputValue.shop_controller._virtualItems[secondaryInput]
                                local shopController2 = inputValue.shop_controller and inputValue.shop_controller._inventoryPages[secondaryInput]
                                if type(shopController) == "table" then
                                    for _, primaryValue in shopController, nil, nil do
                                        if primaryValue.Name == tertiaryInput then
                                            primaryValue.Section = quaternaryInput and "Owned" or "Unowned"
                                            if primaryValue.OwnsItem and type(primaryValue.OwnsItem.Set) == "function" then
                                                pcall(primaryValue.OwnsItem.Set, primaryValue.OwnsItem, quaternaryInput)
                                            end
                                            if not quaternaryInput then
                                                primaryValue.IsFavorited = false
                                                primaryValue.Name_ = (primaryValue.Name_ or primaryValue.Name):gsub("^#", "")
                                                primaryValue.LayoutOrder = primaryValue.OriginalLayoutOrder or primaryValue.LayoutOrder or 0
                                            end
                                            if shopController2 and shopController2.MarkDirty then
                                                shopController2.MarkDirty(primaryValue, false, true)
                                            end
                                            break
                                        end
                                    end
                                end
                                if shopController2 and shopController2.MarkDirty then
                                    shopController2.MarkDirty(nil, true, true)
                                end
                            end
                            inventoryUnlockManager.delete_item = function(inputValue, secondaryInput, tertiaryInput)
                                if secondaryInput == "Sword" then
                                    config.deleted_swords = config.deleted_swords or {
                                    }
                                    config.deleted_swords[tertiaryInput] = true
                                    if config.favorite_swords then
                                        config.favorite_swords[tertiaryInput] = nil
                                    end
                                    if inputValue.selected_sword == tertiaryInput then
                                        inputValue:restore_sword()
                                    end
                                elseif secondaryInput == "Explosion" then
                                    config.deleted_explosions = config.deleted_explosions or {
                                    }
                                    config.deleted_explosions[tertiaryInput] = true
                                    if config.favorite_explosions then
                                        config.favorite_explosions[tertiaryInput] = nil
                                    end
                                    if inputValue.selected_explosion == tertiaryInput then
                                        inputValue.selected_explosion = nil
                                    end
                                end
                                pcall(configStorage.save)
                                inputValue:sync_fav_map(secondaryInput)
                                if inputValue.shop_controller then
                                    inputValue:refresh_shop_item(secondaryInput, tertiaryInput, false)
                                end
                                inputValue:refresh_selected()
                                if not controlFlagB then
                                    return
                                end
                            end
                            inventoryUnlockManager.undelete_item = function(inputValue, secondaryInput, tertiaryInput)
                                if secondaryInput == "Sword" and config.deleted_swords then
                                    config.deleted_swords[tertiaryInput] = nil
                                elseif secondaryInput == "Explosion" and config.deleted_explosions then
                                    config.deleted_explosions[tertiaryInput] = nil
                                end
                                pcall(configStorage.save)
                                inputValue:sync_fav_map(secondaryInput)
                                if inputValue.shop_controller then
                                    inputValue:refresh_shop_item(secondaryInput, tertiaryInput, true)
                                end
                                inputValue:refresh_selected()
                            end
                            inventoryUnlockManager.toggle_fav = function(inputValue, secondaryInput, tertiaryInput)
                                if inputValue:is_deleted(secondaryInput, tertiaryInput) then
                                    return
                                end
                                if secondaryInput == "Sword" then
                                    config.favorite_swords = config.favorite_swords or {
                                    }
                                    config.favorite_swords[tertiaryInput] = config.favorite_swords[tertiaryInput] and nil or true
                                elseif secondaryInput == "Explosion" then
                                    config.favorite_explosions = config.favorite_explosions or {
                                    }
                                    config.favorite_explosions[tertiaryInput] = config.favorite_explosions[tertiaryInput] and nil or true
                                end
                                pcall(configStorage.save)
                                inputValue:sync_fav_map(secondaryInput)
                                local virtualItems = inputValue.shop_controller and inputValue.shop_controller._virtualItems and inputValue.shop_controller._virtualItems[secondaryInput]
                                local inventoryPages = inputValue.shop_controller and inputValue.shop_controller._inventoryPages and inputValue.shop_controller._inventoryPages[secondaryInput]
                                local primaryValue = inputValue:is_fav(secondaryInput, tertiaryInput)
                                if type(virtualItems) == "table" then
                                    for _, secondaryValue in virtualItems, nil, nil do
                                        if secondaryValue.Name == tertiaryInput then
                                            secondaryValue.IsFavorited = primaryValue
                                            if secondaryValue.OwnsItem and type(secondaryValue.OwnsItem.Set) == "function" then
                                                pcall(secondaryValue.OwnsItem.Set, secondaryValue.OwnsItem, true)
                                            end
                                            local originalLayoutOrder = secondaryValue.OriginalLayoutOrder or secondaryValue.LayoutOrder or 0
                                            secondaryValue.OriginalLayoutOrder = originalLayoutOrder
                                            if primaryValue then
                                                secondaryValue.LayoutOrder = originalLayoutOrder - 1000
                                                secondaryValue.Name_ = "#" .. (secondaryValue.Name_ or secondaryValue.Name):gsub("^#", "")
                                            else
                                                secondaryValue.LayoutOrder = originalLayoutOrder
                                                secondaryValue.Name_ = (secondaryValue.Name_ or secondaryValue.Name):gsub("^#", "")
                                            end
                                            break
                                        end
                                    end
                                end
                                if inventoryPages and inventoryPages.MarkDirty then
                                    inventoryPages.MarkDirty(nil, true, true)
                                end
                                inputValue:refresh_selected()
                            end
                            inventoryUnlockManager.refresh_favs = function(inputValue, secondaryInput)
                                if not inputValue.shop_controller then
                                    return
                                end
                                inputValue:sync_fav_map(secondaryInput)
                                local primaryValue = inputValue.shop_controller._virtualItems[secondaryInput]
                                local secondaryValue = inputValue.shop_controller._inventoryPages[secondaryInput]
                                if type(primaryValue) ~= "table" then
                                    return
                                end
                                for _, tertiaryValue in primaryValue, nil, nil do
                                    local quaternaryValue = inputValue:is_fav(secondaryInput, tertiaryValue.Name)
                                    tertiaryValue.IsFavorited = quaternaryValue
                                    local ownsItem = tertiaryValue.OwnsItem
                                    if ownsItem then
                                        local auxiliaryValue = "function"
                                        ownsItem = type(tertiaryValue.OwnsItem.Set) == auxiliaryValue
                                    end
                                    if ownsItem then
                                        pcall(tertiaryValue.OwnsItem.Set, tertiaryValue.OwnsItem, true)
                                    end
                                    local originalLayoutOrder = tertiaryValue.OriginalLayoutOrder or tertiaryValue.LayoutOrder or 0
                                    tertiaryValue.OriginalLayoutOrder = originalLayoutOrder
                                    if quaternaryValue then
                                        tertiaryValue.LayoutOrder = originalLayoutOrder - 1000
                                        tertiaryValue.Name_ = "#" .. (tertiaryValue.Name_ or tertiaryValue.Name):gsub("^#", "")
                                    else
                                        tertiaryValue.LayoutOrder = originalLayoutOrder
                                        tertiaryValue.Name_ = (tertiaryValue.Name_ or tertiaryValue.Name):gsub("^#", "")
                                    end
                                end
                                if secondaryValue and secondaryValue.MarkDirty then
                                    secondaryValue.MarkDirty(nil, true, true)
                                end
                            end
                            inventoryUnlockManager.equip_sword = function(inputValue, secondaryInput, tertiaryInput)
                                if not inputValue.swords then
                                    return false
                                end
                                local conditionFlagA = not tertiaryInput
                                if conditionFlagA and inputValue:is_deleted("Sword", secondaryInput) then
                                    inputValue:undelete_item("Sword", secondaryInput)
                                end
                                local sword = inputValue.swords:GetSword(secondaryInput)
                                if not sword then
                                    return false
                                end
                                local character = localPlayer.Character
                                if not character then
                                    return false
                                end
                                if conditionFlagA and not inputValue.original_sword then
                                    inputValue.original_sword = localPlayer:GetAttribute("CurrentlyEquippedSword") or character:GetAttribute("CurrentlyEquippedSword")
                                end
                                if tertiaryInput then
                                    inputValue.selected_sword = nil
                                else
                                    inputValue.selected_sword = sword.Name
                                    config.last_equipped_sword = sword.Name
                                    inputValue:set_sword_override(true)
                                end
                                localPlayer:SetAttribute("CurrentlyEquippedSword", sword.Name)
                                character:SetAttribute("CurrentlyEquippedSword", sword.Name)
                                pcall(function()
                                    local equipSwordTo = inputValue.swords.EquipSwordTo
                                    for k, primaryValue in debug.getupvalues(equipSwordTo) do
                                        if primaryValue == true then
                                            debug.setupvalue(equipSwordTo, k, false)
                                            break
                                        end
                                    end
                                    if not (controlValueB >= 1437) then
                                        return
                                    end
                                    while true do

                                    end
                                end)
                                if not pcall(function()
                                    inputValue.swords:EquipSwordTo(character, sword.Name)
                                end) then
                                    return false
                                end
                                local primaryValue = character:FindFirstChild(sword.Name)
                                if primaryValue then
                                    if true then
                                        inputValue:apply_chroma(primaryValue, sword)
                                    else
                                        while true do

                                        end
                                    end
                                end
                                if inputValue.sword_fn then
                                    pcall(inputValue.sword_fn, sword.Name)
                                end
                                return true
                            end
                            inventoryUnlockManager.restore_sword = function(inputValue)
                                if inputValue.original_sword and inputValue.original_sword ~= "" then
                                    inputValue:equip_sword(inputValue.original_sword, true)
                                else
                                    inputValue.selected_sword = nil
                                end
                                inputValue.original_sword = nil
                                inputValue:set_sword_override(false)
                            end
                            inventoryUnlockManager.ensure_explosion_wrap = function(inputValue)
                                if inputValue.explosion_hooked or not inputValue.explosion_module then
                                    return
                                end
                                inputValue.explosion_hooked = true
                                inputValue.explosion_original = inputValue.explosion_module.PlayExplosion
                                inputValue.explosion_module.PlayExplosion = function(secondaryInput, tertiaryInput, quaternaryInput, fifthInput, sixthInput, seventhInput, eighthInput)
                                    if inventoryUnlockManager.enabled and inventoryUnlockManager.selected_explosion and inventoryUnlockManager.selected_explosion ~= "" and eighthInput and seventhInput == localPlayer.Character then
                                        tertiaryInput = inventoryUnlockManager.selected_explosion
                                    end
                                    return inventoryUnlockManager.explosion_original(secondaryInput, tertiaryInput, quaternaryInput, fifthInput, sixthInput, seventhInput, eighthInput)
                                end
                            end
                            inventoryUnlockManager.equip_explosion = function(inputValue, selectedExplosion)
                                if inputValue:is_deleted("Explosion", selectedExplosion) then
                                    inputValue:undelete_item("Explosion", selectedExplosion)
                                end
                                inputValue.selected_explosion = selectedExplosion
                                config.last_equipped_explosion = selectedExplosion
                                inputValue:ensure_explosion_wrap()
                                return true
                            end
                            inventoryUnlockManager.bind_shadow = function(inputValue, secondaryInput, tertiaryInput)
                                if inputValue.shadow_connections[tertiaryInput] then
                                    return
                                end
                                local function createTextInput()
                                    if inputValue.unlocked[secondaryInput] and tertiaryInput.Parent and tertiaryInput.Enabled then
                                        tertiaryInput.Enabled = false
                                    end
                                end
                                inputValue.shadow_connections[tertiaryInput] = tertiaryInput:GetPropertyChangedSignal("Enabled"):Connect(createTextInput)
                                createTextInput()
                            end
                            inventoryUnlockManager.refresh_visuals = function(inputValue, secondaryInput)
                                if inputValue.shop_controller then
                                    local primaryValue = inputValue.shop_controller._inventoryPages[secondaryInput]
                                    local secondaryValue = inputValue.shop_controller._virtualItems[secondaryInput]
                                    local conditionFlagA = not primaryValue or not primaryValue.Scroll
                                    if not conditionFlagA then
                                        local tertiaryValue = "table"
                                        conditionFlagA = type(secondaryValue) ~= tertiaryValue
                                    end
                                    if conditionFlagA then
                                        return
                                    end
                                    if not inputValue.page_connections[secondaryInput] and primaryValue.ScrollingFrame then
                                        inputValue.page_connections[secondaryInput] = primaryValue.ScrollingFrame.DescendantAdded:Connect(function(descendant)
                                            if descendant:IsA("GuiObject") then
                                                deferTask(function()
                                                    inputValue:slot_fav_visual(secondaryInput, descendant)
                                                    local shadow = descendant:FindFirstChild("Shadow") or descendant.Name == "Shadow" and descendant
                                                    if shadow and inputValue.unlocked[secondaryInput] then
                                                        inputValue:bind_shadow(secondaryInput, shadow)
                                                    end
                                                end)
                                            end
                                        end)
                                    end
                                    deferTask(function()
                                        for _, tertiaryValue in secondaryValue, nil, nil do
                                            local quaternaryValue, auxiliaryValue = pcall(primaryValue.Scroll.GetRenderedSlot, tertiaryValue)
                                            if quaternaryValue and auxiliaryValue then
                                                inputValue:slot_fav_visual(secondaryInput, auxiliaryValue)
                                                local shadow = auxiliaryValue:FindFirstChild("Shadow")
                                                if shadow then
                                                    if inputValue.unlocked[secondaryInput] then
                                                        inputValue:bind_shadow(secondaryInput, shadow)
                                                    else
                                                        shadow.Enabled = not tertiaryValue.OwnsItem:Get()
                                                    end
                                                end
                                            end
                                        end
                                    end)
                                    return
                                end
                                if not (controlValueA <= 3230) then
                                    return
                                end
                                while true do

                                end
                            end
                            inventoryUnlockManager.set_category_unlock = function(inputValue, secondaryInput, tertiaryInput)
                                if not inputValue.shop_controller then
                                    return
                                end
                                if tertiaryInput then
                                    if controlValueB > 1425 then
                                        while true do

                                        end
                                    else
                                        inputValue:sync_fav_map(secondaryInput)
                                    end
                                end
                                local primaryValue = inputValue.shop_controller._virtualItems[secondaryInput]
                                local secondaryValue = inputValue.shop_controller._inventoryPages[secondaryInput]
                                if type(primaryValue) ~= "table" then
                                    return
                                end
                                if secondaryValue and secondaryValue.BeginBatch then
                                    secondaryValue.BeginBatch()
                                end
                                if tertiaryInput then
                                    inputValue.unlocked[secondaryInput] = true
                                    local curveController = {
                                    }
                                    for _, tertiaryValue in primaryValue, nil, nil do
                                        if tertiaryValue.InventoryKey then
                                            curveController[tertiaryValue.Name] = true
                                        end
                                    end
                                    for _, tertiaryValue in primaryValue, nil, nil do
                                        if not inputValue.unlock_originals[tertiaryValue] then
                                            inputValue.unlock_originals[tertiaryValue] = {
                                                Section = tertiaryValue.Section,
                                                ForceHide = tertiaryValue.ForceHide,
                                                OriginalLayoutOrder = tertiaryValue.OriginalLayoutOrder or tertiaryValue.LayoutOrder,
                                            }
                                        end
                                        local quaternaryValue = inputValue:is_deleted(secondaryInput, tertiaryValue.Name)
                                        local auxiliaryValue = quaternaryValue and "Unowned" or "Owned"
                                        local conditionFlagA = false
                                        if tertiaryValue.Section ~= auxiliaryValue then
                                            tertiaryValue.Section = auxiliaryValue
                                            conditionFlagA = true
                                        end
                                        if tertiaryValue.OwnsItem and type(tertiaryValue.OwnsItem.Set) == "function" then
                                            pcall(tertiaryValue.OwnsItem.Set, tertiaryValue.OwnsItem, not quaternaryValue)
                                        end
                                        local isFavorited = not quaternaryValue and inputValue:is_fav(secondaryInput, tertiaryValue.Name)
                                        tertiaryValue.IsFavorited = isFavorited
                                        local originalLayoutOrder = tertiaryValue.OriginalLayoutOrder or tertiaryValue.LayoutOrder or 0
                                        tertiaryValue.OriginalLayoutOrder = originalLayoutOrder
                                        local layoutOrder = originalLayoutOrder - (isFavorited and 1000 or 0)
                                        if tertiaryValue.LayoutOrder ~= layoutOrder then
                                            tertiaryValue.LayoutOrder = layoutOrder
                                            conditionFlagA = true
                                        end
                                        if isFavorited then
                                            local name2 = "#" .. (tertiaryValue.Name_ or tertiaryValue.Name):gsub("^#", "")
                                            if tertiaryValue.Name_ ~= name2 then
                                                tertiaryValue.OriginalName_ = tertiaryValue.OriginalName_ or tertiaryValue.Name_
                                                tertiaryValue.Name_ = name2
                                                conditionFlagA = true
                                            end
                                        else
                                            local name2 = (tertiaryValue.Name_ or tertiaryValue.Name):gsub("^#", "")
                                            if tertiaryValue.Name_ ~= name2 then
                                                tertiaryValue.Name_ = name2
                                                conditionFlagA = true
                                            end
                                        end
                                        local forceHide = not tertiaryValue.InventoryKey and curveController[tertiaryValue.Name] or false
                                        if tertiaryValue.ForceHide ~= forceHide then
                                            tertiaryValue.ForceHide = forceHide
                                            conditionFlagA = true
                                        end
                                        if conditionFlagA and secondaryValue and secondaryValue.MarkDirty then
                                            secondaryValue.MarkDirty(tertiaryValue, false, true)
                                        end
                                    end
                                else
                                    inputValue.unlocked[secondaryInput] = nil
                                    for _, tertiaryValue in primaryValue, nil, nil do
                                        local quaternaryValue = inputValue.unlock_originals[tertiaryValue]
                                        if quaternaryValue then
                                            local conditionFlagA = false
                                            if tertiaryValue.Section ~= quaternaryValue.Section then
                                                tertiaryValue.Section = quaternaryValue.Section
                                                conditionFlagA = true
                                            end
                                            if tertiaryValue.ForceHide ~= quaternaryValue.ForceHide then
                                                tertiaryValue.ForceHide = quaternaryValue.ForceHide
                                                conditionFlagA = true
                                            end
                                            if conditionFlagA and secondaryValue and secondaryValue.MarkDirty then
                                                secondaryValue.MarkDirty(tertiaryValue, false, true)
                                            end
                                            inputValue.unlock_originals[tertiaryValue] = nil
                                        end
                                    end
                                end
                                if secondaryValue and secondaryValue.MarkDirty then
                                    secondaryValue.MarkDirty(nil, true, true)
                                end
                                if secondaryValue and secondaryValue.EndBatch then
                                    secondaryValue.EndBatch()
                                end
                                inputValue:refresh_visuals(secondaryInput)
                            end
                            inventoryUnlockManager.expected_size = function(inputValue, secondaryInput)
                                local calculationA
                                if secondaryInput == "Sword" and inputValue.swords then
                                    local primaryValue, secondaryValue = pcall(function()
                                        return inputValue.swords:GetCollection()
                                    end)
                                    local conditionFlagA = primaryValue and type(secondaryValue) == "table"
                                    calculationA = 0
                                    if conditionFlagA then
                                        for k in secondaryValue, nil, nil do
                                            calculationA = calculationA + 1
                                        end
                                    end
                                else
                                    calculationA = 0
                                    if secondaryInput == "Explosion" then
                                        local misc2 = ReplicatedStorage:FindFirstChild("Misc")
                                        misc2 = misc2 and misc2:FindFirstChild("DataExplosions")
                                        if misc2 then
                                            for _, primaryValue in misc2:GetChildren() do
                                                if not primaryValue:GetAttribute("Hidden") then
                                                    calculationA = calculationA + 1
                                                end
                                            end
                                        end
                                    end
                                end
                                return calculationA
                            end
                            inventoryUnlockManager.schedule_refresh = function(inputValue, secondaryInput)
                                inputValue.refresh_generation[secondaryInput] = (inputValue.refresh_generation[secondaryInput] or 0) + 1
                                local primaryValue = inputValue.refresh_generation[secondaryInput]
                                if type(inputValue.shop_controller._loadInventoryPage) == "function" then
                                    pcall(inputValue.shop_controller._loadInventoryPage, secondaryInput)
                                end
                                spawnTask(function()
                                    local secondaryValue = inputValue:expected_size(secondaryInput)
                                    local calculationA = -1
                                    local calculationB = 0
                                    for i = 1, 120 do
                                        heartbeat:Wait()
                                        if not inputValue.enabled or not inputValue.unlocked[secondaryInput] or inputValue.refresh_generation[secondaryInput] ~= primaryValue then
                                            return
                                        end
                                        local tertiaryValue = inputValue.shop_controller._virtualItems[secondaryInput]
                                        local calculationC = 0
                                        if type(tertiaryValue) == "table" then
                                            for _, quaternaryValue in tertiaryValue, nil, nil do
                                                if not quaternaryValue.InventoryKey then
                                                    calculationC = calculationC + 1
                                                end
                                            end
                                        end
                                        if calculationC == calculationA and calculationC > 0 then
                                            calculationB = calculationB + 1
                                        else
                                            calculationB = 0
                                            calculationA = calculationC
                                        end
                                        if secondaryValue > 0 and calculationC >= secondaryValue or secondaryValue == 0 and calculationB >= 5 then
                                            heartbeat:Wait()
                                            inputValue:set_category_unlock(secondaryInput, true)
                                            return
                                        end
                                    end
                                    if inputValue.enabled and inputValue.unlocked[secondaryInput] and inputValue.refresh_generation[secondaryInput] == primaryValue then
                                        inputValue:set_category_unlock(secondaryInput, true)
                                    end
                                end)
                            end
                            inventoryUnlockManager.refresh_selected = function(inputValue)
                                if not inputValue.shop_controller or not inputValue.shop then
                                    return
                                end
                                local selectedItem = inputValue.shop_controller._selectedItem
                                if not selectedItem then
                                    return
                                end
                                local buyButton = inputValue.shop.Holder.InfoBG:FindFirstChild("BuyButton")
                                local favorite = inputValue.shop.Holder:FindFirstChild("Favorite")
                                local delete = inputValue.shop.Holder.InfoBG:FindFirstChild("Delete")
                                if inputValue.enabled and inputValue.unlocked[selectedItem.type] and (selectedItem.type == "Sword" or selectedItem.type == "Explosion") then
                                    local virtualItems = inputValue.shop_controller._virtualItems and inputValue.shop_controller._virtualItems[selectedItem.type]
                                    local primaryValue = nil
                                    if virtualItems then
                                        primaryValue = inputValue.shop_controller._virtualItems[selectedItem.type][selectedItem.key or selectedItem.name]
                                    end
                                    if inputValue:is_deleted(selectedItem.type, selectedItem.name) or primaryValue and primaryValue.Section == "Unowned" then
                                        if buyButton then
                                            buyButton.Visible = false
                                        end
                                        if favorite then
                                            favorite.Visible = false
                                        end
                                        if delete then
                                            delete.Visible = true
                                        end
                                    else
                                        if buyButton then
                                            buyButton.Visible = true
                                            if buyButton:FindFirstChild("PriceTag") and buyButton.PriceTag:FindFirstChild("TextLabel") then
                                                buyButton.PriceTag.TextLabel.Visible = true
                                                buyButton.PriceTag.TextLabel.Text = "Equip"
                                            end
                                            if buyButton:FindFirstChild("PriceTag") and buyButton.PriceTag:FindFirstChild("Price") then
                                                buyButton.PriceTag.Price.Visible = false
                                            end
                                        end
                                        if favorite then
                                            favorite.Visible = true
                                            local secondaryValue = inputValue:is_fav(selectedItem.type, selectedItem.name)
                                            favorite.Image = secondaryValue and "rbxassetid://15697987058" or "rbxassetid://15697981750"
                                            favorite.HoverImage = secondaryValue and "rbxassetid://15697983062" or "rbxassetid://15697987058"
                                        end
                                        if delete then
                                            delete.Visible = true
                                        end
                                    end
                                end
                            end
                            inventoryUnlockManager.set_modern_unlock = function(inputValue, secondaryInput, tertiaryInput)
                                local shopApi = inputValue.shop_api
                                local ownedBases = shopApi and shopApi.OwnedBases and shopApi.OwnedBases[secondaryInput]
                                if type(ownedBases) ~= "table" then
                                    return
                                end
                                for k, primaryValue in ownedBases, nil, nil do
                                    local secondaryValue, tertiaryValue = pcall(shopApi.ParseItemKey, shopApi, secondaryInput, {
                                        Name = k,
                                    })
                                    secondaryValue = secondaryValue and tertiaryValue
                                    local ownedCopies = nil
                                    if secondaryValue then
                                        local conditionFlagA, quaternaryValue = pcall(shopApi.GetItemData, shopApi, secondaryInput, tertiaryValue)
                                        conditionFlagA = conditionFlagA and type(quaternaryValue) == "table"
                                        ownedCopies = nil
                                        if conditionFlagA then
                                            ownedCopies = quaternaryValue.OwnedCopies
                                        end
                                    end
                                    local conditionFlagA = tertiaryInput and ownedCopies and type(ownedCopies.Get) == "function"
                                    if conditionFlagA then
                                        local quaternaryValue = "function"
                                        conditionFlagA = type(ownedCopies.Set) == quaternaryValue
                                    end
                                    if conditionFlagA then
                                        if not inputValue.modern_originals[ownedCopies] then
                                            local quaternaryValue, auxiliaryValue = pcall(ownedCopies.Get, ownedCopies)
                                            if quaternaryValue then
                                                inputValue.modern_originals[ownedCopies] = {
                                                    Value = auxiliaryValue,
                                                }
                                            end
                                        end
                                        local quaternaryValue, auxiliaryValue = pcall(ownedCopies.Get, ownedCopies)
                                        if quaternaryValue and (type(auxiliaryValue) ~= "number" or auxiliaryValue < 1) then
                                            pcall(ownedCopies.Set, ownedCopies, 1)
                                        end
                                    end
                                    if primaryValue and type(primaryValue.SetTag) == "function" then
                                        pcall(primaryValue.SetTag, primaryValue, inputValue.modern_tag, tertiaryInput and true or nil)
                                    end
                                    if not tertiaryInput and ownedCopies then
                                        local quaternaryValue = inputValue.modern_originals[ownedCopies]
                                        if quaternaryValue and type(ownedCopies.Set) == "function" then
                                            local state = primaryValue and primaryValue.State
                                            local conditionFlagB = state and type(state.Get) == "function"
                                            local conditionFlagC = false
                                            if conditionFlagB then
                                                local auxiliaryValue, candidateValue = pcall(state.Get, state)
                                                conditionFlagC = auxiliaryValue and candidateValue == true
                                            end
                                            if not conditionFlagC then
                                                pcall(ownedCopies.Set, ownedCopies, quaternaryValue.Value)
                                            end
                                            inputValue.modern_originals[ownedCopies] = nil
                                        end
                                    end
                                end
                            end
                            inventoryUnlockManager.hook_modern_shop = function(inputValue)
                                local shopApi = inputValue.shop_api
                                if not shopApi or inputValue.original_set_equipped then
                                    return
                                end
                                if type(shopApi.SetEquipped) ~= "function" then
                                    return
                                end
                                inputValue.original_set_equipped = shopApi.SetEquipped
                                shopApi.SetEquipped = function(secondaryInput, ...)
                                    local curveController = {
                                        ...,
                                    }
                                    local itemType = curveController[1]
                                    local name2 = curveController[2]
                                    if type(itemType) == "table" then
                                        name2 = itemType.Name
                                        itemType = itemType.ItemType
                                    elseif type(name2) == "table" then
                                        name2 = name2.Name
                                    end
                                    local ownedBases = shopApi.OwnedBases
                                    local primaryValue = "table"
                                    local conditionFlagA = type(ownedBases) == primaryValue and ownedBases[itemType]
                                    local conditionFlagB = type(conditionFlagA) == "table" and conditionFlagA[name2] ~= nil
                                    local enabled = inventoryUnlockManager.enabled
                                    local conditionFlagC
                                    if enabled then
                                        conditionFlagC = conditionFlagB or itemType == "Sword" or itemType == "Explosion"
                                    else
                                        conditionFlagC = enabled
                                    end
                                    if conditionFlagC then
                                        local conditionFlagD = itemType == "Sword"
                                        local pos
                                        if conditionFlagD then
                                            pos = conditionFlagD
                                        else
                                            pos = tostring(itemType):lower():find("sword")
                                        end
                                        if pos and inventoryUnlockManager:equip_sword(name2, false) then
                                            return true
                                        end
                                        local conditionFlagE = itemType == "Explosion"
                                        if not conditionFlagE then
                                            conditionFlagE = tostring(itemType):lower():find("explosion")
                                        end
                                        if conditionFlagE then
                                            return inventoryUnlockManager:equip_explosion(name2)
                                        end
                                    end
                                    return inventoryUnlockManager.original_set_equipped(secondaryInput, unpack(curveController))
                                end
                            end
                            inventoryUnlockManager.hook_shop = function(inputValue)
                                local shop = localPlayer:WaitForChild("PlayerGui"):FindFirstChild("Shop")
                                local holder = shop and shop:FindFirstChild("Holder")
                                local infoBG = holder and holder:FindFirstChild("InfoBG")
                                local buyButton = infoBG and infoBG:FindFirstChild("BuyButton")
                                if not shop or not buyButton then
                                    return false
                                end
                                inputValue.shop = shop
                                for _, primaryValue in getconnections(buyButton.Activated) do
                                    if primaryValue and primaryValue.Function then
                                        insertIntoTable(inputValue.original_buy_fns, primaryValue.Function)
                                        primaryValue:Disable()
                                    end
                                end
                                holder = holder and holder:FindFirstChild("Favorite")
                                if holder then
                                    for _, primaryValue in getconnections(holder.Activated) do
                                        if primaryValue and primaryValue.Function then
                                            primaryValue:Disable()
                                        end
                                    end
                                    holder.Activated:Connect(function()
                                        local selectedItem = inputValue.shop_controller and inputValue.shop_controller._selectedItem
                                        if selectedItem and inputValue.enabled and (selectedItem.type == "Sword" or selectedItem.type == "Explosion") then
                                            inputValue:toggle_fav(selectedItem.type, selectedItem.name)
                                        end
                                    end)
                                end
                                infoBG = infoBG and infoBG:FindFirstChild("Delete")
                                if infoBG then
                                    for _, primaryValue in getconnections(infoBG.Activated) do
                                        if primaryValue and primaryValue.Function then
                                            primaryValue:Disable()
                                        end
                                    end
                                    infoBG.Activated:Connect(function()
                                        local selectedItem = inputValue.shop_controller and inputValue.shop_controller._selectedItem
                                        local conditionFlagA = not selectedItem or not inputValue.enabled
                                        local conditionFlagB
                                        if conditionFlagA then
                                            conditionFlagB = conditionFlagA
                                        else
                                            conditionFlagB = selectedItem.type ~= "Sword" and selectedItem.type ~= "Explosion"
                                        end
                                        if conditionFlagB then
                                            return
                                        end
                                        if inputValue:is_deleted(selectedItem.type, selectedItem.name) then
                                            inputValue:undelete_item(selectedItem.type, selectedItem.name)
                                        else
                                            inputValue:delete_item(selectedItem.type, selectedItem.name)
                                        end
                                    end)
                                end
                                game:GetService("GuiService"):GetPropertyChangedSignal("SelectedObject"):Connect(function()
                                    if not inputValue.enabled or not inputValue.shop or not inputValue.shop.Enabled then
                                        return
                                    end
                                    deferTask(function()
                                        inputValue:refresh_selected()
                                    end)
                                end)
                                UserInputService.InputBegan:Connect(function(input, gameProcessed)
                                    if true then
                                        if gameProcessed or not inputValue.enabled or not inputValue.shop or not inputValue.shop.Enabled or input.UserInputType ~= Enum.UserInputType.Gamepad1 then
                                            return
                                        end
                                        local selectedItem = inputValue.shop_controller and inputValue.shop_controller._selectedItem
                                        if not selectedItem then
                                            return
                                        end
                                        if input.KeyCode == Enum.KeyCode.ButtonY then
                                            if selectedItem.type == "Sword" or selectedItem.type == "Explosion" then
                                                inputValue:toggle_fav(selectedItem.type, selectedItem.name)
                                            end
                                        elseif input.KeyCode == Enum.KeyCode.ButtonX then
                                            if selectedItem.type == "Sword" or selectedItem.type == "Explosion" then
                                                if inputValue:is_deleted(selectedItem.type, selectedItem.name) then
                                                    inputValue:undelete_item(selectedItem.type, selectedItem.name)
                                                else
                                                    inputValue:delete_item(selectedItem.type, selectedItem.name)
                                                end
                                            end
                                        elseif input.KeyCode == Enum.KeyCode.ButtonA then
                                            local infoBG2 = inputValue.shop and inputValue.shop:FindFirstChild("Holder") and inputValue.shop.Holder:FindFirstChild("InfoBG")
                                            infoBG2 = infoBG2 and infoBG2:FindFirstChild("BuyButton")
                                            if selectedItem.type == "Sword" then
                                                inputValue:equip_sword(selectedItem.name, false)
                                                if infoBG2 and infoBG2:FindFirstChild("PriceTag") and infoBG2.PriceTag:FindFirstChild("TextLabel") then
                                                    infoBG2.PriceTag.TextLabel.Text = "Equipped"
                                                end
                                            elseif selectedItem.type == "Explosion" then
                                                inputValue:equip_explosion(selectedItem.name)
                                                if infoBG2 and infoBG2:FindFirstChild("PriceTag") and infoBG2.PriceTag:FindFirstChild("TextLabel") then
                                                    infoBG2.PriceTag.TextLabel.Text = "Equipped"
                                                end
                                            end
                                        end
                                    else
                                        while true do

                                        end
                                    end
                                end)
                                inputValue.shop_controller.itemSelected:Connect(function(secondaryInput)
                                    if secondaryInput and inputValue.unlocked[secondaryInput.type] then
                                        inputValue:set_category_unlock(secondaryInput.type, true)
                                    end
                                    deferTask(function()
                                        inputValue:refresh_selected()
                                    end)
                                end)
                                buyButton.Activated:Connect(function()
                                    local selectedItem = inputValue.shop_controller._selectedItem
                                    if not selectedItem then
                                        return
                                    end
                                    if inputValue.enabled and inputValue.unlocked[selectedItem.type] then
                                        if inputValue:is_deleted(selectedItem.type, selectedItem.name) then
                                            inputValue:undelete_item(selectedItem.type, selectedItem.name)
                                        end
                                        if selectedItem.type == "Sword" then
                                            if inputValue:equip_sword(selectedItem.name, false) then
                                                buyButton.PriceTag.TextLabel.Text = "Equipped"
                                            end
                                            return
                                        end
                                        if selectedItem.type == "Explosion" then
                                            inputValue:equip_explosion(selectedItem.name)
                                            buyButton.PriceTag.TextLabel.Text = "Equipped"
                                            return
                                        end
                                    end
                                    for _, primaryValue in inputValue.original_buy_fns, nil, nil do
                                        spawnTask(primaryValue)
                                    end
                                end)
                                local function createTextInput()
                                    if not inputValue.shop.Enabled or not inputValue.enabled then
                                        return
                                    end
                                    for _, primaryValue in {
                                        "Sword",
                                        "Explosion",
                                    }, nil, nil do
                                        if inputValue.unlocked[primaryValue] then
                                            inputValue:schedule_refresh(primaryValue)
                                        end
                                    end
                                end
                                inputValue.shop:GetPropertyChangedSignal("Enabled"):Connect(function()
                                    if inputValue.shop.Enabled then
                                        deferTask(createTextInput)
                                    end
                                end)
                                if inputValue.shop.Enabled then
                                    deferTask(createTextInput)
                                end
                                return true
                            end
                            inventoryUnlockManager.hook_sword_fx = function(inputValue)
                                local shared = ReplicatedStorage:FindFirstChild("Shared")
                                shared = shared and shared:FindFirstChild("ReplicatedInstances")
                                shared = shared and shared:FindFirstChild("Swords")
                                if shared then
                                    local primaryValue, secondaryValue = pcall(require, shared)
                                    if primaryValue then
                                        inputValue.swords = secondaryValue
                                    end
                                end
                                local remotes2 = ReplicatedStorage:FindFirstChild("Remotes")
                                remotes2 = remotes2 and remotes2:FindFirstChild("ParrySuccessAll")
                                if remotes2 then
                                    remotes2.OnClientEvent:Connect(function(...)
                                        if not inputValue.enabled or not inputValue.selected_sword or not inputValue.play_parry then
                                            return
                                        end
                                        local curveController = {
                                            ...,
                                        }
                                        local sword = inputValue.swords and inputValue.swords:GetSword(inputValue.selected_sword)
                                        if sword and curveController[4] and tostring(curveController[4]) == name then
                                            curveController[1] = sword.SlashName
                                            curveController[3] = sword.Name
                                        end
                                        return inputValue.play_parry(unpack(curveController))
                                    end)
                                end
                            end
                            inventoryUnlockManager.setup_character = function(inputValue, secondaryInput)
                                if inputValue.character_connection then
                                    pcall(function()
                                        inputValue.character_connection:Disconnect()
                                    end)
                                    inputValue.character_connection = nil
                                end
                                if not secondaryInput then
                                    return
                                end
                                if inputValue.enabled and config.last_equipped_sword and config.last_equipped_sword ~= "" then
                                    deferTask(function()
                                        if not controlFlagB then
                                            return
                                        end
                                        if inputValue.enabled and config.last_equipped_sword ~= "" then
                                            inputValue:equip_sword(config.last_equipped_sword, false)
                                        end
                                    end)
                                end
                                local function createTextInput(child)
                                    if not inputValue.enabled or not child:IsA("Model") or not inputValue.swords or not inputValue.selected_sword then
                                        return
                                    end
                                    local sword = inputValue.swords:GetSword(child.Name)
                                    if not sword then
                                        return
                                    end
                                    if child.Name ~= inputValue.selected_sword then
                                        local selectedSword = inputValue.selected_sword
                                        deferTask(function()
                                            if inputValue.enabled and inputValue.selected_sword == selectedSword then
                                                inputValue:equip_sword(selectedSword, false)
                                            end
                                        end)
                                    else
                                        inputValue:apply_chroma(child, sword)
                                        if inputValue.sword_fn then
                                            deferTask(function()
                                                if inputValue.enabled and inputValue.selected_sword == child.Name then
                                                    if true then
                                                        pcall(inputValue.sword_fn, child.Name)
                                                    else
                                                        while true do

                                                        end
                                                    end
                                                end
                                            end)
                                        end
                                    end
                                end
                                inputValue.character_connection = secondaryInput.ChildAdded:Connect(createTextInput)
                                for _, primaryValue in secondaryInput:GetChildren() do
                                    createTextInput(primaryValue)
                                end
                            end
                            inventoryUnlockManager.hook_chroma = function(inputValue)
                                if inputValue.chroma_bound then
                                    return
                                end
                                inputValue.chroma_bound = true
                                inputValue.added_connection = localPlayer.CharacterAdded:Connect(function(character)
                                    inputValue:setup_character(character)
                                end)
                                if localPlayer.Character then
                                    deferTask(function()
                                        inputValue:setup_character(localPlayer.Character)
                                    end)
                                end
                                inputValue.sword_attr_connection = localPlayer:GetAttributeChangedSignal("CurrentlyEquippedSword"):Connect(function()
                                    local selectedSword = inputValue.selected_sword
                                    if not inputValue.enabled or not selectedSword or localPlayer:GetAttribute("CurrentlyEquippedSword") == selectedSword then
                                        return
                                    end
                                    localPlayer:SetAttribute("CurrentlyEquippedSword", selectedSword)
                                    if localPlayer.Character then
                                        localPlayer.Character:SetAttribute("CurrentlyEquippedSword", selectedSword)
                                    end
                                    if inputValue.sword_fn then
                                        pcall(inputValue.sword_fn, selectedSword)
                                    end
                                end)
                            end
                            inventoryUnlockManager.initialize = function(inputValue)
                                local primaryValue = ReplicatedStorage.Controllers:FindFirstChild("UI")
                                local shopController = primaryValue and primaryValue:FindFirstChild("ShopController")
                                local secondaryValue = primaryValue and primaryValue:FindFirstChild("ShopControllerAPI")
                                local tertiaryValue, quaternaryValue = pcall(require, shopController)
                                local auxiliaryValue, candidateValue = pcall(require, secondaryValue)
                                local conditionFlagA = not tertiaryValue
                                if not conditionFlagA then
                                    local resultValue = "table"
                                    conditionFlagA = type(quaternaryValue) ~= resultValue
                                end
                                if conditionFlagA then
                                    quaternaryValue = nil
                                end
                                if not auxiliaryValue or type(candidateValue) ~= "table" then
                                    candidateValue = nil
                                end
                                if not quaternaryValue and not candidateValue then
                                    warn("[polaris] unlock all: failed to load shop controllers")
                                    return
                                end
                                inputValue.shop_controller = quaternaryValue
                                inputValue.shop_api = candidateValue
                                inputValue:hook_sword_fx()
                                inputValue:hook_chroma()
                                pcall(function()
                                    inputValue.explosion_module = require(ReplicatedStorage.Controllers.VFXController)
                                end)
                                inputValue:ensure_explosion_wrap()
                                if inputValue.shop_controller then
                                    inputValue:hook_shop()
                                end
                                if inputValue.shop_api then
                                    inputValue:hook_modern_shop()
                                end
                                inputValue.ready = true
                                inputValue:set_enabled(inputValue.enabled)
                                if inputValue.enabled and config.last_equipped_sword and config.last_equipped_sword ~= "" then
                                    deferTask(function()
                                        if inputValue.enabled and config.last_equipped_sword ~= "" then
                                            inputValue:equip_sword(config.last_equipped_sword, false)
                                        end
                                    end)
                                end
                                if inputValue.enabled and config.last_equipped_explosion and config.last_equipped_explosion ~= "" then
                                    deferTask(function()
                                        if inputValue.enabled and config.last_equipped_explosion ~= "" then
                                            inputValue:equip_explosion(config.last_equipped_explosion)
                                        end
                                    end)
                                end
                            end
                            inventoryUnlockManager.set_enabled = function(inputValue, secondaryInput)
                                inputValue.enabled = secondaryInput == true
                                if not inputValue.ready then
                                    return
                                end
                                for _, primaryValue in {
                                    "Sword",
                                    "Explosion",
                                }, nil, nil do
                                    if inputValue.enabled then
                                        if inputValue.shop_controller then
                                            inputValue:set_category_unlock(primaryValue, true)
                                            inputValue:schedule_refresh(primaryValue)
                                        end
                                        inputValue:set_modern_unlock(primaryValue, true)
                                    else
                                        if inputValue.shop_controller then
                                            inputValue.refresh_generation[primaryValue] = (inputValue.refresh_generation[primaryValue] or 0) + 1
                                            inputValue:set_category_unlock(primaryValue, false)
                                        end
                                        inputValue:set_modern_unlock(primaryValue, false)
                                    end
                                end
                                if not inputValue.enabled then
                                    inputValue:restore_sword()
                                    inputValue.selected_explosion = nil
                                else
                                    inputValue:refresh_selected()
                                end
                            end
                            spawnTask(function()
                                inventoryUnlockManager:initialize()
                            end)
                            misc:AddToggle("unlock all", config.unlock_all or false, function(unlockAll)
                                config.unlock_all = unlockAll
                                inventoryUnlockManager:set_enabled(unlockAll)
                            end)
                        end
                    end
                    do
                        local ScreenGui = nil
                        local trailFolder = nil
                        local trailConnections = {}
                        local activeTrails = {}

                        local function clearBallTrails()
                            for _, t in pairs(activeTrails) do
                                pcall(function()
                                    if t and t.Parent then t:Destroy() end
                                end)
                            end
                            table.clear(activeTrails)
                        end

                        local function makeTrail(parent, att0, att1, width0, width1)
                            local trail = Instance.new("Trail")
                            trail.Attachment0 = att0
                            trail.Attachment1 = att1
                            trail.Color = ColorSequence.new(Color3.fromRGB(255, 220, 140))
                            trail.Transparency = NumberSequence.new({
                                NumberSequenceKeypoint.new(0, 0.15),
                                NumberSequenceKeypoint.new(0.5, 0.45),
                                NumberSequenceKeypoint.new(1, 1),
                            })
                            trail.Lifetime = 0.35
                            trail.MinLength = 0.05
                            trail.MaxLength = 12
                            trail.WidthScale = NumberSequence.new({
                                NumberSequenceKeypoint.new(0, width0),
                                NumberSequenceKeypoint.new(1, width1),
                            })
                            trail.FaceCamera = true
                            trail.LightEmission = 0.7
                            trail.LightInfluence = 0.15
                            trail.Parent = parent
                            return trail
                        end

                        local function attachBallTrails(ball)
                            if not ball or activeTrails[ball] then return end
                            local part = ball:IsA("BasePart") and ball or ball.PrimaryPart or ball:FindFirstChildWhichIsA("BasePart")
                            if not part then return end
                            local folder = Instance.new("Folder")
                            folder.Name = "OxyTrails"
                            folder.Parent = ball
                            local a1 = Instance.new("Attachment")
                            a1.Name = "T0"
                            a1.Position = Vector3.new(0, 0.55, 0)
                            a1.Parent = part
                            local a2 = Instance.new("Attachment")
                            a2.Name = "T1"
                            a2.Position = Vector3.new(0, -0.55, 0)
                            a2.Parent = part
                            local a3 = Instance.new("Attachment")
                            a3.Name = "T2"
                            a3.Position = Vector3.new(0.45, 0.25, 0)
                            a3.Parent = part
                            local a4 = Instance.new("Attachment")
                            a4.Name = "T3"
                            a4.Position = Vector3.new(-0.45, -0.25, 0)
                            a4.Parent = part
                            local a5 = Instance.new("Attachment")
                            a5.Name = "T4"
                            a5.Position = Vector3.new(0.25, 0.45, 0.35)
                            a5.Parent = part
                            local a6 = Instance.new("Attachment")
                            a6.Name = "T5"
                            a6.Position = Vector3.new(-0.25, -0.45, -0.35)
                            a6.Parent = part
                            local a7 = Instance.new("Attachment")
                            a7.Name = "T6"
                            a7.Position = Vector3.new(-0.35, 0.35, 0.25)
                            a7.Parent = part
                            local a8 = Instance.new("Attachment")
                            a8.Name = "T7"
                            a8.Position = Vector3.new(0.35, -0.35, -0.25)
                            a8.Parent = part
                            local trails = {
                                makeTrail(folder, a1, a2, 1.1, 0.15),
                                makeTrail(folder, a3, a4, 0.9, 0.12),
                                makeTrail(folder, a5, a6, 0.85, 0.1),
                                makeTrail(folder, a7, a8, 0.8, 0.1),
                            }
                            activeTrails[ball] = folder
                        end

                        local function syncBallTrails()
                            if not config.ball_trail then
                                clearBallTrails()
                                return
                            end
                            local seen = {}
                            for _, ball in ballState.get_all() do
                                seen[ball] = true
                                attachBallTrails(ball)
                            end
                            for ball, folder in pairs(activeTrails) do
                                if not seen[ball] or not ball.Parent then
                                    pcall(function() if folder then folder:Destroy() end end)
                                    activeTrails[ball] = nil
                                end
                            end
                        end

                        misc:AddToggle("ball trail", config.ball_trail or false, function(v)
                            config.ball_trail = v
                            if v then
                                if runtimeConnections.ball_trail then
                                    runtimeConnections.ball_trail:Disconnect()
                                end
                                runtimeConnections.ball_trail = heartbeat:Connect(function()
                                    syncBallTrails()
                                end)
                                syncBallTrails()
                            else
                                if runtimeConnections.ball_trail then
                                    runtimeConnections.ball_trail:Disconnect()
                                    runtimeConnections.ball_trail = nil
                                end
                                clearBallTrails()
                            end
                            configStorage.save()
                        end)

                        misc:AddToggle("ball stats", config.ball_debug or false, function(ballDebug)
                            config.ball_debug = ballDebug
                            if ballDebug then
                                ScreenGui = createGuiInstance("ScreenGui", {
                                    Parent = localPlayer:WaitForChild("PlayerGui"),
                                    ResetOnSpawn = false,
                                    IgnoreGuiInset = true,
                                    DisplayOrder = 100,
                                })
                                local TextLabel = createGuiInstance("TextLabel", {
                                    Size = createUDim2(0, 320, 0, 40),
                                    Position = createUDim2(0.5, -160, 0.5, -20),
                                    AnchorPoint = createVector2(0, 0),
                                    TextSize = 24,
                                    BackgroundTransparency = 0.35,
                                    BackgroundColor3 = Color3.fromRGB(0, 0, 0),
                                    TextColor3 = Color3.new(1, 1, 1),
                                    Font = Enum.Font.GothamBold,
                                    Text = "waiting...",
                                    ZIndex = 50,
                                    Parent = ScreenGui,
                                })
                                createGuiInstance("UICorner", {
                                    CornerRadius = createUDim(0, 8),
                                    Parent = TextLabel,
                                })
                                local peakMap = {}
                                runtimeConnections.ball_stats = heartbeat:Connect(function()
                                    local balls = ballState.get_all()
                                    if #balls == 0 then
                                        TextLabel.Text = "waiting..."
                                        TextLabel.TextColor3 = Color3.new(1, 1, 1)
                                        return
                                    end
                                    local aliveSet = {}
                                    for _, b in balls do aliveSet[b] = true end
                                    for k in pairs(peakMap) do
                                        if not aliveSet[k] then peakMap[k] = nil end
                                    end
                                    local best = 0
                                    for _, b in balls do
                                        local z = b:FindFirstChild("zoomies")
                                        if z then
                                            local mag = maxValue(peakMap[b] or 0, z.VectorVelocity.Magnitude)
                                            peakMap[b] = mag
                                            if mag > best then best = mag end
                                        end
                                    end
                                    if best > 0 then
                                        local lim = best >= 2200
                                        TextLabel.Text = formatString("ball velocity: %.0f%s", best, lim and " (LIMIT!)" or "")
                                        TextLabel.TextColor3 = lim and Color3.new(1, 0.25, 0.25) or Color3.new(1, 1, 1)
                                    else
                                        TextLabel.Text = "waiting..."
                                        TextLabel.TextColor3 = Color3.new(1, 1, 1)
                                    end
                                end)
                            else
                                if runtimeConnections.ball_stats then
                                    runtimeConnections.ball_stats:Disconnect()
                                    runtimeConnections.ball_stats = nil
                                end
                                if ScreenGui then
                                    ScreenGui:Destroy()
                                    ScreenGui = nil
                                end
                            end
                        end)
                    end
                    do
                        local noRenderOriginals = {}
                        local noRenderConnections = {}
                        local noRenderCache = {}
                        local noRenderStorage = {
                            Spawn = true,
                            Rhythm = true,
                            Leaderboards = true,
                            Map = true,
                            UiClaimer = true,
                        }
                        local noRenderClasses = {
                            ParticleEmitter = true,
                            Beam = true,
                            Trail = true,
                            Smoke = true,
                            Fire = true,
                            Sparkles = true,
                            PointLight = true,
                            SpotLight = true,
                            SurfaceLight = true,
                        }
                        local noRenderTransparency = NumberSequence.new(1)
                        local noRenderPaths = {
                            "Workspace.Spawn.Limited",
                            "Workspace.Spawn.ItemDuelsNPC",
                            "Workspace.Spawn.AFK",
                            "Workspace.Spawn.GroupCrate",
                            "Workspace.Spawn.Portal",
                            "Workspace.Spawn.ExplosionCratesSign",
                            "Workspace.Spawn.SwordCratesSign",
                            "Workspace.Spawn.MenuRings",
                            "Workspace.Spawn.Spinnyy",
                            "Workspace.Leaderboards",
                            "Workspace.Rhythm.Runtime.Map.Decoration",
                            "Workspace.Rhythm.Runtime.Map.Visuals",
                            "Workspace.Rhythm.Track",
                        }
                        local noRenderNeighbors = {}
                        local function noRenderIsSound(obj)
                            local className = obj.ClassName
                            return className == "Sound" or className:find("Audio", 1, true) ~= nil
                        end
                        local function noRenderIsGui(obj)
                            return obj:IsDescendantOf(localPlayer:WaitForChild("PlayerGui"))
                        end
                        local function noRenderIsWorkspaceStorage(obj)
                            local current = obj
                            while current and current.Parent and current.Parent ~= workspace do
                                current = current.Parent
                            end
                            return current and noRenderStorage[current.Name] == true
                        end
                        local function noRenderIsPath(obj)
                            local fullName = obj:GetFullName()
                            for _, path in ipairs(noRenderPaths) do
                                if fullName == path or fullName:sub(1, #path + 1) == path .. "." then
                                    return true
                                end
                            end
                            return false
                        end
                        local function noRenderStore(obj, props)
                            noRenderCache[obj] = noRenderCache[obj] or {}
                            for prop, value in pairs(props) do
                                if noRenderCache[obj][prop] == nil then
                                    noRenderCache[obj][prop] = obj[prop]
                                end
                                obj[prop] = value
                            end
                        end
                        local function noRenderRestore()
                            for obj, props in pairs(noRenderCache) do
                                if obj.Parent then
                                    for prop, value in pairs(props) do
                                        pcall(function()
                                            obj[prop] = value
                                        end)
                                    end
                                end
                            end
                            table.clear(noRenderCache)
                        end
                        local function noRenderApply(obj, isWorkspace, isGui)
                            if noRenderIsSound(obj) then
                                return
                            end
                            if obj:IsA("Highlight") then
                                return
                            end
                            if obj:IsA("Trail") and obj:FindFirstAncestor("OxyTrails") then
                                return
                            end
                            if noRenderClasses[obj.ClassName] then
                                if obj:IsA("ParticleEmitter") or obj:IsA("Beam") or obj:IsA("Trail") then
                                    noRenderStore(obj, { Enabled = false, Transparency = noRenderTransparency })
                                else
                                    noRenderStore(obj, { Enabled = false })
                                end
                                if obj:IsA("ParticleEmitter") then
                                    obj:Clear()
                                end
                            elseif obj:IsA("Decal") or obj:IsA("Texture") then
                                noRenderStore(obj, { Transparency = 1 })
                            elseif isGui and (obj:IsA("SurfaceGui") or obj:IsA("BillboardGui")) then
                                noRenderStore(obj, { Enabled = false })
                            elseif obj:IsA("BasePart") then
                                if noRenderIsGui(obj) then
                                    return
                                end
                                if isWorkspace or (noRenderIsPath(obj) or noRenderNeighbors[obj]) then
                                    noRenderStore(obj, { LocalTransparencyModifier = 1, CanCollide = false, CanTouch = false, CanQuery = false })
                                end
                            end
                        end
                        local function noRenderProcess(obj)
                            if not obj or not obj.Parent then
                                return
                            end
                            if obj:IsDescendantOf(workspace) then
                                local root = obj
                                while root and root.Parent and root.Parent ~= workspace do
                                    root = root.Parent
                                end
                                if root then
                                    if root.Name == "Balls" or root.Name == "Alive" or root.Name == "Runtime" then
                                        return
                                    end
                                    if root.Name:find("PortalFor_") or root.Name:find("WaypointFor_") or noRenderStorage[root.Name] then
                                        return
                                    end
                                end
                                if obj.Name == "OxyTrails" or (obj.Parent and obj.Parent.Name == "OxyTrails") then
                                    return
                                end
                                local char = localPlayer.Character
                                if char and obj:IsDescendantOf(char) then
                                    return
                                end
                                noRenderApply(obj, true, false)
                            elseif (obj:IsA("SurfaceGui") or obj:IsA("BillboardGui")) and noRenderIsWorkspaceStorage(obj) then
                                noRenderApply(obj, false, true)
                            else
                                noRenderApply(obj, false)
                            end
                        end
                        local function noRenderEnable(enabled)
                            config.no_render = enabled
                            for _, conn in ipairs(noRenderConnections) do
                                if conn.Connected then
                                    conn:Disconnect()
                                end
                            end
                            table.clear(noRenderConnections)
                            if not enabled then
                                noRenderRestore()
                                table.clear(noRenderNeighbors)
                                return
                            end
                            local descendants = workspace:GetDescendants()
                            table.clear(noRenderNeighbors)
                            for _, obj in ipairs(descendants) do
                                if noRenderIsSound(obj) then
                                    local part = obj:FindFirstAncestorWhichIsA("BasePart")
                                    if part and not noRenderIsGui(part) then
                                        noRenderNeighbors[part] = true
                                    end
                                end
                            end
                            for _, obj in ipairs(descendants) do
                                noRenderProcess(obj)
                            end
                            noRenderConnections[#noRenderConnections + 1] = workspace.DescendantAdded:Connect(function(obj)
                                if not config.no_render then
                                    return
                                end
                                if noRenderIsSound(obj) then
                                    local part = obj:FindFirstAncestorWhichIsA("BasePart")
                                    if part and not noRenderIsGui(part) then
                                        noRenderNeighbors[part] = true
                                        noRenderApply(part, false, false)
                                    end
                                    return
                                end
                                noRenderProcess(obj)
                            end)
                        end

                        misc:AddToggle("no render", config.no_render or false, function(noRender)
                            noRenderEnable(noRender)
                        end)
                    end
                    do
                        local antiLagConnection = nil
                        local antiLagOriginals = {}
                        local antiLagEffects = {
                            BloomEffect = true,
                            BlurEffect = true,
                            DepthOfFieldEffect = true,
                            SunRaysEffect = true,
                            Atmosphere = true,
                            Clouds = true,
                        }
                        local antiLagLightingProps = {
                            GlobalShadows = false,
                            EnvironmentDiffuseScale = 0,
                            EnvironmentSpecularScale = 0,
                            FogEnd = 200000,
                            Brightness = 1,
                        }
                        local antiLagTerrainProps = {
                            WaterWaveSize = 0,
                            WaterWaveSpeed = 0,
                            WaterReflectance = 0,
                        }
                        local function restoreAntiLag()
                            for instance, props in pairs(antiLagOriginals) do
                                if instance.Parent then
                                    for prop, value in pairs(props) do
                                        pcall(function()
                                            instance[prop] = value
                                        end)
                                    end
                                end
                            end
                            table.clear(antiLagOriginals)
                        end
                        local function hookAntiLag()
                            if not config.antilag then
                                return
                            end
                            local lighting = Workspace:FindFirstChildOfClass("Lighting") or game:GetService("Lighting")
                            for prop, value in pairs(antiLagLightingProps) do
                                if not antiLagOriginals[lighting] then
                                    antiLagOriginals[lighting] = {}
                                end
                                antiLagOriginals[lighting][prop] = lighting[prop]
                                pcall(function()
                                    lighting[prop] = value
                                end)
                            end
                            local terrain = Workspace:FindFirstChildOfClass("Terrain")
                            if terrain then
                                for prop, value in pairs(antiLagTerrainProps) do
                                    if not antiLagOriginals[terrain] then
                                        antiLagOriginals[terrain] = {}
                                    end
                                    antiLagOriginals[terrain][prop] = terrain[prop]
                                    pcall(function()
                                        terrain[prop] = value
                                    end)
                                end
                            end
                            for _, obj in ipairs(lighting:GetDescendants()) do
                                if antiLagEffects[obj.ClassName] then
                                    if not antiLagOriginals[obj] then
                                        antiLagOriginals[obj] = {}
                                    end
                                    antiLagOriginals[obj].Enabled = obj.Enabled
                                    pcall(function()
                                        obj.Enabled = false
                                    end)
                                end
                            end
                            antiLagConnection = lighting.DescendantAdded:Connect(function(obj)
                                if config.antilag and antiLagEffects[obj.ClassName] then
                                    if not antiLagOriginals[obj] then
                                        antiLagOriginals[obj] = {}
                                    end
                                    antiLagOriginals[obj].Enabled = obj.Enabled
                                    pcall(function()
                                        obj.Enabled = false
                                    end)
                                end
                            end)
                        end
                        local function unhookAntiLag()
                            if antiLagConnection then
                                antiLagConnection:Disconnect()
                                antiLagConnection = nil
                            end
                            restoreAntiLag()
                        end
                        local chaoticAntiLag = function(enabled)
                            if enabled then
                                hookAntiLag()
                            else
                                unhookAntiLag()
                            end
                        end
                        local flyteAntiLagOriginals = {}
                        local flyteAntiLagConnections = {}
                        local function flyteRestoreAntiLag()
                            for vertex, particle in pairs(flyteAntiLagOriginals) do
                                if vertex.Parent then
                                    for prop, value in pairs(particle) do
                                        pcall(function()
                                            vertex[prop] = value
                                        end)
                                    end
                                end
                            end
                            table.clear(flyteAntiLagOriginals)
                        end
                        local function flyteHookAntiLag()
                            if not config.antilag then
                                return
                            end
                            local lighting = game:GetService("Lighting")
                            local terrain = workspace.Terrain
                            local function storeProp(obj, prop, value)
                                if not flyteAntiLagOriginals[obj] then
                                    flyteAntiLagOriginals[obj] = {}
                                end
                                flyteAntiLagOriginals[obj][prop] = obj[prop]
                                pcall(function()
                                    obj[prop] = value
                                end)
                            end
                            storeProp(lighting, "GlobalShadows", false)
                            storeProp(lighting, "EnvironmentDiffuseScale", 0)
                            storeProp(lighting, "EnvironmentSpecularScale", 0)
                            storeProp(terrain, "WaterWaveSize", 0)
                            storeProp(terrain, "WaterWaveSpeed", 0)
                            storeProp(terrain, "WaterReflectance", 0)
                            local function processLighting(lighting)
                                for _, obj in ipairs(lighting:GetDescendants()) do
                                    if antiLagEffects[obj.ClassName] then
                                        storeProp(obj, "Enabled", false)
                                    end
                                end
                                flyteAntiLagConnections[#flyteAntiLagConnections + 1] = lighting.DescendantAdded:Connect(function(obj)
                                    if config.antilag and antiLagEffects[obj.ClassName] then
                                        storeProp(obj, "Enabled", false)
                                    end
                                end)
                            end
                            processLighting(lighting)
                            processLighting(terrain)
                            processLighting(workspace.CurrentCamera)
                            flyteAntiLagConnections[#flyteAntiLagConnections + 1] = workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
                                processLighting(workspace.CurrentCamera)
                            end)
                        end
                        local function flyteUnhookAntiLag()
                            for _, conn in ipairs(flyteAntiLagConnections) do
                                if conn.Connected then
                                    conn:Disconnect()
                                end
                            end
                            table.clear(flyteAntiLagConnections)
                            flyteRestoreAntiLag()
                        end
                        local flyteAntiLag = function(enabled)
                            if enabled then
                                flyteHookAntiLag()
                            else
                                flyteUnhookAntiLag()
                            end
                        end
                        misc:AddToggle("anti-lag", config.antilag or false, function(antiLag)
                            config.antilag = antiLag
                            if antiLag then
                                pcall(function()
                                    settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
                                end)
                                pcall(function()
                                    settings().Rendering.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Level01
                                end)
                                pcall(function()
                                    settings().Rendering.EditQualityLevel = Enum.QualityLevel.Level01
                                end)
                                pcall(function()
                                    UserSettings():GetService("UserGameSettings").SavedQualityLevel = Enum.SavedQualitySetting.QualityLevel1
                                end)
                                chaoticAntiLag(true)
                                flyteAntiLag(true)
                            else
                                chaoticAntiLag(false)
                                flyteAntiLag(false)
                            end
                            configStorage.save()
                        end)
                    end
                    do
                        local deviceSpoofDropdown, deviceSpoofButton
                        local deviceSpoofTab = misc:AddSection("device spoof", "left")
                        deviceSpoofDropdown = deviceSpoofTab:AddDropdown("device", {"PC", "Mobile", "Console"}, config.device_spoof_type or "PC", function(device)
                            config.device_spoof_type = device
                            configStorage.save()
                        end)
                        deviceSpoofButton = deviceSpoofTab:AddButton("apply device spoof", function()
                            local device = config.device_spoof_type or "PC"
                            local deviceValue = device == "Mobile" and "Phone" or device
                            local source = [[local Source = %q
                                if not game:IsLoaded() then game.Loaded:Wait() end
                                local Queue = queue_on_teleport or queueonteleport or (syn and syn.queue_on_teleport) or (fluxus and fluxus.queue_on_teleport)
                                local Players = game:GetService('Players')
                                local Player = Players.LocalPlayer or Players.PlayerAdded:Wait()
                                local Environment = getgenv()
                                if Environment.PolarisDeviceSpoofQueue then
                                    Environment.PolarisDeviceSpoofQueue:Disconnect()
                                end
                                local Queued = false
                                Environment.PolarisDeviceSpoofQueue = Player.OnTeleport:Connect(function()
                                    if not Queued then
                                        Queue(Source:format(Source))
                                        Queued = true
                                    end
                                end)
                                local Device = ]] .. httpService:JSONEncode(deviceValue) .. [[
                                if game.GameId ~= ]] .. tostring(game.GameId) .. [[ then return end
                                local Previous = Environment.PolarisDeviceSpoofRun
                                if Previous and Previous.JobId == game.JobId and Previous.Device == Device then return end
                                if Previous and Previous.Restore then Previous.Restore() end
                                local Run = {Device = Device, JobId = game.JobId}
                                Environment.PolarisDeviceSpoofRun = Run
                                while not workspace:GetAttribute('ClientModulesLoaded') do
                                    workspace:GetAttributeChangedSignal('ClientModulesLoaded'):Wait()
                                end
                                if Environment.PolarisDeviceSpoofRun ~= Run then return end
                                local ReplicatedStorage = game:GetService('ReplicatedStorage')
                                local Listener = require(ReplicatedStorage:WaitForChild('ClientGameModules'):WaitForChild('DeviceListener'))
                                local Observe = Listener.Observe
                                local function Apply(Callback)
                                    if Run.Restore then Run.Restore() end
                                    task.spawn(function()
                                        local Success, Result = pcall(function()
                                            Callback(Device)
                                            Callback(Listener.Device)
                                        end)
                                        if not Success then
                                            Environment.PolarisDeviceSpoofRun = nil
                                            error(Result, 0)
                                        end
                                        Environment.PolarisDeviceSpoofApplied = {Device = Device, JobId = game.JobId}
                                    end)
                                end
                                for _, Connection in Listener.OnChange:GetConnections() do
                                    if debug.info(Connection._fn, 's') == 'ReplicatedStorage.Controllers.PlayerProfileController' then
                                        Apply(Connection._fn)
                                        return
                                    end
                                end
                                local function ObserveDevice(Self, Callback)
                                    if debug.info(Callback, 's') == 'ReplicatedStorage.Controllers.PlayerProfileController' then
                                        Apply(Callback)
                                        return Self.OnChange:Connect(Callback)
                                    end
                                    return Observe(Self, Callback)
                                end
                                Run.Restore = function()
                                    if Listener.Observe == ObserveDevice then Listener.Observe = Observe end
                                    Run.Restore = nil
                                end
                                Listener.Observe = ObserveDevice
                            ]]
                            local formatted = source:format(source)
                            if globalEnvironment.PolarisDeviceSpoofQueue then
                                globalEnvironment.PolarisDeviceSpoofQueue:Disconnect()
                                globalEnvironment.PolarisDeviceSpoofQueue = nil
                            end
                            if queue_on_teleport or queueonteleport or (syn and syn.queue_on_teleport) or (fluxus and fluxus.queue_on_teleport) then
                                (queue_on_teleport or queueonteleport or syn.queue_on_teleport or fluxus.queue_on_teleport)(formatted)
                            end
                            notificationService:notify({
                                title = "device spoof",
                                content = "device spoof applied, rejoin to take effect",
                                duration = 3,
                            })
                        end)
                        deviceSpoofTab:AddButton("rejoin", function()
                            notificationService:notify({
                                title = "device spoof",
                                content = "rejoining...",
                                duration = 1,
                            })
                            task.wait(0.2)
                            if not pcall(teleportService.TeleportToPlaceInstance, teleportService, game.PlaceId, game.JobId, localPlayer) then
                                game:GetService("ExperienceService"):LaunchExperience({ placeId = game.PlaceId, gameInstanceId = game.JobId })
                            end
                        end)
                    end
                    return
                end
                while true do

                end
            end
        end
    end
end