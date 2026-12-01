-- Render the real panel into frame fixtures at the live client's available size.
-- Music is separate, PvP belongs to Honor, and every visible card fits.
local function check(ok, message) if not ok then error("CHECK FAILED: " .. message, 2) end end
local widget
local methods = {}
function methods:SetPoint(...) self.points[#self.points + 1] = {...} end
function methods:ClearAllPoints() self.points = {} end
function methods:SetSize(w, h) self.width, self.height = w, h end
function methods:SetWidth(w) self.width = w end
function methods:SetHeight(h) self.height = h end
function methods:GetWidth() return self.width or 0 end
function methods:GetHeight() return self.height or 0 end
function methods:GetChildren() return unpack(self.children) end
function methods:CreateTexture() return widget() end
function methods:CreateFontString() return widget() end
function methods:SetText(text) self.text = text end
function methods:SetScript(event, fn) self.scripts[event] = fn end
function methods:HookScript(event, fn) self.scripts[event] = fn end
function methods:Hide() self.shown = false end
function methods:Show() self.shown = true end
function methods:IsVisible() return self.shown end
local noop = function() end
widget = function(parent)
    local value = setmetatable({ points = {}, children = {}, scripts = {}, shown = true,
        width = 0, height = 0, _combatTriggerId = false, _combatTriggerTitle = "" },
        { __index = function(_, key) return methods[key] or noop end })
    if parent then parent.children[#parent.children + 1] = value end
    return value
end
function CreateFrame(_, _, parent) return widget(parent) end
local pager
local ui = {}
function ui:CreatePager(host, opts)
    pager = { frames = {}, page = 1, pageCount = opts.pages, tabLabels = opts.tabs,
        GetPage = function(self) return self.page end }
    for index = 1, opts.pages do
        pager.frames[index] = widget(host)
        pager.frames[index]:SetSize(620, 296)
    end
    return pager
end
_G.RGXFramework = { GetUI = function() return ui end }
_G.BLU = {
    Modules = { design = {
        Colors = { Primary = {0, 1, 1} }, Backdrops = {},
        ApplyBackdrop = noop,
        CreateButton = function(_, parent) return widget(parent) end,
    } },
    db = {}, PrintDebug = noop, Hex = function() return "|cff05dffa" end,
    Color = function(_, ...) return ... end,
}
assert(loadfile("core/interface/options/combat.lua"))("BLU_Forever")
local panel = widget()
BLU.CreateCombatPanel(panel)
check(pager.pageCount > 1, "trigger categories and music use framework-owned pages")
check(pager.tabLabels and #pager.tabLabels == pager.pageCount, "each page gets a pill sub-category label")
local expected = {
    combat_start_sound = true, combat_end_sound = true, lust_sound = true,
    low_health = true, execute_window = true, proc_trigger = true,
    power_infusion = true, critical_hit = true, critical_heal = true,
    resource_capped = true, resource_low = true, target_lost = true,
    interrupt = true, encounterend = true, encountervictory = true,
    combat_music_track = true,
}
local seen = {}
local musicPages = 0
for pageIndex, frame in ipairs(pager.frames) do
    local count = 0
    local containsMusic = false
    for _, row in ipairs(frame.children) do
        if row.shown then
            count = count + 1
            local id = row._combatTriggerId
            check(id and not seen[id], "each visible trigger has one owner")
            check(expected[id], "visible rows correspond to supported triggers")
            seen[id] = true
            containsMusic = containsMusic or id == "combat_music_track"
            local point = row.points[1]
            check(-point[3] + row.height <= frame.height + 0.01, "card fits vertically")
            check(point[2] + row.width <= frame.width + 0.01, "card fits horizontally")
            if id == "combat_music_track" then
                check(row.width == frame.width, "music card uses the full page width")
            end
        end
    end
    check(count > 0 and count <= 8, "every declared page has content within its row capacity")
    if containsMusic then
        musicPages = musicPages + 1
        check(count == 1, "music is isolated from triggers")
    end
end
check(musicPages == 1, "exactly one dedicated music page exists")
for id in pairs(expected) do check(seen[id], "supported trigger is rendered: " .. id) end
check(not seen.pvpvictory, "PvP Victory is not duplicated in Combat")
local file = assert(io.open("modules/Combat/Combat.lua", "r"))
local runtime = file:read("*a"); file:close()
check(not runtime:find("Combat:OnPvPVictory", 1, true), "Combat has no duplicate victory subscription")
file = assert(io.open("core/interface/options/tabs.lua", "r"))
local tabs = file:read("*a"); file:close()
check(tabs:find('text = "Honor"', 1, true), "Honor keeps its name")
print("COMBAT PAGE FIT OK (complete trigger inventory, bounded categories, isolated full-width music, Honor owns PvP)")
