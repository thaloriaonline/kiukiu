function onUse(cid, item, frompos, item2, topos)
    local outfits = {
    {storage = 8470002, storage2 = 9939, itemId = 8325, addons = {540, 539}, message = 'Golden outfit'},
    {storage = 8470001, storage2 = 9938, itemId = 8326, addons = {521, 522}, message = 'Newly Wed'},
    {storage = 8470003, storage2 = 9909, itemId = 8327, addons = {509, 510}, message = 'Oriental'},
    {storage = 8470004, storage2 = 9908, itemId = 8328, addons = {507, 508}, message = 'Druid'},
    {storage = 8470005, storage2 = 9911, itemId = 8329, addons = {513, 514}, message = 'Assassin'},
    {storage = 8470006, storage2 = 9900, itemId = 8330, addons = {492, 491}, message = 'New Citizen'},
    {storage = 8470007, storage2 = 9901, itemId = 8553, addons = {493, 494}, message = 'New Hunter'},
    {storage = 8470009, storage2 = 9903, itemId = 8556, addons = {497, 498}, message = 'New Knight'},
    {storage = 8470011, storage2 = 9904, itemId = 8557, addons = {499, 500}, message = 'New Nobleman'},
    {storage = 8470013, storage2 = 9906, itemId = 8558, addons = {503, 504}, message = 'New Warrior'},
    {storage = 8470014, storage2 = 9907, itemId = 8559, addons = {505, 506}, message = 'Barbarian'},
    {storage = 8470015, storage2 = 9910, itemId = 8560, addons = {511, 512}, message = 'Wizard'},
    {storage = 8470016, storage2 = 9912, itemId = 8561, addons = {515, 516}, message = 'Beggar'},
    {storage = 8470017, storage2 = 9913, itemId = 8562, addons = {517, 518}, message = 'Brotherhood'},
    {storage = 8470018, storage2 = 9914, itemId = 8563, addons = {519, 520}, message = 'Demon Hunter'},
    {storage = 8470019, storage2 = 9915, itemId = 8564, addons = {523, 524}, message = 'Jester'},
    {storage = 8470020, storage2 = 9916, itemId = 8565, addons = {525, 526}, message = 'Nightmare'},
    {storage = 8470021, storage2 = 9917, itemId = 8566, addons = {527, 528}, message = 'Norseman'},
    {storage = 8470022, storage2 = 9918, itemId = 8567, addons = {529, 530}, message = 'Pirate'},
    {storage = 8470023, storage2 = 9919, itemId = 8568, addons = {531, 532}, message = 'Shaman'},
    {storage = 8470024, storage2 = 9920, itemId = 8569, addons = {533, 534}, message = 'Warmaster'},
    {storage = 8470025, storage2 = 9921, itemId = 8570, addons = {535, 536}, message = 'Wayfarer'},
    {storage = 8470026, storage2 = 9922, itemId = 8571, addons = {537, 538}, message = 'Yalaharian'},
    {storage = 8470027, storage2 = 9923, itemId = 8572, addons = {542, 541}, message = 'Afflicted'},
    {storage = 8470028, storage2 = 9924, itemId = 8573, addons = {551, 552}, message = 'Champion'},
    {storage = 8470029, storage2 = 9925, itemId = 8574, addons = {553, 554}, message = 'Chaos Acolyte'},
    {storage = 8470030, storage2 = 9926, itemId = 8575, addons = {557, 558}, message = 'Crystal Warlord'},
    {storage = 8470031, storage2 = 9927, itemId = 8576, addons = {559, 560}, message = 'Death Herald'},
    {storage = 8470032, storage2 = 9928, itemId = 8577, addons = {571, 572}, message = 'Elementalist'},
    {storage = 8470033, storage2 = 9929, itemId = 8578, addons = {573, 574}, message = 'Entrepreneur'},
    {storage = 8470034, storage2 = 9930, itemId = 8579, addons = {577, 578}, message = 'Festive'},
    {storage = 8470035, storage2 = 9931, itemId = 8580, addons = {579, 580}, message = 'Grove Keeper'},
    {storage = 8470036, storage2 = 9932, itemId = 8581, addons = {587, 588}, message = 'Herbalist'},
    {storage = 8470037, storage2 = 9933, itemId = 8582, addons = {591, 592}, message = 'Insectoid'},
    {storage = 8470038, storage2 = 9934, itemId = 8583, addons = {597, 598}, message = 'Lupine Warden'},
    {storage = 8470039, storage2 = 9935, itemId = 8584, addons = {599, 600}, message = 'Makeshift Warrior'},
    {storage = 8470040, storage2 = 9936, itemId = 8585, addons = {631, 632}, message = 'Soil Guardian'},
    {storage = 8470041, storage2 = 9937, itemId = 8586, addons = {633, 634}, message = 'Spirit Caller'},
    {storage = 8470008, storage2 = 9902, itemId = 8587, addons = {495, 496}, message = 'New Mage'},
    {storage = 8470012, storage2 = 9905, itemId = 8588, addons = {501, 502}, message = 'New Summoner'},
}
    for _, outfit in ipairs(outfits) do		
		
		-- if (getPlayerStorageValue(cid, outfit.storage) <= 0 and item.itemid == outfit.itemId and item.itemid == 8587) then -- 495 Mulher 496 Homem
			-- setPlayerStorageValue(cid, 8470008, 3)
			-- setPlayerStorageValue(cid, 9902, 1)
			-- if getPlayerSex(cid) == 0 then
				-- doPlayerAddOutfit(cid, 495, 3)
				-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received outfit and all addons of ' .. outfit.message .. '.')
				-- doRemoveItem(item.uid, 1)
				-- return true
			-- else
				-- doPlayerAddOutfit(cid, 496, 1)
				-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received outfit and all addons of ' .. outfit.message .. '.')
				-- doRemoveItem(item.uid, 1)
				-- return true
			-- end			
		
		-- elseif (getPlayerStorageValue(cid, outfit.storage) <= 0 and item.itemid == outfit.itemId and item.itemid == 8588) then -- 501 Mulher 502 Homem
			-- setPlayerStorageValue(cid, 8470012, 3)
			-- setPlayerStorageValue(cid, 9905, 1)
			-- if getPlayerSex(cid) == 0 then
				-- doPlayerAddOutfit(cid, 501, 1)
				-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received outfit and all addons of ' .. outfit.message .. '.')
				-- doRemoveItem(item.uid, 1)
				-- return true
			-- else
				-- doPlayerAddOutfit(cid, 502, 3)
				-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received outfit and all addons of ' .. outfit.message .. '.')
				-- doRemoveItem(item.uid, 1)
				-- return true
			-- end
		
        if (getPlayerStorageValue(cid, outfit.storage) <= 0 and item.itemid == outfit.itemId) then
            setPlayerStorageValue(cid, outfit.storage, 3)
            setPlayerStorageValue(cid, outfit.storage2, 1)
            doPlayerAddOutfit(cid, outfit.addons[1], 3)
            doPlayerAddOutfit(cid, outfit.addons[2], 3)
            doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received outfit and all addons of ' .. outfit.message .. '.')
            doRemoveItem(item.uid, 1)
            return true
		
        elseif getPlayerStorageValue(cid, outfit.storage) > 0 and item.itemid == outfit.itemId then
            doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You already own this outfit.')
            return true
        end
		
    end

    return false
end


-- if getPlayerStorageValue(cid,8470007) <= 0 and item.itemid == 8553 then  -- new hunter
        -- setPlayerStorageValue(cid,8470007, 3)
		-- setPlayerStorageValue(cid,9901, 1)
        -- doPlayerAddOutfit(cid,493, 3)
        -- doPlayerAddOutfit(cid,494, 3)
        -- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received all addons of new hunter outfit.')
        -- doRemoveItem(item.uid, 1)
-- else
	-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You already own this outfit.')
-- end




-- function onUse(cid, item, frompos, item2, topos)
-- if getPlayerStorageValue(cid,8470002) <= 0 and item.itemid == 8325 then   --Golden outfit  OK ARRUMADO
        -- setPlayerStorageValue(cid,8470002, 3)
		-- setPlayerStorageValue(cid,9939, 1)
        -- doPlayerAddOutfit(cid,540, 3)
        -- doPlayerAddOutfit(cid,539, 3)
        -- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received all addons of golden outfit.')
        -- doRemoveItem(item.uid, 1)
-- else
	-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You already own this outfit.')
-- end
-- if getPlayerStorageValue(cid,8470001) <= 0 and item.itemid == 8326 then  -- Newly Wed
        -- setPlayerStorageValue(cid,8470001, 3)
		-- setPlayerStorageValue(cid,9938, 1)
        -- doPlayerAddOutfit(cid,521, 1)
        -- doPlayerAddOutfit(cid,522, 1)
        -- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received all addons of summoner male outfit.')
        -- doRemoveItem(item.uid, 1)
-- else
	-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You already own this outfit.')
-- end
-- if getPlayerStorageValue(cid,8470003) <= 0 and item.itemid == 8327 then  -- Oriental
        -- setPlayerStorageValue(cid,8470003, 3)
		-- setPlayerStorageValue(cid,9909, 1)
        -- doPlayerAddOutfit(cid,509, 3)
        -- doPlayerAddOutfit(cid,510, 3)
        -- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received all addons of oriental outfit.')
        -- doRemoveItem(item.uid, 1)
-- else
	-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You already own this outfit.')
-- end
-- if getPlayerStorageValue(cid,8470004) <= 0 and item.itemid == 8328 then  -- Druid
        -- setPlayerStorageValue(cid,8470004, 3)
		-- setPlayerStorageValue(cid,9908, 1)
        -- doPlayerAddOutfit(cid,507, 3)
        -- doPlayerAddOutfit(cid,508, 3)
        -- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received all addons of druid outfit.')
        -- doRemoveItem(item.uid, 1)
-- else
	-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You already own this outfit.')
-- end
-- if getPlayerStorageValue(cid,8470005) <= 0 and item.itemid == 8329 then  -- Assassin
        -- setPlayerStorageValue(cid,8470005, 3)
		-- setPlayerStorageValue(cid,9911, 1)
        -- doPlayerAddOutfit(cid,513, 3)
        -- doPlayerAddOutfit(cid,514, 3)
        -- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received all addons of assassin outfit.')
        -- doRemoveItem(item.uid, 1)
-- else
	-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You already own this outfit.')
-- end
-- if getPlayerStorageValue(cid,8470006) <= 0 and item.itemid == 8330 then  -- new citizen
        -- setPlayerStorageValue(cid,8470006, 3)
		-- setPlayerStorageValue(cid,9900, 1)
        -- doPlayerAddOutfit(cid,492, 3)
        -- doPlayerAddOutfit(cid,491, 3)
        -- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received all addons of new citizen outfit.')
        -- doRemoveItem(item.uid, 1)
-- else
	-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You already own this outfit.')
-- end
-- if getPlayerStorageValue(cid,8470007) <= 0 and item.itemid == 8553 then  -- new hunter
        -- setPlayerStorageValue(cid,8470007, 3)
		-- setPlayerStorageValue(cid,9901, 1)
        -- doPlayerAddOutfit(cid,493, 3)
        -- doPlayerAddOutfit(cid,494, 3)
        -- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received all addons of new hunter outfit.')
        -- doRemoveItem(item.uid, 1)
-- else
	-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You already own this outfit.')
-- end
-- if getPlayerStorageValue(cid,8470009) <= 0 and item.itemid == 8556 then  -- New knight
        -- setPlayerStorageValue(cid,8470009, 3)
		-- setPlayerStorageValue(cid,9903, 1)
        -- doPlayerAddOutfit(cid,497, 3)
        -- doPlayerAddOutfit(cid,498, 3)
        -- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received all addons of new knight outfit.')
        -- doRemoveItem(item.uid, 1)
-- else
	-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You already own this outfit.')
-- end
-- if getPlayerStorageValue(cid,8470011) <= 0 and item.itemid == 8557 then  -- New Nobleman
        -- setPlayerStorageValue(cid,8470011, 3)
		-- setPlayerStorageValue(cid,9904, 1)
        -- doPlayerAddOutfit(cid,499, 3)
        -- doPlayerAddOutfit(cid,500, 3)
        -- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received all addons of new nobleman outfit.')
        -- doRemoveItem(item.uid, 1)
-- else
	-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You already own this outfit.')
-- end
-- if getPlayerStorageValue(cid,8470013) <= 0 and item.itemid == 8558 then  -- New Warrior
        -- setPlayerStorageValue(cid,8470013, 3)
		-- setPlayerStorageValue(cid,9906, 1)
        -- doPlayerAddOutfit(cid,503, 3)
        -- doPlayerAddOutfit(cid,504, 3)
        -- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received all addons of new warrior outfit.')
        -- doRemoveItem(item.uid, 1)
-- else
	-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You already own this outfit.')
-- end
-- if getPlayerStorageValue(cid,8470014) <= 0 and item.itemid == 8559 then  -- Barbarian
        -- setPlayerStorageValue(cid,8470014, 3)
		-- setPlayerStorageValue(cid,9907, 1)
        -- doPlayerAddOutfit(cid,505, 3)
        -- doPlayerAddOutfit(cid,506, 3)
        -- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received all addons of barbarian outfit.')
        -- doRemoveItem(item.uid, 1)
-- else
	-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You already own this outfit.')
-- end
-- if getPlayerStorageValue(cid,8470015) <= 0 and item.itemid == 8560 then  -- Wizzard
        -- setPlayerStorageValue(cid,8470015, 3)
		-- setPlayerStorageValue(cid,9910, 1)
        -- doPlayerAddOutfit(cid,511, 3)
        -- doPlayerAddOutfit(cid,512, 3)
        -- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received all addons of wizzard outfit.')
        -- doRemoveItem(item.uid, 1)
-- else
	-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You already own this outfit.')
-- end
-- if getPlayerStorageValue(cid,8470016) <= 0 and item.itemid == 8561 then  -- Beggar
        -- setPlayerStorageValue(cid,8470016, 3)
		-- setPlayerStorageValue(cid,9912, 1)
        -- doPlayerAddOutfit(cid,515, 3)
        -- doPlayerAddOutfit(cid,516, 3)
        -- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received all addons of beggar outfit.')
        -- doRemoveItem(item.uid, 1)
-- else
	-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You already own this outfit.')
-- end
-- if getPlayerStorageValue(cid,8470017) <= 0 and item.itemid == 8562 then  -- Brotherhood
        -- setPlayerStorageValue(cid,8470017, 3)
		-- setPlayerStorageValue(cid,9913, 1)
        -- doPlayerAddOutfit(cid,517, 3)
        -- doPlayerAddOutfit(cid,518, 3)
        -- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received all addons of brotherhood outfit.')
        -- doRemoveItem(item.uid, 1)
-- else
	-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You already own this outfit.')
-- end
-- if getPlayerStorageValue(cid,8470018) <= 0 and item.itemid == 8563 then  -- Demon Hunter
        -- setPlayerStorageValue(cid,8470018, 3)
		-- setPlayerStorageValue(cid,9914, 1)
        -- doPlayerAddOutfit(cid,519, 3)
        -- doPlayerAddOutfit(cid,520, 3)
        -- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received all addons of demon hunter outfit.')
        -- doRemoveItem(item.uid, 1)
-- else
	-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You already own this outfit.')
-- end
-- if getPlayerStorageValue(cid,8470019) <= 0 and item.itemid == 8564 then  -- Jester
        -- setPlayerStorageValue(cid,8470019, 3)
		-- setPlayerStorageValue(cid,9915, 1)
        -- doPlayerAddOutfit(cid,523, 3)
        -- doPlayerAddOutfit(cid,524, 3)
        -- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received all addons of jester outfit.')
        -- doRemoveItem(item.uid, 1)
-- else
	-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You already own this outfit.')
-- end
-- if getPlayerStorageValue(cid,8470020) <= 0 and item.itemid == 8565 then  -- Nightmare
        -- setPlayerStorageValue(cid,8470020, 3)
		-- setPlayerStorageValue(cid,9916, 1)
        -- doPlayerAddOutfit(cid,525, 3)
        -- doPlayerAddOutfit(cid,526, 3)
        -- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received all addons of nightmare outfit.')
        -- doRemoveItem(item.uid, 1)
-- else
	-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You already own this outfit.')
-- end
-- if getPlayerStorageValue(cid,8470021) <= 0 and item.itemid == 8566 then  -- Norseman
        -- setPlayerStorageValue(cid,8470021, 3)
		-- setPlayerStorageValue(cid,9917, 1)
        -- doPlayerAddOutfit(cid,527, 3)
        -- doPlayerAddOutfit(cid,528, 3)
        -- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received all addons of norseman outfit.')
        -- doRemoveItem(item.uid, 1)
-- else
	-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You already own this outfit.')
-- end
-- if getPlayerStorageValue(cid,8470022) <= 0 and item.itemid == 8567 then  -- Pirate
        -- setPlayerStorageValue(cid,8470022, 3)
		-- setPlayerStorageValue(cid,9918, 1)
        -- doPlayerAddOutfit(cid,529, 3)
        -- doPlayerAddOutfit(cid,530, 3)
        -- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received all addons of pirate outfit.')
        -- doRemoveItem(item.uid, 1)
-- else
	-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You already own this outfit.')
-- end
-- if getPlayerStorageValue(cid,8470023) <= 0 and item.itemid == 8568 then  -- Shaman
        -- setPlayerStorageValue(cid,8470023, 3)
		-- setPlayerStorageValue(cid,9919, 1)
        -- doPlayerAddOutfit(cid,531, 3)
        -- doPlayerAddOutfit(cid,532, 3)
        -- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received all addons of shaman outfit.')
        -- doRemoveItem(item.uid, 1)
-- else
	-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You already own this outfit.')
-- end
-- if getPlayerStorageValue(cid,8470024) <= 0 and item.itemid == 8569 then  -- Warmaster
        -- setPlayerStorageValue(cid,8470024, 3)
		-- setPlayerStorageValue(cid,9920, 1)
        -- doPlayerAddOutfit(cid,533, 3)
        -- doPlayerAddOutfit(cid,534, 3)
        -- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received all addons of warmaster outfit.')
        -- doRemoveItem(item.uid, 1)
-- else
	-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You already own this outfit.')
-- end
-- if getPlayerStorageValue(cid,8470025) <= 0 and item.itemid == 8570 then  -- Wayfarer
        -- setPlayerStorageValue(cid,8470025, 3)
		-- setPlayerStorageValue(cid,9921, 1)
        -- doPlayerAddOutfit(cid,535, 3)
        -- doPlayerAddOutfit(cid,536, 3)
        -- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received all addons of wayfarer outfit.')
        -- doRemoveItem(item.uid, 1)
-- else
	-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You already own this outfit.')
-- end
-- if getPlayerStorageValue(cid,8470026) <= 0 and item.itemid == 8571 then  -- Yalaharian
        -- setPlayerStorageValue(cid,8470026, 3)
		-- setPlayerStorageValue(cid,9922, 1)
        -- doPlayerAddOutfit(cid,537, 3)
        -- doPlayerAddOutfit(cid,538, 3)
        -- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received all addons of yalaharian outfit.')
        -- doRemoveItem(item.uid, 1)
-- else
	-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You already own this outfit.')
-- end
-- if getPlayerStorageValue(cid,8470027) <= 0 and item.itemid == 8572 then  -- Afflicted
        -- setPlayerStorageValue(cid,8470027, 3)
		-- setPlayerStorageValue(cid,9923, 1)
        -- doPlayerAddOutfit(cid,542, 3)
        -- doPlayerAddOutfit(cid,541, 3)
        -- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received all addons of afflicted outfit.')
        -- doRemoveItem(item.uid, 1)
-- else
	-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You already own this outfit.')
-- end
-- if getPlayerStorageValue(cid,8470028) <= 0 and item.itemid == 8573 then  -- Champion
        -- setPlayerStorageValue(cid,8470028, 3)
		-- setPlayerStorageValue(cid,9924, 1)
        -- doPlayerAddOutfit(cid,551, 3)
        -- doPlayerAddOutfit(cid,552, 3)
        -- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received all addons of champion outfit.')
        -- doRemoveItem(item.uid, 1)
-- else
	-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You already own this outfit.')
-- end
-- if getPlayerStorageValue(cid,8470029) <= 0 and item.itemid == 8574 then  -- Chaos Acolyte
        -- setPlayerStorageValue(cid,8470029, 3)
		-- setPlayerStorageValue(cid,9925, 1)
        -- doPlayerAddOutfit(cid,553, 3)
        -- doPlayerAddOutfit(cid,554, 3)
        -- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received all addons of chaos acolyte outfit.')
        -- doRemoveItem(item.uid, 1)
-- else
	-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You already own this outfit.')
-- end
-- if getPlayerStorageValue(cid,8470030) <= 0 and item.itemid == 8575 then  -- Crystal Warlord
        -- setPlayerStorageValue(cid,8470030, 3)
		-- setPlayerStorageValue(cid,9926, 1)
        -- doPlayerAddOutfit(cid,557, 3)
        -- doPlayerAddOutfit(cid,558, 3)
        -- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received all addons of crystal warlord outfit.')
        -- doRemoveItem(item.uid, 1)
-- else
	-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You already own this outfit.')
-- end
-- if getPlayerStorageValue(cid,8470031) <= 0 and item.itemid == 8576 then  -- Death Herald
        -- setPlayerStorageValue(cid,8470031, 3)
		-- setPlayerStorageValue(cid,9927, 1)
        -- doPlayerAddOutfit(cid,559, 3)
        -- doPlayerAddOutfit(cid,560, 3)
        -- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received all addons of death herald outfit.')
        -- doRemoveItem(item.uid, 1)
-- else
	-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You already own this outfit.')
-- end
-- if getPlayerStorageValue(cid,8470032) <= 0 and item.itemid == 8577 then  -- Elementalist
        -- setPlayerStorageValue(cid,8470032, 3)
		-- setPlayerStorageValue(cid,9928, 1)
        -- doPlayerAddOutfit(cid,571, 3)
        -- doPlayerAddOutfit(cid,572, 3)
        -- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received all addons of elementalist outfit.')
        -- doRemoveItem(item.uid, 1)
-- else
	-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You already own this outfit.')
-- end
-- if getPlayerStorageValue(cid,8470033) <= 0 and item.itemid == 8578 then  -- Entrepreneur
        -- setPlayerStorageValue(cid,8470033, 3)
		-- setPlayerStorageValue(cid,9929, 1)
        -- doPlayerAddOutfit(cid,573, 3)
        -- doPlayerAddOutfit(cid,574, 3)
        -- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received all addons of entrepreneur outfit.')
        -- doRemoveItem(item.uid, 1)
-- else
	-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You already own this outfit.')
-- end
-- if getPlayerStorageValue(cid,8470034) <= 0 and item.itemid == 8579 then  -- Festive
        -- setPlayerStorageValue(cid,8470034, 3)
		-- setPlayerStorageValue(cid,9930, 1)
        -- doPlayerAddOutfit(cid,577, 3)
        -- doPlayerAddOutfit(cid,578, 3)
        -- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received all addons of festive outfit.')
        -- doRemoveItem(item.uid, 1)
-- else
	-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You already own this outfit.')
-- end
-- if getPlayerStorageValue(cid,8470035) <= 0 and item.itemid == 8580 then  -- Grove Keeper
        -- setPlayerStorageValue(cid,8470035, 3)
		-- setPlayerStorageValue(cid,9931, 1)
        -- doPlayerAddOutfit(cid,579, 3)
        -- doPlayerAddOutfit(cid,580, 3)
        -- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received all addons of grove keeper outfit.')
        -- doRemoveItem(item.uid, 1)
-- else
	-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You already own this outfit.')
-- end
-- if getPlayerStorageValue(cid,8470036) <= 0 and item.itemid == 8581 then  -- Herbalist
        -- setPlayerStorageValue(cid,8470036, 3)
		-- setPlayerStorageValue(cid,9932, 1)
        -- doPlayerAddOutfit(cid,587, 3)
        -- doPlayerAddOutfit(cid,588, 3)
        -- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received all addons of herbalist outfit.')
        -- doRemoveItem(item.uid, 1)
-- else
	-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You already own this outfit.')
-- end
-- if getPlayerStorageValue(cid,8470037) <= 0 and item.itemid == 8582 then  -- Insectoid
        -- setPlayerStorageValue(cid,8470037, 3)
		-- setPlayerStorageValue(cid,9933, 1)
        -- doPlayerAddOutfit(cid,591, 3)
        -- doPlayerAddOutfit(cid,592, 3)
        -- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received all addons of insectoid outfit.')
        -- doRemoveItem(item.uid, 1)
-- else
	-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You already own this outfit.')
-- end
-- if getPlayerStorageValue(cid,8470038) <= 0 and item.itemid == 8583 then  -- Lupine Warden
        -- setPlayerStorageValue(cid,8470038, 3)
		-- setPlayerStorageValue(cid,9934, 1)
        -- doPlayerAddOutfit(cid,597, 3)
        -- doPlayerAddOutfit(cid,598, 3)
        -- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received all addons of lupine warden outfit.')
        -- doRemoveItem(item.uid, 1)
-- else
	-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You already own this outfit.')
-- end
-- if getPlayerStorageValue(cid,8470039) <= 0 and item.itemid == 8584 then  -- Makeshift Warrior
        -- setPlayerStorageValue(cid,8470039, 3)
		-- setPlayerStorageValue(cid,9935, 1)
        -- doPlayerAddOutfit(cid,599, 3)
        -- doPlayerAddOutfit(cid,600, 3)
        -- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received all addons of makeshift warden outfit.')
        -- doRemoveItem(item.uid, 1)
-- else
	-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You already own this outfit.')
-- end
-- if getPlayerStorageValue(cid,8470040) <= 0 and item.itemid == 8585 then  -- Soil Guardian
        -- setPlayerStorageValue(cid,8470040, 3)
		-- setPlayerStorageValue(cid,9936, 1)
        -- doPlayerAddOutfit(cid,631, 3)
        -- doPlayerAddOutfit(cid,632, 3)
        -- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received all addons of soil guardian outfit.')
        -- doRemoveItem(item.uid, 1)
-- else
	-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You already own this outfit.')
-- end
-- if getPlayerStorageValue(cid,8470041) <= 0 and item.itemid == 8586 then  -- Spirit Caller
        -- setPlayerStorageValue(cid,8470041, 3)
		-- setPlayerStorageValue(cid,9937, 1)
        -- doPlayerAddOutfit(cid,633, 3)
        -- doPlayerAddOutfit(cid,634, 3)
        -- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received all addons of spirit caller outfit.')
        -- doRemoveItem(item.uid, 1)
-- else
	-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You already own this outfit.')
-- end
-- if getPlayerStorageValue(cid,8470008) <= 0 and item.itemid == 8587 then  -- Female new mage
	-- if getPlayerSex(cid) == 0 then
        -- setPlayerStorageValue(cid,8470008, 3)
		-- setPlayerStorageValue(cid,9902, 1)
        -- doPlayerAddOutfit(cid,495, 3)
        -- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received all addons of female new mage outfit.')
        -- doRemoveItem(item.uid, 1)
	-- elseif getPlayerSex(cid) == 1 then
		-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'It can only be used by females.')
	-- end
-- else
	-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You already own this outfit.')
-- end
-- if getPlayerStorageValue(cid,8470012) <= 0 and item.itemid == 8588 then  -- Male new Summoner
	-- if getPlayerSex(cid) == 0 then
		-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'It can only be used by males.')
	-- elseif getPlayerSex(cid) == 1 then
        -- setPlayerStorageValue(cid,8470012, 3)
		-- setPlayerStorageValue(cid,9905, 1)
        -- doPlayerAddOutfit(cid,502, 3)
        -- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You have received all addons of male new summoner outfit.')
        -- doRemoveItem(item.uid, 1)
	-- end
-- else
	-- doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, 'You already own this outfit.')
-- end





-- return true
-- end