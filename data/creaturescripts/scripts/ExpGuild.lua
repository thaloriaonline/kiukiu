function onLogin(cid)
local rate = 1.05

if tonumber(getPlayerStorageValue(cid, 94501)) > 0 then
  return true
end  

local guildid = getPlayerGuildId(cid)
  if guildid <= 0 then
	return TRUE
  else
	 doPlayerSetExperienceRate(cid, rate)
	 doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You have 5% exp! For being a Guild war!")
  end
   return TRUE
end