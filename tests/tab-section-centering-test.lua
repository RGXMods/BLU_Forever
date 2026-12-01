-- Exercise the real strip layout: the taller event block must extend equally
-- above and below management, including after hidden-tab and width changes.
local function check(value, message)
    if not value then error("CHECK FAILED: " .. message, 2) end
end
_G.BLU = { Modules = {} }
assert(loadfile("core/interface/options/tabs.lua"))("BLU_Forever")
local tabs = BLU.Modules.tabs
local width = 660
tabs:SetContainer({ GetWidth = function() return width end })
BLU.OptionsTabs = {
    { row = 1, col = 1 }, { row = 1, col = 2 },
    { row = 2, col = 1 }, { row = 2, col = 2 },
    { row = 1, col = 3 }, { row = 2, col = 3 }, { row = 3, col = 3 },
}
tabs.buttons = {}
for index = 1, #BLU.OptionsTabs do
    tabs.buttons[index] = {
        UpdatePosition = function(self) self.appliedY = self.tabY end,
        Show = function(self) self.shown = true end,
        Hide = function(self) self.shown = false end,
    }
end
check(tabs:RefreshLayout() == 3, "event block reserves three rows")
local b = tabs.buttons
check(b[1].tabY == -22.5 and b[3].tabY == -47.5, "management shifts down by half a row")
check(b[5].tabY == -10 and b[7].tabY == -60, "events keep all three rows")
local managementCenter = (b[1].tabY + b[3].tabY - 22) / 2
local eventCenter = (b[5].tabY + b[7].tabY - 22) / 2
check(managementCenter == eventCenter, "section vertical centers match")
check(b[5].tabY - b[1].tabY == b[3].tabY - b[7].tabY,
    "events extend equally above and below management")
check(b[1].tabX == 8 and b[2].tabX == 108 and b[5].tabX == 220,
    "existing column widths and divider gap remain unchanged")
check(b[1].appliedY == b[1].tabY, "computed Y reaches button positioning")
width = 800
tabs:RefreshLayout()
check(b[1].tabY == -22.5, "resize preserves centered sections")
BLU.OptionsTabs[7].hidden = true
check(tabs:RefreshLayout() == 2, "hidden third row no longer contributes height")
check(b[1].tabY == b[5].tabY and b[3].tabY == b[6].tabY,
    "equal-height sections retain their original alignment")
check(not b[7].shown, "hidden tab stays hidden")
BLU.OptionsTabs[7].hidden = false
tabs:RefreshLayout()
check(b[1].tabY == -22.5 and b[7].shown, "restoring third row restores centering")
local file = assert(io.open("core/interface/options/tabs.lua", "r"))
local source = file:read("*a")
file:close()
check(source:find("local yOffset = self.tabY or", 1, true),
    "real UpdatePosition honors the section offset, including OnShow")
BLU.PrintDebug = function() end
tabs:Init()
local reserved = {}
for _, spec in ipairs(BLU.OptionsTabs) do
    if spec.row == 3 and spec.col >= 4 then
        check(spec.placeholder and spec.greyed, "reserved button is disabled and styled as a placeholder")
        check(not spec.feature and not spec.eventType and not spec.create,
            "reserved button does not advertise a runtime feature")
        reserved[spec.col] = true
    end
end
check(reserved[4] and reserved[5] and reserved[6], "all three remaining bottom event slots are filled")
print("TAB SECTION CENTERING OK (shared centers, equal overhang, resize, hide/show, unchanged columns)")
