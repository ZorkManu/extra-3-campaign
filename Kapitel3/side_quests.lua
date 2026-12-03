YUKISPOKEN = false
KARDINELSPOKEN = false
ISLANDEVACTUATED = false
ISLANDQUESTFINISHED = false

function initNPCs()
    CreateNPC {
        name = "Trader1",
        callback = BriefingTrader1,
    }
    CreateNPC {
        name = "Trader2",
        callback = BriefingTrader2,
    }
    CreateNPC {
        name = "Trader3",
        callback = BriefingTrader3,
    }
    CreateNPC {
        name = "Trader4",
        callback = BriefingTrader4,
    }
    CreateNPC {
        name = "Trader5",
        callback = BriefingTrader5,
    }
    CreateNPC {
        name = "Trader6",
        callback = BriefingTrader6,
    }
    CreateNPC {
        name = "monasteryguardian",
        callback = BriefingMonasteryGuardian,
    }
    CreateNPC {
        name = "Catapultmaker",
        callback = BriefingCatapultmaker,
    }
    CreateNPC {
        name = "TownFarmer",
        callback = BriefingTownFarmer,
    }
    CreateNPC {
        name = "FarmerBear",
        callback = BriefingFarmerBear,
    }
    if GDB.GetString("Shagsworthquest") == "1" then
        CreateMilitaryGroup(8, Entities.PU_LeaderRifle2, 0, GetPosition("ShagsworthSpawn"), "Shagsworth")
        CreateMilitaryGroup(8, Entities.CU_AggressiveDog1, 0, GetPosition("ScoobSpawn"), "Scoob")
        LookAt("Shagsworth","flowers")
        LookAt("Scoob","flowers")
        CreateNPC {
            name = "Shagsworth",
            callback = BriefingShagsworth,
        }
    end
    CreateNPC {
        name = "Smelter",
        callback = BriefingSmelter,
    }
    CreateNPC {
        name = "LighthouseKeeper",
        callback = BriefingLighthouse
    }
    CreateNPC {
        name = "captainmaingate",
        callback = BriefingCaptainAnimalIsland
    }
end

function initDestructionTroll()
    CreateMilitaryGroup(6, Entities.CU_Evil_Troll1, 0, GetPosition("trolldestrospawn"), "trolldestro")
    LookAt("trolldestro","stoneView")
    SetEntitySize(GetEntityId("trolldestro"), 6)
    Logic.SetTaskList(GetEntityId("trolldestro"),TaskLists.TL_TRAIN2_BARRACKS2)
    StartCountdown(30 * 60 - Difficulty * 5,destroyBolders1 ,false)
end

function destroyBolders1()
    Logic.CreateEffect( GGL_Effects.FXBuildingSmoke, GetPosition("r2").X, GetPosition("r2").Y, 1 );
    for i = 1, 4 do
        DestroyEntity("r" .. i)
    end
    StartCountdown(30 * 60 - Difficulty * 5 * 60,destroyBolders2 ,false)
end

function destroyBolders2()
    Logic.CreateEffect( GGL_Effects.FXBuildingSmoke, GetPosition("r6").X, GetPosition("r6").Y, 1 );
    for i = 5, 8 do
        DestroyEntity("r" .. i)
    end
    StartCountdown(30 * 60 - Difficulty * 5 * 60,destroyBolders3 ,false)
end

function destroyBolders3()
    Logic.CreateEffect( GGL_Effects.FXBuildingSmoke, GetPosition("r10").X, GetPosition("r10").Y, 1 );
    for i = 9, 12 do
        DestroyEntity("r" .. i)
    end
    StartCountdown(30 * 60 - Difficulty * 5 * 60,destroyBolders4 ,false)
end

function destroyBolders4()
    Logic.CreateEffect( GGL_Effects.FXBuildingSmoke, GetPosition("r15").X, GetPosition("r15").Y, 1 );
    for i = 13, 17 do
        DestroyEntity("r" .. i)
    end
    Explore.Hide("blockedpath")
    Explore.Hide("islandExplore")
    DestroyEntity("trolldestro")
    for i = 1, 6 do
        DestroyEntity("islandcamp" .. i)
    end
    if not ISLANDEVACTUATED then
        for i = 1, 4 do
            DestroyEntity("islandscholar" .. i)
        end
    end
    if not ISLANDQUESTFINISHED then
        DestroyEntity("islandthief")
    end
end

function checkForBridge()
    local bridges, bridge = Logic.GetEntitiesInArea(Entities.PB_Bridge2, GetPosition("bridgecheck").X, GetPosition("bridgecheck").Y, 1000, 1)
    if bridge ~= nil and Logic.IsConstructionComplete(bridge) == 1 then
        evacuateIslandVillagers()
        return true
    end
end

function evacuateIslandVillagers()
    ISLANDEVACTUATED = true
    for i = 1, 4 do
        Trigger.RequestTrigger(Events.LOGIC_EVENT_EVERY_SECOND, "", "moveScholar" , 1, {}, {"islandscholar"..i})
    end
    for i = 1, 2 do
        --Trigger.RequestTrigger(Events.LOGIC_EVENT_EVERY_SECOND, "", "moveAnimal" , 1, {}, {"gaz"..i})
    end
    for i = 1, 2 do
        --Trigger.RequestTrigger(Events.LOGIC_EVENT_EVERY_SECOND, "", "moveAnimal" , 1, {}, {"dr"..i})
    end
    for i = 1, 2 do
        --Trigger.RequestTrigger(Events.LOGIC_EVENT_EVERY_SECOND, "", "moveAnimal" , 1, {}, {"ze"..i})
    end
    --Trigger.RequestTrigger(Events.LOGIC_EVENT_EVERY_SECOND, "", "moveAnimal" , 1, {}, {"elephant"})
    CreateNPC {
        name = "islandthief",
        callback = BriefingIslandThief
    }
end


function moveScholar(_Id)
    if IsNear(_Id,"islandscholarmeetup", 200) then
        return true
    end
    Move(_Id,"islandscholarmeetup")
end

function moveAnimal(_animalId)
    if IsNear(_animalId,"animalshelter", 200) then
        return true
    end
    Move(_animalId,"animalshelter")
end

function animalCageQuest()
    StartSimpleJob("checkForChest")
    StartSimpleJob("checkForFenceIsland")
end

function checkForFenceIsland()
    if IsNear("Pilgrim","fenceanimals1",800) or IsNear("Ari","fenceanimals1",800) then
        local fenceEntity = ReplaceEntity(GetEntityId("fenceanimals1"),Entities.XD_ScriptEntity)
        SetEntityName(fenceEntity,"fenceanimals1")
    end
end

function checkForChest()
    local HeroName
    if IsNear("Ari","chestgoods", 500) then
        HeroName = "Ari"
    elseif IsNear("Pilgrim","chestgoods", 500) then
        HeroName = "Pilgrim"
    else
        return false
    end
    local countdown = StartCountdown(9 + Difficulty,nil,true)
    Message( HeroName.. " versucht das Schloß zu öffnen...")
    Trigger.RequestTrigger(Events.LOGIC_EVENT_EVERY_SECOND, "", "lockpickChest" , 1, {}, {HeroName, countdown})
    return true
end

function lockpickChest(_HeroName, _Countdown)
    if Counter.Tick2("lockpickChest", 10) then
        CreateNPC {
            name = "islandthief",
            callback = BriefingIslandThiefBringBack,
            heroName = _HeroName
        }
        ReplaceEntity("chestgoods",Entities.XD_ChestOpen)
        return true
    end
    if IsNear(_HeroName,"chestgoods", 300) == false then
        StopCountdown(_Countdown)
        StartSimpleJob("checkForChest")
        return true
    end
end

function Tribute1()
    AddTribute({
        playerId = 1,
        text = "Zahlt ".. Difficulty .."000 Taler für Luntenschloss!",
        cost = {Gold = 1000*Difficulty},
        Callback = function ()
            ResearchTechnology(Technologies.GT_Matchlock, 1 )
        end
    })
end

function Tribute2()
    AddTribute({
        playerId = 1,
        text = "Zahlt ".. Difficulty .."00 Silber für Pferdezucht!",
        cost = {Silver = 100*Difficulty},
        Callback = function ()
            ResearchTechnology(Technologies.GT_Strategies, 1 )
        end
    })
end

function Tribute3()
    AddTribute({
        playerId = 1,
        text = "Zahlt 1000 Taler für 2000 Eisen",
        cost = {Gold = 1000},
        Callback = function ()
            AddIron(2000)
        end
    })
end

function Tribute4()
    AddTribute({
        playerId = 1,
        text = "Zahlt 1000 Taler für 2000 Lehm",
        cost = {Gold = 1000},
        Callback = function ()
            AddClay(2000)
        end
    })
end

function Tribute5()
    AddTribute({
        playerId = 1,
        text = "Zahlt 1000 Taler für 2000 Holz",
        cost = {Gold = 1000},
        Callback = function ()
            AddWood(2000)
        end
    })
end

function Tribute6()
    AddTribute({
        playerId = 1,
        text = "Zahlt 1000 Taler für 2000 Stein",
        cost = {Gold = 1000},
        Callback = function ()
            AddStone(2000)
        end
    })
end

function TributeLighthouse()
    AddTribute({
        playerId = 1,
        text = "Gebt dem Leuchthauswärter 500 Kohle, um ein starkes Signal auszusenden.",
        cost = {Knowledge = 500},
        Callback = function ()
            Message("Leuchthauswärter: Das Feuer ist eintfacht. Mal schauen, was die uns schicken.")
            StartCountdown(600,reeinforcementsSturmbach,false)
        end
    })
end

function reeinforcementsSturmbach()
    local pos = GetPosition("reeinfSturmbach")
    if SCHWARZACTIVE then
        CreateMilitaryGroup(1, Entities.PU_Travelling_Salesman, 0, pos, "GoldCaravan" )
        CreateMilitaryGroup(1, Entities.PU_Travelling_Salesman, 0, pos, "IronCaravan" )
        CreateMilitaryGroup(1, Entities.PU_Travelling_Salesman, 0, pos, "WoodCaravan" )
        CreateMilitaryGroup(1, Entities.PU_Travelling_Salesman, 0, pos, "SulfurCaravan" )
        Trigger.RequestTrigger(Events.LOGIC_EVENT_EVERY_SECOND, "", "controlCaravan", 1, {}, {"Gold"})
        StartCountdown(2, function ()
            Trigger.RequestTrigger(Events.LOGIC_EVENT_EVERY_SECOND, "", "controlCaravan", 1, {}, {"Iron"})
        end,false)
        StartCountdown(4, function ()
            Trigger.RequestTrigger(Events.LOGIC_EVENT_EVERY_SECOND, "", "controlCaravan", 1, {}, {"Wood"})
        end,false)
        StartCountdown(6, function ()
            Trigger.RequestTrigger(Events.LOGIC_EVENT_EVERY_SECOND, "", "controlCaravan", 1, {}, {"Sulfur"})
        end,false)
    elseif GDB.GetString("mayorSturmbach") == "Schwarz" then
        AI.Entity_CreateFormation(1, Entities.PU_LeaderBow4, nil, 12, pos.X, pos.Y, pos.X*100, pos.Y*100, 3, 0)
        AI.Entity_CreateFormation(1, Entities.PU_LeaderSword4, nil, 12, pos.X, pos.Y, pos.X*100, pos.Y*100, 3, 0)
        AI.Entity_CreateFormation(1, Entities.PU_LeaderRifle2, nil, 8, pos.X, pos.Y, pos.X*100, pos.Y*100, 3, 0)
        AI.Entity_CreateFormation(1, Entities.CU_VeteranMajor, nil, 2, pos.X, pos.Y, pos.X*100, pos.Y*100, 3, 0)
    else
        AI.Entity_CreateFormation(1, Entities.PU_LeaderBow4, nil, 12, pos.X, pos.Y, pos.X*100, pos.Y*100, 3, 0)
    end
    Camera.ScrollSetLookAt(pos.X,pos.Y)
    Message("Hilfe aus Sturmbach ist eingetroffen!")
end

function controlCaravan(_res)
    if IsDead(_res .. "Caravan") then
        return true
    end
    if IsNear(_res .. "Caravan", "p1hq", 2000) then
        if _res == "Gold" then
            AddGold(600)
        elseif _res == "Iron" then
            AddIron(1000)
        elseif _res == "Wood" then
            AddWood(1000)
        else
            AddSulfur(600)
        end
        DestroyEntity(_res .. "Caravan")
        return true
    end
    Move(_res .. "Caravan", "p1hq")
end

function YukiLurkMission()
    if IsNear("Yuki","YukiMovePoint",200) then
        BriefingYukiLurkMission()
        return true
    end
    Move("Yuki","YukiMovePoint")
end

function moveYukiInLurkPos()
    if IsNear("Yuki","YukiLurkPos",200) then
        LookAt("Yuki","Monastery")
        StartSimpleJob("createSmoke")
        CreateNPC {
            name = "Yuki",
            callback = BriefingYukiLurking
        }
        return true
    end
    Move("Yuki","YukiLurkPos")
end

function createSmoke()
    if YUKISPOKEN == true then
        return true
    end
    if Counter.Tick2("createSmoke",2) then
        Logic.CreateEffect( GGL_Effects.FXBuildingSmoke, GetPosition("Yuki").X, GetPosition("Yuki").Y, 1 );
    end
end

function moveGuardianBack()
    if IsNear("monasteryguardian","monasteryguardianpos",200) then
        LookAt("monasteryguardian","gateinnerback")
        return true
    end
    Move("monasteryguardian","monasteryguardianpos")
end

function waitForVargQuest()
    if MapEditor_Armies[3] then
        StartSimpleJob("moveShagsNorth")
        return true
    end
end

function moveShagsNorth()
    if IsNear("Shagsworth","VargGateKeeper",200) then
        LookAt("Shagsworth","VargGateKeeper")
        LookAt("VargGateKeeper","Shagsworth")
        CreateNPC {
            name = "Shagsworth",
            callback = BriefingShagsworthGate,
        }
        return true
    end
    Move("Shagsworth","VargGateKeeper")
    Move("Scoob","Shagsworth")
end

function necroSidequest()
    CreateMilitaryGroup(6,Entities.CU_Evil_Queen,0,GetPosition("bonepit"),"necrobone")
    CUtil.SetEntityDisplayName(GetEntityId("necrobone"),"Nekromant")
    StartSimpleJob("checkForNecroBone")
end

function checkForNecroBone()
    if AreEnemiesInArea(6, GetPosition("necrobone"),300) then
        UseNecroAbility("necrobone")
        Message("Torwächter: In was wurde ich hier wieder reingezerrt...")
        StartCountdown(2, createNecroBoneArmy, false)
        StartSimpleJob("checkForNecroBonePit")
        return true
    end
end

function checkForNecroBonePit()
    if IsDead("ghostvargspawner1") and IsDead("ghostvargspawner2") then
        StartSimpleJob("moveShagsworthPit")
        return true
    end
end

function moveShagsworthPit()
    if IsNear("Shagsworth","ShagsworthPos",200) then
        LookAt("Shagsworth","ghostvargspawn2")
        LookAt("Scoob","ghostvargspawn2")
        CreateNPC {
            name = "Shagsworth",
            callback = BriefingShagsworthPit,
        }
        return true
    end
    Move("Shagsworth","ShagsworthPos")
    Move("Scoob","ScoobPos")
end

function summonBonePit()
    local pos = GetPosition("bonepit")
    Logic.CreateEffect(GGL_Effects.FXKalaPoison,pos.X,pos.Y)
    local army = createPitArmy()
    DestroyEntity("necrobone")
    Camera.ScrollSetLookAt(pos.X,pos.Y)
    Trigger.RequestTrigger(Events.LOGIC_EVENT_EVERY_SECOND, "", "checkForPitArmy" , 1, {}, {army})
end

function checkForPitArmy(_armyId)
    if IsDead(Armies[_armyId]) then
        BriefingBonePitMissing()
        return true
    end
end

function checkForAnimalBone()
    if IsNear("Ari","skull",200) then
        Message("Ari: Der Schädel sieht groß genug aus, braucht Ihr den noch?")
        StartCountdown(4,function ()
            Message("Schlächter: Nein der ist nur ein Abfallprodukt vom letzten Festmahl, nehmt ihn ruhig mit.")
            DestroyEntity("skull")
            CreateNPC {
                name = "Shagsworth",
                callback = BriefingShagsworthTroll,
            }
        end,false)
        return true
    end
end