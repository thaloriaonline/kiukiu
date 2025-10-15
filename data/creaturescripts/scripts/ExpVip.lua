function onLogin(cid)

local rate = 1.00 -- 10% 1.5 = 50% 2.0 = 100%
local config = {
welvip = "You have 10% exp! For being a Premium Account!",
not_vip = "Hello player, be a Premium Account and get 10% more Exp on monsters, exclusive outfits, Promotion, and access to exclusive areas.",
s = 33339, 
}
if getPlayerStorageValue(cid, 94501) > 0 then
return TRUE
else
	if getPlayerPremiumDays(cid) >= 1 then
	doPlayerSetExperienceRate(cid, rate)
	doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, config.welvip)
	else
	doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, config.not_vip)
	end
end
return TRUE
end