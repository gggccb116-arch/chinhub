--[[
    ╔══════════════════════════════════════════════════════════════════╗
    ║   CHIN HUB · 钦  —  CREDITS UI            v2.1.0                  ║
    ║   ป็อปอัพ · ปรับขนาดตามจออัตโนมัติ · ย่อ/ขยายได้ · ธีมสี          ║
    ╚══════════════════════════════════════════════════════════════════╝

    v2.1.0 (ล่าสุด)
      • ทีมเหลือแค่ "Chin" (เจ้าของ) — เอาชื่อตัวอย่าง Kan / Shinn ออกหมด
        ถ้าจะเพิ่มคนจริง ใช้ Credits:SetCredits({ {role="DEV", name="...", tag="@..."} })

    v2.0.0 แก้อะไร
      • เปิดเองทันทีที่รันสคริปต์ ไม่ต้องเรียก :Open() (เดิมเลยไม่ขึ้น UI)
        + ปุ่มลอย "钦" มุมขวาบน กดเปิด/ปิดได้ตลอด
        + ปุ่มลัด RightShift
      • พอดีจอทุกเครื่อง ไม่ล้น ไม่เล็กเกิน (คำนวณจากขนาดจอจริง)
      • ย่อ/ขยายได้: ลากมุมขวาล่าง หรือใช้ปุ่ม − / + / รีเซ็ต ใน Settings
      • ป็อปอัพใช้ภาพ 钦 เป็นพระเอกการ์ด (อัปโหลดรูปเองได้ใน Settings)
        ถ้ายังไม่มีรูป จะวาด 钦 แบบแก้วให้เอง — ไม่เป็นภาพดำ ไม่พัง
      • ธีม 4 แบบ ไม่ต้องอัปโหลดรูปพื้นหลัง
      • ลิงก์ DEV กดคัดลอกได้ มีป๊อปยืนยัน

    ── ใช้ ─────────────────────────────────────────────────────────────
        local Credits = loadstring(game:HttpGet("<ลิงก์ไฟล์นี้>"))()
        Credits:Toggle() / :Open() / :Close()
        Credits:SetCredits({ { role="OWNER", name="Chin" }, ... })
        Credits:SetSocial({ { kind="DEV", label="@shinnx4", url="https://t.me/shinnx4" } })
        Credits:SetLogo("rbxassetid://1234567890")
        Credits:SetTheme("ice")   -- ice / night / sunset / toxic
        Credits:SetWatermark(true)
        Credits:Destroy()
    ────────────────────────────────────────────────────────────────────
]]

local TweenService     = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local HttpService      = game:GetService("HttpService")
local Players          = game:GetService("Players")

-- ═══════════════════ CONFIG ═══════════════════
local CONFIG = {
    AutoOpen     = true,
    Keybind      = Enum.KeyCode.RightShift,
    ShowLauncher = true,

    BaseW = 880, BaseH = 500,      -- ขนาดฐาน (px ที่สเกล 1)
    MinScale = 0.30,
    MaxScaleCap = 1.55,
    FillX = 0.95, FillY = 0.90,

    Glyph = "钦",
    BrandTop = "CHIN",
    BrandBottom = "HUB",
    Tagline = "C H I N   H U B",
    Edition = "— 001 —",
    Title = "CREDITS",
    Version = "v2.1.0",
    Footer = "CHIN HUB • ALL RIGHTS RESERVED",

    Logo = { Image = "" },         -- "rbxassetid://<เลข>" (ว่าง = วาด 钦 เอง)

    Fonts = {
        display = { "GothamBlack", "GothamBold", "Gotham" },
        heading = { "GothamBold", "GothamMedium", "Gotham" },
        body    = { "GothamMedium", "Gotham" },
        regular = { "Gotham", "GothamMedium" },
    },

    Watermark = { Enabled = true, Text = "CHIN HUB", Handle = "@shinnx4", Corner = "bottomright", Opacity = 0.45 },
    Theme = "ice",
}

local THEMES = {
    ice    = { name = "ICE",    bg1 = Color3.fromRGB(6, 26, 48),  bg2 = Color3.fromRGB(18, 92, 150), accent = Color3.fromRGB(64, 182, 255),  soft = Color3.fromRGB(158, 230, 255) },
    night  = { name = "NIGHT",  bg1 = Color3.fromRGB(8, 10, 20),  bg2 = Color3.fromRGB(40, 46, 96),  accent = Color3.fromRGB(126, 140, 255), soft = Color3.fromRGB(190, 200, 255) },
    sunset = { name = "SUNSET", bg1 = Color3.fromRGB(36, 10, 30), bg2 = Color3.fromRGB(150, 44, 92),  accent = Color3.fromRGB(255, 120, 168), soft = Color3.fromRGB(255, 196, 214) },
    toxic  = { name = "TOXIC",  bg1 = Color3.fromRGB(4, 24, 20),  bg2 = Color3.fromRGB(18, 110, 84),  accent = Color3.fromRGB(74, 240, 180),  soft = Color3.fromRGB(178, 255, 226) },
}

-- ทีม: มีแค่เจ้าของ (ห้ามใส่ชื่อคนอื่นเอง ถ้าไม่มีจริง)
-- เพิ่มคนจริงทีหลังได้: เพิ่มบรรทัดในลิสต์นี้ หรือเรียก Credits:SetCredits({...})
local CREDITS = {
    { role = "OWNER", name = "Chin", tag = "@shinnx4" },
}

local SOCIAL = {
    { kind = "DEV ACCOUNT", label = "@shinnx4",     url = "https://t.me/shinnx4" },
    { kind = "DEV GROUP",   label = "t.me/shinnx44", url = "https://t.me/shinnx44" },
}

local COLORS = {
    text   = Color3.fromRGB(238, 249, 255),
    dim    = Color3.fromRGB(150, 190, 220),
    panel  = Color3.fromRGB(8, 22, 40),
}

-- ═══════════════════ HELPERS ═══════════════════
local function make(class, props)
    local o = Instance.new(class)
    for k, v in pairs(props or {}) do
        if k ~= "Parent" then
            local ok = pcall(function() o[k] = v end)
            if not ok then warn("[CHIN HUB] set failed: " .. class .. "." .. tostring(k)) end
        end
    end
    if props and props.Parent then o.Parent = props.Parent end
    return o
end

local function tween(o, t, props, style, dir)
    local info = TweenInfo.new(t or 0.2, style or Enum.EasingStyle.Quart, dir or Enum.EasingDirection.Out)
    local tw = TweenService:Create(o, info, props)
    tw:Play()
    return tw
end

local function corner(parent, r)
    return make("UICorner", { CornerRadius = UDim.new(0, r or 10), Parent = parent })
end

local function stroke(parent, col, th, trans)
    return make("UIStroke", {
        Color = col or Color3.fromRGB(120, 200, 255),
        Thickness = th or 1,
        Transparency = trans or 0,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        LineJoinMode = Enum.LineJoinMode.Round,
        Parent = parent,
    })
end

local function grad(parent, col1, col2, rot)
    return make("UIGradient", { Color = ColorSequence.new(col1, col2), Rotation = rot or 90, Parent = parent })
end

local function pickFont(list)
    for _, name in ipairs(list) do
        local ok, f = pcall(function() return Enum.Font[name] end)
        if ok and f then return f end
    end
    return Enum.Font.Gotham
end

local F = {
    display = pickFont(CONFIG.Fonts.display),
    heading = pickFont(CONFIG.Fonts.heading),
    body    = pickFont(CONFIG.Fonts.body),
    regular = pickFont(CONFIG.Fonts.regular),
}

local SAVE_FILE = "chinhub_credits_v2.json"

local function saveState(tbl)
    if not tbl then return end
    local ok, encoded = pcall(function() return HttpService:JSONEncode(tbl) end)
    if ok and encoded then
        pcall(function() if writefile then writefile(SAVE_FILE, encoded) end end)
    end
end

local function loadState()
    local ok, data = pcall(function()
        if isfile and isfile(SAVE_FILE) and readfile then
            return HttpService:JSONDecode(readfile(SAVE_FILE))
        end
    end)
    if ok and type(data) == "table" then return data end
    return {}
end

local state = loadState()
state.credits     = state.credits or CREDITS
state.social      = state.social or SOCIAL
state.theme       = state.theme or CONFIG.Theme
if not THEMES[state.theme] then state.theme = CONFIG.Theme end
state.watermark   = (state.watermark == nil) and CONFIG.Watermark.Enabled or state.watermark
state.windowScale = state.windowScale   -- nil = auto
state.visible     = false

local Th = THEMES[state.theme]

local function persist()
    saveState({
        theme = state.theme,
        watermark = state.watermark,
        windowScale = state.windowScale,
        logo = CONFIG.Logo.Image,
    })
end

-- ═══════════════════ ROOT ═══════════════════
local gethuiFn = gethui
local hostGui
pcall(function() hostGui = gethuiFn and gethuiFn() or game:GetService("CoreGui") end)

pcall(function()
    local old = hostGui and hostGui:FindFirstChild("ChinHub_Credits")
    if old then old:Destroy() end
end)

local Gui = make("ScreenGui", {
    Name = "ChinHub_Credits",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    DisplayOrder = 9999,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    Parent = hostGui or Players.LocalPlayer:WaitForChild("PlayerGui"),
})

-- ═══════════════════ TOAST ═══════════════════
local Toast = make("Frame", {
    Name = "Toast",
    Size = UDim2.fromOffset(240, 36),
    Position = UDim2.new(0.5, 0, 0, 18),
    AnchorPoint = Vector2.new(0.5, 0),
    BackgroundColor3 = COLORS.panel,
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    Visible = false,
    ZIndex = 400,
    Parent = Gui,
})
corner(Toast, 10)
local ToastStroke = stroke(Toast, Th.accent, 1.2, 1)
local ToastLabel = make("TextLabel", {
    Name = "Text",
    Size = UDim2.new(1, -20, 1, 0),
    Position = UDim2.fromOffset(10, 0),
    BackgroundTransparency = 1,
    Font = F.body,
    Text = "",
    TextSize = 12,
    TextColor3 = COLORS.text,
    TextTransparency = 1,
    TextTruncate = Enum.TextTruncate.AtEnd,
    ZIndex = 401,
    Parent = Toast,
})

local toastToken = 0
local function notify(txt)
    toastToken = toastToken + 1
    local my = toastToken
    ToastLabel.Text = txt
    Toast.Size = UDim2.fromOffset(math.clamp(#txt * 6.4 + 44, 180, 520), 36)
    Toast.Visible = true
    Toast.BackgroundTransparency = 0.06
    ToastStroke.Transparency = 0.35
    ToastLabel.TextTransparency = 0
    task.delay(2.2, function()
        if my ~= toastToken then return end
        Toast.BackgroundTransparency = 1
        ToastStroke.Transparency = 1
        ToastLabel.TextTransparency = 1
        task.wait(0.25)
        if my == toastToken then Toast.Visible = false end
    end)
end

-- ═══════════════════ WATERMARK ═══════════════════
local MARK_POS = {
    bottomright = { UDim2.new(1, -12, 1, -12), Vector2.new(1, 1) },
    bottomleft  = { UDim2.new(0, 12, 1, -12),  Vector2.new(0, 1) },
    topright    = { UDim2.new(1, -12, 0, 88),  Vector2.new(1, 0) },
    topleft     = { UDim2.new(0, 12, 0, 88),   Vector2.new(0, 0) },
}
local mpos = MARK_POS[CONFIG.Watermark.Corner] or MARK_POS.bottomright

local Mark = make("Frame", {
    Name = "Watermark",
    Size = UDim2.fromOffset(176, 26),
    Position = mpos[1],
    AnchorPoint = mpos[2],
    BackgroundColor3 = Color3.fromRGB(6, 20, 36),
    BackgroundTransparency = 1 - (CONFIG.Watermark.Opacity or 0.45),
    BorderSizePixel = 0,
    Active = false,
    ZIndex = 300,
    Parent = Gui,
})
corner(Mark, 13)
local MarkStroke = stroke(Mark, Th.accent, 1, 0.6)
grad(Mark, Color3.fromRGB(10, 30, 52), Color3.fromRGB(18, 60, 100), 0)

local MarkGlyph = make("TextLabel", {
    Name = "Glyph",
    Size = UDim2.fromOffset(20, 20),
    Position = UDim2.new(0, 6, 0.5, 0),
    AnchorPoint = Vector2.new(0, 0.5),
    BackgroundTransparency = 1,
    Font = F.display,
    Text = CONFIG.Glyph,
    TextSize = 15,
    TextColor3 = Color3.fromRGB(255, 255, 255),
    Parent = Mark,
})
grad(MarkGlyph, Color3.fromRGB(255, 255, 255), Th.soft, 90)

local MarkLogo = make("ImageLabel", {
    Name = "Logo",
    Size = UDim2.fromOffset(18, 18),
    Position = UDim2.new(0, 7, 0.5, 0),
    AnchorPoint = Vector2.new(0, 0.5),
    BackgroundTransparency = 1,
    Image = "",
    ScaleType = Enum.ScaleType.Fit,
    Visible = false,
    Parent = Mark,
})

local MarkText = make("TextLabel", {
    Name = "Text",
    Size = UDim2.new(1, -34, 1, 0),
    Position = UDim2.fromOffset(28, 0),
    BackgroundTransparency = 1,
    Font = F.regular,
    Text = CONFIG.Watermark.Text .. "  ·  " .. CONFIG.Watermark.Handle,
    TextSize = 11,
    TextColor3 = Color3.fromRGB(226, 244, 255),
    TextXAlignment = Enum.TextXAlignment.Left,
    Parent = Mark,
})

-- ═══════════════════ LAUNCHER ═══════════════════
local Launcher = make("TextButton", {
    Name = "Launcher",
    Size = UDim2.fromOffset(42, 42),
    Position = UDim2.new(1, -12, 0, 92),
    AnchorPoint = Vector2.new(1, 0),
    BackgroundColor3 = Color3.fromRGB(10, 34, 58),
    BackgroundTransparency = 0.1,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Font = F.display,
    Text = CONFIG.Glyph,
    TextSize = 22,
    TextColor3 = Color3.fromRGB(255, 255, 255),
    Visible = CONFIG.ShowLauncher,
    ZIndex = 320,
    Parent = Gui,
})
corner(Launcher, 21)
local LauncherStroke = stroke(Launcher, Th.accent, 1.4, 0.2)
grad(Launcher, Color3.fromRGB(16, 54, 90), Color3.fromRGB(8, 20, 38), 90)

-- ═══════════════════ WINDOW ═══════════════════
local Window = make("Frame", {
    Name = "Window",
    Size = UDim2.fromOffset(CONFIG.BaseW, CONFIG.BaseH),
    Position = UDim2.fromScale(0.5, 0.5),
    AnchorPoint = Vector2.new(0.5, 0.5),
    BackgroundColor3 = COLORS.panel,
    BorderSizePixel = 0,
    ClipsDescendants = true,
    Visible = false,
    ZIndex = 10,
    Parent = Gui,
})
corner(Window, 20)
local WindowStroke = stroke(Window, Th.accent, 1.4, 0.45)

local scaler = make("UIScale", { Scale = 1, Parent = Window })

local Backdrop = make("Frame", {
    Name = "Backdrop",
    Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = Th.bg2,
    BorderSizePixel = 0,
    ZIndex = 1,
    Parent = Window,
})
local BackdropGrad = grad(Backdrop, Th.bg2, Th.bg1, 90)

local BottomFade = make("Frame", {
    Name = "BottomFade",
    Size = UDim2.new(1, 0, 0.5, 0),
    Position = UDim2.new(0, 0, 0.5, 0),
    BackgroundColor3 = Color3.fromRGB(4, 12, 22),
    BackgroundTransparency = 0.55,
    BorderSizePixel = 0,
    ZIndex = 2,
    Parent = Window,
})
grad(BottomFade, Color3.fromRGB(255, 255, 255), Color3.fromRGB(0, 0, 0), 90)

-- ═══════════════════ HEADER ═══════════════════
local HEADER_H = 52
local Header = make("Frame", {
    Name = "Header",
    Size = UDim2.new(1, 0, 0, HEADER_H),
    BackgroundColor3 = Color3.fromRGB(6, 18, 34),
    BackgroundTransparency = 0.15,
    BorderSizePixel = 0,
    ZIndex = 20,
    Parent = Window,
})
grad(Header, Color3.fromRGB(6, 20, 38), Color3.fromRGB(16, 56, 92), 0)

local HeaderLine = make("Frame", {
    Name = "HeaderLine",
    Size = UDim2.new(1, 0, 0, 1),
    Position = UDim2.new(0, 0, 1, -1),
    BackgroundColor3 = Th.accent,
    BackgroundTransparency = 0.55,
    BorderSizePixel = 0,
    ZIndex = 21,
    Parent = Header,
})

local Dot = make("Frame", {
    Name = "Dot",
    Size = UDim2.fromOffset(7, 7),
    Position = UDim2.new(0, 18, 0.5, 0),
    AnchorPoint = Vector2.new(0, 0.5),
    BackgroundColor3 = Th.soft,
    BorderSizePixel = 0,
    ZIndex = 22,
    Parent = Header,
})
corner(Dot, 99)

local HeaderTitle = make("TextLabel", {
    Name = "Title",
    Size = UDim2.fromOffset(140, 22),
    Position = UDim2.new(0, 34, 0.5, -7),
    AnchorPoint = Vector2.new(0, 0.5),
    BackgroundTransparency = 1,
    Font = F.display,
    Text = CONFIG.Title,
    TextSize = 18,
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 22,
    Parent = Header,
})

local HeaderSub = make("TextLabel", {
    Name = "Sub",
    Size = UDim2.fromOffset(160, 16),
    Position = UDim2.new(0, 34, 0.5, 10),
    AnchorPoint = Vector2.new(0, 0.5),
    BackgroundTransparency = 1,
    Font = F.regular,
    Text = CONFIG.Tagline,
    TextSize = 9,
    TextColor3 = Th.soft,
    TextTransparency = 0.3,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 22,
    Parent = Header,
})

local VersionBadge = make("TextLabel", {
    Name = "Version",
    Size = UDim2.fromOffset(62, 19),
    Position = UDim2.new(1, -154, 0.5, 0),
    AnchorPoint = Vector2.new(0, 0.5),
    BackgroundColor3 = Color3.fromRGB(10, 32, 54),
    BackgroundTransparency = 0.25,
    BorderSizePixel = 0,
    Font = F.body,
    Text = CONFIG.Version,
    TextSize = 10,
    TextColor3 = Th.soft,
    ZIndex = 22,
    Parent = Header,
})
corner(VersionBadge, 9)
stroke(VersionBadge, Th.accent, 1, 0.6)

local function iconBtn(name, xoff, glyph)
    local b = make("TextButton", {
        Name = name,
        Size = UDim2.fromOffset(30, 30),
        Position = UDim2.new(1, xoff, 0.5, 0),
        AnchorPoint = Vector2.new(0, 0.5),
        BackgroundColor3 = Color3.fromRGB(10, 32, 54),
        BackgroundTransparency = 0.5,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Font = F.heading,
        Text = glyph,
        TextSize = 14,
        TextColor3 = Th.soft,
        ZIndex = 23,
        Parent = Header,
    })
    corner(b, 9)
    stroke(b, Th.accent, 1, 0.7)
    b.MouseEnter:Connect(function() tween(b, 0.15, { BackgroundTransparency = 0.2 }) end)
    b.MouseLeave:Connect(function() tween(b, 0.18, { BackgroundTransparency = 0.5 }) end)
    return b
end

local GearBtn = iconBtn("Gear", -80, "⚙")
local CloseBtn = iconBtn("Close", -44, "✕")

-- ═══════════════════ LAYOUT METRICS ═══════════════════
local BODY_Y = HEADER_H + 12
local PADX = 16
local LEFT_W = 292
local RIGHT_X = PADX + LEFT_W + 14
local RIGHT_W = CONFIG.BaseW - RIGHT_X - PADX
local BODY_H = CONFIG.BaseH - BODY_Y - PADX

-- ═══════════════════ LEFT · HERO (รูป 钦) ═══════════════════
local Left = make("Frame", {
    Name = "Hero",
    Size = UDim2.fromOffset(LEFT_W, BODY_H),
    Position = UDim2.fromOffset(PADX, BODY_Y),
    BackgroundColor3 = Color3.fromRGB(8, 26, 46),
    BackgroundTransparency = 0.32,
    BorderSizePixel = 0,
    ZIndex = 5,
    Parent = Window,
})
corner(Left, 16)
stroke(Left, Th.accent, 1, 0.7)
grad(Left, Color3.fromRGB(14, 46, 76), Color3.fromRGB(6, 18, 32), 90)

local Halo = make("Frame", {
    Name = "Halo",
    Size = UDim2.fromOffset(200, 200),
    Position = UDim2.new(0.5, 0, 0, 18),
    AnchorPoint = Vector2.new(0.5, 0),
    BackgroundColor3 = Th.accent,
    BackgroundTransparency = 0.93,
    BorderSizePixel = 0,
    ZIndex = 6,
    Parent = Left,
})
corner(Halo, 999)

local LogoPlate = make("Frame", {
    Name = "LogoPlate",
    Size = UDim2.fromOffset(158, 158),
    Position = UDim2.new(0.5, 0, 0, 40),
    AnchorPoint = Vector2.new(0.5, 0),
    BackgroundColor3 = Color3.fromRGB(10, 34, 58),
    BackgroundTransparency = 0.1,
    BorderSizePixel = 0,
    ClipsDescendants = true,
    ZIndex = 8,
    Parent = Left,
})
corner(LogoPlate, 26)
local PlateStroke = stroke(LogoPlate, Th.soft, 1.6, 0.3)
grad(LogoPlate, Color3.fromRGB(22, 68, 108), Color3.fromRGB(6, 20, 36), 90)

local GlyphGlow = make("TextLabel", {
    Name = "GlyphGlow",
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    Font = F.display,
    Text = CONFIG.Glyph,
    TextSize = 106,
    TextColor3 = Th.soft,
    TextTransparency = 0.55,
    ZIndex = 9,
    Parent = LogoPlate,
})

local Glyph = make("TextLabel", {
    Name = "Glyph",
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    Font = F.display,
    Text = CONFIG.Glyph,
    TextSize = 100,
    TextColor3 = Color3.fromRGB(255, 255, 255),
    ZIndex = 10,
    Parent = LogoPlate,
})
grad(Glyph, Color3.fromRGB(255, 255, 255), Th.soft, 90)
local GlyphStroke = stroke(Glyph, Color3.fromRGB(255, 255, 255), 1.2, 0.4)

local LogoImage = make("ImageLabel", {
    Name = "LogoImage",
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    Image = "",
    ScaleType = Enum.ScaleType.Fit,
    Visible = false,
    ZIndex = 11,
    Parent = LogoPlate,
})

-- กระจกเงา (จำลองผิวแก้วเหมือนรูป 钦 ที่ส่งมา · ใช้ได้แม้ยังไม่อัปโหลด Asset)
local GlassTop = make("Frame", {
    Name = "GlassTop",
    Size = UDim2.new(1, -28, 0, 52),
    Position = UDim2.new(0.5, 0, 0, 6),
    AnchorPoint = Vector2.new(0.5, 0),
    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    BackgroundTransparency = 0.86,
    BorderSizePixel = 0,
    ZIndex = 12,
    Parent = LogoPlate,
})
corner(GlassTop, 14)
GlassTop.Rotation = -6

local GlassSheen = make("Frame", {
    Name = "GlassSheen",
    Size = UDim2.fromOffset(46, 210),
    Position = UDim2.new(0.5, -30, 0.5, 0),
    AnchorPoint = Vector2.new(0.5, 0.5),
    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    BackgroundTransparency = 0.93,
    BorderSizePixel = 0,
    ZIndex = 12,
    Parent = LogoPlate,
})
GlassSheen.Rotation = 22

local GlassFoot = make("Frame", {
    Name = "GlassFoot",
    Size = UDim2.new(1, -60, 0, 16),
    Position = UDim2.new(0.5, 0, 1, -14),
    AnchorPoint = Vector2.new(0.5, 1),
    BackgroundColor3 = Color3.fromRGB(120, 205, 255),
    BackgroundTransparency = 0.82,
    BorderSizePixel = 0,
    ZIndex = 12,
    Parent = LogoPlate,
})
corner(GlassFoot, 8)

local WordTop = make("TextLabel", {
    Name = "WordTop",
    Size = UDim2.new(1, -32, 0, 24),
    Position = UDim2.new(0.5, 0, 0, 210),
    AnchorPoint = Vector2.new(0.5, 0),
    BackgroundTransparency = 1,
    Font = F.display,
    Text = CONFIG.BrandTop,
    TextSize = 22,
    TextColor3 = Color3.fromRGB(255, 255, 255),
    ZIndex = 8,
    Parent = Left,
})

local WordBottom = make("TextLabel", {
    Name = "WordBottom",
    Size = UDim2.new(1, -32, 0, 24),
    Position = UDim2.new(0.5, 0, 0, 236),
    AnchorPoint = Vector2.new(0.5, 0),
    BackgroundTransparency = 1,
    Font = F.display,
    Text = CONFIG.BrandBottom,
    TextSize = 22,
    TextColor3 = Th.soft,
    ZIndex = 8,
    Parent = Left,
})
grad(WordBottom, Color3.fromRGB(255, 255, 255), Th.accent, 90)

local EditionLabel = make("TextLabel", {
    Name = "Edition",
    Size = UDim2.new(1, -32, 0, 16),
    Position = UDim2.new(0.5, 0, 0, 266),
    AnchorPoint = Vector2.new(0.5, 0),
    BackgroundTransparency = 1,
    Font = F.regular,
    Text = CONFIG.Edition,
    TextSize = 10,
    TextColor3 = COLORS.dim,
    TextTransparency = 0.15,
    ZIndex = 8,
    Parent = Left,
})

local OwnerCard = make("Frame", {
    Name = "OwnerCard",
    Size = UDim2.new(1, -28, 0, 56),
    Position = UDim2.new(0.5, 0, 1, -92),
    AnchorPoint = Vector2.new(0.5, 0),
    BackgroundColor3 = Color3.fromRGB(10, 34, 58),
    BackgroundTransparency = 0.38,
    BorderSizePixel = 0,
    ZIndex = 8,
    Parent = Left,
})
corner(OwnerCard, 12)
stroke(OwnerCard, Th.accent, 1, 0.75)

local OwnerBar = make("Frame", {
    Name = "AccentBar",
    Size = UDim2.new(0, 3, 1, -20),
    Position = UDim2.new(0, 10, 0.5, 0),
    AnchorPoint = Vector2.new(0, 0.5),
    BackgroundColor3 = Th.accent,
    BorderSizePixel = 0,
    ZIndex = 9,
    Parent = OwnerCard,
})
corner(OwnerBar, 2)

local OwnerRole = make("TextLabel", {
    Name = "Role",
    Size = UDim2.new(1, -30, 0, 14),
    Position = UDim2.fromOffset(22, 8),
    BackgroundTransparency = 1,
    Font = F.regular,
    Text = "OWNER",
    TextSize = 9,
    TextColor3 = Th.soft,
    TextTransparency = 0.2,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 9,
    Parent = OwnerCard,
})

local OwnerName = make("TextLabel", {
    Name = "Name",
    Size = UDim2.new(1, -30, 0, 20),
    Position = UDim2.fromOffset(22, 22),
    BackgroundTransparency = 1,
    Font = F.heading,
    Text = "Chin",
    TextSize = 15,
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 9,
    Parent = OwnerCard,
})

local Hint = make("TextLabel", {
    Name = "Hint",
    Size = UDim2.new(1, -28, 0, 26),
    Position = UDim2.new(0.5, 0, 1, -30),
    AnchorPoint = Vector2.new(0.5, 0),
    BackgroundTransparency = 1,
    Font = F.regular,
    Text = "ลากมุมขวาล่าง = ย่อ/ขยาย",
    TextSize = 10,
    TextColor3 = COLORS.dim,
    TextTransparency = 0.3,
    ZIndex = 8,
    Parent = Left,
})

-- ═══════════════════ RIGHT · CREDITS + LINKS ═══════════════════
local Right = make("Frame", {
    Name = "Panel",
    Size = UDim2.fromOffset(RIGHT_W, BODY_H),
    Position = UDim2.fromOffset(RIGHT_X, BODY_Y),
    BackgroundColor3 = Color3.fromRGB(8, 26, 46),
    BackgroundTransparency = 0.32,
    BorderSizePixel = 0,
    ZIndex = 5,
    Parent = Window,
})
corner(Right, 16)
stroke(Right, Th.accent, 1, 0.7)
grad(Right, Color3.fromRGB(12, 40, 68), Color3.fromRGB(6, 18, 32), 90)

local TeamLabel = make("TextLabel", {
    Name = "TeamLabel",
    Size = UDim2.new(1, -32, 0, 18),
    Position = UDim2.fromOffset(16, 12),
    BackgroundTransparency = 1,
    Font = F.heading,
    Text = "TEAM",
    TextSize = 11,
    TextColor3 = Th.soft,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 6,
    Parent = Right,
})

local Divider1 = make("Frame", {
    Name = "Divider",
    Size = UDim2.new(1, -32, 0, 1),
    Position = UDim2.fromOffset(16, 34),
    BackgroundColor3 = Th.accent,
    BackgroundTransparency = 0.6,
    BorderSizePixel = 0,
    ZIndex = 6,
    Parent = Right,
})

local List = make("ScrollingFrame", {
    Name = "List",
    Size = UDim2.new(1, -32, 0, 168),
    Position = UDim2.fromOffset(16, 44),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    ScrollBarImageColor3 = Th.accent,
    CanvasSize = UDim2.new(0, 0, 0, 0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    ScrollingDirection = Enum.ScrollingDirection.Y,
    ZIndex = 6,
    Parent = Right,
})
make("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = List })

local LinksLabel = make("TextLabel", {
    Name = "LinksLabel",
    Size = UDim2.new(1, -32, 0, 18),
    Position = UDim2.new(0, 16, 0, 226),
    BackgroundTransparency = 1,
    Font = F.heading,
    Text = "LINKS  ·  กดคัดลอก",
    TextSize = 11,
    TextColor3 = Th.soft,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 6,
    Parent = Right,
})

local Divider2 = make("Frame", {
    Name = "Divider2",
    Size = UDim2.new(1, -32, 0, 1),
    Position = UDim2.new(0, 16, 0, 248),
    BackgroundColor3 = Th.accent,
    BackgroundTransparency = 0.6,
    BorderSizePixel = 0,
    ZIndex = 6,
    Parent = Right,
})

local LinkHolder = make("Frame", {
    Name = "Links",
    Size = UDim2.new(1, -32, 0, 84),
    Position = UDim2.fromOffset(16, 258),
    BackgroundTransparency = 1,
    ZIndex = 6,
    Parent = Right,
})
make("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = LinkHolder })

local FootNote = make("TextLabel", {
    Name = "Footer",
    Size = UDim2.new(1, -32, 0, 20),
    Position = UDim2.new(0, 16, 1, -30),
    BackgroundTransparency = 1,
    Font = F.regular,
    Text = CONFIG.Footer,
    TextSize = 9,
    TextColor3 = COLORS.dim,
    TextTransparency = 0.4,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 6,
    Parent = Right,
})

-- ═══════════════════ BUILDERS ═══════════════════
local function buildRows()
    for _, c in ipairs(List:GetChildren()) do
        if c:IsA("Frame") then c:Destroy() end
    end
    local list = state.credits or {}
    local only = (#list == 1)
    local rowH = only and 66 or 42
    local avS  = only and 44 or 28

    for i, entry in ipairs(list) do
        local row = make("Frame", {
            Name = "Row" .. i,
            Size = UDim2.new(1, -4, 0, rowH),
            BackgroundColor3 = Color3.fromRGB(14, 42, 70),
            BackgroundTransparency = 0.45,
            BorderSizePixel = 0,
            LayoutOrder = i,
            ZIndex = 7,
            Parent = List,
        })
        corner(row, 10)
        stroke(row, Th.accent, 1, 0.85)

        -- วงกลมตัวอักษรแรกของชื่อ
        local av = make("Frame", {
            Name = "Avatar",
            Size = UDim2.fromOffset(avS, avS),
            Position = UDim2.new(0, 10, 0.5, 0),
            AnchorPoint = Vector2.new(0, 0.5),
            BackgroundColor3 = Th.accent,
            BackgroundTransparency = 0.72,
            BorderSizePixel = 0,
            ZIndex = 8,
            Parent = row,
        })
        corner(av, 999)
        stroke(av, Th.soft, 1, 0.35)
        make("TextLabel", {
            Name = "Initial",
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            Font = F.display,
            Text = string.upper(string.sub(tostring(entry.name or "?"), 1, 1)),
            TextSize = only and 22 or 14,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            ZIndex = 9,
            Parent = av,
        })

        local padL = avS + 22
        make("TextLabel", {
            Name = "Name",
            Size = UDim2.new(1, -padL - 14, 0, only and 20 or 16),
            Position = UDim2.new(0, padL, 0, only and 13 or 5),
            BackgroundTransparency = 1,
            Font = F.heading,
            Text = tostring(entry.name or ""),
            TextSize = only and 16 or 12,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            ZIndex = 8,
            Parent = row,
        })

        local sub = tostring(entry.role or "")
        if entry.tag and tostring(entry.tag) ~= "" then
            sub = (sub ~= "" and (sub .. "  ·  ") or "") .. tostring(entry.tag)
        end
        make("TextLabel", {
            Name = "Role",
            Size = UDim2.new(1, -padL - 14, 0, 14),
            Position = UDim2.new(0, padL, 0, only and 35 or 22),
            BackgroundTransparency = 1,
            Font = F.regular,
            Text = sub,
            TextSize = only and 11 or 9,
            TextColor3 = COLORS.dim,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            ZIndex = 8,
            Parent = row,
        })
    end
end

local function copyLink(entry)
    local url = tostring(entry.url or entry.label or "")
    local ok = pcall(function() setclipboard(url) end)
    if ok and setclipboard then
        notify("คัดลอกแล้ว: " .. url)
    else
        notify("ลิงก์: " .. url)
    end
end

local function buildLinks()
    for _, c in ipairs(LinkHolder:GetChildren()) do
        if c:IsA("TextButton") then c:Destroy() end
    end
    for i, entry in ipairs(state.social) do
        local b = make("TextButton", {
            Name = "Link" .. i,
            Size = UDim2.new(1, -4, 0, 32),
            BackgroundColor3 = Color3.fromRGB(12, 40, 68),
            BackgroundTransparency = 0.35,
            BorderSizePixel = 0,
            AutoButtonColor = false,
            Text = "",
            LayoutOrder = i,
            ZIndex = 7,
            Parent = LinkHolder,
        })
        corner(b, 8)
        stroke(b, Th.accent, 1, 0.75)

        make("TextLabel", {
            Name = "Kind",
            Size = UDim2.new(0.40, 0, 1, 0),
            Position = UDim2.fromOffset(12, 0),
            BackgroundTransparency = 1,
            Font = F.regular,
            Text = tostring(entry.kind or "LINK"),
            TextSize = 10,
            TextColor3 = COLORS.dim,
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 8,
            Parent = b,
        })

        make("TextLabel", {
            Name = "Label",
            Size = UDim2.new(0.60, -36, 1, 0),
            Position = UDim2.new(0.40, 0, 0, 0),
            BackgroundTransparency = 1,
            Font = F.heading,
            Text = tostring(entry.label or entry.url or ""),
            TextSize = 12,
            TextColor3 = Th.soft,
            TextXAlignment = Enum.TextXAlignment.Right,
            TextTruncate = Enum.TextTruncate.AtEnd,
            ZIndex = 8,
            Parent = b,
        })

        make("TextLabel", {
            Name = "Copy",
            Size = UDim2.fromOffset(16, 16),
            Position = UDim2.new(1, -18, 0.5, 0),
            AnchorPoint = Vector2.new(1, 0.5),
            BackgroundTransparency = 1,
            Font = F.body,
            Text = "⧉",
            TextSize = 12,
            TextColor3 = Th.soft,
            TextTransparency = 0.2,
            ZIndex = 9,
            Parent = b,
        })

        b.MouseButton1Click:Connect(function() copyLink(entry) end)
        b.MouseEnter:Connect(function() tween(b, 0.15, { BackgroundTransparency = 0.1 }) end)
        b.MouseLeave:Connect(function() tween(b, 0.18, { BackgroundTransparency = 0.35 }) end)
    end
end

-- ═══════════════════ LOGO ═══════════════════
local function applyLogo(asset)
    asset = tostring(asset or "")
    CONFIG.Logo.Image = asset

    if asset == "" then
        LogoImage.Visible = false
        LogoImage.Image = ""
        Glyph.Visible = true
        GlyphGlow.Visible = true
        MarkLogo.Visible = false
        MarkGlyph.Visible = true
        return
    end

    LogoImage.Image = asset
    LogoImage.ImageTransparency = 0
    LogoImage.Visible = true
    Glyph.Visible = false
    GlyphGlow.Visible = false
    MarkLogo.Image = asset
    MarkLogo.ImageTransparency = 0
    MarkLogo.Visible = true
    MarkGlyph.Visible = false

    -- รูปโหลดไม่ขึ้น = ถอยไปใช้ตัวอักษร ไม่ปล่อยเป็นช่องดำ
    task.delay(4, function()
        local ok, loaded = pcall(function() return LogoImage.IsLoaded end)
        if ok and loaded == false then
            LogoImage.Visible = false
            Glyph.Visible = true
            GlyphGlow.Visible = true
            MarkLogo.Visible = false
            MarkGlyph.Visible = true
        end
    end)
end

local function gradientOf(obj)
    for _, c in ipairs(obj:GetChildren()) do
        if c:IsA("UIGradient") then return c end
    end
    return nil
end

-- ═══════════════════ WATERMARK TOGGLE ═══════════════════
local MarkHit = nil
local function setMarkEnabled(on)
    state.watermark = on and true or false
    tween(Mark, 0.2, { BackgroundTransparency = state.watermark and (1 - (CONFIG.Watermark.Opacity or 0.45)) or 1 })
    tween(MarkStroke, 0.2, { Transparency = state.watermark and 0.6 or 1 })
    tween(MarkGlyph, 0.2, { TextTransparency = state.watermark and 0 or 1 })
    tween(MarkText, 0.2, { TextTransparency = state.watermark and 0 or 1 })
    if MarkLogo.Visible then tween(MarkLogo, 0.2, { ImageTransparency = state.watermark and 0 or 1 }) end
    persist()
end

-- ═══════════════════ SETTINGS PANEL ═══════════════════
local Settings = make("Frame", {
    Name = "Settings",
    Size = UDim2.fromOffset(RIGHT_W, BODY_H),
    Position = UDim2.fromOffset(RIGHT_X + RIGHT_W + 40, BODY_Y),
    BackgroundColor3 = Color3.fromRGB(8, 24, 42),
    BackgroundTransparency = 0.02,
    BorderSizePixel = 0,
    Visible = false,
    ZIndex = 40,
    Parent = Window,
})
corner(Settings, 16)
stroke(Settings, Th.accent, 1, 0.6)
grad(Settings, Color3.fromRGB(10, 32, 56), Color3.fromRGB(5, 16, 30), 90)

local SettingsOpen = false
local CONTENT_W = RIGHT_W - 32

make("TextLabel", {
    Name = "SettingsTitle",
    Size = UDim2.fromOffset(200, 22),
    Position = UDim2.fromOffset(16, 14),
    BackgroundTransparency = 1,
    Font = F.heading,
    Text = "SETTINGS",
    TextSize = 13,
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 41,
    Parent = Settings,
})

local BackBtn = make("TextButton", {
    Name = "Back",
    Size = UDim2.fromOffset(60, 24),
    Position = UDim2.new(1, -76, 0, 13),
    BackgroundColor3 = Color3.fromRGB(10, 32, 54),
    BackgroundTransparency = 0.4,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Font = F.body,
    Text = "กลับ",
    TextSize = 11,
    TextColor3 = Th.soft,
    ZIndex = 42,
    Parent = Settings,
})
corner(BackBtn, 8)
stroke(BackBtn, Th.accent, 1, 0.7)

local function label(y, txt)
    return make("TextLabel", {
        Size = UDim2.fromOffset(CONTENT_W, 16),
        Position = UDim2.fromOffset(16, y),
        BackgroundTransparency = 1,
        Font = F.regular,
        Text = txt,
        TextSize = 10,
        TextColor3 = COLORS.dim,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 41,
        Parent = Settings,
    })
end

-- แถว 1 · ขนาดหน้าต่าง
label(48, "ขนาดหน้าต่าง  ·  ลากมุมขวาล่างของหน้าต่างก็ได้")

local SizeMinus = make("TextButton", {
    Name = "SizeMinus",
    Size = UDim2.fromOffset(46, 30),
    Position = UDim2.fromOffset(16, 68),
    BackgroundColor3 = Color3.fromRGB(12, 40, 68),
    BackgroundTransparency = 0.3,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Font = F.heading,
    Text = "−",
    TextSize = 16,
    TextColor3 = Color3.fromRGB(255, 255, 255),
    ZIndex = 42,
    Parent = Settings,
})
corner(SizeMinus, 9)
stroke(SizeMinus, Th.accent, 1, 0.6)

local SizeLabel = make("TextButton", {
    Name = "SizeValue",
    Size = UDim2.fromOffset(150, 30),
    Position = UDim2.fromOffset(70, 68),
    BackgroundColor3 = Color3.fromRGB(8, 28, 48),
    BackgroundTransparency = 0.5,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Font = F.body,
    Text = "อัตโนมัติ",
    TextSize = 11,
    TextColor3 = Th.soft,
    ZIndex = 42,
    Parent = Settings,
})
corner(SizeLabel, 9)

local SizePlus = make("TextButton", {
    Name = "SizePlus",
    Size = UDim2.fromOffset(46, 30),
    Position = UDim2.fromOffset(228, 68),
    BackgroundColor3 = Color3.fromRGB(12, 40, 68),
    BackgroundTransparency = 0.3,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Font = F.heading,
    Text = "+",
    TextSize = 16,
    TextColor3 = Color3.fromRGB(255, 255, 255),
    ZIndex = 42,
    Parent = Settings,
})
corner(SizePlus, 9)
stroke(SizePlus, Th.accent, 1, 0.6)

local SizeAuto = make("TextButton", {
    Name = "SizeAuto",
    Size = UDim2.fromOffset(92, 30),
    Position = UDim2.fromOffset(282, 68),
    BackgroundColor3 = Color3.fromRGB(12, 40, 68),
    BackgroundTransparency = 0.3,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Font = F.body,
    Text = "พอดีจอ",
    TextSize = 11,
    TextColor3 = Color3.fromRGB(255, 255, 255),
    ZIndex = 42,
    Parent = Settings,
})
corner(SizeAuto, 9)
stroke(SizeAuto, Th.accent, 1, 0.6)

-- แถว 2 · ป้ายเครดิตติดจอ
label(110, "ป้ายเครดิตติดมุมจอ (เห็นตลอดเวลา)")

local MarkToggle = make("TextButton", {
    Name = "MarkToggle",
    Size = UDim2.fromOffset(56, 28),
    Position = UDim2.fromOffset(16, 128),
    BackgroundColor3 = Color3.fromRGB(12, 40, 68),
    BackgroundTransparency = 0.2,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Text = "",
    ZIndex = 42,
    Parent = Settings,
})
corner(MarkToggle, 14)
stroke(MarkToggle, Th.accent, 1, 0.5)

local MarkKnob = make("Frame", {
    Name = "Knob",
    Size = UDim2.fromOffset(22, 22),
    Position = UDim2.fromOffset(3, 3),
    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    BorderSizePixel = 0,
    ZIndex = 43,
    Parent = MarkToggle,
})
corner(MarkKnob, 11)

local function refreshToggle()
    local on = state.watermark
    tween(MarkKnob, 0.16, { Position = UDim2.fromOffset(on and 31 or 3, 3) })
    MarkToggle.BackgroundColor3 = on and Th.accent or Color3.fromRGB(30, 44, 60)
end

MarkToggle.MouseButton1Click:Connect(function()
    setMarkEnabled(not state.watermark)
    refreshToggle()
end)

local applyTheme

-- แถว 3 · ธีม
label(170, "ธีมสี")

local ThemeChips = {}
local function refreshChips()
    for id, chip in pairs(ThemeChips) do
        local sel = (state.theme == id)
        chip.BackgroundTransparency = sel and 0.05 or 0.5
        local s = chip:FindFirstChild("S")
        if s then s.Transparency = sel and 0 or 0.8 end
    end
end

local chipX = 16
for _, id in ipairs({ "ice", "night", "sunset", "toxic" }) do
    local t = THEMES[id]
    local chip = make("TextButton", {
        Name = "Chip_" .. id,
        Size = UDim2.fromOffset(118, 32),
        Position = UDim2.fromOffset(chipX, 190),
        BackgroundColor3 = t.bg2,
        BackgroundTransparency = 0.5,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Font = F.body,
        Text = t.name,
        TextSize = 10,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        ZIndex = 42,
        Parent = Settings,
    })
    corner(chip, 9)
    local s = stroke(chip, t.accent, 1.4, 0.8)
    s.Name = "S"
    ThemeChips[id] = chip
    chip.MouseButton1Click:Connect(function()
        applyTheme(id)
        refreshChips()
    end)
    chipX = chipX + 126
end

-- แถว 4 · โลโก้
label(236, "โลโก้  ·  วาง rbxassetid:// ของรูป 钦  (เว้นว่าง = วาดเอง)")

local LogoBox = make("TextBox", {
    Name = "LogoBox",
    Size = UDim2.fromOffset(300, 32),
    Position = UDim2.fromOffset(16, 256),
    BackgroundColor3 = Color3.fromRGB(6, 20, 36),
    BackgroundTransparency = 0.2,
    BorderSizePixel = 0,
    ClearTextOnFocus = false,
    Font = F.regular,
    PlaceholderText = "rbxassetid://1234567890",
    PlaceholderColor3 = Color3.fromRGB(120, 160, 190),
    Text = CONFIG.Logo.Image,
    TextSize = 11,
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 42,
    Parent = Settings,
})
corner(LogoBox, 9)
stroke(LogoBox, Th.accent, 1, 0.7)
make("UIPadding", { PaddingLeft = UDim.new(0, 10), Parent = LogoBox })

local LogoApply = make("TextButton", {
    Name = "LogoApply",
    Size = UDim2.fromOffset(88, 32),
    Position = UDim2.fromOffset(324, 256),
    BackgroundColor3 = Th.accent,
    BackgroundTransparency = 0.15,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Font = F.heading,
    Text = "ใช้รูป",
    TextSize = 11,
    TextColor3 = Color3.fromRGB(4, 16, 28),
    ZIndex = 42,
    Parent = Settings,
})
corner(LogoApply, 9)

local LogoClear = make("TextButton", {
    Name = "LogoClear",
    Size = UDim2.fromOffset(88, 32),
    Position = UDim2.fromOffset(420, 256),
    BackgroundColor3 = Color3.fromRGB(12, 40, 68),
    BackgroundTransparency = 0.3,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Font = F.body,
    Text = "วาดเอง",
    TextSize = 11,
    TextColor3 = Color3.fromRGB(255, 255, 255),
    ZIndex = 42,
    Parent = Settings,
})
corner(LogoClear, 9)
stroke(LogoClear, Th.accent, 1, 0.7)

local SettingsHint = make("TextLabel", {
    Name = "Hint",
    Size = UDim2.new(1, -32, 0, 56),
    Position = UDim2.fromOffset(16, 300),
    BackgroundTransparency = 1,
    Font = F.regular,
    Text = "อัปโหลดรูปก่อน: Create → Upload (Image/Decal) → ก๊อปเลข Asset ID\nปุ่มลัดเปิด/ปิด: RightShift   ·   คลิกที่ปุ่ม 钦 มุมขวาบนก็ได้",
    TextSize = 10,
    TextColor3 = COLORS.dim,
    TextTransparency = 0.2,
    TextWrapped = true,
    TextYAlignment = Enum.TextYAlignment.Top,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 41,
    Parent = Settings,
})

LogoApply.MouseButton1Click:Connect(function()
    local v = (LogoBox.Text or ""):gsub("%s", "")
    if v == "" then
        notify("ยังไม่ได้ใส่ Asset ID")
        return
    end
    if not v:match("^rbxassetid://%d+$") and not v:match("^%d+$") then
        notify("รูปแบบไม่ถูก: rbxassetid://<เลข>")
        return
    end
    if v:match("^%d+$") then v = "rbxassetid://" .. v end
    applyLogo(v)
    notify("ใช้โลโก้ใหม่แล้ว")
end)

LogoClear.MouseButton1Click:Connect(function()
    LogoBox.Text = ""
    applyLogo("")
    notify("กลับไปใช้ตัวอักษร 钦")
end)

-- ═══════════════════ THEME APPLY ═══════════════════
local function refreshNonThemeText()
    MarkText.Text = CONFIG.Watermark.Text .. "  ·  " .. CONFIG.Watermark.Handle
end

function applyTheme(id)
    local t = THEMES[id] or THEMES.ice
    state.theme = THEMES[id] and id or "ice"
    Th = t

    BackdropGrad.Color = ColorSequence.new(t.bg2, t.bg1)
    WindowStroke.Color = t.accent
    MarkStroke.Color = t.accent
    LauncherStroke.Color = t.accent
    PlateStroke.Color = t.soft
    GlyphStroke.Color = Color3.fromRGB(255, 255, 255)
    Divider1.BackgroundColor3 = t.accent
    Divider2.BackgroundColor3 = t.accent
    Dot.BackgroundColor3 = t.soft
    GlyphGlow.TextColor3 = t.soft
    Halo.BackgroundColor3 = t.accent
    MarkGlyph.TextColor3 = Color3.fromRGB(255, 255, 255)
    MarkText.TextColor3 = t.soft
    VersionBadge.TextColor3 = t.soft
    HeaderSub.TextColor3 = t.soft
    TeamLabel.TextColor3 = t.soft
    LinksLabel.TextColor3 = t.soft
    SizeLabel.TextColor3 = t.soft

    local g = gradientOf(Glyph)
    if g then g.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), t.soft) end
    local w = gradientOf(WordBottom)
    if w then w.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), t.accent) end
    local b = gradientOf(Mark)
    if b then b.Color = ColorSequence.new(t.bg1, t.bg2) end

    for _, child in ipairs(Backdrop:GetChildren()) do
        if child:IsA("UIGradient") then child.Color = ColorSequence.new(t.bg2, t.bg1) end
    end

    persist()
end

-- ═══════════════════ SCALING (พอดีจอ) ═══════════════════
local MathMin = math.min
local MathMax = math.max
local clampFn = math.clamp or function(v, a, b) return MathMax(a, MathMin(b, v)) end

local function viewport()
    local ok, vp = pcall(function() return Gui.AbsoluteSize end)
    if ok and vp and vp.X > 10 and vp.Y > 10 then return vp end
    return Vector2.new(1280, 720)
end

local function fitScale()
    local vp = viewport()
    local sx = (vp.X * CONFIG.FillX) / CONFIG.BaseW
    local sy = (vp.Y * CONFIG.FillY) / CONFIG.BaseH
    return MathMin(MathMin(sx, sy), CONFIG.MaxScaleCap)
end

local function applyScale(s, animate)
    local top = fitScale()
    local bottom = MathMin(CONFIG.MinScale, top)
    local target = clampFn(s, bottom, top)
    if animate then
        tween(scaler, 0.16, { Scale = target })
    else
        scaler.Scale = target
    end
    local pct = MathMax(1, math.floor(target / MathMax(top, 0.0001) * 100 + 0.5))
    if state.windowScale == nil then
        SizeLabel.Text = "อัตโนมัติ · " .. pct .. "%"
    else
        SizeLabel.Text = pct .. "% ของจอ"
    end
end

local function refreshScale(animate)
    if state.windowScale == nil then
        applyScale(fitScale(), animate)
    else
        applyScale(state.windowScale, animate)
    end
end

local function nudgeScale(dir)
    local cur = scaler.Scale
    local step = MathMax(0.06, cur * 0.1)
    state.windowScale = clampFn(cur + dir * step, CONFIG.MinScale, fitScale())
    refreshScale(true)
    persist()
end

SizeMinus.MouseButton1Click:Connect(function() nudgeScale(-1) end)
SizePlus.MouseButton1Click:Connect(function() nudgeScale(1) end)
SizeAuto.MouseButton1Click:Connect(function()
    state.windowScale = nil
    refreshScale(true)
    persist()
    notify("ขนาดพอดีจอแล้ว")
end)
SizeLabel.MouseButton1Click:Connect(function()
    state.windowScale = nil
    refreshScale(true)
    notify("ขนาดพอดีจอแล้ว")
end)

-- ═══════════════════ แสดง/ซ่อน Settings ═══════════════════
local function showSettings(on)
    SettingsOpen = on and true or false
    if on then
        Settings.Visible = true
        tween(Settings, 0.24, { Position = UDim2.fromOffset(RIGHT_X, BODY_Y) })
    else
        tween(Settings, 0.2, { Position = UDim2.fromOffset(RIGHT_X + RIGHT_W + 40, BODY_Y) })
        task.delay(0.2, function()
            if not SettingsOpen then Settings.Visible = false end
        end)
    end
end

GearBtn.MouseButton1Click:Connect(function() showSettings(not SettingsOpen) end)
BackBtn.MouseButton1Click:Connect(function() showSettings(false) end)

-- ═══════════════════ ลากหน้าต่าง ═══════════════════
local dragging = false
local dragStartPos, dragStartInput

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStartPos = Window.Position
        dragStartInput = input.Position
    end
end)

Header.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if not dragging then return end
    if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then return end
    local s = MathMax(scaler.Scale, 0.05)
    local delta = (input.Position - dragStartInput) / s
    Window.Position = UDim2.new(
        dragStartPos.X.Scale, dragStartPos.X.Offset + delta.X,
        dragStartPos.Y.Scale, dragStartPos.Y.Offset + delta.Y
    )
end)

-- ═══════════════════ จุดลากย่อ/ขยาย (มุมขวาล่าง) ═══════════════════
local ResizeHandle = make("Frame", {
    Name = "ResizeHandle",
    Size = UDim2.fromOffset(30, 30),
    Position = UDim2.new(1, -6, 1, -6),
    AnchorPoint = Vector2.new(1, 1),
    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ZIndex = 60,
    Parent = Window,
})
corner(ResizeHandle, 8)

for i = 1, 3 do
    local line = make("Frame", {
        Name = "Grip" .. i,
        Size = UDim2.fromOffset(9, 1.5),
        Position = UDim2.new(1, -4 - i * 5, 1, -4 - i * 5),
        AnchorPoint = Vector2.new(1, 1),
        BackgroundColor3 = Th.soft,
        BackgroundTransparency = 0.35,
        BorderSizePixel = 0,
        ZIndex = 61,
        Parent = ResizeHandle,
    })
    line.Rotation = -45
end

local resizing, resizeStartInput, resizeStartPx = false, nil, 0

ResizeHandle.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        resizing = true
        resizeStartInput = input.Position
        resizeStartPx = CONFIG.BaseW * scaler.Scale
    end
end)

ResizeHandle.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        if resizing then
            resizing = false
            persist()
        end
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if not resizing then return end
    if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then return end
    local dx = (input.Position.X - resizeStartInput.X) * 2 -- ขยายจากกึ่งกลาง = คูณสอง
    local wantPx = resizeStartPx + dx
    local s = wantPx / CONFIG.BaseW
    local top = fitScale()
    s = clampFn(s, MathMin(CONFIG.MinScale, top), top)
    scaler.Scale = s
    state.windowScale = s
    SizeLabel.Text = MathMax(1, math.floor(s / MathMax(top, 0.0001) * 100 + 0.5)) .. "% ของจอ"
end)

-- ═══════════════════ เปิด / ปิด ═══════════════════
local function openWindow()
    if state.visible and Window.Visible then return end
    state.visible = true
    Window.Visible = true
    showSettings(false)
    refreshScale(false)
    local target = scaler.Scale
    scaler.Scale = target * 0.92
    tween(scaler, 0.22, { Scale = target })
end

local function closeWindow()
    if not Window.Visible then
        state.visible = false
        return
    end
    state.visible = false
    showSettings(false)
    local target = scaler.Scale
    tween(scaler, 0.16, { Scale = target * 0.94 })
    task.delay(0.16, function()
        if not state.visible then Window.Visible = false end
        scaler.Scale = target
    end)
end

local function toggleWindow()
    if Window.Visible then closeWindow() else openWindow() end
end

CloseBtn.MouseButton1Click:Connect(closeWindow)
Launcher.MouseButton1Click:Connect(toggleWindow)
Launcher.MouseEnter:Connect(function() tween(Launcher, 0.15, { BackgroundTransparency = 0 }) end)
Launcher.MouseLeave:Connect(function() tween(Launcher, 0.18, { BackgroundTransparency = 0.1 }) end)

-- ═══════════════════ คีย์ลัด ═══════════════════
pcall(function()
    UserInputService.InputBegan:Connect(function(input, gp)
        if gp then return end
        if input.KeyCode == CONFIG.Keybind then toggleWindow() end
        if input.KeyCode == Enum.KeyCode.Escape and Window.Visible then closeWindow() end
    end)
end)

-- ปรับสเกลใหม่เมื่อจอเปลี่ยนขนาด (หมุนจอ/ย่อหน้าต่างเกม)
pcall(function()
    Gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
        if Window.Visible then refreshScale(false) end
    end)
end)

-- ═══════════════════ PUBLIC API ═══════════════════
local ChinHub = {}
ChinHub.Gui = Gui
ChinHub.Window = Window

function ChinHub:Open() openWindow() end
function ChinHub:Close() closeWindow() end
function ChinHub:Toggle() toggleWindow() end
function ChinHub:IsOpen() return Window.Visible end

function ChinHub:SetCredits(list)
    if type(list) ~= "table" then return end
    state.credits = list
    buildRows()
end

function ChinHub:SetSocial(list)
    if type(list) ~= "table" then return end
    state.social = list
    buildLinks()
end

function ChinHub:SetLogo(asset) applyLogo(asset) end
function ChinHub:SetTheme(id) applyTheme(id); refreshChips() end
function ChinHub:SetWatermark(on) setMarkEnabled(on); refreshToggle() end
function ChinHub:SetScale(s)
    state.windowScale = s
    refreshScale(true)
end
function ChinHub:ResetScale()
    state.windowScale = nil
    refreshScale(true)
end
function ChinHub:Notify(txt) notify(tostring(txt)) end

function ChinHub:Destroy()
    pcall(function() Gui:Destroy() end)
end

-- ═══════════════════ INIT ═══════════════════
if type(state.logo) == "string" and state.logo ~= "" then
    CONFIG.Logo.Image = state.logo
end

buildRows()
buildLinks()
refreshChips()
refreshToggle()
applyTheme(state.theme)
applyLogo(CONFIG.Logo.Image)
setMarkEnabled(state.watermark)
refreshNonThemeText()

task.defer(function()
    refreshScale(false)
    if CONFIG.AutoOpen then
        task.delay(0.25, function()
            if not state.visible then openWindow() end
        end)
    end
end)

-- ยืนยันสถานะให้คนเรียกใช้เห็น
notify("CHIN HUB " .. CONFIG.Version .. " พร้อมใช้")

return ChinHub
