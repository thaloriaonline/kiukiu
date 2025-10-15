function onLogin(cid)

local house = getHouseByPlayerGUID(getPlayerGUID(cid))

 

if not isPremium(cid) and house then

-- doPlayerSendTextMessage(cid, 27, "Seu premium acabou e você perdeu a house.")

setHouseOwner(house, 0)

-- doTeleportThing(cid, getTownTemplePosition(getPlayerTown(cid)))

end

return true

end