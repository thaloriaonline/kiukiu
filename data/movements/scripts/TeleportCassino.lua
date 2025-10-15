function onStepIn(cid, item, position, lastPosition, fromPosition, toPosition, actor)
  local config = {
  [1]  = {possTp={x = 32365, y = 32236, z = 7},  str=15441}, -- thais
  [2]  = {possTp={x = 32959, y = 32072, z = 7},  str=15442}, -- venore
  [3]  = {possTp={x = 33188, y = 32852, z = 8},  str=15443}, -- ankrahmun
  [4]  = {possTp={x = 32590, y = 32744, z = 7},  str=15444}, -- port hope
  [5]  = {possTp={x = 31933, y = 32759, z = 7},  str=15445}, -- liberty bay
  [6]  = {possTp={x = 33212, y = 32450, z = 1},  str=15446}, -- darashia
  [7]  = {possTp={x = 31326, y = 31141, z = 5},  str=15447}, -- yalahar
  [8]  = {possTp={x = 32357, y = 31782, z = 7},  str=15448}, -- carlin
  [9]  = {possTp={x = 32648, y = 31921, z = 11}, str=15449}, -- kazordoon
  [10] = {possTp={x = 32732, y = 31629, z = 7},  str=15450}, -- abdendril
  [11] = {possTp={x = 32831, y = 31057, z = 7},  str=15451}, -- svargrond
  [12] = {possTp={x = 33217, y = 31809, z = 8},  str=15452}  -- edron
}
  local possGo = {x = 32125, y = 32303, z = 5} -- poss cassino
  for array, l in ipairs(config) do
    if getTileInfo(l.possTp).creatures >= 1 then
	  setPlayerStorageValue(cid, l.str, 1)
	  doTeleportThing(cid, possGo)
	  break
	end  
  end 

  return true  
end