--------------------------------------------------------------------------------
-- MapName: Kapitel3: Schlacht um Mercius
--
-- Author: Zork
--
--------------------------------------------------------------------------------
SCHWARZACTIVE = false
KARDINELACTIVE = false
SUEDFANGLIBERATED = false
RuinCategory = {}
RuinResType = {}
CannonType = {}
ErecSpawn = {"grave3","grave4","grave5","grave6"}

-- Include main function
Script.Load( Folders.MapTools.."Main.lua" )
Script.Load( "maps\\user\\Skripte\\Kapitel4\\helper.lua")
Script.Load( "maps\\user\\Skripte\\Kapitel4\\briefings.lua")
Script.Load( "maps\\user\\Skripte\\Kapitel4\\main_missions.lua")
Script.Load( "maps\\user\\Skripte\\Kapitel4\\armies.lua")
Script.Load( "maps\\user\\Skripte\\Kapitel4\\day_night_cycle.lua")
Script.Load( "maps\\user\\Skripte\\Kapitel4\\side_quests.lua")
IncludeGlobals("MapEditorTools")
Difficulty = 2

--++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
-- This function is called from main script to initialize the diplomacy states
function InitDiplomacy()
	SetPlayerName(2,"Schwarze Ritter")
	SetPlayerName(3,"Verbündete Truppen")
	SetPlayerName(4,"Erec")
	SetPlayerName(5,"Nebelvolk")
	SetPlayerName(6,"Geistertruppen")
	for i = 2, 4 do
		SetFriendly(1,i)
	end
	Logic.SetShareExplorationWithPlayerFlag(1,3,1)
	Logic.SetShareExplorationWithPlayerFlag(1,4,1)
end


--++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
-- This function is called from main script to init all resources for player(s)
function InitResources()
	AddGold(3000)
	AddClay(2000)
	AddWood(6000)
	AddStone(2000)
	AddIron(5000)
	AddSulfur(1000)
end

--++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
-- This function is called to setup Technology states on mission start
function InitTechnologies()
    ResearchTechnology( Technologies.B_Mercenary, 1 )
    ResearchTechnology( Technologies.T_BanditCulture, 1)
    gvMercTechsCheated = 1
    ResearchTechnology( Technologies.T_KnightsCulture, 1)
    ResearchTechnology( Technologies.T_BarbarianCulture, 1)
    ForbidTechnology( Technologies.T_EvilCulture, 1)
end

--++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
-- This function is called on game start and after save game is loaded, setup your weather gfx
-- sets here
function InitWeatherGfxSets()
	SetupEvelanceWeatherGfxSet()
end

--++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
-- This function is called on game start you should setup your weather periods here
function InitWeather()
	AddPeriodicSummer(10)
    --AddPeriodicRain(40)
end

--++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
-- This function is called on game start and after save game to initialize player colors
function InitPlayerColorMapping()
    XGUIEng.SetText(""..
    "TopMainMenuTextButton", " @cr @cr @cr @cr @cr @color:255,255,30 Rückeroberung " ..
    " @cr ".. DiffLVLToString(gvDiffLVL) .. " @cr @color:15,64,255 von ZorkManu")
	Display.SetPlayerColorMapping(2,12)
	Display.SetPlayerColorMapping(3,4)
	Display.SetPlayerColorMapping(4,3)
    Display.SetPlayerColorMapping(5,6)
    Display.SetPlayerColorMapping(6,13)
	Display.SetPlayerColorMapping(7,12)
	Display.SetPlayerColorMapping(8,11)
end
	
--++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
-- This function is called on game start after all initialization is done
function FirstMapAction()
    armyOverrides()
    ActivateBriefingsExpansion = function()
		if not unpack{true} then 
			local unpack2;
			unpack2 = function( _table, i )
								i = i or 1;
								assert(type(_table) == "table");
								if i <= table.getn(_table) then
									return _table[i], unpack2(_table, i);
								end
							end
			unpack = unpack2;
		end
	 
		Briefing_ExtraOrig = Briefing_Extra;
	 
		Briefing_Extra = function( _v1, _v2 )
							 for i = 1, 2 do
								 local theButton = "CinematicMC_Button" .. i;
								 XGUIEng.DisableButton(theButton, 1);
								 XGUIEng.DisableButton(theButton, 0);
							 end
	 
							 if _v1.action then
								 assert( type(_v1.action) == "function" );
								 if type(_v1.parameters) == "table" then 
									 _v1.action(unpack(_v1.parameters));
								 else
									 _v1.action(_v1.parameters);
								 end
							 end
	 
							 Briefing_ExtraOrig( _v1, _v2 );
						 end;
	 
		GameCallback_EscapeOrig = GameCallback_Escape;
		StartBriefingOrig = StartBriefing;
		EndBriefingOrig = EndBriefing;
		MessageOrig = Message;
		CreateNPCOrig = CreateNPC;
	 
		StartBriefing = function(_briefing)
							assert(type(_briefing) == "table");
							if _briefing.noEscape then
								GameCallback_Escape = function() end;
								briefingState.noEscape = true;
							end
	 
							StartBriefingOrig(Umlaute(_briefing));
						end
	 
		EndBriefing = function()
						  if briefingState.noEscape then
							  GameCallback_Escape = GameCallback_EscapeOrig;
							  briefingState.noEscape = nil;
						  end
	 
						  EndBriefingOrig();
					  end;
	 
		Message = function(_text)
					  MessageOrig(Umlaute(tostring(_text)));
				  end;
	 
		CreateNPC = function(_npc)
						CreateNPCOrig(Umlaute(_npc));
					end;
	 
		Umlaute = function(_text)
					  local texttype = type(_text);
					  if texttype == "string" then
						  _text = string.gsub( _text, "ä", "\195\164" );
						  _text = string.gsub( _text, "ö", "\195\182" );
						  _text = string.gsub( _text, "ü", "\195\188" );
						  _text = string.gsub( _text, "ß", "\195\159" );
						  _text = string.gsub( _text, "Ä", "\195\132" );
						  _text = string.gsub( _text, "Ö", "\195\150" );
						  _text = string.gsub( _text, "Ü", "\195\156" );
						  return _text;
					  elseif texttype == "table" then
						  for k, v in _text do
							  _text[k] = Umlaute( v );
						  end
						  return _text;
					  else return _text;
					  end
				  end;
	end
	ActivateBriefingsExpansion()

	GUIUpdate_SelectionName = function()

		local EntityId = GUI.GetSelectedEntity()
		local EntityType = Logic.GetEntityType( EntityId )
		local EntityTypeName = Logic.GetEntityTypeName( EntityType )

		if EntityTypeName == nil then
			return
		end

		if EntityTypeName == "CU_BlackKnight_Hero2" then
			XGUIEng.SetTextKeyName(gvGUI_WidgetID.SelectionName, "Kardinel")
			return
		elseif EntityTypeName == "PU_Hero_Bandit" then
			XGUIEng.SetTextKeyName(gvGUI_WidgetID.SelectionName, "Schwarz")
			return
		end
		local StringKey = "names/" .. EntityTypeName
		local String = XGUIEng.GetStringTableText( StringKey )
		if string.len(String) >= 25 then
			XGUIEng.SetTextKeyName(gvGUI_WidgetID.SelectionName, StringKey)
		else
			XGUIEng.SetText(gvGUI_WidgetID.SelectionName, "@center " .. string.gsub(String, " @bs ", "")	)
		end

	end

    LocalMusic.UseSet = EVELANCEMUSIC

    if gvDiffLVL == 1 then
        Difficulty = 3
    elseif gvDiffLVL == 3 then
        Difficulty = 1
    end

	RuinCategory = {
		[Entities.CB_DestroyAbleRuinHouse1] = 1,
		[Entities.CB_DestroyAbleRuinMonastery1] = 1,
		[Entities.CB_DestroyAbleRuinResidence1] = 1,
		[Entities.CB_DestroyAbleRuinSmallTower1] = 1,
		[Entities.CB_DestroyAbleRuinSmallTower3] = 1,
		[Entities.CB_DestroyAbleRuinFarm1] = 1,
		[Entities.CB_DestroyAbleRuinClaymine1] = 1,
	}
	RuinResType = {
		ResourceType.Stone,ResourceType.Clay,ResourceType.Wood
	}
	CannonType = {
		[Entities.PV_Cannon1] = 1,
		[Entities.PV_Cannon2] = 1,
		[Entities.PV_Cannon3] = 1,
		[Entities.PV_Cannon4] = 1,
		[Entities.PV_Cannon5] = 1,
		[Entities.PV_Cannon6] = 1,
	}

    Camera.ZoomSetFactorMax(1.75)

    if GDB.GetString("mayorSturmbach") ~= "Schwarz" then
        SCHWARZACTIVE = true
    end
    if GDB.GetString("FmFKardinel") == "1" then
        KARDINELACTIVE = true
    end

    for i = 2, 6 do
		ResearchTechnology(Technologies.T_BetterTrainingArchery,i)
		ResearchTechnology(Technologies.T_BetterTrainingBarracks,i)
		ResearchTechnology(Technologies.T_LeatherArcherArmor,i)
		ResearchTechnology(Technologies.T_LeatherMailArmor,i)
		ResearchTechnology(Technologies.T_MasterOfSmithery,i)
		ResearchTechnology(Technologies.T_Fletching,i)
		ResearchTechnology(Technologies.T_FleeceArmor,i)
		ResearchTechnology(Technologies.T_ChainMailArmor,i)
		ResearchTechnology(Technologies.T_SoftArcherArmor,i)
		ResearchTechnology(Technologies.T_WoodAging,i)
		ResearchTechnology(Technologies.T_LeadShot,i)
		ResearchTechnology(Technologies.T_IronCasting,i)
		ResearchTechnology(Technologies.T_BodkinArrow,i)
		ResearchTechnology(Technologies.T_FleeceLinedLeatherArmor,i)
		ResearchTechnology(Technologies.T_PlateMailArmor,i)
		ResearchTechnology(Technologies.T_PaddedArcherArmor,i)
		ResearchTechnology(Technologies.T_Turnery,i)
		ResearchTechnology(Technologies.T_Sights,i)
    end
    ResearchTechnology(Technologies.T_SilverSwords,4)
	ResearchTechnology(Technologies.T_SilverPlateArmor,4)
	ResearchTechnology(Technologies.T_HeroicArmor,4)
	ResearchTechnology(Technologies.T_HeroicWeapon,4)
    ResearchTechnology(Technologies.T_SilverSwords,6)
    ResearchTechnology(Technologies.T_SilverPlateArmor,6)
    ResearchTechnology(Technologies.T_SilverArrows,6)
    ResearchTechnology(Technologies.T_SilverArcherArmor,6)
    ResearchTechnology(Technologies.T_SilverLance,6)
    ResearchTechnology(Technologies.T_SilverBullets,6)

    gvMercenaryTower.Cooldown.BuyLeaderBanditSword = 0
	gvMercenaryTower.Cooldown.BuyLeaderBanditBow = 0
    gvMercenaryTower.Cooldown.BuyLeaderBlackKnight = 0
	gvMercenaryTower.Cooldown.BuyLeaderBlackSword = 0
    gvMercenaryTower.Cooldown.BuyLeaderBarbarian = 0
	gvMercenaryTower.Cooldown.BuyLeaderElite = 0
    gvHeroAbilities["AbilitiesByHero"][Entities.PU_Hero4_Spectral] = {Abilities.AbilityRangedEffect, Abilities.AbilityCircularAttack}

	DZTrade_PunishmentJob = function ()
		return true
	end

	for i = 2, 4 do
		local markerPos = GetPosition("hq" .. i)
		Explore.Show("explHQ" .. i,markerPos,1000)
		GUI.CreateMinimapMarker(markerPos.X,markerPos.Y,2)
	end

	local markerPos = GetPosition("hq1built")
	Explore.Show("explHQ1",markerPos,1000)
	GUI.CreateMinimapMarker(markerPos.X,markerPos.Y,2)

	local markerPos = GetPosition("bridgecheck")
	Explore.Show("explBridge",markerPos,2500)
	GUI.CreateMinimapMarker(markerPos.X,markerPos.Y,2)

	if KARDINELACTIVE then
		local markerPos = GetPosition("darkcastle")
		Explore.Show("explDarkCastle",markerPos,1000)
		GUI.CreateMinimapMarker(markerPos.X,markerPos.Y,2)
	end

    if GDB.GetString("FmFSuedfang") ~= "1" then
        for i = 1, 30 do
            DestroyEntity("f" .. i)
        end
		DestroyEntity("Dovbar")
		local hqentity = ReplaceEntity("hq1",Entities.XD_Outpost_Ruin)
		SetEntityName(hqentity,"hq1")
		RotateEntity("hq1",270)
    else
		SUEDFANGLIBERATED = true
	end

	if GDB.GetString("mayorSturmbach") ~= "Schwarz" then
		SCHWARZACTIVE = true
	end
	if GDB.GetString("FmFKardinel") == "1" then
		KARDINELACTIVE = true
	end

	createSchwarz()
	createKardinel("KardinelSpawn")

	local units = tonumber(GDB.GetString("FmFEscaped")) or 0

	for i = 1, units/5 do
		AI.Entity_CreateFormation(1, Entities.CU_BlackKnight_LeaderMace1, nil, 4, GetPosition("bkarmies").X, GetPosition("bkarmies").Y, GetPosition("Kerberos").X*100, GetPosition("Kerberos").Y*100, 0, 0)
	end
	for i = 1, 10 do
		AI.Entity_CreateFormation(1, Entities.CU_Barbarian_LeaderClub1, nil, 12, GetPosition("barbarmies1").X, GetPosition("barbarmies1").Y, GetPosition("Varg").X*100, GetPosition("Varg").Y*100, 0, 0)
	end
	for i = 1, 4 do
		AI.Entity_CreateFormation(1, Entities.CU_VeteranLieutenant, nil, 3, GetPosition("barbarmies2").X, GetPosition("barbarmies2").Y, GetPosition("Varg").X*100, GetPosition("Varg").Y*100, 0, 0)
	end
	for i = 1, 3 do
		AI.Entity_CreateFormation(1, Entities.CU_BanditLeaderSword1, nil, 12, GetPosition("startsp1").X, GetPosition("startsp1").Y, GetPosition("Ari").X*100, GetPosition("Ari").Y*100, 0, 0)
		AI.Entity_CreateFormation(1, Entities.PU_LeaderPoleArm4, nil, 12, GetPosition("startsp2").X, GetPosition("startsp2").Y, GetPosition("Dario").X*100, GetPosition("Dario").Y*100, 0, 0)
		AI.Entity_CreateFormation(1, Entities.CU_BanditLeaderBow1, nil, 12, GetPosition("startsp3").X, GetPosition("startsp3").Y, GetPosition("Ari").X*100, GetPosition("Ari").Y*100, 0, 0)
	end

	for i = 1, 2 do
		AI.Entity_CreateFormation(1, Entities.PU_LeaderBow4, nil, 12, GetPosition("startsp4").X, GetPosition("startsp4").Y, GetPosition("Dario").X*100, GetPosition("Dario").Y*100, 0, 0)
		AI.Entity_CreateFormation(1, Entities.PU_LeaderHeavyCavalry2, nil, 4, GetPosition("startsp5").X, GetPosition("startsp5").Y, GetPosition("Ari").X*100, GetPosition("Ari").Y*100, 0, 0)
		AI.Entity_CreateFormation(1, Entities.PU_LeaderUlan1, nil, 4, GetPosition("startsp6").X, GetPosition("startsp6").Y, GetPosition("Dario").X*100, GetPosition("Dario").Y*100, 0, 0)
	end

	for i = 1, 6 do
		Logic.GroupStand(AI.Entity_CreateFormation(3, Entities.PU_LeaderBow4, nil, 8, GetPosition("banditbow" .. i).X, GetPosition("banditbow" .. i).Y, GetPosition("banditlook"..i).X*100, GetPosition("banditlook"..i).Y*100, 0, 0))
	end

	count = 0
	for i = 1, 6 do
		for eID in CEntityIterator.Iterator(CEntityIterator.OfTypeFilter(Entities["PV_Cannon"..i]) ,CEntityIterator.OfPlayerFilter(6)) do
			Logic.GroupStand(eID)
			count = count + 1
		end
	end

	if Difficulty <= 2 then
		DestroyEntity("c2")
		if Difficulty == 1  then
			DestroyEntity("c1")
		end
	end

	Trigger.RequestTrigger(Events.LOGIC_EVENT_ENTITY_DESTROYED, nil, "onRuinDestroyed", 1)

	MapEditor_SetupAI(2, 3, 100000, 1, "p2ralley", 3, 0)
	SetupPlayerAi( 2, {} )
	MapEditor_Armies[2].offensiveArmies.strength = 0
	MapEditor_Armies[2].defensiveArmies.strength = 2
	MapEditor_Armies[2].defensiveArmies.baseDefenseRange = 8000

	table.insert(MapEditor_Armies[2].ForbiddenTypes, UpgradeCategories.LeaderBarbarian)
	table.insert(MapEditor_Armies[2].ForbiddenTypes, UpgradeCategories.LeaderElite)
	table.insert(MapEditor_Armies[2].ForbiddenTypes, UpgradeCategories.LeaderBandit)
	table.insert(MapEditor_Armies[2].ForbiddenTypes, UpgradeCategories.Evil_LeaderSkirmisher)
	table.insert(MapEditor_Armies[2].ForbiddenTypes, UpgradeCategories.Evil_LeaderBearman)
	table.insert(MapEditor_Armies[2].ForbiddenTypes, UpgradeCategories.LeaderBanditBow)
	table.insert(MapEditor_Armies[2].ForbiddenTypes, UpgradeCategories.BlackKnightLeaderSword3)

	BriefingStart()

    --Tools.ExploreArea( -1, -1, 900 )
end

function onRuinDestroyed()
	local entity = Event.GetEntityID()
	if RuinCategory[Logic.GetEntityType(entity)] == 1 then
		local resType = RuinResType[math.random(1,3)]
		Logic.AddToPlayersGlobalResource(1,resType,100)
		local resName = "Stein"
		if resType == ResourceType.Clay then
			resName = "Lehm"
		elseif resType == "Wood" then
			resName = "Holz"
		end
		Message("Ihr habt 100 " .. resName .. " erhalten!")
	end
end

function createSchwarz()
    if SCHWARZACTIVE then
		local entity = Entities.CU_VeteranCaptain
		if Entities.PU_Hero_Bandit then
			entity = Entities.PU_Hero_Bandit
		end
        CreateMilitaryGroup(1, entity, 0, GetPosition("SchwarzSpawn"), "Schwarz")
        LookAt("Schwarz","Ari")
        CUtil.SetEntityDisplayName(GetEntityId("Schwarz"), "Schwarz")
        StartSimpleJob("checkForSchwarz")
    end
end

function checkForSchwarz()
    if IsDead("Schwarz") then
		DestroyEntity("Schwarz")
        StartCountdown(60, function ()
            if IsDead("Schwarz") then
                createSchwarz()
                local pos = GetPosition("SchwarzSpawn")
			    GUI.CreateMinimapPulse(pos.X, pos.Y, 1)
			    StartCountdown(5, function ()
				    GUI.DestroyMinimapPulse(GetPosition("SchwarzSpawn").X, GetPosition("SchwarzSpawn").Y)
			    end, false)
            end
        end, false)
        return true
    end
end

function createKardinel()
	local entity = Entities.CU_BlackKnight_LeaderSword3
	if Entities.CU_BlackKnight_Hero2 then
		entity = Entities.CU_BlackKnight_Hero2
	end
	CreateMilitaryGroup(1, entity, 0, GetPosition("KardinelSpawn"),"Kardinel")
	CUtil.SetEntityDisplayName(GetEntityId("Kardinel"), "Kardinel")
	LookAt("Kardinel","KardinelLookAt")
	createFeuerzahn()
	StartSimpleJob("checkForKardinel")
end

function checkForKardinel()
	if IsDead("Kardinel") then
		DestroyEntity("Kardinel")
		StartCountdown(60, createKardinel,false)
		return true
	end
end

function controlFeuerzahn()
	if IsDead("Kardinel") then
		DestroyEntity(GetEntityId("Feuerzahn"))
		return true
	end
	if IsDead("Feuerzahn") then
		StartCountdown(10,createFeuerzahn,false)
		return true
	end
	if Counter.Tick2("controlFeuerzahn", 20) then
		Logic.GroupGuard(GetEntityId("Feuerzahn"), GetEntityId("Kardinel"))
	end
end

function createFeuerzahn()
	if IsDead("Kardinel") then
		return true
	end
	if IsDead("Feuerzahn") == false then
		return true
	end
	local entity = Entities.CU_AggressiveWolf4
	if Entities.CU_BlackKnight_Hero2_Wolf then
		entity = Entities.CU_BlackKnight_Hero2_Wolf
	end
	CreateMilitaryGroup(2, entity, 0, GetPosition("Kardinel"),"Feuerzahn")
	Logic.GroupGuard(GetEntityId("Feuerzahn"), GetEntityId("Kardinel"))
	CUtil.SetEntityDisplayName(GetEntityId("Feuerzahn"), "Feuerzahn")
	StartSimpleJob("controlFeuerzahn")
end


function looseCondition()
    if IsDead("p1hq") then
        Defeat()
        return true
    end
end