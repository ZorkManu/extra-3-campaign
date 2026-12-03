function BKSidequestNPC()
    CreateNPC {
        name = "bkmajor",
        callback = BriefingBKSlacker
    }
    CreateNPC {
        name = "bklieutenant",
        callback = BriefingBKExpandArmy
    }
    CreateNPC {
        name = "bkbuilder",
        callback = BriefingBKStatue
    }
end

function checkForSlacker()
    if IsDead("camplazy") then
        Message("Schwarzer Ritter: Mein Zelt! Oh Lord Kerberos...")
        StartCountdown(3, function ()
            Message("Kerberos: Zeit an die Arbeit zu gehen, sonst richte ich Euch mit meinen eigenen Händen hin.")
            ChangePlayer("lazysoldier",1)
        end,false)
        return true
    end
end

function tributeBlackKnight()
    AddTribute({
        playerId = 1,
        text = "Zahlt ".. Difficulty .."000 Eisen, um die Flüchtlinge mit Waffen auszustatten.",
        cost = {Iron = 1000*Difficulty},
        Callback = function ()
            MapEditor_Armies[2].defensiveArmies.strength = 6
        end
    })
end

function checkForSilverChest()
    if AreEntitiesInArea(1,0,GetPosition("chestsilver"),500,1) then
        ReplaceEntity("chestsilver",Entities.XD_ChestOpen)
        Logic.AddToPlayersGlobalResource(1,ResourceType.Silver,1000)
        Message("Ihr habt 1000 Silber gefunden, welch glücklicher Fund!")
        Sound.PlayGUISound(Sounds.VoicesMentor_CHEST_FoundTreasureChest_rnd_01,100)
        return true
    end
end