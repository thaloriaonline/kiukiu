function onStartup()
    local storageId = 121245
    local currentStorage = getGlobalStorageValue(storageId)

    -- Verifica se o valor é maior que zero ou diferente de nulo
    if currentStorage ~= -1 and currentStorage > 0 then
        -- Se for, atualize para -1 para garantir que a função no movements seja ativada
        setGlobalStorageValue(storageId, -1)
    end

    return true
end
