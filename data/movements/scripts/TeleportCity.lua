function onStepIn(cid, item, position, lastPosition, fromPosition, toPosition, actor)
  local Poss = {
    [1]  = {possGo={x = 32369, y = 32241, z = 7},  str=15441}, -- thais
    [2]  = {possGo={x = 32957, y = 32076, z = 7},  str=15442}, -- venore
    [3]  = {possGo={x = 33194, y = 32853, z = 8},  str=15443}, -- ankrahmun
    [4]  = {possGo={x = 32594, y = 32744, z = 7},  str=15444}, -- port hope
    [5]  = {possGo={x = 31937, y = 32760, z = 7},  str=15445}, -- liberty bay
    [6]  = {possGo={x = 33213, y = 32454, z = 1},  str=15446}, -- darashia
    [7]  = {possGo={x = 31325, y = 31143, z = 5},  str=15447}, -- yalahar
    [8]  = {possGo={x = 32360, y = 31782, z = 7},  str=15448}, -- carlin
    [9]  = {possGo={x = 32649, y = 31925, z = 11}, str=15449}, -- kazordoon
    [10] = {possGo={x = 32732, y = 31634, z = 7},  str=15450}, -- abdendril
    [11] = {possGo={x = 32830, y = 31060, z = 7},  str=15451}, -- svargrond
    [12] = {possGo={x = 33217, y = 31814, z = 8},  str=15452}  -- edron
  }
  local teleported2 = false

  for array, x in ipairs(Poss) do
    if getPlayerStorageValue(cid, x.str) >= 1 then
      setPlayerStorageValue(cid, x.str, -1)
      doTeleportThing(cid, x.possGo)
      teleported2 = true -- Define teleported2 como true ao teleportar
      break
    end  
  end
  
  if not teleported2 then
    doTeleportThing(cid, {x = 32369, y = 32241, z = 7}) -- thais
  end
  return true  
end
