-- BEGIN CONFIG VARIABLES SHOP SYSTEM --
	SHOP_OPCODE  		 = 165
	SHOP_OPCODEBUYITEM   = 166
	SHOP_OPCODEMYCOINS   = 167
	SHOP_OPCODETRANSFER  = 168
	SHOP_OPCODEHISTORY   = 169
	IDCOINS              = 8552
	QTDECOINS            = 0
	ACCOUNTID            = 0
	RESULT               = 0 
-- END CONFIG VARIABLES SHOP SYSTEM --	


-- BEGIN CONFIG VARIABLES TASK SYSTEM --
   TASK_OPCODE  	     = 215
   TASK_GETSTART         = 216
-- END CONFIG VARIABLES TASK SYSTEM --	





function getCoins(cid)
   local SQLMyCoins = " SELECT acc.premium_points FROM players pl  join accounts acc on acc.id = pl.account_id WHERE pl.id = "..getPlayerGUID(cid) ..";"
   local result = db.getResult(SQLMyCoins)
   if result:getID() ~= -1 then 
       QTDECOINS = result:getDataInt('premium_points')
   else
       QTDECOINS = 0
   end	 
end


function getHistory(cid, page)
	local SQLHistory = " SELECT item_name, data, quant, receipt_name, itemid FROM shop_transactions WHERE player_id = "..getPlayerGUID(cid).." ORDER BY DATA DESC LIMIT 50;" 
	local result = db.getResult(SQLHistory)
	local body = {}
	if result:getID() ~= -1 then
		repeat
		    local itemname = '' 
		    if result:getDataString('receipt_name') == '' then
			   itemname = result:getDataString('item_name')
			else 
			   itemname = result:getDataString('item_name') .. " Transfer for: " .. result:getDataString('receipt_name')	
			end
			local qtde     = result:getDataInt('quant')
			local data     = result:getDataString('data')
			local itemid = result:getDataInt('itemid')
			table.insert(body, {description = itemname, qtde = qtde, date = data, iditem = itemid})
		until not result:next()
	else
		return 0
    end 
	return body
end 	

function getAccountId(cid)
   local SQLIdAccount = " SELECT account_id FROM players WHERE id = "..getPlayerGUID(cid) ..";"
   local result = db.getResult(SQLIdAccount)
   if result:getID() ~= -1 then 
      ACCOUNTID = result:getDataInt('account_id')
   else
      ACCOUNTID = 0
   end	 
end

function removeCoins(quant)
   if ((quant > 0) and (ACCOUNTID > 0)) then
	   local points = QTDECOINS - quant	
       local SQLRemoveCoin = " UPDATE accounts set premium_points = " .. points .. " where id = " .. ACCOUNTID .. ";" 
       local result = db.executeQuery(SQLRemoveCoin)	 
	   if result == true then 
		 return 1
	   else 
		 return 0
	   end		
    end   
 end


 function addCoins(quant, accid)
	if ((quant > 0) and (accid > 0)) then
		local SQLaddCoin = " UPDATE accounts set premium_points = (premium_points +" .. quant .. ") where id = " .. accid .. ";" 
		local result = db.executeQuery(SQLaddCoin)	 
		if result == true then 
		  return 1
		else 
		  return 0
		end		
	 end   
  end

 function insertTransaction(cid, itemid, quant)
	local itemname = getItemNameById(itemid)
    local sqlInsert = " INSERT INTO shop_transactions (player_id, data, itemid, quant, item_name) VALUES ("..getPlayerGUID(cid)..","..db.escapeString(os.date("%Y-%m-%d"))..","..itemid..","..quant..","..db.escapeString(itemname)..")"
	local result = db.executeQuery(sqlInsert)
	if result == true then 
		doPlayerAddItem(cid, itemid,quant)
		getCoins(cid)
		return 1
	else 
		return 0
	end		
 end
 
  function insertTransactionTransfer(cid, itemid, quant, playerName)
	local itemname = getItemNameById(itemid)
    local sqlInsert = " INSERT INTO shop_transactions (player_id, data, itemid, quant, item_name, receipt_name) VALUES ("..getPlayerGUID(cid)..","..db.escapeString(os.date("%Y-%m-%d"))..","..itemid..","..quant..","..db.escapeString(itemname)..","..db.escapeString(playerName)..")"
	local result = db.executeQuery(sqlInsert)
	if result == true then 
		return 1
	else 
		return 0
	end		
 end


function onExtendedOpcode(cid, opcode, buffer)
	if opcode == 132 then
		local time = cid:getSkullTime()
		
		doSendPlayerExtendedOpcode(cid, 132, tostring(time))
		return true
    end 
	

	if opcode == SHOP_OPCODEMYCOINS then
	   getCoins(cid)
	   doSendPlayerExtendedOpcode(cid, SHOP_OPCODEMYCOINS, tostring(QTDECOINS))
	   return true	
    end	
	

	if opcode == SHOP_OPCODEBUYITEM then
	   getCoins(cid)
	   if QTDECOINS <= 0 then 
	     return false 
	   end 
	   
	   if buffer == nil then 
         return false 
       end 	
	
	   if buffer == "" then 
		 return false 
	   end 
	
	   RESULT = json.decode(buffer)
	   local result = Shop.Exist(0, RESULT[1].itemid)

	   if result[1] == nil then 
		  return false 
	   end	

	    if ((result[1] >= 1) and (QTDECOINS >= result[1])) then 
	       getAccountId(cid)
		   local amount = result[1] * RESULT[1].quant
		   Sucess = removeCoins(amount)
		  
		   if Sucess >= 1 then 
			  local retornorequest = insertTransaction(cid, RESULT[1].itemid, RESULT[1].quant)
			  if retornorequest == 1 then 
			     return doSendPlayerExtendedOpcode(cid, SHOP_OPCODEBUYITEM, QTDECOINS)
			  else 
				 return doSendPlayerExtendedOpcode(cid, SHOP_OPCODEBUYITEM, 'reject')	 
			  end	 
		    else
			  return doSendPlayerExtendedOpcode(cid, SHOP_OPCODEBUYITEM, 'reject')
		    end	
	    else 
		   return doSendPlayerExtendedOpcode(cid, SHOP_OPCODEBUYITEM, 'reject')
	    end	
	end


	if opcode == SHOP_OPCODEHISTORY then
		local history = getHistory(cid, 1)

		if history ~= 0 then 
		   return doSendPlayerExtendedOpcode(cid, SHOP_OPCODEHISTORY, json.encode(history))
		else 
		   return doSendPlayerExtendedOpcode(cid, SHOP_OPCODEHISTORY, 'reject')
		end	
	end	


    if opcode == SHOP_OPCODETRANSFER then
	    getCoins(cid)
	    if QTDECOINS <= 0 then 
		  return doSendPlayerExtendedOpcode(cid, SHOP_OPCODETRANSFER, 'reject') 
	    end 

	    local info = {}
	    info 	   = json.decode(buffer) 

	    if QTDECOINS < info[1].qtdecoins then 
	  	  return doSendPlayerExtendedOpcode(cid, SHOP_OPCODETRANSFER, 'reject') 
	    end 

	    if info[1].playername == '' then 
		  return doSendPlayerExtendedOpcode(cid, SHOP_OPCODETRANSFER, 'reject') 
	    end 

	    if QTDECOINS >= info[1].qtdecoins then 
		    if getPlayerName(cid) == info[1].playername then 
				getAccountId(cid)
	  	        local success = removeCoins(info[1].qtdecoins)

				if success == 1 then 
			 	  doPlayerAddItem(cid, IDCOINS, info[1].qtdecoins)
				  getCoins(cid)
				  insertTransactionTransfer(cid, IDCOINS, info[1].qtdecoins, info[1].playername)
				  return doSendPlayerExtendedOpcode(cid, SHOP_OPCODETRANSFER, QTDECOINS) 
				end  	
			else 
				ACCOUNTID = getAccountNumberByPlayerName(info[1].playername)
		        if ACCOUNTID <= 0 then 
			      return doSendPlayerExtendedOpcode(cid, SHOP_OPCODETRANSFER, 'reject') 
		        end	 	

				getAccountId(cid)
				local success = removeCoins(info[1].qtdecoins)

				if success == 1 then 
				  ACCOUNTID = getAccountNumberByPlayerName(info[1].playername)	
				  local result = addCoins(info[1].qtdecoins, ACCOUNTID)
				    if result == 1 then 
					  getCoins(cid)
					  insertTransactionTransfer(cid, IDCOINS, info[1].qtdecoins, info[1].playername)
					  return doSendPlayerExtendedOpcode(cid, SHOP_OPCODETRANSFER, QTDECOINS) 
				    else 
				      return doSendPlayerExtendedOpcode(cid, SHOP_OPCODETRANSFER, 'reject') 
				    end 	
				else 
				    return doSendPlayerExtendedOpcode(cid, SHOP_OPCODETRANSFER, 'reject') 	
				end 	
			end	   
	  	else 
		   return doSendPlayerExtendedOpcode(cid, SHOP_OPCODETRANSFER, 'reject') 
	  	end	
	end	

	if opcode == TASK_OPCODE then
		local info   = {}
	    info 	     = json.decode(buffer) 
		local result = json.decode(Task.getInfo(0, info[1].task))

        if getPlayerStorageValue(cid, result[1].strQuant) <= 0 then 
			setPlayerStorageValue(cid, result[1].strQuant, info[1].quant)
			return doSendPlayerExtendedOpcode(cid, TASK_OPCODE, 'Accept') 
		else 
			return doSendPlayerExtendedOpcode(cid, TASK_OPCODE, 'Started')
		end	 	
		return true 
	end		
	
	return true
end
