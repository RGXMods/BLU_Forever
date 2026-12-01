-- Profession skill-up and recipe-learned consumer behavior plus complete wiring.
local function check(condition, message)
    if not condition then error("CHECK FAILED: " .. message, 2) end
end
local callbacks = {}
local function capture(name)
    return function(_, callback)
        callbacks[name] = callback
        return function() callbacks[name] = nil end
    end
end
local Profession = { OnSkillUp = capture("skill"), OnRecipeLearned = capture("recipe") }
_G.RGXFramework = { GetProfession = function() return Profession end }
local played = {}
_G.BLU = {
    db = { enabled = true, modules = { profession = true } },
    PrintDebug = function() end,
    Emit = function() end,
    PlayCategorySound = function(_, category) played[#played + 1] = category end,
}

local module = assert(loadfile("modules/Profession/Profession.lua"))("BLU_Forever")
module:Init()
check(type(callbacks.skill) == "function" and type(callbacks.recipe) == "function",
    "profession subscribes to both framework callbacks")
callbacks.skill("Alchemy", 28, 25, 150, 3)
callbacks.recipe(12345, 171, "Alchemy")
check(played[1] == "profession_skillup" and played[2] == "recipe_learned",
    "skill and recipe callbacks play their own categories")

BLU.db.modules.profession = false
callbacks.skill("Alchemy", 29, 28, 150, 1)
callbacks.recipe(55555, 171, "Alchemy")
check(#played == 2, "a disabled profession module plays nothing")
BLU.db.modules.profession = true
module:Cleanup()
check(callbacks.skill == nil and callbacks.recipe == nil, "cleanup unsubscribes both callbacks")
module:Init()
check(type(callbacks.skill) == "function" and type(callbacks.recipe) == "function",
    "profession resubscribes once after reinitialization")

_G.RGXFramework = {}
local legacy = assert(loadfile("modules/Profession/Profession.lua"))("BLU_Forever")
check(pcall(function() legacy:Init() end), "an older framework without GetProfession is tolerated")

local function read(path)
    local file = assert(io.open(path, "r")); local text = file:read("*a"); file:close(); return text
end
local config, registry = read("core/systems/config.lua"), read("core/systems/registry.lua")
local loader, panel = read("core/systems/loader.lua"), read("core/interface/options/sound_panel.lua")
local options, init = read("core/interface/options/professions.lua"), read("core/initialization.lua")
local xml, toc = read("BLU_Forever.xml"), read("BLU_Forever.toc")
for _, id in ipairs({ "profession_skillup", "recipe_learned" }) do
    check(config:find(id .. ' = "None"', 1, true), id .. " has a None selection default")
    check(config:find(id .. ' = "medium"', 1, true), id .. " has a volume default")
    check(config:find(id .. ' = "Master"', 1, true), id .. " has a channel default")
    check(registry:find(id .. ' = "', 1, true), id .. " has registry ownership")
    check(loader:find(id .. ' = "profession"', 1, true), id .. " has a loader alias")
    check(panel:find(id .. ' = "profession"', 1, true), id .. " has sound-panel ownership")
end
check(options:find('Profession Skill-Up Sound', 1, true), "the page has a skill-up row")
check(options:find('New Recipe / Pattern Sound', 1, true), "the page has a recipe row")
check(init:find('"profession"', 1, true), "profession initializes with the other feature modules")
check(xml:find('core/interface/options/professions.lua', 1, true), "the options file is loaded")
check(xml:find('modules/Profession/Profession.lua', 1, true), "the runtime module is loaded")
local minVersion = toc:match("X%-RGX%-Framework%-MinVersion: ([%d%.]+)")
check(minVersion ~= nil, "the TOC declares a framework minimum")
local function versionAtLeast(version, major, minor, patch)
    local a, b, c = version:match("^(%d+)%.(%d+)%.(%d+)")
    a, b, c = tonumber(a), tonumber(b), tonumber(c)
    if a == nil then return false end
    if a ~= major then return a > major end
    if b ~= minor then return b > minor end
    return c >= patch
end
check(versionAtLeast(minVersion, 2, 24, 0),
    "the TOC requires the pill-tab framework, which also carries the combat and profession callbacks")

print("PROFESSION TRIGGERS OK (skill, recipe, disable, cleanup, legacy tolerance, full wiring)")
