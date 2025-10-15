local positions = {
    {x = 32732, y = 31629, z = 7},
	{x = 32648, y = 31921, z = 11},
	{x = 32365, y = 32236, z = 7},
	{x = 32959, y = 32072, z = 7},
	{x = 32357, y = 31782, z = 7},
	{x = 33188, y = 32852, z = 8},
	{x = 33212, y = 32450, z = 1},
	{x = 33217, y = 31809, z = 8},
	{x = 32590, y = 32744, z = 7},
	{x = 31326, y = 31141, z = 5},
	{x = 32831, y = 31057, z = 7},
	{x = 31933, y = 32759, z = 7}
}

function onThink(interval)
    for _, pos in ipairs(positions) do
        local colorId = math.random(1, 255) -- Escolhe uma cor aleatória entre 1 e 255
        doSendAnimatedText(pos, "Casino", colorId)
    end
    return true
end