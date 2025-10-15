function onUse(cid, item, frompos, item2, topos)
  if tonumber(getTileHouseInfo(getPlayerPosition(cid))) < 0 then 
    return false
  end  

  if getTileHouseInfo(getPlayerPosition(cid)) >= 1 then --Making sure it's in a house
    setPlayerStorageValue(cid,1340,os.time())
  end
end

-- function onUse(cid, item, frompos, item2, topos)
  -- local houseInfo = getTileHouseInfo(getPlayerPosition(cid))

  -- --Verifica se houseInfo não é nil e compara com 0
  -- if houseInfo and tonumber(houseInfo) < 0 then 
    -- return true  -- Retorna true, indicando que a ação foi processada, mesmo que não seja permitida.
  -- end  

  -- --Verifica se houseInfo não é nil antes de fazer a comparação
  -- if houseInfo and houseInfo >= 1 then -- Garante que está em uma casa
    -- setPlayerStorageValue(cid, 1340, os.time())
  -- end

  -- return true  -- Adicionei um return true ao final para garantir que a função sempre retorne algo
-- end