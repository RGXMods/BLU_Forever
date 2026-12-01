--=====================================================================================
-- BLU - interface/options/professions.lua
-- Profession skill-up and recipe-learned sound options
--=====================================================================================

local addonName = ...
local BLU = _G["BLU"]

function BLU.CreateProfessionPanel(panel)
    BLU:PrintDebug("[Options/Profession] Creating profession sound panel")
    local content = CreateFrame("Frame", nil, panel)
    content:SetPoint("TOPLEFT", 10, -10)
    content:SetPoint("BOTTOMRIGHT", -10, 10)

    local contentBg = content:CreateTexture(nil, "BACKGROUND")
    contentBg:SetAllPoints()
    contentBg:SetColorTexture(BLU.Color("fill", 0.04, 0.06, 0.08, 0.35))

    if not BLU.db then
        local unavailable = content:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
        unavailable:SetPoint("TOPLEFT", 0, -12)
        unavailable:SetText("|cffff6666Database not ready. Reopen this tab in a moment.|r")
        content:SetHeight(60)
        return
    end

    local titleBar = CreateFrame("Frame", nil, content, "BackdropTemplate")
    titleBar:SetPoint("TOPLEFT", 0, 0)
    titleBar:SetPoint("TOPRIGHT", 0, 0)
    titleBar:SetHeight(44)
    titleBar:SetBackdrop(BLU.Modules.design.Backdrops.Solid)
    titleBar:SetBackdropColor(BLU.Color("fill", 0.06, 0.10, 0.16, 0.95))
    titleBar:SetBackdropBorderColor(BLU.Color("border", 0.10, 0.20, 0.28, 1))

    local icon = titleBar:CreateTexture(nil, "ARTWORK")
    icon:SetSize(24, 24)
    icon:SetPoint("LEFT", 10, 0)
    icon:SetTexture("Interface\\Icons\\Trade_Blacksmithing")

    local title = titleBar:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    title:SetPoint("LEFT", icon, "RIGHT", 8, 0)
    title:SetText(BLU.Hex() .. "Profession Sounds|r")

    local switchFrame = CreateFrame("Frame", nil, titleBar)
    switchFrame:SetSize(44, 20)
    switchFrame:SetPoint("RIGHT", -10, 0)

    local switchBg = switchFrame:CreateTexture(nil, "BACKGROUND")
    switchBg:SetAllPoints()
    switchBg:SetTexture("Interface\\Buttons\\WHITE8x8")

    local toggle = CreateFrame("Button", nil, switchFrame)
    toggle:SetSize(18, 18)
    toggle:EnableMouse(true)

    local toggleBg = toggle:CreateTexture(nil, "ARTWORK")
    toggleBg:SetAllPoints()
    toggleBg:SetTexture("Interface\\Buttons\\WHITE8x8")
    toggleBg:SetVertexColor(1, 1, 1, 1)

    local status = titleBar:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    status:SetPoint("RIGHT", switchFrame, "LEFT", -6, 0)

    local function IsModuleEnabled()
        local modules = BLU.db.modules
        return not modules or modules.profession ~= false
    end

    local function UpdateToggleState(enabled)
        toggle:ClearAllPoints()
        if enabled then
            toggle:SetPoint("RIGHT", switchFrame, "RIGHT", -1, 0)
            switchBg:SetVertexColor(unpack(BLU.Modules.design.Colors.Primary))
            status:SetText("|cff00ff00ON|r")
        else
            toggle:SetPoint("LEFT", switchFrame, "LEFT", 1, 0)
            switchBg:SetVertexColor(0.3, 0.3, 0.3, 1)
            status:SetText("|cffff0000OFF|r")
        end
    end

    UpdateToggleState(IsModuleEnabled())

    toggle:SetScript("OnClick", function()
        BLU.db.modules = BLU.db.modules or {}
        local enabled = not IsModuleEnabled()
        BLU.db.modules.profession = enabled
        UpdateToggleState(enabled)
        if enabled then
            if BLU.LoadModule then BLU:LoadModule("features", "profession") end
        else
            if BLU.UnloadModule then BLU:UnloadModule("profession") end
        end
    end)

    local intro = content:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    intro:SetPoint("TOPLEFT", 0, -64)
    intro:SetPoint("TOPRIGHT", 0, -64)
    intro:SetJustifyH("LEFT")
    intro:SetWordWrap(true)
    intro:SetTextColor(BLU.Color("text", 0.6, 0.66, 0.72))
    intro:SetText("Pick sounds for profession skill gains and newly learned recipes or patterns.")

    if BLU.CreateSoundDropdown then
        BLU.CreateSoundDropdown(content, "profession_skillup", "Profession Skill-Up Sound", -102, nil)
        BLU.CreateSoundDropdown(content, "recipe_learned", "New Recipe / Pattern Sound", -182, nil)
    else
        BLU:PrintError("[Options/Profession] BLU.CreateSoundDropdown unavailable")
    end

    content:SetHeight(280)
end
