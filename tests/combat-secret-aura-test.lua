local callbacks = {}
local played = {}
local now = 10
local lustActive = false

local function check(condition, message)
    if not condition then
        error("CHECK FAILED: " .. message, 2)
    end
end

local function capture(name)
    return function(_, callback)
        callbacks[name] = callback
        return function()
            callbacks[name] = nil
        end
    end
end

local Combat = {
    OnEnter = capture("enter"),
    OnLeave = capture("leave"),
    OnLowHealth = capture("lowHealth"),
    OnExecuteWindow = capture("executeWindow"),
    OnTargetLost = capture("targetLost"),
    OnResourceCapped = capture("resourceCapped"),
    OnResourceLow = capture("resourceLow"),
    OnCrit = capture("crit"),
    OnCritHeal = capture("critHeal"),
    OnProc = capture("proc"),
    OnBloodlust = capture("bloodlust"),
    OnPowerInfusion = capture("powerInfusion"),
    OnInterrupt = capture("interrupt"),
    OnEncounterEnd = capture("encounterEnd"),
    OnPvPVictory = capture("pvpVictory"),
}

GetTime = function()
    return now
end

_G.RGXFramework = {
    GetCombat = function()
        return Combat
    end,
    GetAuras = function()
        error("Combat must not query auras directly")
    end,
}

_G.BLU = {
    db = {
        enabled = true,
        modules = { combat = true },
        combat = {
            selectedSounds = {
                proc_trigger = "proc",
                lust_sound = "lust",
                power_infusion = "pi",
                interrupt = "interrupt",
            },
            soundVolumes = {},
        },
    },
    Modules = {
        registry = {
            PlaySound = function(_, _, _, options)
                played[#played + 1] = options.triggerIdOverride
            end,
        },
    },
    PrintDebug = function() end,
    Emit = function() end,
    RegisterEvent = function()
        error("Combat must not register or inspect UNIT_AURA directly")
    end,
}

local chunk = assert(loadfile("modules/Combat/Combat.lua"))
local module = assert(chunk("BLU"))
module:Init()

check(type(callbacks.proc) == "function", "RGXCombat proc callback should be registered")
check(type(callbacks.bloodlust) == "function", "RGXCombat Bloodlust callback should be registered")
check(type(callbacks.powerInfusion) == "function", "RGXCombat Power Infusion callback should be registered")
check(type(callbacks.interrupt) == "function", "RGXCombat interrupt callback should be registered")

local secretUpdate = setmetatable({}, {
    __index = function()
        error("secret UNIT_AURA payload was accessed")
    end,
})

local function fireProc(hasLust)
    now = now + 2
    local wasActive = lustActive
    lustActive = hasLust
    callbacks.proc("UNIT_AURA", "player", secretUpdate)
    if hasLust and not wasActive then
        callbacks.bloodlust(2825)
    end
end

fireProc(false)
fireProc(true)
fireProc(true)
fireProc(false)
fireProc(true)

local procCount = 0
local lustCount = 0
for _, trigger in ipairs(played) do
    if trigger == "proc_trigger" then procCount = procCount + 1 end
    if trigger == "lust_sound" then lustCount = lustCount + 1 end
end

check(procCount == 5, "generic proc should fire for every RGXCombat proc callback")
check(lustCount == 2, "lust should fire only on false-to-true aura transitions")

callbacks.powerInfusion()
callbacks.interrupt(2139, "target")
local infusionCount, interruptCount = 0, 0
for _, trigger in ipairs(played) do
    if trigger == "power_infusion" then infusionCount = infusionCount + 1 end
    if trigger == "interrupt" then interruptCount = interruptCount + 1 end
end
check(infusionCount == 1, "Power Infusion should play its selected sound")
check(interruptCount == 1, "a successful interrupt should play its selected sound")

module:Cleanup()
check(callbacks.proc == nil, "cleanup should unsubscribe the RGXCombat proc callback")
check(callbacks.bloodlust == nil and callbacks.powerInfusion == nil and callbacks.interrupt == nil,
    "cleanup should unsubscribe the new combat callbacks")
module:Init()
check(type(callbacks.proc) == "function", "combat should subscribe once after reinitialization")
check(type(callbacks.bloodlust) == "function" and type(callbacks.powerInfusion) == "function"
    and type(callbacks.interrupt) == "function", "new combat callbacks should resubscribe after reinitialization")

print("BLU COMBAT SECRET AURA OK (5 proc callbacks, 2 lust gains, PI, interrupt, clean reinit)")
