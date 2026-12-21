--[[
    ╔══════════════════════════════════════════════════════════════╗
    ║   CHIN HUB · 钦   —   CREDITS UI                             ║
    ║   ธีม: ฟ้าน้ำแข็ง (Ice Blue) · เวอร์ชัน v1.2.0                ║
    ╚══════════════════════════════════════════════════════════════╝

    อัปเดต v1.2.0
      • หัวเครดิตเปลี่ยนจากตัวอักษร → รูป 钦 แก้ว 3D ของคุณ
        ใส่ Asset ID ที่ CONFIG.Logo.Image (ถ้าไม่ใส่ จะถอยไปใช้ตัวอักษรให้)
      • เปลี่ยนฟ้อนทั้ง UI: Montserrat Black / Bold / Medium
        ฟ้อนไทยยังใช้ Gotham ที่อ่านชัด ปรับขนาด+ระยะห่างให้ดูสะอาดขึ้น
      • หัวหน้าต่างจัดเรียงอัตโนมัติ ชื่อกับป้ายเวอร์ชันไม่ทับกันแล้ว

    ── วิธีใส่โลโก้ (ทำครั้งเดียว) ────────────────────────────────
        1) Create → Upload / Decals → อัปโหลด chin_logo_tile_1024.png
           (ตัวนี้พื้นหลังกรมท่ามาแล้ว ไม่ต้องกลัวเป็นดำ)
        2) ก๊อป Asset ID (ตัวเลขล้วน)
        3) ใส่ที่ CONFIG.Logo.Image = "rbxassetid://<เลขนั้น>"
        ถ้ายังไม่ใส่ ระบบจะใช้ตัวอักษร 钦 แทน (ไม่พัง)

    อัปเดต v1.1.0
      • ลิงก์ DEV กดได้ — @shinnx4 (บัญชี) / t.me/shinnx44 (กลุ่ม)
        กดแล้วคัดลอกลิงก์ลงคลิปบอร์ด มีข้อความยืนยันขึ้นให้เห็น
      • ย่อเครดิตหัวใหญ่ (钦 / CHIN HUB) ให้เล็กลง ไม่กินพื้นที่ครึ่งจอ
      • เพิ่มป้ายเครดิตเล็กติดมุมจอ "เห็นตลอดเวลา"
        แม้ปิดหน้าต่างเครดิตก็ยังอยู่ (เปิด/ปิดได้ใน Settings)

    ── วิธีใช้ ────────────────────────────────────────────────────
        local Credits = loadstring(game:HttpGet("<ลิงก์ไฟล์นี้>"))()
        Credits:Open()

        -- เปลี่ยนรายชื่อเครดิต
        Credits:SetCredits({
            { role = "OWNER",  name = "Chin" },
            { role = "SCRIPT", name = "..." },
        })

        -- เปลี่ยนลิงก์ DEV
        Credits:SetSocial({
            { kind = "DEV ACCOUNT", label = "@shinnx4",    url = "https://t.me/shinnx4" },
            { kind = "DEV GROUP",   label = "t.me/shinnx44", url = "https://t.me/shinnx44" },
        })

        -- ป้ายเครดิตติดจอ เปิด/ปิด
        Credits:SetWatermark(true)

    ── เรื่องรูปพื้นหลัง (สำคัญ) ──────────────────────────────────
        Roblox ใช้ไฟล์ในเครื่องตรง ๆ ไม่ได้ ต้องอัปโหลดรูปขึ้นก่อน:
        1) ไปที่ Create → Decals (หรือ Assets → Upload) แล้วอัปรูป .jpg/.png
        2) ก๊อป Asset ID (ตัวเลขล้วน)
        3) เอาไปใส่ใน CONFIG.Backgrounds ด้านล่าง เช่น
              image = "rbxassetid://1234567890"
        ถ้ายังไม่ใส่ ID ระบบจะถอยไปใช้พื้นหลังไล่สีฟ้าให้เอง (ไม่พัง)
    ───────────────────────────────────────────────────────────────
]]

local TweenService      = game:GetService("TweenService")
local UserInputService  = game:GetService("UserInputService")
local HttpService       = game:GetService("HttpService")
local Players           = game:GetService("Players")

-- ═══════════════════════════════════════════════════════════════
--  CONFIG
-- ═══════════════════════════════════════════════════════════════
local CONFIG = {
    Glyph       = "钦",                    -- ตัวอักษรสำรอง (ใช้เมื่อยังไม่ใส่รูปโลโก้)
    BrandTop    = "CHIN",
    BrandBottom = "HUB",
    Tagline     = "C H I N   H U B",
    Edition     = "— 001 —",
    Title       = "CREDITS",
    Version     = "v1.2.0",
    Footer      = "CHIN HUB • ALL RIGHTS RESERVED",

    -- ── โลโก้หัวเครดิต (รูป 钦 แก้ว 3D) ─────────────────────────
    -- อัปโหลด chin_logo_tile_1024.png ขึ้น Roblox แล้วเอา Asset ID มาใส่
    -- ยังไม่ใส่ = ใช้ตัวอักษร CONFIG.Glyph แทนอัตโนมัติ (ไม่พัง)
    Logo = {
        Image     = "",                    -- เช่น "rbxassetid://1234567890"
        ScaleType = "Fit",                 -- "Fit" (เห็นเต็ม) / "Crop" (เต็มกรอบ)
        Padding   = 6,                     -- ระยะขอบในกรอบ (px)
        UseInMark = true,                  -- ใช้รูปเดียวกันในป้ายเล็กมุมจอด้วย
    },

    -- ── ฟ้อนทั้ง UI (เปลี่ยนชื่อฟ้อนตรงนี้ได้เลย) ────────────────
    -- ถ้าชื่อไหน Roblox ไม่มี ระบบจะถอยไปใช้ Gotham ให้เอง
    Fonts = {
        display = "MontserratBlack",       -- หัวใหญ่ / ตัวเลขเด่น
        heading = "MontserratBold",        -- หัวข้อการ์ด
        body    = "MontserratMedium",      -- ข้อความทั่วไป
        regular = "Montserrat",            -- ข้อความบาง
        thai    = "GothamMedium",          -- ข้อความไทย (อ่านชัด)
        thaiBold= "GothamBold",            -- ข้อความไทยตัวหนา
    },

    -- ป้ายเครดิตเล็กติดมุมจอ (เห็นตลอดเวลา)
    Watermark = {
        Enabled   = true,
        Glyph     = "钦",
        Text      = "CHIN HUB",
        Handle    = "@shinnx4",
        -- มุมที่จะวาง: "bottomright" / "bottomleft" / "topright" / "topleft"
        Corner    = "bottomright",
        Opacity   = 0.42,                  -- 0 = โปร่งใสสุด, 1 = ทึบสุด
    },

    -- ไม่สลับออโต้ / ไม่มี loop หมุนรูป — เลือกได้จาก Settings เท่านั้น
    AutoRotateBackdrop = false,

    -- ใส่ rbxassetid ของรูปที่อัปโหลดแล้วตรงนี้
    Backgrounds = {
        { id = "ice_blue",    name = "ICE BLUE",    image = "" },   -- ฟ้าน้ำแข็ง
        { id = "bubble_blue", name = "BUBBLE",      image = "" },   -- ฟ้าฟองแก้ว
        { id = "black_type",  name = "BLACK TYPE",  image = "" },   -- ฟ้าดำตัวหนา
        { id = "pink_sunset", name = "SUNSET",      image = "" },   -- ชมพูพระอาทิตย์ตก
    },
    DefaultBackground = "ice_blue",

    Colors = {
        text       = Color3.fromRGB(238, 249, 255),
        textDim    = Color3.fromRGB(146, 188, 220),
        accent     = Color3.fromRGB(64, 182, 255),
        accentSoft = Color3.fromRGB(158, 230, 255),
        panel      = Color3.fromRGB(8, 24, 44),
        panel2     = Color3.fromRGB(13, 42, 72),
        stroke     = Color3.fromRGB(92, 198, 255),
    },
}

local CREDITS = {
    { role = "OWNER",       name = "Chin" },
    { role = "DEVELOPER",   name = "Chin Hub Team" },
    { role = "UI / DESIGN", name = "Chin Hub Studio" },
    { role = "SCRIPT",      name = "flowauth" },
    { role = "COMMUNITY",   name = "Members" },
}

-- ลิงก์ DEV (กดได้)
local SOCIAL = {
    { kind = "DEV ACCOUNT", label = "@shinnx4",     url = "https://t.me/shinnx4" },
    { kind = "DEV GROUP",   label = "t.me/shinnx44", url = "https://t.me/shinnx44" },
}

local C = CONFIG.Colors
local SAVE_FILE = "chinhub_credits.json"

-- ═══════════════════════════════════════════════════════════════
--  HELPERS
-- ═══════════════════════════════════════════════════════════════
local function make(class, props)
    local o = Instance.new(class)
    for k, v in pairs(props or {}) do
        o[k] = v
    end
    return o
end

local function tween(o, time, props, style, dir)
    local t = TweenService:Create(o, TweenInfo.new(
        time or 0.25,
        style or Enum.EasingStyle.Quint,
        dir or Enum.EasingDirection.Out
    ), props)
    t:Play()
    return t
end

local function corner(parent, r)
    return make("UICorner", { CornerRadius = UDim.new(0, r or 12), Parent = parent })
end

local function stroke(parent, col, th, trans)
    return make("UIStroke", {
        Color = col or C.stroke,
        Thickness = th or 1,
        Transparency = trans or 0.55,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Parent = parent,
    })
end

local function grad(parent, seq, rot)
    return make("UIGradient", {
        Color = seq,
        Rotation = rot or 90,
        Parent = parent,
    })
end

-- ═══════════════════════════════════════════════════════════════
--  FONT (เลือกฟ้อนจาก CONFIG.Fonts + ถอยไปใช้ Gotham ถ้าไม่มี)
-- ═══════════════════════════════════════════════════════════════
local FALLBACK_FONT = {
    display  = "GothamBlack",
    heading  = "GothamBold",
    body     = "GothamMedium",
    regular  = "Gotham",
    thai     = "GothamMedium",
    thaiBold = "GothamBold",
}

local function resolveFont(name, fallbackName)
    if type(name) == "string" and name ~= "" then
        local ok, f = pcall(function() return Enum.Font[name] end)
        if ok and f then return f end
    end
    local ok2, f2 = pcall(function() return Enum.Font[fallbackName] end)
    if ok2 and f2 then return f2 end
    return Enum.Font.Gotham
end

local F = {}
for key, fallbackName in pairs(FALLBACK_FONT) do
    F[key] = resolveFont(CONFIG.Fonts and CONFIG.Fonts[key], fallbackName)
end

local function saveState(tbl)
    if not writefile then return end
    pcall(function()
        writefile(SAVE_FILE, HttpService:JSONEncode(tbl))
    end)
end

local function loadState()
    if not (isfile and readfile) then return nil end
    local ok, raw = pcall(function()
        if isfile(SAVE_FILE) then return readfile(SAVE_FILE) end
    end)
    if not ok or not raw or raw == "" then return nil end
    local ok2, data = pcall(function() return HttpService:JSONDecode(raw) end)
    return ok2 and data or nil
end

-- คัดลอกลิงก์ (รองรับทั้ง executor ที่มี setclipboard / toclipboard)
local function copyText(txt)
    if type(setclipboard) == "function" then
        local ok = pcall(setclipboard, txt)
        if ok then return true end
    end
    if type(toclipboard) == "function" then
        local ok = pcall(toclipboard, txt)
        if ok then return true end
    end
    return false
end

-- ═══════════════════════════════════════════════════════════════
--  ROOT
-- ═══════════════════════════════════════════════════════════════
local ChinHub = {}
ChinHub.Config = CONFIG
ChinHub.Version = CONFIG.Version

local saved = loadState()
local state = {
    background = (saved and saved.background) or CONFIG.DefaultBackground,
    watermark  = (saved and saved.watermark ~= nil) and saved.watermark or CONFIG.Watermark.Enabled,
    visible    = false,
    credits    = CREDITS,
    social     = SOCIAL,
}

local Gui = make("ScreenGui", {
    Name = "ChinHub_Credits",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    DisplayOrder = 999,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
})

local parented = pcall(function()
    local core = gethui and gethui() or game:GetService("CoreGui")
    Gui.Parent = core
end)
if not parented then
    Gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
end

local scaler = make("UIScale", { Scale = 1, Parent = Gui })

-- ═══════════════════════════════════════════════════════════════
--  TOAST (ข้อความยืนยันเวลากดลิงก์)
-- ═══════════════════════════════════════════════════════════════
local Toast, ToastLabel, ToastText
Toast = make("Frame", {
    Name = "Toast",
    Size = UDim2.fromOffset(320, 38),
    Position = UDim2.new(0.5, 0, 0, 22),
    AnchorPoint = Vector2.new(0.5, 0),
    BackgroundColor3 = Color3.fromRGB(8, 30, 52),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    Visible = false,
    ZIndex = 300,
    Parent = Gui,
})
corner(Toast, 11)
local ToastStroke = stroke(Toast, C.accent, 1.2, 1)

local ToastDot = make("Frame", {
    Size = UDim2.fromOffset(6, 6),
    Position = UDim2.new(0, 14, 0.5, 0),
    AnchorPoint = Vector2.new(0, 0.5),
    BackgroundColor3 = C.accentSoft,
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ZIndex = 301,
    Parent = Toast,
})
corner(ToastDot, 99)

ToastLabel = make("TextLabel", {
    Size = UDim2.new(1, -40, 1, 0),
    Position = UDim2.new(0, 28, 0, 0),
    BackgroundTransparency = 1,
    Font = F.thai,
    Text = "",
    TextSize = 11,
    TextColor3 = C.text,
    TextTransparency = 1,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextTruncate = Enum.TextTruncate.AtEnd,
    ZIndex = 301,
    Parent = Toast,
})

local toastToken = 0
local function notify(txt)
    toastToken = toastToken + 1
    local my = toastToken
    ToastText = txt
    ToastLabel.Text = txt
    Toast.Size = UDim2.fromOffset(math.clamp(#txt * 6 + 58, 200, 520), 38)
    Toast.Visible = true
    Toast.BackgroundTransparency = 0.08
    ToastStroke.Transparency = 0.45
    ToastDot.BackgroundTransparency = 0
    ToastLabel.TextTransparency = 0
    task.delay(2.2, function()
        if my ~= toastToken then return end
        tween(Toast, 0.28, { BackgroundTransparency = 1 })
        tween(ToastStroke, 0.28, { Transparency = 1 })
        tween(ToastDot, 0.28, { BackgroundTransparency = 1 })
        local t = tween(ToastLabel, 0.28, { TextTransparency = 1 })
        t.Completed:Once(function()
            if my == toastToken then Toast.Visible = false end
        end)
    end)
end

-- ═══════════════════════════════════════════════════════════════
--  ป้ายเครดิตเล็กติดจอ (เห็นตลอดเวลา)
-- ═══════════════════════════════════════════════════════════════
local Mark = make("Frame", {
    Name = "ChinHub_Watermark",
    Size = UDim2.fromOffset(178, 26),
    BackgroundColor3 = Color3.fromRGB(6, 20, 36),
    BackgroundTransparency = 0.28,
    BorderSizePixel = 0,
    Active = false,        -- ไม่บล็อกการคลิกของผู้เล่น
    ZIndex = 60,
    Parent = Gui,
})
corner(Mark, 8)
local MarkStroke = stroke(Mark, C.accent, 1, 0.55)

local MarkGlyph = make("TextLabel", {
    Size = UDim2.fromOffset(20, 26),
    Position = UDim2.new(0, 8, 0, 0),
    BackgroundTransparency = 1,
    Font = F.display,
    Text = CONFIG.Watermark.Glyph,
    TextSize = 13,
    TextColor3 = C.accentSoft,
    ZIndex = 61,
    Parent = Mark,
})

-- โลโก้เล็กในป้ายติดจอ (ใช้รูปเดียวกัน ถ้าใส่ Asset ID แล้ว)
local MarkLogo = make("ImageLabel", {
    Name = "MarkLogo",
    Size = UDim2.fromOffset(18, 18),
    Position = UDim2.new(0, 8, 0.5, 0),
    AnchorPoint = Vector2.new(0, 0.5),
    BackgroundTransparency = 1,
    Image = "",
    ScaleType = Enum.ScaleType.Fit,
    Visible = false,
    ZIndex = 61,
    Parent = Mark,
})

local MarkTextLabel = make("TextLabel", {
    Size = UDim2.new(1, -34, 1, 0),
    Position = UDim2.new(0, 26, 0, 0),
    BackgroundTransparency = 1,
    Font = F.heading,
    Text = CONFIG.Watermark.Text .. "  ·  " .. CONFIG.Watermark.Handle,
    TextSize = 9,
    TextColor3 = C.text,
    TextTransparency = 0.2,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextTruncate = Enum.TextTruncate.AtEnd,
    ZIndex = 61,
    Parent = Mark,
})

local function placeMark()
    local cfg = CONFIG.Watermark
    local cornerName = cfg.Corner or "bottomright"
    if cornerName == "bottomleft" then
        Mark.AnchorPoint = Vector2.new(0, 1)
        Mark.Position = UDim2.new(0, 16, 1, -12)
    elseif cornerName == "topright" then
        Mark.AnchorPoint = Vector2.new(1, 0)
        Mark.Position = UDim2.new(1, -16, 0, 12)
    elseif cornerName == "topleft" then
        Mark.AnchorPoint = Vector2.new(0, 0)
        Mark.Position = UDim2.new(0, 16, 0, 12)
    else
        Mark.AnchorPoint = Vector2.new(1, 1)
        Mark.Position = UDim2.new(1, -16, 1, -12)
    end
end
placeMark()

local function setMarkEnabled(on)
    state.watermark = on and true or false
    Mark.Visible = state.watermark
    saveState({ background = state.background, watermark = state.watermark })
end
Mark.Visible = state.watermark
Mark.BackgroundTransparency = 1 - (CONFIG.Watermark.Opacity or 0.42)
MarkStroke.Transparency = 0.55

-- ═══════════════════════════════════════════════════════════════
--  หน้าต่างหลัก (CanvasGroup เพื่อ fade ทั้งก้อน)
-- ═══════════════════════════════════════════════════════════════
local okCanvas = pcall(function()
    local probe = Instance.new("CanvasGroup")
    probe:Destroy()
    return true
end)

local Window = make(okCanvas and "CanvasGroup" or "Frame", {
    Name = "Window",
    Size = UDim2.fromOffset(980, 566),
    Position = UDim2.fromScale(0.5, 0.5),
    AnchorPoint = Vector2.new(0.5, 0.5),
    BackgroundColor3 = C.panel,
    BackgroundTransparency = 0,
    BorderSizePixel = 0,
    ClipsDescendants = true,
    Visible = false,
    Parent = Gui,
})
corner(Window, 22)
stroke(Window, C.stroke, 1.4, 0.45)

-- เงาเรืองแสงด้านนอก
local Glow = make("Frame", {
    Name = "Glow",
    Size = UDim2.new(1, 26, 1, 26),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    AnchorPoint = Vector2.new(0.5, 0.5),
    BackgroundColor3 = C.accent,
    BackgroundTransparency = 0.9,
    BorderSizePixel = 0,
    ZIndex = 0,
    Parent = Gui,
})
corner(Glow, 32)

-- ── เลเยอร์พื้นหลัง (รูป) ───────────────────────────────────────
local Backdrop = make("ImageLabel", {
    Name = "Backdrop",
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    Image = "",
    ImageTransparency = 1,
    ScaleType = Enum.ScaleType.Crop,
    ZIndex = 1,
    Parent = Window,
})

-- ไล่เงาทับให้ตัวหนังสืออ่านง่าย
local BackdropShade = make("Frame", {
    Name = "BackdropShade",
    Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = Color3.fromRGB(4, 16, 32),
    BackgroundTransparency = 0.35,
    BorderSizePixel = 0,
    ZIndex = 2,
    Parent = Window,
})
grad(BackdropShade, ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(4, 18, 36)),
    ColorSequenceKeypoint.new(0.55, Color3.fromRGB(10, 40, 72)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(40, 120, 190)),
}), 90)
BackdropShade.BackgroundTransparency = 0.62

-- เงามุมล่าง (ให้ตัวอักษรลอย)
local BottomFade = make("Frame", {
    Name = "BottomFade",
    Size = UDim2.new(1, 0, 0.45, 0),
    Position = UDim2.new(0, 0, 0.55, 0),
    BackgroundColor3 = C.panel,
    BackgroundTransparency = 0.15,
    BorderSizePixel = 0,
    ZIndex = 2,
    Parent = Window,
})
grad(BottomFade, ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
}), 90)
BottomFade.BackgroundTransparency = 0.15

-- ── HEADER (ลากได้) ────────────────────────────────────────────
local Header = make("Frame", {
    Name = "Header",
    Size = UDim2.new(1, 0, 0, 54),
    BackgroundColor3 = Color3.fromRGB(6, 20, 38),
    BackgroundTransparency = 0.25,
    BorderSizePixel = 0,
    ZIndex = 6,
    Parent = Window,
})
grad(Header, ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(8, 30, 54)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(22, 74, 120)),
}), 0)
Header.BackgroundTransparency = 0

local HeaderLine = make("Frame", {
    Size = UDim2.new(1, 0, 0, 1),
    Position = UDim2.new(0, 0, 1, -1),
    BackgroundColor3 = C.stroke,
    BackgroundTransparency = 0.55,
    BorderSizePixel = 0,
    ZIndex = 7,
    Parent = Header,
})

local Dot = make("Frame", {
    Size = UDim2.fromOffset(7, 7),
    Position = UDim2.new(0, 20, 0.5, 0),
    AnchorPoint = Vector2.new(0, 0.5),
    BackgroundColor3 = C.accentSoft,
    BorderSizePixel = 0,
    ZIndex = 8,
    Parent = Header,
})
corner(Dot, 99)

local HeaderRow = make("Frame", {
    Name = "HeaderRow",
    Size = UDim2.fromOffset(0, 22),
    Position = UDim2.new(0, 36, 0.5, 0),
    AnchorPoint = Vector2.new(0, 0.5),
    BackgroundTransparency = 1,
    AutomaticSize = Enum.AutomaticSize.X,
    ZIndex = 8,
    Parent = Header,
})
make("UIListLayout", {
    FillDirection = Enum.FillDirection.Horizontal,
    VerticalAlignment = Enum.VerticalAlignment.Center,
    SortOrder = Enum.SortOrder.LayoutOrder,
    Padding = UDim.new(0, 10),
    Parent = HeaderRow,
})

local HeaderTitle = make("TextLabel", {
    Name = "HeaderTitle",
    Size = UDim2.fromOffset(0, 22),
    BackgroundTransparency = 1,
    AutomaticSize = Enum.AutomaticSize.X,
    Font = F.heading,
    Text = string.upper(CONFIG.Title),
    TextSize = 13,
    TextColor3 = C.text,
    TextXAlignment = Enum.TextXAlignment.Left,
    LayoutOrder = 1,
    ZIndex = 8,
    Parent = HeaderRow,
})
make("UITextSizeConstraint", { MaxTextSize = 13, Parent = HeaderTitle })

local VersionChip = make("TextLabel", {
    Size = UDim2.fromOffset(62, 20),
    BackgroundColor3 = C.accent,
    BackgroundTransparency = 0.82,
    Font = F.heading,
    Text = CONFIG.Version,
    TextSize = 10,
    TextColor3 = C.accentSoft,
    LayoutOrder = 2,
    ZIndex = 8,
    Parent = HeaderRow,
})
corner(VersionChip, 99)
stroke(VersionChip, C.accent, 1, 0.6)

-- ปุ่ม X
local CloseBtn = make("TextButton", {
    Size = UDim2.fromOffset(30, 30),
    Position = UDim2.new(1, -18, 0.5, 0),
    AnchorPoint = Vector2.new(1, 0.5),
    BackgroundColor3 = Color3.fromRGB(255, 90, 110),
    BackgroundTransparency = 0.86,
    AutoButtonColor = false,
    Font = F.heading,
    Text = "✕",
    TextSize = 13,
    TextColor3 = Color3.fromRGB(255, 190, 200),
    ZIndex = 9,
    Parent = Header,
})
corner(CloseBtn, 9)
stroke(CloseBtn, Color3.fromRGB(255, 110, 130), 1, 0.55)

-- ปุ่ม Settings
local GearBtn = make("TextButton", {
    Size = UDim2.fromOffset(30, 30),
    Position = UDim2.new(1, -56, 0.5, 0),
    AnchorPoint = Vector2.new(1, 0.5),
    BackgroundColor3 = C.accent,
    BackgroundTransparency = 0.86,
    AutoButtonColor = false,
    Font = F.heading,
    Text = "⚙",
    TextSize = 15,
    TextColor3 = C.accentSoft,
    ZIndex = 9,
    Parent = Header,
})
corner(GearBtn, 9)
stroke(GearBtn, C.accent, 1, 0.5)

-- ═══════════════════════════════════════════════════════════════
--  ฝั่งซ้าย : เครดิตหลัก (ย่อขนาดลงแล้ว)
-- ═══════════════════════════════════════════════════════════════
local Left = make("Frame", {
    Name = "Left",
    Size = UDim2.new(0, 300, 1, -54),
    Position = UDim2.new(0, 0, 0, 54),
    BackgroundTransparency = 1,
    ZIndex = 5,
    Parent = Window,
})

-- การ์ดแบรนด์ (เล็ก กระชับ)
local BrandCard = make("Frame", {
    Name = "BrandCard",
    Size = UDim2.new(0, 256, 0, 156),
    Position = UDim2.new(0, 24, 0, 20),
    BackgroundColor3 = Color3.fromRGB(6, 22, 40),
    BackgroundTransparency = 0.55,
    BorderSizePixel = 0,
    ZIndex = 5,
    Parent = Left,
})
corner(BrandCard, 16)
stroke(BrandCard, C.stroke, 1, 0.7)

local LOGO_PAD = tonumber(CONFIG.Logo.Padding) or 6

local GlyphBox = make("Frame", {
    Name = "LogoPlate",
    Size = UDim2.fromOffset(88, 88),
    Position = UDim2.new(0, 14, 0, 12),
    BackgroundColor3 = Color3.fromRGB(4, 16, 30),
    BackgroundTransparency = 0.12,
    BorderSizePixel = 0,
    ZIndex = 6,
    Parent = BrandCard,
})
corner(GlyphBox, 16)
stroke(GlyphBox, C.accent, 1.2, 0.4)

-- ครอบมุมให้รูปโลโก้ (สี่เหลี่ยมจัตุรัส) กลมตามกรอบ
local LogoClip = make("Frame", {
    Name = "LogoClip",
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    ClipsDescendants = true,
    ZIndex = 7,
    Parent = GlyphBox,
})
corner(LogoClip, 16)

local LogoImage = make("ImageLabel", {
    Name = "LogoImage",
    Size = UDim2.new(1, -(LOGO_PAD * 2), 1, -(LOGO_PAD * 2)),
    Position = UDim2.fromOffset(LOGO_PAD, LOGO_PAD),
    BackgroundTransparency = 1,
    Image = "",
    ImageTransparency = 0,
    ScaleType = (CONFIG.Logo.ScaleType == "Crop") and Enum.ScaleType.Crop or Enum.ScaleType.Fit,
    Visible = false,
    ZIndex = 7,
    Parent = LogoClip,
})

local Glyph = make("TextLabel", {
    Name = "Glyph",
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    Font = F.display,
    Text = CONFIG.Glyph,
    TextSize = 52,
    TextColor3 = Color3.fromRGB(255, 255, 255),
    Visible = true,
    ZIndex = 7,
    Parent = LogoClip,
})
grad(Glyph, ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
    ColorSequenceKeypoint.new(0.6, Color3.fromRGB(196, 240, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(120, 205, 255)),
}), 90)

-- ═══════════════════════════════════════════════════════════════
--  โลโก้: มีรูป → ใช้รูป / ไม่มีรูปหรือโหลดไม่ขึ้น → ใช้ตัวอักษร
-- ═══════════════════════════════════════════════════════════════
local function applyLogo(asset)
    asset = tostring(asset or "")
    CONFIG.Logo.Image = asset

    if asset == "" then
        LogoImage.Image = ""
        LogoImage.Visible = false
        Glyph.Visible = true
        MarkLogo.Image = ""
        MarkLogo.Visible = false
        MarkGlyph.Visible = true
        return
    end

    LogoImage.Image = asset
    LogoImage.Visible = true
    Glyph.Visible = false

    if CONFIG.Logo.UseInMark ~= false then
        MarkLogo.Image = asset
        MarkLogo.Visible = true
        MarkGlyph.Visible = false
    end

    -- รูปโหลดไม่ขึ้น (ID ผิด / ยังไม่อนุมัติ) → ถอยไปใช้ตัวอักษร ไม่ปล่อยว่าง
    task.delay(5, function()
        local ok, loaded = pcall(function() return LogoImage.IsLoaded end)
        if ok and loaded == false then
            LogoImage.Visible = false
            Glyph.Visible = true
            MarkLogo.Visible = false
            MarkGlyph.Visible = true
        end
    end)
end

local WordTop = make("TextLabel", {
    Name = "WordTop",
    Size = UDim2.new(1, -122, 0, 28),
    Position = UDim2.new(0, 112, 0, 22),
    BackgroundTransparency = 1,
    Font = F.display,
    Text = CONFIG.BrandTop,
    TextSize = 22,
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 6,
    Parent = BrandCard,
})

local WordBottom = make("TextLabel", {
    Name = "WordBottom",
    Size = UDim2.new(1, -122, 0, 34),
    Position = UDim2.new(0, 112, 0, 46),
    BackgroundTransparency = 1,
    Font = F.display,
    Text = CONFIG.BrandBottom,
    TextSize = 27,
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 6,
    Parent = BrandCard,
})
grad(WordBottom, ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
    ColorSequenceKeypoint.new(0.55, Color3.fromRGB(178, 232, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(40, 140, 230)),
}), 90)

local Tagline = make("TextLabel", {
    Size = UDim2.new(1, -32, 0, 14),
    Position = UDim2.new(0, 16, 1, -34),
    BackgroundTransparency = 1,
    Font = F.body,
    Text = CONFIG.Tagline .. "   " .. CONFIG.Edition,
    TextSize = 8,
    TextColor3 = C.textDim,
    TextTransparency = 0.1,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 6,
    Parent = BrandCard,
})

-- การ์ด OWNER (เครดิตเจ้าของ — เล็ก)
local OwnerCard = make("Frame", {
    Name = "OwnerCard",
    Size = UDim2.new(0, 256, 0, 58),
    Position = UDim2.new(0, 24, 0, 190),
    BackgroundColor3 = C.accent,
    BackgroundTransparency = 0.9,
    BorderSizePixel = 0,
    ZIndex = 5,
    Parent = Left,
})
corner(OwnerCard, 12)
stroke(OwnerCard, C.accent, 1, 0.72)

local OwnerBar = make("Frame", {
    Size = UDim2.fromOffset(3, 22),
    Position = UDim2.new(0, 14, 0.5, 0),
    AnchorPoint = Vector2.new(0, 0.5),
    BackgroundColor3 = C.accentSoft,
    BorderSizePixel = 0,
    ZIndex = 6,
    Parent = OwnerCard,
})
corner(OwnerBar, 99)

local OwnerRole = make("TextLabel", {
    Size = UDim2.new(1, -40, 0, 14),
    Position = UDim2.new(0, 26, 0, 12),
    BackgroundTransparency = 1,
    Font = F.heading,
    Text = "OWNER",
    TextSize = 8,
    TextColor3 = C.accentSoft,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 6,
    Parent = OwnerCard,
})

local OwnerName = make("TextLabel", {
    Size = UDim2.new(1, -40, 0, 18),
    Position = UDim2.new(0, 26, 0, 28),
    BackgroundTransparency = 1,
    Font = F.heading,
    Text = "Chin",
    TextSize = 14,
    TextColor3 = C.text,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 6,
    Parent = OwnerCard,
})

-- โน้ตเล็ก ๆ ใต้การ์ด
local LeftNote = make("TextLabel", {
    Size = UDim2.new(0, 256, 0, 46),
    Position = UDim2.new(0, 24, 0, 258),
    BackgroundTransparency = 1,
    Font = F.thai,
    Text = "ป้ายเครดิตเล็กติดมุมจอ\nแสดงตลอดเวลา (เปิด/ปิดได้ใน Settings)",
    TextSize = 9,
    TextColor3 = C.textDim,
    TextTransparency = 0.15,
    TextWrapped = true,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Top,
    ZIndex = 6,
    Parent = Left,
})

-- ตัวอย่างป้ายติดจอ (ให้เห็นว่าหน้าตาเป็นยังไง)
local MarkPreviewCard = make("Frame", {
    Name = "MarkPreview",
    Size = UDim2.new(0, 256, 0, 74),
    Position = UDim2.new(0, 24, 0, 316),
    BackgroundColor3 = Color3.fromRGB(6, 22, 40),
    BackgroundTransparency = 0.7,
    BorderSizePixel = 0,
    ZIndex = 5,
    Parent = Left,
})
corner(MarkPreviewCard, 12)
stroke(MarkPreviewCard, C.stroke, 1, 0.8)

local MarkPreviewLabel = make("TextLabel", {
    Size = UDim2.new(1, -24, 0, 12),
    Position = UDim2.new(0, 14, 0, 10),
    BackgroundTransparency = 1,
    Font = F.thaiBold,
    Text = "ป้ายติดจอ · ตัวอย่าง",
    TextSize = 8,
    TextColor3 = C.accentSoft,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 6,
    Parent = MarkPreviewCard,
})

local MarkMini = make("Frame", {
    Size = UDim2.fromOffset(178, 26),
    Position = UDim2.new(0, 14, 0, 30),
    BackgroundColor3 = Color3.fromRGB(6, 20, 36),
    BackgroundTransparency = 0.28,
    BorderSizePixel = 0,
    ZIndex = 6,
    Parent = MarkPreviewCard,
})
corner(MarkMini, 8)
stroke(MarkMini, C.accent, 1, 0.55)

local MarkMiniGlyph = make("TextLabel", {
    Size = UDim2.fromOffset(20, 26),
    Position = UDim2.new(0, 8, 0, 0),
    BackgroundTransparency = 1,
    Font = F.display,
    Text = CONFIG.Watermark.Glyph,
    TextSize = 13,
    TextColor3 = C.accentSoft,
    ZIndex = 7,
    Parent = MarkMini,
})

local MarkMiniText = make("TextLabel", {
    Size = UDim2.new(1, -34, 1, 0),
    Position = UDim2.new(0, 26, 0, 0),
    BackgroundTransparency = 1,
    Font = F.heading,
    Text = CONFIG.Watermark.Text .. "  ·  " .. CONFIG.Watermark.Handle,
    TextSize = 9,
    TextColor3 = C.text,
    TextTransparency = 0.2,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextTruncate = Enum.TextTruncate.AtEnd,
    ZIndex = 7,
    Parent = MarkMini,
})

-- ═══════════════════════════════════════════════════════════════
--  ฝั่งขวา : รายชื่อเครดิต + ลิงก์ DEV
-- ═══════════════════════════════════════════════════════════════
local Right = make("Frame", {
    Name = "Right",
    Size = UDim2.new(1, -336, 1, -84),
    Position = UDim2.new(0, 312, 0, 68),
    BackgroundColor3 = Color3.fromRGB(6, 22, 40),
    BackgroundTransparency = 0.34,
    BorderSizePixel = 0,
    ZIndex = 6,
    Parent = Window,
})
corner(Right, 16)
stroke(Right, C.stroke, 1, 0.68)

local RightHead = make("TextLabel", {
    Size = UDim2.new(1, -32, 0, 16),
    Position = UDim2.new(0, 18, 0, 16),
    BackgroundTransparency = 1,
    Font = F.heading,
    Text = "TEAM",
    TextSize = 10,
    TextColor3 = C.accentSoft,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 7,
    Parent = Right,
})

local RightLine = make("Frame", {
    Size = UDim2.new(1, -36, 0, 1),
    Position = UDim2.new(0, 18, 0, 38),
    BackgroundColor3 = C.stroke,
    BackgroundTransparency = 0.72,
    BorderSizePixel = 0,
    ZIndex = 7,
    Parent = Right,
})

local List = make("ScrollingFrame", {
    Name = "List",
    Size = UDim2.new(1, -28, 1, -196),
    Position = UDim2.new(0, 14, 0, 48),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    ScrollBarImageColor3 = C.accent,
    ScrollBarImageTransparency = 0.45,
    CanvasSize = UDim2.new(),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    ZIndex = 7,
    Parent = Right,
})
make("UIListLayout", {
    Padding = UDim.new(0, 6),
    SortOrder = Enum.SortOrder.LayoutOrder,
    Parent = List,
})

local function buildRows()
    for _, ch in ipairs(List:GetChildren()) do
        if ch:IsA("Frame") then ch:Destroy() end
    end
    for i, item in ipairs(state.credits) do
        local row = make("Frame", {
            Name = "Row" .. i,
            Size = UDim2.new(1, -6, 0, 42),
            BackgroundColor3 = C.accent,
            BackgroundTransparency = 0.93,
            BorderSizePixel = 0,
            LayoutOrder = i,
            ZIndex = 7,
            Parent = List,
        })
        corner(row, 10)
        local st = stroke(row, C.accent, 1, 0.82)

        local bar = make("Frame", {
            Size = UDim2.new(0, 3, 0, 18),
            Position = UDim2.new(0, 10, 0.5, 0),
            AnchorPoint = Vector2.new(0, 0.5),
            BackgroundColor3 = C.accentSoft,
            BackgroundTransparency = 0.15,
            BorderSizePixel = 0,
            ZIndex = 8,
            Parent = row,
        })
        corner(bar, 99)

        local roleLabel = make("TextLabel", {
            Size = UDim2.new(0.46, -20, 1, 0),
            Position = UDim2.new(0, 22, 0, 0),
            BackgroundTransparency = 1,
            Font = F.heading,
            Text = item.role,
            TextSize = 9,
            TextColor3 = C.accentSoft,
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 8,
            Parent = row,
        })

        local nameLabel = make("TextLabel", {
            Size = UDim2.new(0.54, -14, 1, 0),
            Position = UDim2.new(0.46, 0, 0, 0),
            BackgroundTransparency = 1,
            Font = F.heading,
            Text = item.name,
            TextSize = 13,
            TextColor3 = C.text,
            TextXAlignment = Enum.TextXAlignment.Right,
            TextTruncate = Enum.TextTruncate.AtEnd,
            ZIndex = 8,
            Parent = row,
        })

        row.MouseEnter:Connect(function()
            tween(row, 0.16, { BackgroundTransparency = 0.86 })
            tween(st, 0.16, { Transparency = 0.55 })
            tween(nameLabel, 0.16, { TextColor3 = C.accentSoft })
        end)
        row.MouseLeave:Connect(function()
            tween(row, 0.2, { BackgroundTransparency = 0.93 })
            tween(st, 0.2, { Transparency = 0.82 })
            tween(nameLabel, 0.2, { TextColor3 = C.text })
        end)
    end
end
buildRows()

-- ── ลิงก์ DEV (กดได้) ──────────────────────────────────────────
local DevWrap = make("Frame", {
    Name = "Dev",
    Size = UDim2.new(1, -28, 0, 124),
    Position = UDim2.new(0, 14, 1, -134),
    BackgroundTransparency = 1,
    ZIndex = 7,
    Parent = Right,
})

local DevLine = make("Frame", {
    Size = UDim2.new(1, 0, 0, 1),
    Position = UDim2.new(0, 0, 0, 0),
    BackgroundColor3 = C.stroke,
    BackgroundTransparency = 0.72,
    BorderSizePixel = 0,
    ZIndex = 7,
    Parent = DevWrap,
})

local DevHead = make("TextLabel", {
    Size = UDim2.new(1, -10, 0, 14),
    Position = UDim2.new(0, 6, 0, 12),
    BackgroundTransparency = 1,
    Font = F.heading,
    Text = "DEV / CONTACT",
    TextSize = 10,
    TextColor3 = C.accentSoft,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 7,
    Parent = DevWrap,
})

local DevHint = make("TextLabel", {
    Size = UDim2.new(1, -10, 0, 12),
    Position = UDim2.new(0, 6, 0, 28),
    BackgroundTransparency = 1,
    Font = F.thai,
    Text = "กดที่บรรทัดเพื่อคัดลอกลิงก์ • วางใน Telegram ได้เลย",
    TextSize = 8,
    TextColor3 = C.textDim,
    TextTransparency = 0.1,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 7,
    Parent = DevWrap,
})

local Links = make("Frame", {
    Name = "Links",
    Size = UDim2.new(1, -12, 0, 72),
    Position = UDim2.new(0, 6, 0, 46),
    BackgroundTransparency = 1,
    ZIndex = 7,
    Parent = DevWrap,
})
make("UIListLayout", {
    Padding = UDim.new(0, 6),
    SortOrder = Enum.SortOrder.LayoutOrder,
    Parent = Links,
})

local function openLink(entry)
    local ok = copyText(entry.url)
    if ok then
        notify("คัดลอกลิงก์แล้ว · " .. entry.url .. "  → วางใน Telegram")
    else
        notify("ลิงก์: " .. entry.url .. "  (คัดลอกอัตโนมัติไม่ได้ กดค้างเลือกเอง)")
    end
end

local function buildLinks()
    for _, ch in ipairs(Links:GetChildren()) do
        if ch:IsA("TextButton") then ch:Destroy() end
    end
    for i, entry in ipairs(state.social) do
        local btn = make("TextButton", {
            Name = "Link" .. i,
            Size = UDim2.new(1, 0, 0, 33),
            BackgroundColor3 = C.accent,
            BackgroundTransparency = 0.94,
            BorderSizePixel = 0,
            AutoButtonColor = false,
            Text = "",
            LayoutOrder = i,
            ZIndex = 8,
            Parent = Links,
        })
        corner(btn, 9)
        local st = stroke(btn, C.accent, 1, 0.82)

        local kind = make("TextLabel", {
            Size = UDim2.new(0, 140, 1, 0),
            Position = UDim2.new(0, 14, 0, 0),
            BackgroundTransparency = 1,
            Font = F.heading,
            Text = entry.kind,
            TextSize = 8,
            TextColor3 = C.accentSoft,
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 9,
            Parent = btn,
        })

        local label = make("TextLabel", {
            Size = UDim2.new(1, -190, 1, 0),
            Position = UDim2.new(1, -44, 0, 0),
            AnchorPoint = Vector2.new(1, 0),
            BackgroundTransparency = 1,
            Font = F.heading,
            Text = entry.label,
            TextSize = 12,
            TextColor3 = C.text,
            TextXAlignment = Enum.TextXAlignment.Right,
            TextTruncate = Enum.TextTruncate.AtEnd,
            ZIndex = 9,
            Parent = btn,
        })

        local icon = make("TextLabel", {
            Size = UDim2.fromOffset(22, 33),
            Position = UDim2.new(1, -14, 0, 0),
            AnchorPoint = Vector2.new(1, 0),
            BackgroundTransparency = 1,
            Font = F.heading,
            Text = "⧉",
            TextSize = 13,
            TextColor3 = C.accentSoft,
            TextTransparency = 0.3,
            ZIndex = 9,
            Parent = btn,
        })

        btn.MouseEnter:Connect(function()
            tween(btn, 0.16, { BackgroundTransparency = 0.85 })
            tween(st, 0.16, { Transparency = 0.45 })
            tween(label, 0.16, { TextColor3 = C.accentSoft })
            tween(icon, 0.16, { TextTransparency = 0 })
        end)
        btn.MouseLeave:Connect(function()
            tween(btn, 0.2, { BackgroundTransparency = 0.94 })
            tween(st, 0.2, { Transparency = 0.82 })
            tween(label, 0.2, { TextColor3 = C.text })
            tween(icon, 0.2, { TextTransparency = 0.3 })
        end)
        btn.MouseButton1Click:Connect(function()
            openLink(entry)
        end)
    end
end
buildLinks()

-- ═══════════════════════════════════════════════════════════════
--  SETTINGS PANEL
-- ═══════════════════════════════════════════════════════════════
local Settings = make("Frame", {
    Name = "Settings",
    Size = UDim2.new(0, 360, 1, 0),
    Position = UDim2.new(1, 360, 0, 0),
    BackgroundColor3 = Color3.fromRGB(7, 22, 40),
    BackgroundTransparency = 0.04,
    BorderSizePixel = 0,
    ZIndex = 30,
    Parent = Window,
})
grad(Settings, ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(9, 30, 52)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(5, 16, 30)),
}), 90)

local SettingsLine = make("Frame", {
    Size = UDim2.new(0, 1, 1, 0),
    BackgroundColor3 = C.stroke,
    BackgroundTransparency = 0.6,
    BorderSizePixel = 0,
    ZIndex = 31,
    Parent = Settings,
})

local SetTitle = make("TextLabel", {
    Size = UDim2.new(1, -90, 0, 20),
    Position = UDim2.new(0, 22, 0, 26),
    BackgroundTransparency = 1,
    Font = F.display,
    Text = "SETTINGS",
    TextSize = 15,
    TextColor3 = C.text,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 32,
    Parent = Settings,
})

local SetClose = make("TextButton", {
    Size = UDim2.fromOffset(26, 26),
    Position = UDim2.new(1, -18, 0, 24),
    AnchorPoint = Vector2.new(1, 0),
    BackgroundColor3 = C.accent,
    BackgroundTransparency = 0.88,
    AutoButtonColor = false,
    Font = F.heading,
    Text = "✕",
    TextSize = 11,
    TextColor3 = C.accentSoft,
    ZIndex = 32,
    Parent = Settings,
})
corner(SetClose, 8)

local SetSub = make("TextLabel", {
    Size = UDim2.new(1, -44, 0, 16),
    Position = UDim2.new(0, 22, 0, 48),
    BackgroundTransparency = 1,
    Font = F.thai,
    Text = "ปรับแต่งหน้าตาสคริปต์",
    TextSize = 10,
    TextColor3 = C.textDim,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 32,
    Parent = Settings,
})

local SetDivider = make("Frame", {
    Size = UDim2.new(1, -44, 0, 1),
    Position = UDim2.new(0, 22, 0, 74),
    BackgroundColor3 = C.stroke,
    BackgroundTransparency = 0.75,
    BorderSizePixel = 0,
    ZIndex = 32,
    Parent = Settings,
})

local SectionLabel = make("TextLabel", {
    Size = UDim2.new(1, -44, 0, 14),
    Position = UDim2.new(0, 22, 0, 90),
    BackgroundTransparency = 1,
    Font = F.thaiBold,
    Text = "พื้นหลังสคริปต์",
    TextSize = 11,
    TextColor3 = C.accentSoft,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 32,
    Parent = Settings,
})

local SectionHint = make("TextLabel", {
    Size = UDim2.new(1, -44, 0, 14),
    Position = UDim2.new(0, 22, 0, 106),
    BackgroundTransparency = 1,
    Font = F.thai,
    Text = "เลือกเองเท่านั้น • ไม่สลับออโต้",
    TextSize = 9,
    TextColor3 = C.textDim,
    TextTransparency = 0.15,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 32,
    Parent = Settings,
})

-- กริดรูปพื้นหลัง
local ThumbGrid = make("Frame", {
    Name = "Thumbs",
    Size = UDim2.new(1, -44, 0, 276),
    Position = UDim2.new(0, 22, 0, 130),
    BackgroundTransparency = 1,
    ZIndex = 32,
    Parent = Settings,
})
make("UIGridLayout", {
    CellSize = UDim2.fromOffset(146, 84),
    CellPadding = UDim2.fromOffset(12, 12),
    SortOrder = Enum.SortOrder.LayoutOrder,
    Parent = ThumbGrid,
})

local thumbButtons = {}

local function applyBackground(id, animate)
    local entry
    for _, b in ipairs(CONFIG.Backgrounds) do
        if b.id == id then
            entry = b
            break
        end
    end
    state.background = id

    local img = entry and entry.image or ""
    local hasImg = img ~= nil and img ~= ""

    local function swap()
        Backdrop.Image = hasImg and img or ""
        Backdrop.ImageTransparency = hasImg and 0.1 or 1
    end

    if animate ~= false then
        local t = tween(Backdrop, 0.18, { ImageTransparency = 1 })
        t.Completed:Once(function()
            swap()
            tween(Backdrop, 0.3, { ImageTransparency = hasImg and 0.1 or 1 })
        end)
    else
        swap()
    end

    -- อัปเดตขอบปุ่มที่เลือก
    for oid, btn in pairs(thumbButtons) do
        local on = (oid == id)
        if btn:FindFirstChild("Sel") then
            btn.Sel.Transparency = on and 0 or 1
        end
        tween(btn, 0.18, { BackgroundTransparency = on and 0.55 or 0.9 })
    end

    saveState({ background = id, watermark = state.watermark })
end

local function buildThumbs()
    local options = {}
    for i, b in ipairs(CONFIG.Backgrounds) do
        table.insert(options, { id = b.id, name = b.name, image = b.image, order = i })
    end
    table.insert(options, { id = "solid", name = "SOLID", image = "", order = #options + 1 })

    for _, opt in ipairs(options) do
        local btn = make("ImageButton", {
            Name = "Thumb_" .. opt.id,
            Size = UDim2.fromOffset(146, 84),
            BackgroundColor3 = C.accent,
            BackgroundTransparency = 0.9,
            AutoButtonColor = false,
            Image = opt.image ~= "" and opt.image or "",
            ImageTransparency = 0,
            ScaleType = Enum.ScaleType.Crop,
            BorderSizePixel = 0,
            LayoutOrder = opt.order,
            ZIndex = 33,
            Parent = ThumbGrid,
        })
        corner(btn, 10)
        local sel = stroke(btn, C.accentSoft, 2, 0)
        sel.Name = "Sel"
        sel.Transparency = 1

        -- ถ้าไม่มีรูป ใช้ไล่สีแทน
        if opt.image == "" then
            btn.Image = ""
            local g = make("Frame", {
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = C.panel2,
                BackgroundTransparency = 0,
                BorderSizePixel = 0,
                ZIndex = 33,
                Parent = btn,
            })
            corner(g, 10)
            grad(g, ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(20, 70, 120)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(6, 26, 48)),
            }), 90)
        end

        local veil = make("Frame", {
            Size = UDim2.fromScale(1, 0.42),
            Position = UDim2.new(0, 0, 0.58, 0),
            BackgroundColor3 = Color3.fromRGB(2, 12, 24),
            BackgroundTransparency = 0.25,
            BorderSizePixel = 0,
            ZIndex = 34,
            Parent = btn,
        })
        grad(veil, ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
        }), 90)

        local lab = make("TextLabel", {
            Size = UDim2.new(1, -12, 0, 14),
            Position = UDim2.new(0, 8, 1, -10),
            AnchorPoint = Vector2.new(0, 1),
            BackgroundTransparency = 1,
            Font = F.heading,
            Text = opt.name,
            TextSize = 9,
            TextColor3 = C.text,
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 35,
            Parent = btn,
        })

        btn.MouseEnter:Connect(function()
            if state.background ~= opt.id then
                tween(btn, 0.16, { BackgroundTransparency = 0.72 })
                tween(lab, 0.16, { TextColor3 = C.accentSoft })
            end
        end)
        btn.MouseLeave:Connect(function()
            if state.background ~= opt.id then
                tween(btn, 0.2, { BackgroundTransparency = 0.9 })
                tween(lab, 0.2, { TextColor3 = C.text })
            end
        end)
        btn.MouseButton1Click:Connect(function()
            applyBackground(opt.id, true)
        end)

        thumbButtons[opt.id] = btn
    end
end
buildThumbs()

-- ── สวิตช์ "เครดิตติดจอตลอดเวลา" ──────────────────────────────
local ToggleLabel = make("TextLabel", {
    Size = UDim2.new(1, -110, 0, 14),
    Position = UDim2.new(0, 22, 0, 424),
    BackgroundTransparency = 1,
    Font = F.thaiBold,
    Text = "เครดิตติดจอ (เห็นตลอดเวลา)",
    TextSize = 10,
    TextColor3 = C.text,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 32,
    Parent = Settings,
})

local ToggleSub = make("TextLabel", {
    Size = UDim2.new(1, -110, 0, 12),
    Position = UDim2.new(0, 22, 0, 440),
    BackgroundTransparency = 1,
    Font = F.thai,
    Text = "ป้ายเล็กมุมขวาล่าง • ไม่บังการคลิก",
    TextSize = 8,
    TextColor3 = C.textDim,
    TextTransparency = 0.15,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 32,
    Parent = Settings,
})

local Switch = make("TextButton", {
    Size = UDim2.fromOffset(44, 22),
    Position = UDim2.new(1, -22, 0, 428),
    AnchorPoint = Vector2.new(1, 0),
    BackgroundColor3 = C.accent,
    BackgroundTransparency = 0.82,
    AutoButtonColor = false,
    Text = "",
    ZIndex = 33,
    Parent = Settings,
})
corner(Switch, 99)
local SwitchStroke = stroke(Switch, C.accent, 1, 0.5)

local Knob = make("Frame", {
    Size = UDim2.fromOffset(16, 16),
    Position = UDim2.new(0, 3, 0.5, 0),
    AnchorPoint = Vector2.new(0, 0.5),
    BackgroundColor3 = C.textDim,
    BorderSizePixel = 0,
    ZIndex = 34,
    Parent = Switch,
})
corner(Knob, 99)

local function renderSwitch(on, animate)
    local props = {
        Position = on and UDim2.new(1, -3, 0.5, 0) or UDim2.new(0, 3, 0.5, 0),
        AnchorPoint = Vector2.new(on and 1 or 0, 0.5),
        BackgroundColor3 = on and C.accentSoft or C.textDim,
    }
    local btnProps = {
        BackgroundTransparency = on and 0.55 or 0.85,
    }
    if animate then
        tween(Knob, 0.2, props)
        tween(Switch, 0.2, btnProps)
    else
        Knob.Position = props.Position
        Knob.AnchorPoint = props.AnchorPoint
        Knob.BackgroundColor3 = props.BackgroundColor3
        Switch.BackgroundTransparency = btnProps.BackgroundTransparency
    end
end
renderSwitch(state.watermark, false)

Switch.MouseButton1Click:Connect(function()
    setMarkEnabled(not state.watermark)
    renderSwitch(state.watermark, true)
    notify(state.watermark and "เปิดป้ายเครดิตติดจอแล้ว" or "ปิดป้ายเครดิตติดจอแล้ว")
end)

local SetFooterNote = make("TextLabel", {
    Size = UDim2.new(1, -44, 0, 40),
    Position = UDim2.new(0, 22, 1, -64),
    BackgroundTransparency = 1,
    Font = F.thai,
    Text = "รูปพื้นหลังต้องอัปโหลดขึ้น Roblox ก่อน\nแล้วใส่ Asset ID ใน CONFIG.Backgrounds",
    TextSize = 9,
    TextColor3 = C.textDim,
    TextTransparency = 0.2,
    TextWrapped = true,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Top,
    ZIndex = 32,
    Parent = Settings,
})

-- ═══════════════════════════════════════════════════════════════
--  FOOTER
-- ═══════════════════════════════════════════════════════════════
local Footer = make("TextLabel", {
    Size = UDim2.new(0.5, -40, 0, 16),
    Position = UDim2.new(0, 336, 1, -20),
    BackgroundTransparency = 1,
    Font = F.regular,
    Text = CONFIG.Footer,
    TextSize = 9,
    TextColor3 = C.textDim,
    TextTransparency = 0.35,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 9,
    Parent = Window,
})

-- ═══════════════════════════════════════════════════════════════
--  เปิด / ปิด / ลาก / Responsive
-- ═══════════════════════════════════════════════════════════════
local settingsOpen = false

local function setSettings(open)
    settingsOpen = open
    tween(Settings, 0.32, { Position = open and UDim2.new(1, -360, 0, 0) or UDim2.new(1, 360, 0, 0) })
    tween(GearBtn, 0.25, {
        BackgroundTransparency = open and 0.62 or 0.86,
        TextColor3 = open and Color3.fromRGB(255, 255, 255) or C.accentSoft,
    })
end

function ChinHub:Open()
    if state.visible then return self end
    state.visible = true
    Window.Visible = true
    Window.Position = UDim2.fromScale(0.5, 0.5)
    if okCanvas then Window.GroupTransparency = 1 end
    Window.Size = UDim2.fromOffset(940, 540)
    tween(Window, 0.34, { Size = UDim2.fromOffset(980, 566) })
    if okCanvas then tween(Window, 0.28, { GroupTransparency = 0 }) end
    tween(Glow, 0.3, { BackgroundTransparency = 0.85 })
    return self
end

function ChinHub:Close()
    if not state.visible then return self end
    state.visible = false
    if settingsOpen then setSettings(false) end
    tween(Window, 0.22, { Size = UDim2.fromOffset(940, 540) })
    local t = tween(Window, 0.22, okCanvas and { GroupTransparency = 1 } or { BackgroundTransparency = 1 })
    t.Completed:Once(function()
        Window.Visible = false
    end)
    return self
end

function ChinHub:Toggle()
    if state.visible then return self:Close() end
    return self:Open()
end

function ChinHub:SetCredits(list)
    state.credits = list
    buildRows()
    return self
end

function ChinHub:SetSocial(list)
    state.social = list
    buildLinks()
    return self
end

function ChinHub:SetLogo(asset)
    applyLogo(asset)
    return self
end

function ChinHub:SetWatermark(on)
    setMarkEnabled(on and true or false)
    renderSwitch(state.watermark, true)
    return self
end

function ChinHub:GetWatermark()
    return state.watermark
end

function ChinHub:SetBackground(id)
    applyBackground(id, true)
    return self
end

function ChinHub:GetBackground()
    return state.background
end

function ChinHub:Destroy()
    if Gui then Gui:Destroy() end
end

ChinHub.Gui = Gui

CloseBtn.MouseButton1Click:Connect(function() ChinHub:Close() end)
SetClose.MouseButton1Click:Connect(function() setSettings(false) end)
GearBtn.MouseButton1Click:Connect(function() setSettings(not settingsOpen) end)

for _, btn in ipairs({ CloseBtn, GearBtn, SetClose }) do
    btn.MouseEnter:Connect(function() tween(btn, 0.15, { BackgroundTransparency = 0.62 }) end)
    btn.MouseLeave:Connect(function()
        local base = (btn == CloseBtn) and 0.86 or ((btn == GearBtn) and (settingsOpen and 0.62 or 0.86) or 0.88)
        tween(btn, 0.2, { BackgroundTransparency = base })
    end)
end

-- ลากหน้าต่าง
do
    local dragging, dragStart, startPos = false, nil, nil
    Header.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = Window.Position
        end
    end)
    Header.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch) then
            local dx = input.Position.X - dragStart.X
            local dy = input.Position.Y - dragStart.Y
            Window.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + dx,
                startPos.Y.Scale, startPos.Y.Offset + dy
            )
        end
    end)
end

-- ย่อ/ขยายตามจอ
local function updateScale()
    local vp = Gui.AbsoluteSize
    if vp.X <= 0 or vp.Y <= 0 then return end
    local s = math.min(vp.X / 1040, vp.Y / 640)
    scaler.Scale = math.clamp(s, 0.45, 1.15)
end
updateScale()
Gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(updateScale)

-- ตั้งค่าโลโก้ + พื้นหลังเริ่มต้น (จากที่เคยเลือกไว้)
applyLogo(CONFIG.Logo.Image)
applyBackground(state.background, false)

return ChinHub
