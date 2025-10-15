function onUse(cid, item, frompos, item2, topos)
	if frompos.x == 65535 then
		doPlayerSendCancel(cid, "Put the construction kit on the ground first.")
		return 1
	end
	if (not getTileInfo(topos).house) then
		doPlayerSendCancel(cid, "You can only open this packet in house!")
		return 1
	end
if (getTileInfo(topos).house) then
	-- Gold Tapestry
	if item.itemid == 8179 then
		doTransformItem(item.uid,8180)
	elseif item.itemid == 8180 then
		doTransformItem(item.uid,8179)
	
	-- white camource
	elseif item.itemid == 8199 then
		doTransformItem(item.uid,8198)
	elseif item.itemid == 8198 then
		doTransformItem(item.uid,8199)
		
	-- brown camource
	elseif item.itemid == 8200 then
		doTransformItem(item.uid,8201)
	elseif item.itemid == 8201 then
		doTransformItem(item.uid,8200)
	
	-- bear tapestry
	elseif item.itemid == 8202 then
		doTransformItem(item.uid,8203)
	elseif item.itemid == 8203 then
		doTransformItem(item.uid,8202)
		
	-- energy tapestry
	elseif item.itemid == 8216 then
		doTransformItem(item.uid,8217)
	elseif item.itemid == 8217 then
		doTransformItem(item.uid,8216)
		
	-- red tapestry
	elseif item.itemid == 8218 then
		doTransformItem(item.uid,8219)
	elseif item.itemid == 8219 then
		doTransformItem(item.uid,8218)
		
	-- fur tapestry
	elseif item.itemid == 8220 then
		doTransformItem(item.uid,8221)
	elseif item.itemid == 8221 then
		doTransformItem(item.uid,8220)
		
	-- boar camource
	elseif item.itemid == 8228 then
		doTransformItem(item.uid,8229)
	elseif item.itemid == 8229 then
		doTransformItem(item.uid,8228)
		
	-- balls tapestry
	elseif item.itemid == 8296 then
		doTransformItem(item.uid,8297)
	elseif item.itemid == 8297 then
		doTransformItem(item.uid,8296)
		
	-- cub tapestry
	elseif item.itemid == 8298 then
		doTransformItem(item.uid,8299)
	elseif item.itemid == 8299 then
		doTransformItem(item.uid,8298)
	
	-- flowers camource
	elseif item.itemid == 8300 then
		doTransformItem(item.uid,8301)
	elseif item.itemid == 8301 then
		doTransformItem(item.uid,8300)
		
	else
		doPlayerSendCancel(cid, "You can only open this packet in house!")
		return 0
	end
	return 1
else
	doPlayerSendCancel(cid, "You can only open this packet in house!")
end
end
