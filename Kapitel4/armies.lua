Armies = {}
CONST_ARMY_INDEX = 0

NVTypes = {{Entities.CU_Evil_LeaderBearman1,20},{Entities.CU_Evil_LeaderSkirmisher1,20}}

function startingArmies()
    createKerberosInterceptDefArmy()
    createCavCityAttacker()
    createNVCityAttacker()
    createTrollCityAttacker()
    createHighwayArmies()
    for i = 1, 2 do
        createGeneralSpawner(5,Difficulty*4,"finsterwaldsp" .. i,4000,300,"finsterwaldspawner" .. i,NVTypes,false,false,"finstelwaldsp" .. i)
    end
    createVargDefVillageHallArmy()
    createVargDefEntranceArmy()
end

function createKerberosInterceptDefArmy()
    Armies[CONST_ARMY_INDEX] = {
        player = 5,
        id = GetFirstFreeArmySlot(5),
        strength = 8,
        position = GetPosition("armyAlteaEntrance"),
        rodeLength = 3000
    }

    SetupArmy(Armies[CONST_ARMY_INDEX])

    local troopDescription = {}
    troopDescription.maxNumberOfSoldiers = 20
    troopDescription.minNumberOfSoldiers = 1
    troopDescription.experiencePoints = HIGH_EXPERIENCE
    troopDescription.leaderType = Entities.CU_Evil_LeaderSkirmisher1

    for i = 1, Difficulty do
        EnlargeArmy(Armies[CONST_ARMY_INDEX], troopDescription)
    end

    Trigger.RequestTrigger(Events.LOGIC_EVENT_EVERY_SECOND, "", "controlArmyDefend" , 1, {}, {CONST_ARMY_INDEX})
    CONST_ARMY_INDEX = CONST_ARMY_INDEX + 1
end

function createVargDefVillageHallArmy()
    Armies[CONST_ARMY_INDEX] = {
        player = 5,
        id = GetFirstFreeArmySlot(5),
        strength = 8,
        position = GetPosition("villagehallFinsterwald"),
        rodeLength = 3000
    }

    SetupArmy(Armies[CONST_ARMY_INDEX])

    local troopDescription = {}
    troopDescription.maxNumberOfSoldiers = 20
    troopDescription.minNumberOfSoldiers = 1
    troopDescription.experiencePoints = HIGH_EXPERIENCE
    troopDescription.leaderType = Entities.CU_Evil_LeaderSkirmisher1

    for i = 1, Difficulty * 3  do
        EnlargeArmy(Armies[CONST_ARMY_INDEX], troopDescription)
    end

    Trigger.RequestTrigger(Events.LOGIC_EVENT_EVERY_SECOND, "", "controlArmyDefend" , 1, {}, {CONST_ARMY_INDEX})
    CONST_ARMY_INDEX = CONST_ARMY_INDEX + 1
end

function createVargDefEntranceArmy()
    Armies[CONST_ARMY_INDEX] = {
        player = 5,
        id = GetFirstFreeArmySlot(5),
        strength = 8,
        position = GetPosition("entranceFinsterwald"),
        rodeLength = 3000
    }

    SetupArmy(Armies[CONST_ARMY_INDEX])

    local troopDescription = {}
    troopDescription.maxNumberOfSoldiers = 20
    troopDescription.minNumberOfSoldiers = 1
    troopDescription.experiencePoints = HIGH_EXPERIENCE
    troopDescription.leaderType = Entities.CU_Evil_LeaderSkirmisher1

    for i = 1, Difficulty * 3 do
        EnlargeArmy(Armies[CONST_ARMY_INDEX], troopDescription)
    end

    Trigger.RequestTrigger(Events.LOGIC_EVENT_EVERY_SECOND, "", "controlArmyDefend" , 1, {}, {CONST_ARMY_INDEX})
    CONST_ARMY_INDEX = CONST_ARMY_INDEX + 1
end

function createTrollCityAttacker()
    Armies[CONST_ARMY_INDEX] = {
        player = 5,
        id = GetFirstFreeArmySlot(5),
        strength = 8,
        position = GetPosition("townmiddle"),
        rodeLength = 5000
    }

    SetupArmy(Armies[CONST_ARMY_INDEX])

    for i = 1, Difficulty do
        local index = CONST_ARMY_INDEX
        local pos = GetPosition("townmiddle")
        pos.X = pos.X + math.random(-600,600)
        pos.Y = pos.Y + math.random(-600,600)
        CreateMilitaryGroup(5, Entities.CU_Evil_Troll1, 0, pos, "troll" .. index .. i)
        SetEntitySize(GetEntityId("troll" .. index .. i), 6)
        ConnectLeaderWithArmy(GetEntityId("troll".. index .. i),Armies[index])
    end

    Trigger.RequestTrigger(Events.LOGIC_EVENT_EVERY_SECOND, "", "controlArmyAdvance" , 1, {}, {CONST_ARMY_INDEX})
    CONST_ARMY_INDEX = CONST_ARMY_INDEX + 1
end

function createCavCityAttacker()
    Armies[CONST_ARMY_INDEX] = {
        player = 5,
        id = GetFirstFreeArmySlot(5),
        strength = 8,
        position = GetPosition("p6cavspawn"),
        rodeLength = 3000
    }

    SetupArmy(Armies[CONST_ARMY_INDEX])

    local troopDescription = {}
    troopDescription.maxNumberOfSoldiers = 20
    troopDescription.minNumberOfSoldiers = 1
    troopDescription.experiencePoints = HIGH_EXPERIENCE
    troopDescription.leaderType = Entities.CU_Evil_LeaderCavalry1

    for i = 1, Difficulty * 3 do
        EnlargeArmy(Armies[CONST_ARMY_INDEX], troopDescription)
    end

    Trigger.RequestTrigger(Events.LOGIC_EVENT_EVERY_SECOND, "", "controlArmyAdvance" , 1, {}, {CONST_ARMY_INDEX})
    CONST_ARMY_INDEX = CONST_ARMY_INDEX + 1
end

function createNVCityAttacker()
    Armies[CONST_ARMY_INDEX] = {
        player = 5,
        id = GetFirstFreeArmySlot(5),
        strength = 8,
        position = GetPosition("towndefpoint3"),
        rodeLength = 3000
    }

    SetupArmy(Armies[CONST_ARMY_INDEX])

    local troopDescription = {}
    troopDescription.maxNumberOfSoldiers = 20
    troopDescription.minNumberOfSoldiers = 1
    troopDescription.experiencePoints = HIGH_EXPERIENCE
    troopDescription.leaderType = Entities.CU_Evil_LeaderBearman1

    for i = 1, Difficulty * 3 do
        EnlargeArmy(Armies[CONST_ARMY_INDEX], troopDescription)
    end
    troopDescription.leaderType = Entities.CU_Evil_LeaderSkirmisher1

    for i = 1, Difficulty * 3 do
        EnlargeArmy(Armies[CONST_ARMY_INDEX], troopDescription)
    end

    Trigger.RequestTrigger(Events.LOGIC_EVENT_EVERY_SECOND, "", "controlArmyAdvance" , 1, {}, {CONST_ARMY_INDEX})
    CONST_ARMY_INDEX = CONST_ARMY_INDEX + 1
end

function createHighwayArmies()
    for i = 1, 5 do
        Logic.GroupStand(AI.Entity_CreateFormation(5, Entities.CU_Evil_LeaderSkirmisher1, nil, 20, GetPosition("highway" .. i).X, GetPosition("highway" .. i).Y, GetPosition("highway"..i).X*100, GetPosition("highway"..i).Y*100, 0, 0))
    end
    createGeneralSpawner(5,1,"sonnspitzspawn",40000,2,"sonnspitzspawner",{{Entities.CU_Evil_LeaderBearman1,Difficulty*5}},true,true,"sonnspitzspawner")
end

function createErecArmy()
    if DAYORNIGHT == "night" then
        return
    end
    DestroyEntity("Erec")
    Armies[CONST_ARMY_INDEX] = {
        player = 4,
        id = GetFirstFreeArmySlot(4),
        strength = 8,
        position = GetPosition(ErecSpawn[1]),
        rodeLength = 3000,
        enemySearchPosition = GetPosition("fleeingsp2"),
    }

    SetupArmy(Armies[CONST_ARMY_INDEX])

    local troopDescription = {}
    troopDescription.maxNumberOfSoldiers = 12
    troopDescription.minNumberOfSoldiers = 1
    troopDescription.experiencePoints = HIGH_EXPERIENCE
    troopDescription.leaderType = Entities.PU_LeaderSword4_Spectral

    local erecId = AI.Entity_CreateFormation(4, Entities.PU_Hero4_Spectral, nil, 0, GetPosition(ErecSpawn[1]).X, GetPosition(ErecSpawn[1]).Y, GetPosition(ErecSpawn[1]).X*100, GetPosition(ErecSpawn[1]).Y*100, 3, 0)
    SetEntityName(erecId, "Erec")
    CUtil.SetEntityDisplayName(erecId, "Erec")

    ConnectLeaderWithArmy(GetEntityId("Erec"),Armies[CONST_ARMY_INDEX])

    Trigger.RequestTrigger(Events.LOGIC_EVENT_EVERY_SECOND, "", "controlArmyAdvance" , 1, {}, {CONST_ARMY_INDEX})
    CONST_ARMY_INDEX = CONST_ARMY_INDEX + 1

    for i = 2, 4 do
        Armies[CONST_ARMY_INDEX] = {
            player = 4,
            id = GetFirstFreeArmySlot(4),
            strength = 8,
            position = GetPosition(ErecSpawn[i]),
            rodeLength = 3000,
            enemySearchPosition = GetPosition("fleeingsp2"),
        }

        SetupArmy(Armies[CONST_ARMY_INDEX])

        local troopDescription = {}
        troopDescription.maxNumberOfSoldiers = 12
        troopDescription.minNumberOfSoldiers = 1
        troopDescription.experiencePoints = HIGH_EXPERIENCE
        troopDescription.leaderType = Entities.PU_LeaderSword4_Spectral

        EnlargeArmy(Armies[CONST_ARMY_INDEX], troopDescription)

        StartSimpleJob("checkForErec")
        StartSimpleJob("checkForErecArmy")
        Trigger.RequestTrigger(Events.LOGIC_EVENT_EVERY_SECOND, "", "controlArmyAdvance" , 1, {}, {CONST_ARMY_INDEX})
        CONST_ARMY_INDEX = CONST_ARMY_INDEX + 1
    end
end

function createNightimeWaves()
    if DAYORNIGHT == "day" then
        return true
    end
    createNightwaveSuedfang()
    createNightwaveAltea()
    createNightwaveSonnspitz()
    createNightwaveFinsterwald()
    createNightwaveTop()
    StartCountdown(CYCLELENGTHNIGHT/3,createNightimeWaves,false)
end

function createNightwaveSuedfang()
    Armies[CONST_ARMY_INDEX] = {
        player = 6,
        id = GetFirstFreeArmySlot(6),
        strength = 8,
        position = GetPosition("graveyard22"),
        rodeLength = 3000,
        enemySearchPosition = GetPosition("p7archerspawn1"),
    }

    SetupArmy(Armies[CONST_ARMY_INDEX])

    local troopDescription = {}
    troopDescription.maxNumberOfSoldiers = 12
    troopDescription.minNumberOfSoldiers = 1
    troopDescription.experiencePoints = HIGH_EXPERIENCE

    for i = 1, Difficulty * CURRENCYCLE do
        troopDescription.leaderType = getRandomGhostTroop()
        EnlargeArmy(Armies[CONST_ARMY_INDEX], troopDescription)
    end

    for i = 1, Difficulty * CURRENCYCLE / 10 do
        troopDescription.leaderType = Entities.PU_LeaderSword4_Spectral
        EnlargeArmy(Armies[CONST_ARMY_INDEX], troopDescription)
    end

    for i = 1, Difficulty * CURRENCYCLE / 5 do
        troopDescription.leaderType = math.random(1,2) == 1 and Entities.PV_Cannon1 or Entities.PV_Cannon2
        EnlargeArmy(Armies[CONST_ARMY_INDEX], troopDescription)
    end

    for i = 1, Difficulty * CURRENCYCLE / 12 do
        troopDescription.leaderType = math.random(1,2) == 1 and Entities.PV_Cannon3 or Entities.PV_Cannon4
        EnlargeArmy(Armies[CONST_ARMY_INDEX], troopDescription)
    end

    for i = 1, Difficulty * CURRENCYCLE / 18 do
        troopDescription.leaderType = math.random(1,2) == 1 and Entities.PV_Cannon5 or Entities.PV_Cannon6
        EnlargeArmy(Armies[CONST_ARMY_INDEX], troopDescription)
    end

    Trigger.RequestTrigger(Events.LOGIC_EVENT_EVERY_SECOND, "", "controlArmyAdvance" , 1, {}, {CONST_ARMY_INDEX})
    CONST_ARMY_INDEX = CONST_ARMY_INDEX + 1
end

function createNightwaveAltea()
    Armies[CONST_ARMY_INDEX] = {
        player = 6,
        id = GetFirstFreeArmySlot(6),
        strength = 8,
        position = GetPosition("graveyard11"),
        rodeLength = 3000,
        enemySearchPosition = GetPosition("p5barracksspawn1"),
    }

    SetupArmy(Armies[CONST_ARMY_INDEX])

    local troopDescription = {}
    troopDescription.maxNumberOfSoldiers = 12
    troopDescription.minNumberOfSoldiers = 1
    troopDescription.experiencePoints = HIGH_EXPERIENCE

    for i = 1, Difficulty * CURRENCYCLE do
        troopDescription.leaderType = getRandomGhostTroop()
        EnlargeArmy(Armies[CONST_ARMY_INDEX], troopDescription)
    end

    for i = 1, Difficulty * CURRENCYCLE / 15 do
        troopDescription.leaderType = Entities.PU_LeaderSword4_Spectral
        EnlargeArmy(Armies[CONST_ARMY_INDEX], troopDescription)
    end

    for i = 1, Difficulty * CURRENCYCLE / 7 do
        troopDescription.leaderType = math.random(1,2) == 1 and Entities.PV_Cannon1 or Entities.PV_Cannon2
        EnlargeArmy(Armies[CONST_ARMY_INDEX], troopDescription)
    end

    for i = 1, Difficulty * CURRENCYCLE / 15 do
        troopDescription.leaderType = math.random(1,2) == 1 and Entities.PV_Cannon3 or Entities.PV_Cannon4
        EnlargeArmy(Armies[CONST_ARMY_INDEX], troopDescription)
    end

    for i = 1, Difficulty * CURRENCYCLE / 20 do
        troopDescription.leaderType = math.random(1,2) == 1 and Entities.PV_Cannon5 or Entities.PV_Cannon6
        EnlargeArmy(Armies[CONST_ARMY_INDEX], troopDescription)
    end

    Trigger.RequestTrigger(Events.LOGIC_EVENT_EVERY_SECOND, "", "controlArmyAdvance" , 1, {}, {CONST_ARMY_INDEX})
    CONST_ARMY_INDEX = CONST_ARMY_INDEX + 1
end

function createNightwaveSonnspitz()
    Armies[CONST_ARMY_INDEX] = {
        player = 6,
        id = GetFirstFreeArmySlot(6),
        strength = 8,
        position = GetPosition("graveyard13"),
        rodeLength = 3000,
        enemySearchPosition = GetPosition("village2"),
    }

    SetupArmy(Armies[CONST_ARMY_INDEX])

    local troopDescription = {}
    troopDescription.maxNumberOfSoldiers = 12
    troopDescription.minNumberOfSoldiers = 1
    troopDescription.experiencePoints = HIGH_EXPERIENCE

    for i = 1, Difficulty * CURRENCYCLE do
        troopDescription.leaderType = getRandomGhostTroop()
        EnlargeArmy(Armies[CONST_ARMY_INDEX], troopDescription)
    end

    for i = 1, Difficulty * CURRENCYCLE / 15 do
        troopDescription.leaderType = Entities.PU_LeaderSword4_Spectral
        EnlargeArmy(Armies[CONST_ARMY_INDEX], troopDescription)
    end

    for i = 1, Difficulty * CURRENCYCLE / 7 do
        troopDescription.leaderType = math.random(1,2) == 1 and Entities.PV_Cannon1 or Entities.PV_Cannon2
        EnlargeArmy(Armies[CONST_ARMY_INDEX], troopDescription)
    end

    for i = 1, Difficulty * CURRENCYCLE / 15 do
        troopDescription.leaderType = math.random(1,2) == 1 and Entities.PV_Cannon3 or Entities.PV_Cannon4
        EnlargeArmy(Armies[CONST_ARMY_INDEX], troopDescription)
    end

    for i = 1, Difficulty * CURRENCYCLE / 20 do
        troopDescription.leaderType = math.random(1,2) == 1 and Entities.PV_Cannon5 or Entities.PV_Cannon6
        EnlargeArmy(Armies[CONST_ARMY_INDEX], troopDescription)
    end

    Trigger.RequestTrigger(Events.LOGIC_EVENT_EVERY_SECOND, "", "controlArmyAdvance" , 1, {}, {CONST_ARMY_INDEX})
    CONST_ARMY_INDEX = CONST_ARMY_INDEX + 1
end

function createNightwaveFinsterwald()
    Armies[CONST_ARMY_INDEX] = {
        player = 6,
        id = GetFirstFreeArmySlot(6),
        strength = 8,
        position = GetPosition("graveyard24"),
        rodeLength = 3000,
        enemySearchPosition = GetPosition("fleeingsp2"),
    }

    SetupArmy(Armies[CONST_ARMY_INDEX])

    local troopDescription = {}
    troopDescription.maxNumberOfSoldiers = 12
    troopDescription.minNumberOfSoldiers = 1
    troopDescription.experiencePoints = HIGH_EXPERIENCE

    for i = 1, Difficulty * CURRENCYCLE do
        troopDescription.leaderType = getRandomGhostTroop()
        EnlargeArmy(Armies[CONST_ARMY_INDEX], troopDescription)
    end

    for i = 1, Difficulty * CURRENCYCLE / 15 do
        troopDescription.leaderType = Entities.PU_LeaderSword4_Spectral
        EnlargeArmy(Armies[CONST_ARMY_INDEX], troopDescription)
    end

    for i = 1, Difficulty * CURRENCYCLE / 7 do
        troopDescription.leaderType = math.random(1,2) == 1 and Entities.PV_Cannon1 or Entities.PV_Cannon2
        EnlargeArmy(Armies[CONST_ARMY_INDEX], troopDescription)
    end

    for i = 1, Difficulty * CURRENCYCLE / 15 do
        troopDescription.leaderType = math.random(1,2) == 1 and Entities.PV_Cannon3 or Entities.PV_Cannon4
        EnlargeArmy(Armies[CONST_ARMY_INDEX], troopDescription)
    end

    for i = 1, Difficulty * CURRENCYCLE / 20 do
        troopDescription.leaderType = math.random(1,2) == 1 and Entities.PV_Cannon5 or Entities.PV_Cannon6
        EnlargeArmy(Armies[CONST_ARMY_INDEX], troopDescription)
    end

    Trigger.RequestTrigger(Events.LOGIC_EVENT_EVERY_SECOND, "", "controlArmyAdvance" , 1, {}, {CONST_ARMY_INDEX})
    CONST_ARMY_INDEX = CONST_ARMY_INDEX + 1
end

function createNightwaveTop()
    Armies[CONST_ARMY_INDEX] = {
        player = 6,
        id = GetFirstFreeArmySlot(6),
        strength = 8,
        position = GetPosition("bkcastlespawn"),
        rodeLength = 3000,
    }

    SetupArmy(Armies[CONST_ARMY_INDEX])

    local troopDescription = {}
    troopDescription.maxNumberOfSoldiers = 12
    troopDescription.minNumberOfSoldiers = 1
    troopDescription.experiencePoints = HIGH_EXPERIENCE
    troopDescription.leaderType = Entities.PU_LeaderSword4_Spectral

    for i = 1, Difficulty do
        EnlargeArmy(Armies[CONST_ARMY_INDEX], troopDescription)
    end

    Trigger.RequestTrigger(Events.LOGIC_EVENT_EVERY_SECOND, "", "controlArmyAdvance" , 1, {}, {CONST_ARMY_INDEX})
    CONST_ARMY_INDEX = CONST_ARMY_INDEX + 1
end

function createTrollChaser()
    Armies[CONST_ARMY_INDEX] = {
        player = 5,
        id = GetFirstFreeArmySlot(5),
        strength = 8,
        position = GetPosition("CrawlerExit"),
        rodeLength = 5000
    }

    SetupArmy(Armies[CONST_ARMY_INDEX])

    local index = CONST_ARMY_INDEX
    local pos = GetPosition("CrawlerExit")
    pos.X = pos.X + math.random(-600,600)
    pos.Y = pos.Y + math.random(-600,600)
    for i = 1, 2 do
        if Difficulty == 1 and i == 1 or Difficulty == 2 and i == 2 or Difficulty == 3 then
            CreateMilitaryGroup(5, Entities["CU_Evil_Troll" ..i], 0, pos, "troll" .. index .. i)
            SetEntitySize(GetEntityId("troll" .. index .. i), 6)
            ConnectLeaderWithArmy(GetEntityId("troll".. index .. i),Armies[index])
        end
    end

    Trigger.RequestTrigger(Events.LOGIC_EVENT_EVERY_SECOND, "", "controlArmyAdvance" , 1, {}, {CONST_ARMY_INDEX})
    CONST_ARMY_INDEX = CONST_ARMY_INDEX + 1
end

function createTopPatrols()
    createPatrol1Left()
    createPatrol1Right()
    createPatrol2Left()
    createPatrol2Right()
    createPatrol3Left()
    createPatrol3Right()
    createPatrol4Left()
    createPatrol4Right()
    createPatrol5Left()
    createPatrol5Right()
    createPatrol6Left()
    createPatrol6Right()
end

function createTopPatrol(patrol, isLeft)
    local spawner, spawnpoint = "spawnertop2","spawntop2"
    if patrol == 5 then
        spawner = "spawnertop3"
        spawnpoint = "spawntop3"
    end
    if IsDead(spawner) then
        return true
    end
    local points = {}
    local pointIndex = 1
    while true do
        local pos = GetPosition("p" .. patrol .. pointIndex)
        if pos.X == 0 and pos.Y == 0 then
            break
        end
        points[pointIndex] = { X = pos.X, Y = pos.Y, WaitTime = 40}
        if patrol == 6 then
            points[pointIndex].WaitTime = 20
        end
        pointIndex = pointIndex + 1
    end
    local pointCount = table.getn(points)
    local PatrolPoints = {}
    for i = 1, pointCount do
        local sourceIndex = isLeft and i or (pointCount - i + 1)
        PatrolPoints[i - 1] = points[sourceIndex]
    end
    Armies[CONST_ARMY_INDEX] = {
        player = 5,
        id = GetFirstFreeArmySlot(5),
        strength = 8,
        position = GetPosition(spawnpoint),
        rodeLength = 5000,
        Patrol = {
            CurrentPosition = GetPosition(spawnpoint),
            CurrentIndex = 0,
            LastTimePositionUpdated = 0
        },
        PatrolPoints = PatrolPoints,
        arrived = 0,
    }

    SetupArmy(Armies[CONST_ARMY_INDEX])

    local troopDescription = {}
    troopDescription.maxNumberOfSoldiers = 20
    troopDescription.minNumberOfSoldiers = 1
    troopDescription.experiencePoints = HIGH_EXPERIENCE

    if patrol == 6 then
        troopDescription.leaderType = Entities.CU_Evil_LeaderCavalry1

        for j = 1, Difficulty * 3 do
            EnlargeArmy(Armies[CONST_ARMY_INDEX], troopDescription)
        end
    else
        troopDescription.leaderType = Entities.CU_Evil_LeaderBearman1

        for j = 1, Difficulty do
            EnlargeArmy(Armies[CONST_ARMY_INDEX], troopDescription)
        end

        troopDescription.leaderType = Entities.CU_Evil_LeaderSkirmisher1

        for j = 1, Difficulty do
            EnlargeArmy(Armies[CONST_ARMY_INDEX], troopDescription)
        end
    end

    local side = isLeft and "Left" or "Right"
    Trigger.RequestTrigger(Events.LOGIC_EVENT_EVERY_SECOND, "", "controlArmyPatrol" .. patrol .. side, 1, {}, {CONST_ARMY_INDEX})
    CONST_ARMY_INDEX = CONST_ARMY_INDEX + 1
end

function createPatrol1Left() createTopPatrol(1, true) end
function createPatrol1Right() createTopPatrol(1, false) end
function createPatrol2Left() createTopPatrol(2, true) end
function createPatrol2Right() createTopPatrol(2, false) end
function createPatrol3Left() createTopPatrol(3, true) end
function createPatrol3Right() createTopPatrol(3, false) end
function createPatrol4Left() createTopPatrol(4, true) end
function createPatrol4Right() createTopPatrol(4, false) end
function createPatrol5Left() createTopPatrol(5, true) end
function createPatrol5Right() createTopPatrol(5, false) end
function createPatrol6Left() createTopPatrol(6, true) end
function createPatrol6Right() createTopPatrol(6, false) end

function controlArmyPatrol1Left(_id)
    if IsDead(Armies[_id]) then
        StartCountdown(30, createPatrol1Left, false)
        return true
    end
    Patrol(Armies[_id])
end

function controlArmyPatrol1Right(_id)
    if IsDead(Armies[_id]) then
        StartCountdown(30, createPatrol1Right, false)
        return true
    end
    Patrol(Armies[_id])
end

function controlArmyPatrol2Left(_id)
    if IsDead(Armies[_id]) then
        StartCountdown(30, createPatrol2Left, false)
        return true
    end
    Patrol(Armies[_id])
end

function controlArmyPatrol2Right(_id)
    if IsDead(Armies[_id]) then
        StartCountdown(30, createPatrol2Right, false)
        return true
    end
    Patrol(Armies[_id])
end

function controlArmyPatrol3Left(_id)
    if IsDead(Armies[_id]) then
        StartCountdown(30, createPatrol3Left, false)
        return true
    end
    Patrol(Armies[_id])
end

function controlArmyPatrol3Right(_id)
    if IsDead(Armies[_id]) then
        StartCountdown(30, createPatrol3Right, false)
        return true
    end
    Patrol(Armies[_id])
end

function controlArmyPatrol4Left(_id)
    if IsDead(Armies[_id]) then
        StartCountdown(30, createPatrol4Left, false)
        return true
    end
    Patrol(Armies[_id])
end

function controlArmyPatrol4Right(_id)
    if IsDead(Armies[_id]) then
        StartCountdown(30, createPatrol4Right, false)
        return true
    end
    Patrol(Armies[_id])
end

function controlArmyPatrol5Left(_id)
    if IsDead(Armies[_id]) then
        StartCountdown(30, createPatrol5Left, false)
        return true
    end
    Patrol(Armies[_id])
end

function controlArmyPatrol5Right(_id)
    if IsDead(Armies[_id]) then
        StartCountdown(30, createPatrol5Right, false)
        return true
    end
    Patrol(Armies[_id])
end

function controlArmyPatrol6Left(_id)
    if IsDead(Armies[_id]) then
        StartCountdown(30, createPatrol6Left, false)
        return true
    end
    Patrol(Armies[_id])
end

function controlArmyPatrol6Right(_id)
    if IsDead(Armies[_id]) then
        StartCountdown(30, createPatrol6Right, false)
        return true
    end
    Patrol(Armies[_id])
end

function checkForErec()
    if IsDead("Erec") then
        DestroyEntity("Erec")
        return true
    end
end

function checkForErecArmy()
    if AI.Player_GetNumberOfLeaders(4) == 0 then
        StartCountdown(10, function ()
            if AI.Player_GetNumberOfLeaders(4) == 0 then
                createErecArmy()
            end
        end, false)
        return true
    end
end

function controlArmyDefend(_id)
    if IsDead(Armies[_id]) then
        return true
    end
    Defend(Armies[_id])
end

function controlArmyAdvance(_id)
    if IsDead(Armies[_id]) then
        return true
    end
    Advance(Armies[_id])
end