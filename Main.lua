-- language: Lua, file: destruction_demo.lua
-- Assumes `Library` (or `getgenv().Destruction`) already exists above this line.

local Library = getgenv().Destruction or Library

-- ────────────────────────────────────────────────
-- 1. WINDOW
-- ────────────────────────────────────────────────
local Window = Library:Window({
    Name = "DESTRUCTION",
    Icon = "skull",
})

Window:Watermark({
    Icon = "infinity",
    Text = "destruction.gg | demo",
})

-- ────────────────────────────────────────────────
-- 2. COMBAT PAGE
-- ────────────────────────────────────────────────
local Combat = Window:Page({
    Name = "Combat",
    Icon = "crosshair",
    Description = "aimbot / silent / rage",
})

local Aimbot = Combat:SubPage({ Name = "Aimbot" })

local AimbotMain = Aimbot:Section({ Name = "Aimbot", Side = 1 })
AimbotMain:Toggle({ Name = "Enable", Default = false, Flag = "aim_enabled",
    Callback = function(v) print("aim:", v) end })
AimbotMain:Toggle({ Name = "Vis Check", Default = true, Flag = "aim_vis",
    Callback = function(v) print("vis:", v) end })
AimbotMain:Toggle({ Name = "Prediction", Default = true, Flag = "aim_pred",
    Callback = function(v) print("pred:", v) end })
AimbotMain:Keybind({ Name = "Aim Key", Default = Enum.UserInputType.MouseButton2,
    Mode = "Hold", Flag = "aim_key",
    Callback = function(k) print("key:", k) end })

local AimbotTune = Aimbot:Section({ Name = "Tuning", Side = 2 })
AimbotTune:Slider({ Name = "FOV", Default = 20, Min = 1, Max = 360, Suffix = "°",
    Flag = "aim_fov", Callback = function(v) print("fov:", v) end })
AimbotTune:Slider({ Name = "Smoothness", Default = 0, Min = 0, Max = 100,
    Flag = "aim_smooth", Callback = function(v) print("smooth:", v) end })
AimbotTune:Dropdown({ Name = "Target Part", Default = "Head",
    Options = { "Head", "Torso", "Closest" }, Flag = "aim_part",
    Callback = function(v) print("part:", v) end })

local Silent = Combat:SubPage({ Name = "Silent Aim" })

local SilentMain = Silent:Section({ Name = "Silent", Side = 1 })
SilentMain:Toggle({ Name = "Enable", Default = false, Flag = "silent_enabled",
    Callback = function(v) print("silent:", v) end })
SilentMain:Slider({ Name = "FOV", Default = 250, Min = 1, Max = 500,
    Flag = "silent_fov", Callback = function(v) print("silent fov:", v) end })
SilentMain:Dropdown({ Name = "Hit Part", Default = "Head",
    Options = { "Head", "Torso", "Random" }, Flag = "silent_part",
    Callback = function(v) print("silent part:", v) end })

-- ────────────────────────────────────────────────
-- 3. VISUALS PAGE
-- ────────────────────────────────────────────────
local Visuals = Window:Page({
    Name = "Visuals",
    Icon = "eye",
    Description = "esp / chams / world",
})

local ESP = Visuals:SubPage({ Name = "ESP" })

local ESPMain = ESP:Section({ Name = "Players", Side = 1 })
ESPMain:Toggle({ Name = "Enable", Default = false, Flag = "esp_on",
    Callback = function(v) print("esp:", v) end })
ESPMain:Toggle({ Name = "Box", Default = true, Flag = "esp_box",
    Callback = function(v) print("box:", v) end })
ESPMain:Toggle({ Name = "Name", Default = true, Flag = "esp_name",
    Callback = function(v) print("name:", v) end })
ESPMain:Toggle({ Name = "Health", Default = true, Flag = "esp_hp",
    Callback = function(v) print("hp:", v) end })
ESPMain:Toggle({ Name = "Tracers", Default = false, Flag = "esp_tracer",
    Callback = function(v) print("tracer:", v) end })

local ESPStyle = ESP:Section({ Name = "Styling", Side = 2 })
ESPStyle:Slider({ Name = "Max Distance", Default = 1200, Min = 50, Max = 5000,
    Flag = "esp_dist", Callback = function(v) print("dist:", v) end })
ESPStyle:Dropdown({ Name = "Font", Default = "Plex",
    Options = { "Plex", "System", "UI", "Monospace" }, Flag = "esp_font",
    Callback = function(v) print("font:", v) end })

local Chams = Visuals:SubPage({ Name = "Chams" })
local ChamsMain = Chams:Section({ Name = "Chams", Side = 1 })
ChamsMain:Toggle({ Name = "Enable", Default = false, Flag = "chams_on",
    Callback = function(v) print("chams:", v) end })
ChamsMain:Dropdown({ Name = "Material", Default = "ForceField",
    Options = { "ForceField", "Glass", "Neon", "Plastic", "Wireframe" }, Flag = "chams_mat",
    Callback = function(v) print("chams mat:", v) end })

-- ────────────────────────────────────────────────
-- 4. SETTINGS PAGE
-- ────────────────────────────────────────────────
local Settings = Window:Page({
    Name = "Settings",
    Icon = "settings",
    Description = "config / theme",
})

local Cfg = Settings:SubPage({ Name = "Config" })
local CfgMain = Cfg:Section({ Name = "Config", Side = 1 })
CfgMain:Toggle({ Name = "Enable", Default = false, Flag = "cfg_on",
    Callback = function(v) print("cfg:", v) end })
CfgMain:Slider({ Name = "Value", Default = 50, Min = 0, Max = 100,
    Flag = "cfg_val", Callback = function(v) print("cfg val:", v) end })

-- ────────────────────────────────────────────────
-- 5. NOTIFY
-- ────────────────────────────────────────────────
Library:Notification({
    Name = "Destruction UI loaded",
    Icon = "check",
    Duration = 4,
})
