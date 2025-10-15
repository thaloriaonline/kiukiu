local positions = {
    {x = 32373, y = 32236, z = 7},
    {x = 32735, y = 31633, z = 7},
    {x = 32648, y = 31929, z = 11},
	{x = 32959, y = 32080, z = 7},
	{x = 32363, y = 31782, z = 7},
	{x = 33195, y = 32857, z = 8},
	{x = 33210, y = 32452, z = 1},
	{x = 33219, y = 31809, z = 8},
	{x = 32599, y = 32744, z = 7},
	{x = 31328, y = 31141, z = 5},
	{x = 32835, y = 31061, z = 7},
	{x = 31941, y = 32759, z = 7}
}

function onThink(interval)
    for _, pos in ipairs(positions) do
        local colorId = math.random(1, 255) -- Escolhe uma cor aleatória entre 1 e 255
        doSendAnimatedText(pos, "Trainer", colorId)
    end
    return true
end