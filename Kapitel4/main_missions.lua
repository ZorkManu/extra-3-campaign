HQControlled = 0

function reclaimSuedfang()
    for i = 1, 4 do
        SetHostile(i,5)
        SetHostile(i,6)
    end
    for i = 1,8 do
        Trigger.RequestTrigger(Events.LOGIC_EVENT_EVERY_SECOND, "", "checkForRuin" , 1, {}, {i})
    end
    for i = 2, 4 do
        Trigger.RequestTrigger(Events.LOGIC_EVENT_EVERY_SECOND, "", "checkForOutpost" , 1, {}, {"hq" ..i})
    end
    startingArmies()
    if SUEDFANGLIBERATED then
        HQControlled = 1
    end
    GUIQuestTools.StartQuestInformation("Tower", "", 1, 1)
    GUIQuestTools.UpdateQuestInformationString(""..HQControlled .."/4")
    StartCountdown(CYCLELENGTH,changeDayOrNight,true)
    StartSimpleJob("checkForGhosts")
    StartSimpleJob("checkForNight")
    StartSimpleJob("checkForDoorEntranceBKRefugees")
    StartCountdown(CYCLELENGTH/4, function ()
        createErecArmy()
    end, false)
    StartSimpleJob("checkForBridge")
end

function checkForRuin(_id)
    if IsDead("r" .. _id) then
        DestroyEntity("rap" .. _id)
        return true
    end
end

function checkForOutpost(_outpost)
    local pos = GetPosition(_outpost)
    local num, id = Logic.GetEntitiesInArea(Entities.PU_Serf,pos.X,pos.Y,3000,1)
    if num > 0 then
        local rot = 0
        if _outpost == "hq3" then
            rot = 90
        end
        local hq = Logic.CreateConstructionSite(pos.X, pos.Y, rot, Entities.PB_Outpost1, 1)
        SetEntityName(hq,_outpost .. "built")
        --Trigger.RequestTrigger(Events.LOGIC_EVENT_EVERY_SECOND, "", "checkForOutpostDestroyed" , 1, {}, {_outpost})
        HQControlled = HQControlled + 1
        GUIQuestTools.UpdateQuestInformationString(""..HQControlled .. "/4")
        return true
    end
end

function checkForOutpostDestroyed(_outpost)
    if IsDead(_outpost .. "built") then --Dadurch wird auf die Baustelle geprüft nicht das Gebäude
        Trigger.RequestTrigger(Events.LOGIC_EVENT_EVERY_SECOND, "", "checkForOutpost" , 1, {}, {_outpost})
        HQControlled = HQControlled - 1
        GUIQuestTools.UpdateQuestInformationString(""..HQControlled .."/4")
        return true
    end
end

function checkForDoorEntranceBKRefugees()
    if IsNear("Kerberos","bkentrance1",1000) and DAYORNIGHT == "day" then
        ReplaceEntity(GetEntityId("bkentrance1"),Entities.XD_PalisadeGate2)
        CreateNPC {
            name = "bkcaptain",
            callback = BriefingBKCaptain
        }
        return true
    end
end

function createGhostRunner(_id)
    CreateMilitaryGroup(6,Entities.PU_LeaderPoleArm1_Spectral,4,GetPosition("grave1".._id),"runner" .._id)
    Move("runner".._id,"ghostrunpoint".._id)
    Trigger.RequestTrigger(Events.LOGIC_EVENT_EVERY_SECOND, "", "checkForRunner" , 1, {}, {_id})
end

function checkForRunner(_id)
    if IsDead("runner".._id) then
        if DAYORNIGHT == "night" then
            createGhostRunner(_id)
        end
        return true
    end
end

function checkForCaveEntrance()
    if IsNear("Kerberos","CrawlerExit",1000) then
        Message("Schwarzer Ritter: Lord Kerberos, Ihr seid hier? Passt auf Trolle sind uns dicht auf den Fersen!")
        AI.Entity_CreateFormation(1, Entities.CU_BlackKnight_LeaderSword3, nil, 8, GetPosition("CrawlerExitKerberos").X, GetPosition("CrawlerExitKerberos").Y, GetPosition("Kerberos").X*100, GetPosition("Kerberos").Y*100, 0, 0)
        AI.Entity_CreateFormation(1, Entities.CU_BlackKnight_LeaderSword3, nil, 8, GetPosition("CrawlerExitKardinel").X, GetPosition("CrawlerExitKardinel").Y, GetPosition("Kerberos").X*100, GetPosition("Kerberos").Y*100, 0, 0)
        for i = 1, 4 do
            AI.Entity_CreateFormation(1, Entities.PU_Serf, nil, 8, GetPosition("CrawlerExit").X, GetPosition("CrawlerExit").Y, GetPosition("Kerberos").X*100, GetPosition("Kerberos").Y*100, 0, 0)
        end
        StartCountdown(20, createTrollChaser,false)
        return true
    end
end

function checkForBridge()
    local bridges, bridge = Logic.GetEntitiesInArea(Entities.PB_Bridge3, GetPosition("bridgecheck").X, GetPosition("bridgecheck").Y, 10000, 1)
    if bridge ~= nil and Logic.IsConstructionComplete(bridge) == 1 then
        BriefingBridgeBuilt()
        return true
    end
end

function startEndgame()
    ErecSpawn = {"grave9","grave10","grave11","grave8"}
    CreateMilitaryGroup(5, Entities.CU_Evil_Troll2, 0, GetPosition("cavetrollspawn"), "trollrift")
    SetEntitySize(GetEntityId("trollrift"), 6)
    Logic.GroupStand(GetEntityId("trollrift"))

    for i = 1, 3 do
        createGeneralSpawner(5,Difficulty*2,"spawntop" ..i,4000,90,"spawnertop" ..i,NVTypes,true,false,"spawnertop" .. i)
    end
    createGeneralSpawner(5,Difficulty*2,"spawnertop1",4000,300,"spawnertop1",NVTypes,true,false,"spawnertop1advance")
    createTopPatrols()
    StartSimpleJob("checkForSilverChest")
    StartSimpleJob("checkForDarkCastle")
end

function checkForDarkCastle()
    if IsDead("darkcastle") or  GetHealth("darkcastle") <= 30 then
        BriefingVictory()
        return true
    end
end