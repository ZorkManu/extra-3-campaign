DAYORNIGHT = "day"
WINTER = false
DAYNIGHTCHANGED = true
CYCLELENGTH = 600
CYCLELENGTHNIGHT = 480
CURRENCYCLE = 1

function changeDayOrNight()
    if DAYORNIGHT == "night" then
        StartSummer(CYCLELENGTH)
        StartCountdown(1,function ()
            StartCountdown(CYCLELENGTH-1,changeDayOrNight,true)
        end, false)
    else
        local wtype = Logic.GetWeatherState()
        Logic.AddWeatherElement(wtype, CYCLELENGTHNIGHT, 0, NighttimeGFXSets[wtype][math.random(1, table.getn(NighttimeGFXSets[wtype]))], 5, 15)
        StartCountdown(1,function ()
            StartCountdown(CYCLELENGTHNIGHT-1,changeDayOrNight,true)
        end, false)
    end
end

function checkForNight()
    if IsNighttime() then
        if DAYORNIGHT == "day" then
            DAYNIGHTCHANGED = false
        end
        DAYORNIGHT = "night"
    else
        if DAYORNIGHT == "night" then
            DAYNIGHTCHANGED = false
        end
        DAYORNIGHT = "day"
    end
end

function checkForGhosts()
    if DAYNIGHTCHANGED == true then
        return
    end
    if DAYORNIGHT == "day" then
        createErecArmy()
        local leaderIds = GetPlayerLeaderIds(6)
        for j = 1, table.getn(leaderIds) do
            local currentLeaderId = leaderIds[j]
            Logic.GetSoldiersAttachedToLeader(currentLeaderId)
            local soldiers = { Logic.GetSoldiersAttachedToLeader(currentLeaderId) }

            for k = 2, table.getn(soldiers) do
                SetHealth( soldiers[k], 0 )
            end

            SetHealth( currentLeaderId, 0 )
        end
    else
        CURRENCYCLE = CURRENCYCLE + 1
        createNightimeWaves()
        --createGhostRunner(1)
        createGhostRunner(2)

        local leaderIds = GetPlayerLeaderIds(4)
        for j = 1, table.getn(leaderIds) do
            local currentLeaderId = leaderIds[j]
            Logic.GetSoldiersAttachedToLeader(currentLeaderId)
            local soldiers = { Logic.GetSoldiersAttachedToLeader(currentLeaderId) }

            for k = 2, table.getn(soldiers) do
                SetHealth( soldiers[k], 0 )
            end

            SetHealth( currentLeaderId, 0 )
        end
        DestroyEntity(GetEntityId("Erec"))
    end
    DAYNIGHTCHANGED = true
end

function GetPlayerLeaderIds(_player)
    local leaderIds = {}
    local firstLeaderId = Logic.GetNextLeader(_player, 0)
    if firstLeaderId == 0 then
        return leaderIds
    end

    local currentLeaderId = firstLeaderId
    repeat
        table.insert(leaderIds, currentLeaderId)
        currentLeaderId = Logic.GetNextLeader(_player, currentLeaderId)
    until currentLeaderId == firstLeaderId

    return leaderIds
end