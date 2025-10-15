local FOODS, MAX_FOOD = {
	[8817] = {400, "Crunch."}
}, 1200

function onUse(cid, item, fromPosition, itemEx, toPosition)
	local food = FOODS[item.itemid]
	if(food == nil) then
		return false
	end

	local size = food[1]
	if(getPlayerFood(cid) + size > MAX_FOOD) then
		doPlayerSendCancel(cid, "You are full.")
		return true
	end

	doPlayerFeed(cid, size)
	--doRemoveItem(item.uid, 1)


	return true
end