function onStepIn(cid, item, position, lastPosition, fromPosition, toPosition, actor)
  local Poss = {
  [1]  = {possGo={x = 32369, y = 32241, z = 7},  str=16441}, -- thais
  [2]  = {possGo={x = 32957, y = 32076, z = 7},  str=16442}, -- venore
  [3]  = {possGo={x = 33194, y = 32853, z = 8},  str=16443}, -- ankrahmun
  [4]  = {possGo={x = 32594, y = 32744, z = 7},  str=16444}, -- port hope
  [5]  = {possGo={x = 31937, y = 32760, z = 7},  str=16445}, -- liberty bay
  [6]  = {possGo={x = 33213, y = 32454, z = 1},  str=16446}, -- darashia
  [7]  = {possGo={x = 31325, y = 31143, z = 5},  str=16447}, -- yalahar
  [8]  = {possGo={x = 32360, y = 31782, z = 7},  str=16448}, -- carlin
  [9]  = {possGo={x = 32649, y = 31925, z = 11}, str=16449}, -- kazordoon
  [10] = {possGo={x = 32732, y = 31634, z = 7},  str=16450}, -- abdendril
  [11] = {possGo={x = 32830, y = 31060, z = 7},  str=16451}, -- svargrond
  [12] = {possGo={x = 33217, y = 31814, z = 8},  str=16452}  -- edron
}
  local teleported = false
  for array, x in ipairs(Poss) do
    if getPlayerStorageValue(cid, x.str) >= 1 then
	  setPlayerStorageValue(cid, x.str, -1)
	  doTeleportThing(cid, x.possGo)
	  teleported = true
      break
	end  
  end
  
  if not teleported then
    local townId = getPlayerTown(cid) -- Obtém a cidade do jogador
    local templePos = getTownTemplePosition(townId) -- Obtém a posição do templo da cidade

    if templePos then
      doTeleportThing(cid, templePos) -- Teleporta para o templo da cidade
    else
      doTeleportThing(cid, {x = 32369, y = 32241, z = 7}) -- Caso dê erro, fallback para Thais
    end
  end
  
  return true  
end