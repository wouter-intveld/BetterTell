-- BetterTell: /tt message (or /targettell) whispers your current target.
local BRAND = "|cffcda552Better|rTell"
local SendChat = C_ChatInfo and C_ChatInfo.SendChatMessage or SendChatMessage
local IsLoaded = C_AddOns and C_AddOns.IsAddOnLoaded or IsAddOnLoaded

local function Tell(msg)
    local name = UnitIsPlayer("target") and GetUnitName("target", true)
    if not name then
        print(BRAND .. ": target a player first.")
        return
    end
    msg = strtrim(msg or "")
    if msg == "" then
        ChatFrame_SendTell(name) -- no text: open the chat box ready to whisper them
    else
        SendChat(msg, "WHISPER", nil, name)
    end
end

-- BetterGrudges has the same /tt: with it loaded, leave the command to it and say so.
-- Checked at login, when every addon has loaded, whatever the load order.
local f = CreateFrame("Frame")
f:RegisterEvent("PLAYER_LOGIN")
f:SetScript("OnEvent", function()
    if IsLoaded("BetterGrudges") then
        print(BRAND .. ": BetterGrudges also provides /tt, so BetterTell stays out of the way. You can disable one of them.")
        return
    end
    SLASH_BETTERTELL1 = "/tt"
    SLASH_BETTERTELL2 = "/targettell"
    SlashCmdList.BETTERTELL = Tell
end)
