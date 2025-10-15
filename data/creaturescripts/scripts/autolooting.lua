function onTextEdit(cid, item, newtext)
    if item.itemid == AUTOLOOTITEMID then
        if os.time() < getPlayerStorageValue(cid, "AUTOLOOTD") then
            doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "["..string.upper(AUTOLOOTSYSTEMNAME).."]: " .. (getPlayerStorageValue(cid, "AUTOLOOTD") - os.time() > 0 and "You can edit "..getItemNameById(item.itemid).." only once per "..AUTOLOOTDELAY.." seconds. " .. getPlayerStorageValue(cid, "AUTOLOOTD") - os.time() .. " second"..(getPlayerStorageValue(cid, "AUTOLOOTD") - os.time() == 1 and "" or "s").." left" or "Just wait awhile") .. ".")
            return false
        end
 
        if getItemAttribute(item.uid, 'text') and string.lower(newtext) == getItemAttribute(item.uid, 'text') then
            return false
        end
 
        local newtitems, tablecount, itemtable, notfounditems, bitems, msgs = string.explode(newtext:lower(), "\n"), 0, {}, {}, {}, ""
        if #newtitems > 0 then
            for iitem = 1, #newtitems do
                local newitc = string.explode(newtitems[iitem], ",")
                local itemname, citemname = newitc[1] or '', newitc[2] or ''
                local itemid, citemid = getItemIdByName(itemname, false), getItemIdByName(citemname, false)
                if itemname ~= '' and not itemtable[itemname] and not isInArray(notfounditems, itemname) and #newitc < 3 then
                    if tablecount == MAXAUTOLOOTITEMS then
                        msgs = msgs..(msgs ~= '' and ', y' or 'Y').."ou can only write "..MAXAUTOLOOTITEMS.." item names that you can auto loot"
                        break
                    end
                    if itemid then
                        if getItemInfo(itemid).weight ~= 0 then
                            if not isItemBackpack(itemid) then
                                if not isInArray(AUTOLOOTBLOCKEDITEM, itemid) then
                                    itemtable[itemname] = isItemBackpack(citemid) and citemname or ''
                                    tablecount = tablecount+1
                                else
                                    table.insert(bitems, itemname)
                                end
                            else
                                msgs = msgs..(msgs ~= '' and ', y' or 'Y').."ou can't auto loot bags nor backpacks"
                            end
                        else
                            msgs = msgs..(msgs ~= '' and ', y' or 'Y').."ou can't auto loot weightless items"
                        end
                    else
                        table.insert(notfounditems, itemname)
                    end
                end
            end
        end
 
        local founditemtext, count = "", 0
        if tablecount > 0 then
            for item, backpack in pairs(itemtable) do
                count = count+1
                founditemtext = founditemtext..(count == 1 and "" or "\n")..item..(backpack ~= '' and ", "..backpack or '')
            end
        end
 
        if founditemtext ~= '' then
            doItemSetAttribute(item.uid, 'text', founditemtext)
        else
            doItemEraseAttribute(item.uid, 'text')
        end
 
        if #bitems > 0 then
            local bitemtext = ""
            for bitem = 1, #bitems do
                bitemtext = bitemtext..(bitem > 1 and (bitem == #bitems and " & " or ", ") or "")..bitems[bitem]
            end
            msgs = msgs..(msgs ~= '' and ', t' or 'T').."he following item"..(#bitems == 1 and " is" or "s are").." blocked \" "..bitemtext.." \""
        end
                        
        if #notfounditems > 0 then
            local wrongitemtext = ""
            for nitem = 1, #notfounditems do
                wrongitemtext = wrongitemtext..(nitem > 1 and (nitem == #notfounditems and " & " or ", ") or "")..notfounditems[nitem]
            end
            msgs = msgs..(msgs ~= '' and ', t' or 'T')..'he following item'..(#notfounditems == 1 and ' doesn\'t' or 's don\'t')..' exist " '..wrongitemtext..' "'
        end
 
        if msgs ~= '' then
            doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "["..string.upper(AUTOLOOTSYSTEMNAME).."]: "..msgs..".")
        end
        setPlayerStorageValue(cid, "AUTOLOOTD", os.time() + AUTOLOOTDELAY)
        return false
    end
    return true
end