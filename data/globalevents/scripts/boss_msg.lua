local positions = {
	{pos = {x = 32346, y = 32205, z = 15}, message = "Nefertum Boss"},
    {pos = {x = 32328, y = 32205, z = 15}, message = "Falkor Boss"},
    {pos = {x = 32334, y = 32205, z = 15}, message = "Devil Vorga Boss"},
    {pos = {x = 32340, y = 32205, z = 15}, message = "Azrak Kormok Boss"},
	{pos = {x = 32324, y = 32213, z = 15}, message = "Fire Dungeon"},
	{pos = {x = 32324, y = 32219, z = 15}, message = "Earth Dungeon"},
	{pos = {x = 32344, y = 32213, z = 15}, message = "Air Dungeon"},
	{pos = {x = 32344, y = 32219, z = 15}, message = "Water Dungeon"},
	{pos = {x = 32334, y = 32223, z = 15}, message = "EXIT"},
	{pos = {x = 32385, y = 31887, z = 3}, message = "EXIT"},
	{pos = {x = 32386, y = 31995, z = 3}, message = "EXIT"},
	{pos = {x = 32378, y = 31912, z = 3}, message = "EXIT"},
	{pos = {x = 32919, y = 32733, z = 9}, message = "EXIT"},
	{pos = {x = 32938, y = 32775, z = 9}, message = "EXIT"},
	{pos = {x = 32937, y = 32815, z = 9}, message = "EXIT"},	
	{pos = {x = 31714, y = 32593, z = 9}, message = "EXIT"},
	{pos = {x = 31722, y = 32620, z = 9}, message = "EXIT"},	
	{pos = {x = 31796, y = 32584, z = 9}, message = "EXIT"},	
	{pos = {x = 34123, y = 32190, z = 9}, message = "EXIT"},
	{pos = {x = 32962, y = 32841, z = 8}, message = "BOSS HUB"},
	{pos = {x = 32474, y = 32091, z = 4}, message = "BOSS HUB"},
	{pos = {x = 31491, y = 31103, z = 13}, message = "BOSS HUB"},
	{pos = {x = 31663, y = 32542, z = 8}, message = "BOSS HUB"},
	{pos = {x = 32369, y = 31715, z = 10}, message = "BOSS HUB"},
	{pos = {x = 32933, y = 32438, z = 10}, message = "BOSS HUB"},
	{pos = {x = 33019, y = 31852, z = 9}, message = "BOSS HUB"},	
	{pos = {x = 34119, y = 32216, z = 9}, message = "EXIT"},
	{pos = {x = 34119, y = 32252, z = 9}, message = "EXIT"},
	{pos = {x = 34092, y = 32260, z = 9}, message = "EXIT"},
	{pos = {x = 34075, y = 32243, z = 9}, message = "EXIT"},
	{pos = {x = 34084, y = 32212, z = 9}, message = "EXIT"},
	{pos = {x = 34119, y = 32185, z = 9}, message = "REWARD!"},	
	{pos = {x = 32334, y = 32213, z = 15}, message = "CHECK BOSS COOLDOWN"}
}

function onThink(interval)
    for _, data in ipairs(positions) do
        local colorId = math.random(1, 255) -- Escolhe uma cor aleatória entre 1 e 255
        doSendAnimatedText(data.pos, data.message, colorId) -- Envia a mensagem associada à posição
    end
    return true
end