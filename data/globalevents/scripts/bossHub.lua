local positions = {
    {x = 32353, y = 32222, z = 7}
}

function onThink(interval)
    for _, pos in ipairs(positions) do
        local colorId = math.random(1, 255) -- Escolhe uma cor aleatória entre 1 e 255
        doSendAnimatedText(pos, "BOSS HUB", colorId)
    end
    return true
end