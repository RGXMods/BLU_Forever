-- Combat pager and third-row options wiring: every displayed trigger is real,
-- the framework owns paging, and the two management columns stay unchanged.
local function check(condition, message)
    if not condition then error("CHECK FAILED: " .. message, 2) end
end
local function read(path)
    local file = assert(io.open(path, "r")); local text = file:read("*a"); file:close(); return text
end

local combat = read("core/interface/options/combat.lua")
check(combat:find("pages = #COMBAT_TRIGGER_PAGES", 1, true),
    "Combat uses the framework pager for every declared page")
check(combat:find("tabs = COMBAT_PAGE_TABS", 1, true),
    "Combat pages navigate through pill sub-category chips")
local declaration = combat:match("local COMBAT_PAGE_TABS = {([^}]+)}")
check(declaration ~= nil, "combat declares labels for framework-owned navigation")
local labels = {}
for label in declaration:gmatch('"([^"]+)"') do
    check(label:match("%S") ~= nil, "navigation labels are not empty")
    check(not labels[label], "navigation labels are unique")
    labels[label] = true
end
check(combat:find("panel.combatPager = pager", 1, true), "the pager is inspectable on the panel")
check(not combat:find("COMBAT_TRIGGER_PAGES[1]", 1, true), "Combat no longer renders only the first page")
check(combat:find("for pageIndex, triggers in ipairs(COMBAT_TRIGGER_PAGES)", 1, true),
    "each declared page gets its own frame")
check(combat:find("for index = 1, 8 do", 1, true), "pages are capped at eight trigger rows")
check(combat:find("(availableWidth - gap) / 2", 1, true), "trigger rows use the predesigned two-column layout")
check(combat:find('HookScript("OnSizeChanged", LayoutRows)', 1, true), "two-column rows reflow on resize")
check(combat:find('HookScript("OnShow", LayoutRows)', 1, true), "rows lay out when their page appears")

local expected = {
    "combat_start_sound", "combat_end_sound", "combat_music_track", "lust_sound",
    "low_health", "execute_window", "proc_trigger", "power_infusion",
    "critical_hit", "critical_heal", "resource_capped", "resource_low",
    "target_lost", "interrupt", "encounterend", "encountervictory",
}
local seen = {}
for id in combat:gmatch('{ id = "([%w_]+)"') do
    check(not seen[id], "duplicate combat trigger: " .. id)
    seen[id] = true
end
local count = 0
for id in pairs(seen) do count = count + 1 end
check(count == #expected, "Combat exposes all 15 combat triggers and its separate music selection")
for _, id in ipairs(expected) do check(seen[id], "missing Combat trigger: " .. id) end
check(combat:find('{ id = "power_infusion", title = "Power Infusion Sound" }', 1, true),
    "Power Infusion has a real row")
check(combat:find('{ id = "interrupt", title = "Interrupt Sound" }', 1, true),
    "Interrupt has a real row")
check(combat:find('    {\n        { id = "combat_music_track", title = "Combat Music Track" },\n    },', 1, false),
    "the final page contains only Combat Music")
check(not seen.pvpvictory, "PvP Victory belongs exclusively to Honor")

local tabs = read("core/interface/options/tabs.lua")
check(tabs:find('text = "Professions"', 1, true), "Professions has a tab")
check(tabs:find('row = 3, col = 3', 1, true), "Professions starts the third event row")
check(tabs:find('text = "General",     create = BLU.CreateGeneralPanel,  row = 1, col = 1', 1, true),
    "General remains in management row one")
check(tabs:find('text = "Debug",        create = BLU.CreateDebugPanel,    row = 2, col = 1', 1, true),
    "Debug remains in management row two")
check(tabs:find('text = "Profiles",    create = BLU.CreateProfilesPanel, row = 1, col = 2', 1, true),
    "Profiles remains in management row one")
check(tabs:find('text = "Sounds",      create = BLU.CreateSoundsPanel,   row = 2, col = 2', 1, true),
    "Sounds remains in management row two")

local pageCount = select(2, combat:gsub("\n    {\n        { id =", ""))
check(pageCount > 1, "combat declares more than one page")
local tabDeclaration = combat:match("local COMBAT_PAGE_TABS = {([^}]+)}")
check(tabDeclaration ~= nil, "chip labels are declared")
local tabCount = select(2, tabDeclaration:gsub('"', "")) / 2
check(tabCount == pageCount, "every combat page has exactly one chip label")

print("COMBAT PAGER OK (15 triggers plus separate music, framework pager, Professions, management layout preserved)")
