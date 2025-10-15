-- Definindo as condições de bônus
local knightBonus = createConditionObject(CONDITION_ATTRIBUTES)
setConditionParam(knightBonus, CONDITION_PARAM_TICKS, -1)  -- Permanente
setConditionParam(knightBonus, CONDITION_PARAM_SKILL_SWORD, 1)
setConditionParam(knightBonus, CONDITION_PARAM_SKILL_AXE, 1)
setConditionParam(knightBonus, CONDITION_PARAM_SKILL_CLUB, 1)

local pallyBonus = createConditionObject(CONDITION_ATTRIBUTES)
setConditionParam(pallyBonus, CONDITION_PARAM_TICKS, -1)  -- Permanente
setConditionParam(pallyBonus, CONDITION_PARAM_SKILL_DISTANCE, 1)

local mageBonus = createConditionObject(CONDITION_ATTRIBUTES)
setConditionParam(mageBonus, CONDITION_PARAM_TICKS, -1)  -- Permanente
setConditionParam(mageBonus, CONDITION_PARAM_STAT_MAGICLEVEL, 1)

-- Função para aplicar bônus baseado no storage
local function applyBonus(cid)
    local vocationId = getPlayerVocation(cid)
    local storageValue = getCreatureStorage(cid, 998252)  -- Storage específico que você está utilizando

    -- Definir o bônus baseado no valor do storage
    local skillBonus
    if storageValue == 1 then
        skillBonus = 1
    elseif storageValue == 2 then
        skillBonus = 3
    elseif storageValue == 3 then
        skillBonus = 6
    elseif storageValue == 4 then
        skillBonus = 10
    else
        return  -- Se o valor do storage não for um dos esperados, não aplicar bônus
    end

    -- Ajuste das condições conforme a vocação do jogador
    if vocationId == 4 or vocationId == 8 then  -- Knights
        setConditionParam(knightBonus, CONDITION_PARAM_SKILL_SWORD, skillBonus)
        setConditionParam(knightBonus, CONDITION_PARAM_SKILL_AXE, skillBonus)
        setConditionParam(knightBonus, CONDITION_PARAM_SKILL_CLUB, skillBonus)
        doAddCondition(cid, knightBonus)
    elseif vocationId == 3 or vocationId == 7 then  -- Paladins
        setConditionParam(pallyBonus, CONDITION_PARAM_SKILL_DISTANCE, skillBonus)
        doAddCondition(cid, pallyBonus)
    elseif vocationId == 2 or vocationId == 6 or vocationId == 1 or vocationId == 5 then  -- Mages
        setConditionParam(mageBonus, CONDITION_PARAM_STAT_MAGICLEVEL, skillBonus)
        doAddCondition(cid, mageBonus)
    end
end

-- Registrar o evento de login para aplicar o bônus
function onLogin(cid)
	if(not isCreature(cid)) then
		return
	end
	
    applyBonus(cid)  -- Chama a função para aplicar o bônus ao logar

    local playerLevel = getPlayerStorageValue(cid, 998251)
    if playerLevel == -1 or playerLevel == nil then
        setPlayerStorageValue(cid, 998251, 0)  -- Define como 0 se for -1 ou nulo
        playerLevel = 0
    end

    local nossa = getPlayerStorageValue(cid, 998151)
    if nossa == -1 or nossa == nil then
        setPlayerStorageValue(cid, 998151, 0)  -- Define como 0 se for -1 ou nulo
        nossa = 0
    end

    local controle = getPlayerStorageValue(cid, 998252)
    if controle == -1 or controle == nil then
        setPlayerStorageValue(cid, 998252, 0)  -- Define como 0 se for -1 ou nulo
        controle = 0
    end

    local points = getPlayerStorageValue(cid, 935157)
    if points == -1 or points == nil then
        setPlayerStorageValue(cid, 935157, 0)  -- Define como 0 se for -1 ou nulo
        points = 0
    end

    -- Verifica o nível e os pontos do jogador
    if playerLevel < 0 then
        playerLevel = 0
    end

    if points < 0 then
        points = 0
    end

    if controle < 0 then
        controle = 0
    end

    if nossa < 0 then
        nossa = 0
    end

    return true
end
