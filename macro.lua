    --[[
        Roblox Auto-Gifting Macro (Based on 'script' file)
        Status: Base Code Restored + Improved Buy Detection
        
        LOCKED SECTIONS:
        - Open UI Logic
        - Search Username Logic
        - Click Gift Button Logic
        
        IMPROVEMENTS:
        - Enhanced Confirm Button Detection (Step 4)
    ]]

    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local Players = game:GetService("Players")
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local CoreGui = game:GetService("CoreGui")
    local GuiService = game:GetService("GuiService")
    local RunService = game:GetService("RunService")

    local LocalPlayer = Players.LocalPlayer
    local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

    -- === STATE MANAGEMENT ===
    local State = {
        IsRunning = false,
        GiftsSent = 0,
        TargetAmount = 10,
        TargetUsername = "",
        CurrentItem = "x2 Luck",
        PresetEnabled = false,
        PresetName = "",
        PresetSteps = {},
        PresetIndex = 1,
        PresetRemaining = 0
    }

    local Presets = {
        ["7 Jam"] = {
            {product = "x2 Luck", count = 3},
            {product = "x4 Luck", count = 1},
            {product = "x8 Luck", count = 1}
        },
        ["8 Jam"] = {
            {product = "x2 Luck", count = 5},
            {product = "x4 Luck", count = 1},
            {product = "x8 Luck", count = 1}
        },
        ["9 Jam"] = {
            {product = "x2 Luck", count = 7},
            {product = "x4 Luck", count = 1},
            {product = "x8 Luck", count = 1}
        },
        ["10 Jam"] = {
            {product = "x2 Luck", count = 9},
            {product = "x4 Luck", count = 1},
            {product = "x8 Luck", count = 1}
        },
        ["11 Jam"] = {
            {product = "x2 Luck", count = 11},
            {product = "x4 Luck", count = 1},
            {product = "x8 Luck", count = 1}
        },
        ["12 Jam"] = {
            {product = "x2 Luck", count = 13},
            {product = "x4 Luck", count = 1},
            {product = "x8 Luck", count = 1}
        },
        ["13 Jam"] = {
            {product = "x2 Luck", count = 15},
            {product = "x4 Luck", count = 1},
            {product = "x8 Luck", count = 1}
        },
        ["14 Jam"] = {
            {product = "x2 Luck", count = 17},
            {product = "x4 Luck", count = 1},
            {product = "x8 Luck", count = 1}
        },
        ["15 Jam"] = {
            {product = "x2 Luck", count = 19},
            {product = "x4 Luck", count = 1},
            {product = "x8 Luck", count = 1}
        },
        ["16 Jam"] = {
            {product = "x2 Luck", count = 21},
            {product = "x4 Luck", count = 1},
            {product = "x8 Luck", count = 1}
        },
        ["17 Jam"] = {
            {product = "x2 Luck", count = 23},
            {product = "x4 Luck", count = 1},
            {product = "x8 Luck", count = 1}
        },
        ["18 Jam"] = {
            {product = "x2 Luck", count = 25},
            {product = "x4 Luck", count = 1},
            {product = "x8 Luck", count = 1}
        },
        ["19 Jam"] = {
            {product = "x2 Luck", count = 27},
            {product = "x4 Luck", count = 1},
            {product = "x8 Luck", count = 1}
        },
        ["20 Jam"] = {
            {product = "x2 Luck", count = 29},
            {product = "x4 Luck", count = 1},
            {product = "x8 Luck", count = 1}
        },
        ["21 Jam"] = {
            {product = "x2 Luck", count = 31},
            {product = "x4 Luck", count = 1},
            {product = "x8 Luck", count = 1}
        },
        ["22 Jam"] = {
            {product = "x2 Luck", count = 33},
            {product = "x4 Luck", count = 1},
            {product = "x8 Luck", count = 1}
        },
        ["23 Jam"] = {
            {product = "x2 Luck", count = 35},
            {product = "x4 Luck", count = 1},
            {product = "x8 Luck", count = 1}
        },
        ["24 Jam"] = {
            {product = "x2 Luck", count = 37},
            {product = "x4 Luck", count = 1},
            {product = "x8 Luck", count = 1}
        },
        ["48 Jam"] = {
            {product = "x2 Luck", count = 85},
            {product = "x4 Luck", count = 1},
            {product = "x8 Luck", count = 1}
        },
        ["72 Jam"] = {
            {product = "x2 Luck", count = 133},
            {product = "x4 Luck", count = 1},
            {product = "x8 Luck", count = 1}
        }
    }

    local PresetOrder = {
        "7 Jam",
        "8 Jam",
        "9 Jam",
        "10 Jam",
        "11 Jam",
        "12 Jam",
        "13 Jam",
        "14 Jam",
        "15 Jam",
        "16 Jam",
        "17 Jam",
        "18 Jam",
        "19 Jam",
        "20 Jam",
        "21 Jam",
        "22 Jam",
        "23 Jam",
        "24 Jam",
        "48 Jam",
        "72 Jam"
    }

    -- === UI CREATION ===
    print("[DEBUG] Starting UI Creation...")
    local ScreenGui = Instance.new("ScreenGui")
    local MainFrame = Instance.new("Frame")
    local TitleLabel = Instance.new("TextLabel")
    local UsernameBox = Instance.new("TextBox")
    local PresetLabel = Instance.new("TextLabel")
    local PresetDropdown = Instance.new("TextButton")
    local PresetList = Instance.new("ScrollingFrame")
    local ToggleButton = Instance.new("TextButton")
    local StatusLabel = Instance.new("TextLabel")

    -- UI Setup (Safe Parent)
    local parentTarget = nil
    pcall(function()
        if gethui then 
            parentTarget = gethui()
            print("[DEBUG] Using gethui()")
        elseif game.CoreGui then 
            parentTarget = game.CoreGui
            print("[DEBUG] Using CoreGui")
        else 
            parentTarget = LocalPlayer:WaitForChild("PlayerGui") 
            print("[DEBUG] Using PlayerGui")
        end
    end)
    
    if not parentTarget then
        warn("[DEBUG] No valid parent found! Defaulting to PlayerGui")
        parentTarget = LocalPlayer:WaitForChild("PlayerGui")
    end
    
    ScreenGui.Parent = parentTarget
    ScreenGui.Name = "AutoGiftUI_Rudo_" .. math.random(1000,9999)
    print("[DEBUG] ScreenGui created in " .. tostring(parentTarget))

    local THEME = {
        Background = Color3.fromRGB(16, 18, 22),
        Surface = Color3.fromRGB(24, 26, 32),
        SurfaceAlt = Color3.fromRGB(30, 34, 42),
        Accent = Color3.fromRGB(96, 165, 250),
        AccentAlt = Color3.fromRGB(59, 130, 246),
        Error = Color3.fromRGB(248, 113, 113),
        TextPrimary = Color3.fromRGB(240, 242, 246),
        TextSecondary = Color3.fromRGB(150, 160, 170),
        Stroke = Color3.fromRGB(42, 46, 56)
    }

    MainFrame.Parent = ScreenGui
    MainFrame.BackgroundColor3 = THEME.Background
    MainFrame.Position = UDim2.new(0.5, -190, 0.5, -170)
    MainFrame.Size = UDim2.new(0, 380, 0, 340)
    MainFrame.BorderSizePixel = 0
    MainFrame.Active = true
    MainFrame.Draggable = true
    MainFrame.Visible = true -- Force Visible

    -- Corner Radius
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(0, 10)
    UICorner.Parent = MainFrame

    local FrameStroke = Instance.new("UIStroke")
    FrameStroke.Parent = MainFrame
    FrameStroke.Thickness = 1
    FrameStroke.Color = THEME.Stroke

    local FrameGradient = Instance.new("UIGradient")
    FrameGradient.Parent = MainFrame
    FrameGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(18, 20, 26)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(14, 16, 20))
    })

    TitleLabel.Parent = MainFrame
    TitleLabel.BackgroundTransparency = 1
    TitleLabel.Position = UDim2.new(0, 0, 0, 0)
    TitleLabel.Size = UDim2.new(1, 0, 0, 24)
    TitleLabel.Font = Enum.Font.GothamBold
    TitleLabel.Text = "AUTO GIFT BOOST BY RUDO"
    TitleLabel.TextColor3 = THEME.TextPrimary
    TitleLabel.TextSize = 16

    UsernameBox.Parent = MainFrame
    UsernameBox.BackgroundColor3 = THEME.Surface
    UsernameBox.Position = UDim2.new(0, 0, 0, 0)
    UsernameBox.Size = UDim2.new(1, 0, 0, 34)
    UsernameBox.Font = Enum.Font.Gotham
    UsernameBox.PlaceholderText = "Nickname / Username Target"
    UsernameBox.Text = ""
    UsernameBox.TextColor3 = THEME.TextPrimary
    UsernameBox.TextSize = 13
    Instance.new("UICorner", UsernameBox).CornerRadius = UDim.new(0, 8)
    local UsernameStroke = Instance.new("UIStroke")
    UsernameStroke.Parent = UsernameBox
    UsernameStroke.Thickness = 1
    UsernameStroke.Color = THEME.Stroke

PresetLabel.Parent = MainFrame
PresetLabel.BackgroundTransparency = 1
    PresetLabel.Position = UDim2.new(0, 0, 0, 0)
    PresetLabel.Size = UDim2.new(1, 0, 0, 18)
PresetLabel.Font = Enum.Font.Gotham
    PresetLabel.Text = "Preset"
    PresetLabel.TextColor3 = THEME.TextSecondary
    PresetLabel.TextSize = 12
    PresetLabel.TextXAlignment = Enum.TextXAlignment.Left

    PresetDropdown.Parent = MainFrame
    PresetDropdown.BackgroundColor3 = THEME.Surface
    PresetDropdown.Position = UDim2.new(0, 0, 0, 0)
    PresetDropdown.Size = UDim2.new(1, 0, 0, 34)
    PresetDropdown.Font = Enum.Font.GothamBold
    PresetDropdown.Text = "Pilih Preset"
    PresetDropdown.TextColor3 = THEME.TextPrimary
    PresetDropdown.TextSize = 13
    PresetDropdown.AutoButtonColor = true
    Instance.new("UICorner", PresetDropdown).CornerRadius = UDim.new(0, 8)
    local PresetDropdownStroke = Instance.new("UIStroke")
    PresetDropdownStroke.Parent = PresetDropdown
    PresetDropdownStroke.Thickness = 1
    PresetDropdownStroke.Color = THEME.Stroke

    PresetList.Parent = MainFrame
    PresetList.BackgroundColor3 = THEME.SurfaceAlt
    PresetList.Position = UDim2.new(0, 0, 0, 0)
    PresetList.Size = UDim2.new(1, 0, 0, 0)
    PresetList.CanvasSize = UDim2.new(0, 0, 0, 0)
    PresetList.AutomaticCanvasSize = Enum.AutomaticSize.Y
    PresetList.ScrollBarThickness = 2
    PresetList.Visible = false
    PresetList.BorderSizePixel = 0
    Instance.new("UICorner", PresetList).CornerRadius = UDim.new(0, 8)
    local PresetListStroke = Instance.new("UIStroke")
    PresetListStroke.Parent = PresetList
    PresetListStroke.Thickness = 1
    PresetListStroke.Color = THEME.Stroke
    local PresetListPadding = Instance.new("UIPadding")
    PresetListPadding.Parent = PresetList
    PresetListPadding.PaddingLeft = UDim.new(0, 6)
    PresetListPadding.PaddingRight = UDim.new(0, 6)
    PresetListPadding.PaddingTop = UDim.new(0, 6)
    PresetListPadding.PaddingBottom = UDim.new(0, 6)
    local PresetListLayout = Instance.new("UIListLayout")
    PresetListLayout.Parent = PresetList
    PresetListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    PresetListLayout.Padding = UDim.new(0, 6)

    ToggleButton.Parent = MainFrame
    ToggleButton.BackgroundColor3 = THEME.Accent
    ToggleButton.Position = UDim2.new(0, 0, 0, 0)
    ToggleButton.Size = UDim2.new(1, 0, 0, 38)
    ToggleButton.Font = Enum.Font.GothamBold
    ToggleButton.Text = "START"
    ToggleButton.TextColor3 = Color3.fromRGB(10, 12, 16)
    ToggleButton.TextSize = 14
    Instance.new("UICorner", ToggleButton).CornerRadius = UDim.new(0, 8)

    StatusLabel.Parent = MainFrame
    StatusLabel.BackgroundTransparency = 1
    StatusLabel.Position = UDim2.new(0, 0, 0, 0)
    StatusLabel.Size = UDim2.new(1, 0, 0, 34)
    StatusLabel.Font = Enum.Font.Gotham
    StatusLabel.Text = "Idle"
    StatusLabel.TextColor3 = THEME.TextSecondary
    StatusLabel.TextSize = 12
    StatusLabel.TextWrapped = true

    local MainPadding = Instance.new("UIPadding")
    MainPadding.Parent = MainFrame
    MainPadding.PaddingLeft = UDim.new(0, 18)
    MainPadding.PaddingRight = UDim.new(0, 18)
    MainPadding.PaddingTop = UDim.new(0, 16)
    MainPadding.PaddingBottom = UDim.new(0, 16)

    local MainLayout = Instance.new("UIListLayout")
    MainLayout.Parent = MainFrame
    MainLayout.SortOrder = Enum.SortOrder.LayoutOrder
    MainLayout.Padding = UDim.new(0, 10)

    TitleLabel.LayoutOrder = 1
    UsernameBox.LayoutOrder = 2
    PresetLabel.LayoutOrder = 3
    PresetDropdown.LayoutOrder = 4
    PresetList.LayoutOrder = 5
    ToggleButton.LayoutOrder = 6
    StatusLabel.LayoutOrder = 7

    -- === LOGIC ===
    local UserInputService = game:GetService("UserInputService") -- Tambahan Service
    
    -- Load Controller
    local GiftingController
    local MarketplaceService = game:GetService("MarketplaceService") -- Tambahan Service
    pcall(function()
        GiftingController = require(ReplicatedStorage:WaitForChild("Controllers"):WaitForChild("GiftingController"))
    end)

    -- Global State untuk Posisi Tombol
    State.SavedClickPosition = nil

    local PresetButtons = {}

    local function setPresetListVisible(visible)
        PresetList.Visible = visible
        if visible then
            PresetList.Size = UDim2.new(1, 0, 0, 150)
        else
            PresetList.Size = UDim2.new(1, 0, 0, 0)
        end
    end

    local function setPresetButtonState(button, active)
        if active then
            button.BackgroundColor3 = THEME.AccentAlt
            button.TextColor3 = Color3.fromRGB(10, 12, 16)
        else
            button.BackgroundColor3 = THEME.Surface
            button.TextColor3 = THEME.TextPrimary
        end
    end

    local function applyPreset(name)
        local steps = Presets[name]
        if not steps then
            return
        end
        State.PresetEnabled = true
        State.PresetName = name
        State.PresetSteps = steps
        State.PresetIndex = 1
        State.PresetRemaining = steps[1].count
        State.CurrentItem = steps[1].product
        PresetDropdown.Text = name
        StatusLabel.TextColor3 = THEME.TextSecondary
        StatusLabel.Text = "Gifting " .. State.CurrentItem .. " " .. State.PresetRemaining .. "x"
        for presetName, btn in pairs(PresetButtons) do
            setPresetButtonState(btn, presetName == name)
        end
    end

    for _, presetName in ipairs(PresetOrder) do
        local btn = Instance.new("TextButton")
        btn.Parent = PresetList
        btn.Size = UDim2.new(1, -8, 0, 28)
        btn.Font = Enum.Font.Gotham
        btn.Text = presetName
        btn.TextSize = 12
        btn.TextColor3 = THEME.TextPrimary
        btn.BackgroundColor3 = THEME.Surface
        btn.AutoButtonColor = true
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
        local btnStroke = Instance.new("UIStroke")
        btnStroke.Parent = btn
        btnStroke.Thickness = 1
        btnStroke.Color = THEME.Stroke
        btn.MouseButton1Click:Connect(function()
            applyPreset(presetName)
            setPresetListVisible(false)
        end)
        PresetButtons[presetName] = btn
    end

    PresetDropdown.MouseButton1Click:Connect(function()
        setPresetListVisible(not PresetList.Visible)
    end)

    setPresetListVisible(false)
    applyPreset(PresetOrder[1])

    local function HighlightObject(obj, color)
        pcall(function()
            local h = Instance.new("Frame")
            h.Name = "DebugHighlight"
            h.Size = UDim2.new(0, obj.AbsoluteSize.X + 4, 0, obj.AbsoluteSize.Y + 4)
            h.Position = UDim2.new(0, obj.AbsolutePosition.X - 2, 0, obj.AbsolutePosition.Y - 2)
            h.BackgroundTransparency = 1
            h.BorderSizePixel = 2
            h.BorderColor3 = color or Color3.new(1, 0, 0)
            h.Parent = ScreenGui
            game.Debris:AddItem(h, 1)
        end)
    end

    local function SuperClick(button)
        local absPos = button.AbsolutePosition
        local absSize = button.AbsoluteSize
        local inset = GuiService:GetGuiInset()
        local centerX = absPos.X + absSize.X/2 + inset.X
        local centerY = absPos.Y + absSize.Y/2 + inset.Y
        
        -- Visual Debug Dot (Green)
        pcall(function()
            local dot = Instance.new("Frame")
            dot.Name = "DebugClickDot"
            dot.Size = UDim2.new(0, 10, 0, 10)
            dot.Position = UDim2.new(0, centerX-5, 0, centerY-5)
            dot.BackgroundColor3 = Color3.new(0, 1, 0) -- Green
            dot.BorderSizePixel = 0
            dot.Parent = ScreenGui
            game:GetService("Debris"):AddItem(dot, 1)
        end)

        -- Visual Debug (Mouse Move)
        if VirtualInputManager then
            VirtualInputManager:SendMouseMoveEvent(centerX, centerY, game)
        end
        
        -- Script Click (Trigger Event Internal)
        local events = {"MouseButton1Click", "MouseButton1Down", "MouseButton1Up", "Activated"}
        if getconnections then
            for _, eventName in pairs(events) do
                if button[eventName] then
                    for _, connection in pairs(getconnections(button[eventName])) do
                        connection:Fire()
                    end
                end
            end
        elseif button.Activate then
            pcall(function()
                button:Activate()
            end)
        end

        -- Virtual Click (Simulasi Hardware)
        if VirtualInputManager then
            task.wait(0.05)
            VirtualInputManager:SendMouseButtonEvent(centerX, centerY, 0, true, game, 1)
            task.wait(0.05)
            VirtualInputManager:SendMouseButtonEvent(centerX, centerY, 0, false, game, 1)
        end

        -- VirtualUser Click (Backup)
        pcall(function()
            game:GetService("VirtualUser"):ClickButton1(Vector2.new(centerX, centerY))
        end)
    end

    local function findAncestorButton(obj)
        local current = obj
        while current do
            if current:IsA("GuiButton") then
                return current
            end
            current = current.Parent
        end
        return nil
    end

    local function findPromptBuyButton(promptRoot)
        if not promptRoot then
            return nil
        end
        for _, d in ipairs(promptRoot:GetDescendants()) do
            if d:IsA("TextLabel") then
                local t = string.lower(d.Text or "")
                if t == "buy" then
                    local btn = findAncestorButton(d)
                    if btn and btn.Visible then
                        return btn
                    end
                end
            elseif d:IsA("TextButton") or d:IsA("ImageButton") then
                if d.Visible then
                    local t = ""
                    if d:IsA("TextButton") then
                        t = string.lower(d.Text or "")
                    end
                    if t == "buy" and d.AbsoluteSize.X > 0 and d.AbsoluteSize.Y > 0 then
                        return d
                    end
                end
            end
        end
        return nil
    end

    local function findBuyButton()
        local coreGui = game:GetService("CoreGui")
        local playerGui = Players.LocalPlayer and Players.LocalPlayer:FindFirstChild("PlayerGui") or nil
        local promptApp = coreGui:FindFirstChild("PurchasePromptApp")
        local btn = findPromptBuyButton(promptApp)
        if btn then
            return btn
        end
        for _, d in ipairs(coreGui:GetDescendants()) do
            if d:IsA("TextLabel") then
                local t = string.lower(d.Text or "")
                if t == "buy" then
                    local b = findAncestorButton(d)
                    if b and b.Visible then
                        return b
                    end
                end
            elseif d:IsA("TextButton") or d:IsA("ImageButton") then
                if d.Visible then
                    local t = ""
                    if d:IsA("TextButton") then
                        t = string.lower(d.Text or "")
                    end
                    if t:find("buy", 1, true) and d.AbsoluteSize.X > 80 and d.AbsoluteSize.Y > 20 then
                        return d
                    end
                end
            end
        end
        if playerGui then
            for _, d in ipairs(playerGui:GetDescendants()) do
                if d:IsA("TextLabel") then
                    local t = string.lower(d.Text or "")
                    if t == "buy" then
                        local b = findAncestorButton(d)
                        if b and b.Visible then
                            return b
                        end
                    end
                elseif d:IsA("TextButton") or d:IsA("ImageButton") then
                    if d.Visible then
                        local t = ""
                        if d:IsA("TextButton") then
                            t = string.lower(d.Text or "")
                        end
                        if t:find("buy", 1, true) and d.AbsoluteSize.X > 80 and d.AbsoluteSize.Y > 20 then
                            return d
                        end
                    end
                end
            end
        end
        return nil
    end

    -- Fungsi untuk menangani konfirmasi pembelian (SMART CALIBRATION MODE)
    -- Strategi:
    -- 1. Mode Kalibrasi: Minta user klik manual SEKALI untuk merekam posisi tombol.
    -- 2. Mode Otomatis: Gunakan posisi yang direkam untuk klik selanjutnya.
    local function ClickConfirmButton()
        if not State.IsRunning then
            return false
        end
        print("--- PROSES KONFIRMASI PEMBELIAN ---")
        
        -- [A] SETUP LISTENER PEMBELIAN
        local purchaseFinished = false
        local purchaseSuccess = false
        local conn1, conn2
        
        local function onFinished(isPurchased)
            purchaseFinished = true
            purchaseSuccess = isPurchased
            print("Event Pembelian Tertangkap: " .. tostring(isPurchased))
        end
        
        conn1 = MarketplaceService.PromptPurchaseFinished:Connect(function(player, assetId, isPurchased)
            if player == Players.LocalPlayer then onFinished(isPurchased) end
        end)
        
        conn2 = MarketplaceService.PromptProductPurchaseFinished:Connect(function(userId, productId, isPurchased)
            if userId == Players.LocalPlayer.UserId then onFinished(isPurchased) end
        end)

        -- [B] LOGIKA KLIK (KALIBRASI vs OTOMATIS)
        task.spawn(function()
            if not State.IsRunning then
                return
            end
            -- Jika belum ada posisi tersimpan, masuk MODE KALIBRASI
            if not State.SavedClickPosition then
                StatusLabel.TextColor3 = Color3.new(1, 1, 0)
                StatusLabel.Text = "Mencari tombol BUY..."
                local t0 = tick()
                while State.IsRunning and not purchaseFinished and not State.SavedClickPosition and (tick() - t0) < 10 do
                    local btn = findBuyButton()
                    if btn then
                        task.wait(4)
                        if not State.IsRunning or purchaseFinished then
                            break
                        end
                        local absPos = btn.AbsolutePosition
                        local absSize = btn.AbsoluteSize
                        local inset = GuiService:GetGuiInset()
                        State.SavedClickPosition = Vector2.new(absPos.X + absSize.X/2 + inset.X, absPos.Y + absSize.Y/2 + inset.Y)
                        SuperClick(btn)
                    end
                    task.wait(0.05)
                end
            end

            if not State.IsRunning then
                return
            end

            if not State.SavedClickPosition then
                StatusLabel.TextColor3 = Color3.new(1, 0, 1)
                StatusLabel.Text = "KLIK TOMBOL 'BELI' UTK KALIBRASI!"
                print("Menunggu user melakukan kalibrasi klik...")
                local inputConnection
                inputConnection = UserInputService.InputBegan:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                        local pos = UserInputService:GetMouseLocation()
                        State.SavedClickPosition = pos
                        print("Posisi Kalibrasi Tersimpan (Absolut): ", pos)
                        pcall(function()
                            local dot = Instance.new("Frame")
                            dot.Size = UDim2.new(0, 10, 0, 10)
                            dot.Position = UDim2.new(0, pos.X-5, 0, pos.Y-5)
                            dot.BackgroundColor3 = Color3.new(0, 1, 0)
                            dot.Parent = ScreenGui
                            local uiCorner = Instance.new("UICorner", dot)
                            uiCorner.CornerRadius = UDim.new(1, 0)
                            local label = Instance.new("TextLabel", dot)
                            label.Text = "SAVED"
                            label.Size = UDim2.new(0, 50, 0, 20)
                            label.Position = UDim2.new(0, 15, 0, -5)
                            label.BackgroundTransparency = 1
                            label.TextColor3 = Color3.new(0, 1, 0)
                            game.Debris:AddItem(dot, 2)
                        end)
                        inputConnection:Disconnect()
                    end
                end)

                while State.IsRunning and not purchaseFinished and not State.SavedClickPosition do
                    task.wait(0.1)
                end
                if inputConnection then inputConnection:Disconnect() end
            else
                -- MODE OTOMATIS: Gunakan posisi tersimpan (Absolut)
                StatusLabel.TextColor3 = Color3.new(1, 1, 0)
                StatusLabel.Text = "Auto-Click Posisi Tersimpan..."
                
                local pos = State.SavedClickPosition
                print("Target Klik (Absolut): ", pos)

                task.wait(4)
                if not State.IsRunning or purchaseFinished then
                    return
                end
                
                -- Coba klik berulang kali (SPAM MODE LEBIH AGRESIF)
                for i = 1, 20 do -- Naikkan jumlah spam klik dari 5 ke 20
                    if not State.IsRunning or purchaseFinished then break end
                    
                    StatusLabel.Text = "Memproses Pembelian..."

                    -- Visual Debug
                    pcall(function()
                        local dot = Instance.new("Frame")
                        dot.Size = UDim2.new(0, 8, 0, 8)
                        dot.Position = UDim2.new(0, pos.X-4, 0, pos.Y-4)
                        dot.BackgroundColor3 = Color3.new(1, 0, 0)
                        dot.Parent = ScreenGui
                        game.Debris:AddItem(dot, 0.3)
                    end)
                    
                    if VirtualInputManager then
                        VirtualInputManager:SendMouseMoveEvent(pos.X, pos.Y, game)
                        task.wait(0.02)
                        VirtualInputManager:SendMouseButtonEvent(pos.X, pos.Y, 0, true, game, 1)
                        task.wait(0.02)
                        VirtualInputManager:SendMouseButtonEvent(pos.X, pos.Y, 0, false, game, 1)
                    end
                    
                    -- Mobile Executor Support (Tap/Touch)
                    pcall(function()
                        if tap then tap(pos.X, pos.Y) end
                    end)
                    
                    pcall(function()
                        game:GetService("VirtualUser"):CaptureController()
                        game:GetService("VirtualUser"):ClickButton1(Vector2.new(pos.X, pos.Y))
                    end)
                    
                    task.wait(0.1)
                end
            end
        end)
        
        -- [C] TUNGGU HASIL
        local timeout = 25
        local startTime = tick()
        while State.IsRunning and not purchaseFinished and (tick() - startTime) < timeout do
            task.wait(0.2)
        end
        
        -- Cleanup
        if conn1 then conn1:Disconnect() end
        if conn2 then conn2:Disconnect() end
        
        if not State.IsRunning then
            return false
        end

        if purchaseFinished then
            if purchaseSuccess then
                StatusLabel.TextColor3 = Color3.new(0, 1, 0)
                StatusLabel.Text = "PEMBELIAN BERHASIL!"
                
                -- Jeda 1.5 detik lalu klik lagi untuk menutup popup "Purchase Completed"
                task.wait(0.6)
                StatusLabel.Text = "Menutup Popup Sukses..."
                
                if State.SavedClickPosition then
                    local pos = State.SavedClickPosition
                    
                    -- Klik untuk menutup popup
                    if VirtualInputManager then
                        VirtualInputManager:SendMouseButtonEvent(pos.X, pos.Y, 0, true, game, 1)
                        task.wait(0.05)
                        VirtualInputManager:SendMouseButtonEvent(pos.X, pos.Y, 0, false, game, 1)
                    end
                    
                    pcall(function()
                        if tap then tap(pos.X, pos.Y) end
                    end)
                    
                    pcall(function()
                        game:GetService("VirtualUser"):ClickButton1(Vector2.new(pos.X, pos.Y))
                    end)
                end
                
                local postBuyDelay = math.random(10, 15) / 10
                task.wait(postBuyDelay)
                
                return true
            else
                StatusLabel.TextColor3 = Color3.new(1, 0, 0)
                StatusLabel.Text = "PEMBELIAN GAGAL/CANCEL"
                task.wait(2)
                return false
            end
        else
            StatusLabel.TextColor3 = Color3.new(1, 0, 0)
            StatusLabel.Text = "TIMEOUT"
            task.wait(2)
            return false
        end
    end

    -- [LOCKED] ProcessGifting: Logika asli dari file 'script'
    local function ProcessGifting()
        if not State.IsRunning then return end
        
        -- HAPUS LOGIKA BUKA MENU DARI SINI (Sesuai Request User)
        -- Menu dianggap sudah terbuka dari awal.
        -- Tambahkan jeda agar UI stabil sebelum scan (mirip file script asli yg ada wait)
        task.wait(0.35)
        if not State.IsRunning then return end
        
        -- 2. Cari Tombol Gift Player
        if not State.IsRunning then return end
        StatusLabel.Text = "Mencari User: " .. State.TargetUsername
        local playerFound = false
        local function scanPlayerList(obj)
            if not State.IsRunning or playerFound then return end
            
            if (obj:IsA("TextLabel") or obj:IsA("TextBox")) and string.find(string.lower(obj.Text), string.lower(State.TargetUsername)) then
                HighlightObject(obj, Color3.new(0, 1, 1)) -- Highlight Username
                local container = obj.Parent
                if container then
                    for _, child in pairs(container:GetDescendants()) do
                        if child:IsA("GuiButton") and child.Visible and (string.find(string.lower(child.Name), "gift") or string.find(string.lower(child.Text or ""), "gift")) then
                            HighlightObject(child, Color3.new(0, 1, 0)) -- Highlight Tombol
                            SuperClick(child)
                            playerFound = true
                            break
                        end
                    end
                    
                    -- Fallback: cari tombol apa saja di sebelah kanan nama
                    if not playerFound then
                        for _, child in pairs(container.Parent:GetDescendants()) do
                            if child:IsA("GuiButton") and child.Visible and child.AbsolutePosition.X > obj.AbsolutePosition.X then
                                HighlightObject(child, Color3.new(0, 1, 0)) -- Highlight Tombol Fallback
                                SuperClick(child)
                                playerFound = true
                                break
                            end
                        end
                    end
                end
            end
            
            for _, child in pairs(obj:GetChildren()) do
                scanPlayerList(child)
            end
        end
        
        for _, gui in pairs(PlayerGui:GetChildren()) do
            if gui:IsA("ScreenGui") and gui.Enabled then
                scanPlayerList(gui)
            end
        end
        
        if not State.IsRunning then return end
        if playerFound then
            -- UPDATE: Waktu tunggu dipercepat menjadi rata-rata 5 detik (4-6 detik acak)
            -- Gunakan jeda ini untuk menunggu popup muncul setelah klik tombol gift
            local waitTime = math.random(20, 30) / 10
            StatusLabel.Text = "Menunggu Popup..."
            task.wait(waitTime)
            if not State.IsRunning then return end
            
            -- Panggil ClickConfirmButton untuk menangani pembelian
            if ClickConfirmButton() then
                State.GiftsSent = State.GiftsSent + 1
                if State.PresetEnabled then
                    State.PresetRemaining = State.PresetRemaining - 1
                    if State.PresetRemaining <= 0 then
                        State.PresetIndex = State.PresetIndex + 1
                        if State.PresetIndex > #State.PresetSteps then
                            State.PresetIndex = 1
                        end
                        local step = State.PresetSteps[State.PresetIndex]
                        if step then
                            State.PresetRemaining = step.count
                            State.CurrentItem = step.product
                            if GiftingController then
                                StatusLabel.Text = "Membuka Menu: " .. State.CurrentItem
                                pcall(function()
                                    GiftingController:Open(State.CurrentItem)
                                end)
                                task.wait(1.0)
                            end
                        end
                    end
                    StatusLabel.Text = "Gifting " .. State.CurrentItem .. " " .. State.PresetRemaining .. "x"
                else
                    StatusLabel.Text = "Gift Terkirim: " .. State.GiftsSent .. "/" .. State.TargetAmount
                end
            else
                StatusLabel.Text = "Gagal / Timeout."
            end
        else
            StatusLabel.Text = "User Tidak Ditemukan!"
            if not State.PresetEnabled then
                State.GiftsSent = 0
            end
        end
    end

    -- Toggle Handler
    ToggleButton.MouseButton1Click:Connect(function()
        if State.IsRunning then
            State.IsRunning = false
            ToggleButton.Text = "START"
            ToggleButton.BackgroundColor3 = THEME.Accent
            ToggleButton.TextColor3 = Color3.fromRGB(10, 12, 16)
            StatusLabel.TextColor3 = THEME.TextSecondary
            StatusLabel.Text = "Stopped."
        else
            State.TargetUsername = UsernameBox.Text
            State.GiftsSent = 0
            
            if State.TargetUsername == "" then
                StatusLabel.Text = "Error: Masukkan Username!"
                return
            end

            if State.PresetEnabled then
                local step = State.PresetSteps[State.PresetIndex]
                if step then
                    State.PresetRemaining = step.count
                    State.CurrentItem = step.product
                end
            end
            
            State.IsRunning = true
            ToggleButton.Text = "STOP"
            ToggleButton.BackgroundColor3 = THEME.Error
            ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
            StatusLabel.Text = "Gifting " .. State.CurrentItem .. " " .. State.PresetRemaining .. "x"
            
            if GiftingController then
                StatusLabel.Text = "Membuka Menu Awal..."
                GiftingController:Open(State.CurrentItem)
                task.wait(1.0)
            end
        end
    end)

    -- Main Loop
    task.spawn(function()
        while true do
            if State.IsRunning then
                if not State.PresetEnabled and State.GiftsSent >= State.TargetAmount then
                    State.IsRunning = false
                    StatusLabel.TextColor3 = Color3.new(0, 1, 0)
                    StatusLabel.Text = "SELESAI! (" .. State.GiftsSent .. " Gift)"
                    ToggleButton.Text = "START"
                    ToggleButton.BackgroundColor3 = THEME.Accent
                    ToggleButton.TextColor3 = Color3.fromRGB(10, 12, 16)
                else
                    ProcessGifting()
                    local cd = math.random(10, 15) / 10
                    task.wait(cd)
                end
            else
                task.wait(1)
            end
        end
    end)

    StatusLabel.Text = "Idle"
