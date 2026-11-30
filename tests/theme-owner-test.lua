local function check(ok, message) if not ok then error("CHECK FAILED: " .. message, 2) end end
local calls = {}
local function capture(name, result)
    return function() calls[#calls + 1] = name; return result end
end
local checkbox = { checkbox = {}, label = {} }
local ui = {
    CreateButton = capture("button", {}),
    CreateCheckbox = capture("checkbox", checkbox),
    CreateSection = capture("section", {}),
}
_G.RGXFramework = { GetUI = function() return ui end,
    GetDesign = function() return { CreateSectionHeader = capture("header", {}) } end }
_G.RGXDesign = { IsThemeOverride = function() return true end }
_G.BLU = { Modules = {} }
assert(loadfile("core/interface/design.lua"))("BLU_Forever")
local design = BLU.Design
design:CreateActionButton({}, "Test", 60, 22)
local made = design:CreateCheckbox({}, "Enabled")
check(made.check == checkbox.checkbox and made.text == checkbox.label, "legacy checkbox fields retain identity")
design:CreateSection({}, "Card")
design:CreateSectionHeader({}, "Header")
check(table.concat(calls, ",") == "button,checkbox,section,header", "framework owns all override control skins")
local file = assert(io.open("core/interface/options/general.lua", "r"))
local general = file:read("*a"); file:close()
check(general:find('volumeSlider:SetPoint("TOPRIGHT", soundSection.content, "TOPRIGHT", -8, -120)', 1, true),
    "channel slider spans its card instead of remaining fixed-width")
file = assert(io.open("core/interface/options/sound_panel.lua", "r"))
local sound = file:read("*a"); file:close()
check(not sound:find('volumeControl:SetPoint("CENTER", dropdownButton', 1, true),
    "volume control does not have contradictory horizontal center and edge anchors")
print("THEME OWNER OK (framework skins, checkbox contract, bounded slider anchors)")
