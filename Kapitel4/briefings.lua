function BriefingStart()
    local briefing = {};
    local AP, ASP = AddPages(briefing);

    ASP("Kerberos","Kerberos","Du weißt gar nicht wie gut es sich anfühlt endlich wieder zuhause zu sein, Vater.",true)
    ASP("Helias","Helias","Deine Spielchen kannst du direkt sein lassen. @cr Gott möge dir deine Taten vergeben, ich jedoch nicht.",true)
    if KARDINELACTIVE then
        ASP("Kardinel","Kardinel","Autsch das hat gesessen.",true)
        ASP("Kerberos","Kerberos","Wir ziehen hier doch alle am selben Strang. @cr Wie ist die Lage?",true)
        ASP("darkcastle","Kardinel","Ich habe die Schwarze Festung auf Eurer Karte markiert. @cr Dort hinzukommen wird nicht leicht, wir sollten uns also erstmal eine Basis errichten und auf die Anderen warten.",false)
    else
        ASP("Kerberos","Kerberos","Welch harsche Worte, dabei ziehen wir doch alle am selben Strang",true)
    end
    ASP("Kerberos","Kerberos","Wir werden erstmal die Gegend erkunden und ein paar Gegner plätten. @cr Männer vorrücken!",true)

    ASP("Varg","Varg","Wieso kommt es immer wieder dazu dass ich mit dir arbeiten muss?",true)
    ASP("Yuki","Yuki","Sei erhlich dir gefältt meine Anwesenheit doch und abgesehen davon bin ich die Einzige, die sich immer wieder freiwillig dazu meldet auf dich aufzupassen. *grinst*",true)
    ASP("Varg","Varg","Ich muss schon sagen, für so eine zierliche Frau kämpfst du gut. @cr Im Gegensatz zu den anderen sogenannten *Helden* hälst du uns nicht zurück.",true)
    ASP("Varg","Varg","Aber kläre mich auf, was ist der Plan? @cr Du lässt uns schon die ganze Reise im Dunkeln was das angeht...",true)
    ASP("Yuki","Yuki","Stimmt. @cr Ich dachte mir, ihr Barbaren kämpft besser wenn ihr euren Impulsen folgen müsst und nicht wisst was euch erwartet. @cr Also erkläre ich es mal extra für Schläger.",true)
    ASP("Yuki","Yuki","In der Nacht kämpfen wir uns überleben und am Tag das Nebelvolk. @cr Reicht das?",true)
    ASP("Varg","Varg","Nicht wirklich...",true)
    ASP("Yuki","Yuki","Wir sind tagsüber auch nicht allein. Wir bekommen besondere Verstärkung.",true)
    ASP("Varg","Varg","Kann das was überhaupt Gutes heißen?",true)

    if SUEDFANGLIBERATED then
        ASP("Dovbar","Dovbar","Willkommen in Südfang, @cr Es scheint Kerberos hat sein Wort gehalten.", true)
        ASP("Ari","Ari","Ich vermute er hat nur seine eigenen Vorteile im Sinn. @cr Immerhin geht es hier um seine Burg.",true)
        ASP("Dovbar","Dovbar","Seine Burg? Ihr wollt hoch zur schwarzen Festung? @cr Er hat sie bis jetzt gut verstecken können, ich würde nur zu gerne herrausfinden wo sie sich befindet.",true)
        ASP("Dario","Dario","Der Plan wird sein alle Dörfer einzunehmen und uns auf einen Angriff auf die schwarze Festung vorzubereiten.",true)
        ASP("bridgecheck","Dario","Kerberos erzählte und von einer Brücke über die Klippen, die zu seiner Festung führen soll.",false)
        ASP("Ari","Ari","Wir sollten uns aber auch nicht zu viel Zeit lassen. Die nächtlichen Anstürme sollen laut Berichten immer stärker werden, bis sie nicht mehr aufzuhalten sind.",true)
        ASP("suedfanggate1","Dovbar","Verstanden ich habe das Tor bereits geöffnet. Macht Euch bereit der erste Kampf steht uns bevor!",false)
    else
        ASP("Dario","test","test")
    end

    briefing.finished = function ()
        reclaimSuedfang()
    end

    StartBriefing(briefing);
end

function BriefingBKCaptain()
    local briefing = {};
    local AP, ASP = AddPages(briefing);

    ASP("bkcaptain","Schwarzer Ritter","Lord Kerberos, Ihr seid zurückgekehrt?", true)
    ASP("Kerberos","Kerberos","Ich bin hier um das Land von diesen schändlichen Kreaturen zu befreien!",true)
    ASP("bkcaptain","Scharzer Ritter","Aber, ... ich dachte wir wollten von Evelance aus die Welt erobern?",true)
    ASP("Kerberos","Kerberos","Psst... @cr *Erstmal müssen wir mit dem neuen Reich zusammenarbeiten, um die Plage hier loszuwerden.*",true)
    ASP("bkcaptain","Schwarzer Ritter","Ah verzeit, natürlich Ihr seid natürlich hier um alle Menschen dieser Welt zu retten!",true)
    ASP("Helias","Helias","...",true)
    ASP("Kerberos","Kerberos","Ähm was macht Ihr überhaupt hier. Solltet Ihr nicht tot sein oder ähnlich?",true)
    ASP("bkcaptain","Schwarzer Ritter","Wir sind durch die Höhlen entkommen, dort wimmelt es nur so von Trollen. @cr Dann fanden wir die Überreste des Dorfes hier und haben uns provisorisch befestigt.",true)
    ASP("CrawlerExit","Schwarzer Ritter","Einige unserer Ritter und unsere Bauarbeiter sind noch unterwegs, @cr Wenn wir aber nach draußen gehen, werden wir definitiv auf Gegner treffen.",false)
    ASP("Kerberos","Kerberos","Dann macht Euch auf den Kampf bereit und öffnet das Tor wenn ich es sage!",true)
    ASP("Kerberos","Kerberos","Eine Frage habe ich aber noch.",true)
    ASP("bkcaptain","Schwarzer Ritter", "Milord?",true)
    ASP("Kerberos","Kerberos","Vor dem Tor waren einige Kanonen. @cr Eindeutig MEINE Kanonen. Wieso habt Ihr die bei der Flucht nicht mitgenommen oder wenigstens zerstört?",true)
    ASP("bkcaptain","Schwarzer Ritter","Wir hätten ja nicht ahnen können, dass diese Geister oder das Nebelvolk wissen, wie man die bedient.",true)
    ASP("Kerberos","Kerberos","Die Geister wissen auch noch wie man ein Schwert schwingt, so schwer kann es nicht sein Kanonenkugeln zu laden...",true)

    briefing.finished = function ()
        ChangePlayer("vcswap",1)
        ChangePlayer("merctowerswap",1)
        CreateNPC {
            name = "bkcaptain",
            callback = BriefingBKCaptainOpenGate
        }
        BKSidequestNPC()
    end

    StartBriefing(briefing);
end

function BriefingBKCaptainOpenGate()
    local briefing = {};
    local AP = AddPages(briefing);

    local choicePage = AP {
        mc = {
            title = "Schwarzer Ritter",
            text = "Soll ich das Tor öffnen?",
            position = GetPosition("bkcaptain"),
            firstText = "Öffnet es.",
            secondText = "Nein, noch nicht.",
            firstSelected = 2,
            secondSelected = 4
        }
    }
    local page2 = AP {
        title = "Schwarzer Ritter",
        text = "Gut der Höhleneingang ist weiter nördlich.",
        position = GetPosition("bkcaptain"),
    }
    local page3 = AP()
    local page4 = AP {
        title = "Schwarzer Ritter",
        text = "Verstanden, wir bereiten uns weiter vor.",
        position = GetPosition("bkcaptain"),
    }

    briefing.finished =
    function()
        if GetSelectedBriefingMCButton( choicePage ) == 1 then
            for i = 2, 3 do
                ReplaceEntity( GetEntityId("bkentrance" .. i), Entities.XD_PalisadeGate2)
            end
            StartSimpleJob("checkForCaveEntrance")
        else
            CreateNPC {
                name = "bkcaptain",
                callback = BriefingBKCaptainOpenGate
            }
        end
    end
    StartBriefing(briefing)
end

function BriefingBridgeBuilt()
    local briefing = {};
    local AP, ASP = AddPages(briefing);

    ASP("Dario","Dario","Die Brücke ist gebaut. @cr Bevor wir blind rein stürmen, Kerberos gibt es etwas das wir wissen sollten?",true)
    ASP("Kerberos","Kerberos","Je näher die Route an der Brücke ist, desto stärker wird sie bewacht, am Rand ist sehr viel Waldweg. @cr Wir müssen uns entscheiden ob wir schnell oder vorsichtig vorgehen wollen.",true)
    ASP("Kerberos","Kerberos","Wir können unsere Militärgebäude am Besten direkt hinter der Brücke bauen. In der Nacht sollte es da auch am Besten zu verteidigen sein.",true)
    ASP("Dario","Dario","Verstehe möglichst wir müssen uns für eine Route entscheiden und uns Nachts unsere provisorische Basis verteidigen. @cr Auf in die Schlacht Männer!",true)

    briefing.finished = function ()
        startEndgame()
    end

    StartBriefing(briefing)
end

function BriefingVictory()
    local briefing = {};
    local AP, ASP = AddPages(briefing);

    ASP("test","test","test", true)

    briefing.finished = function ()
        Victory()
    end

    StartBriefing(briefing)
end

--Sidequests

function BriefingBKSlacker()
    local briefing = {};
    local AP, ASP = AddPages(briefing);

    ASP("bkmajor","Schwarzer Ritter","Es gibt schon einige faule Säcke...", true)
    ASP("camplazy","Schwarzer Ritter","Einer unserer besten Krieger sitzt seit Tagen nur in seinem Zelt und dreht Daumen. @cr Zeigt Ihm einmal was mit Faulenzern passiert, wenn Ihr dort vorbeikommt.",false)

    briefing.finished = function ()
        SetHostile(1,7)
        StartSimpleJob("checkForSlacker")
        ChangePlayer("bkmajor",1)
    end

    StartBriefing(briefing);
end

function BriefingBKExpandArmy()
    local briefing = {};
    local AP, ASP = AddPages(briefing);

    ASP("bklieutenant","Schwarzer Ritter","Wir konnten einige Flüchtlinge der Siedlungen finden und haben sie hier untergebracht. @cr Wir können sie aber nicht gut genug zum Kampf ausrüsten.", true)
    ASP("bklieutenant","Schwarzer Ritter","Wenn Ihr Eisen übrigt habt, könnten wir sie für uns kämpfen lassen.")

    briefing.finished = function ()
        ChangePlayer("bklieutenant",1)
        tributeBlackKnight()
    end

    StartBriefing(briefing);
end

function BriefingBKStatue()
    local briefing = {};
    local AP, ASP = AddPages(briefing);

    ASP("Kerberos","Kerberos","Eine wunderschöne Statue habt Ihr da! @cr Wer ist der Baumeister?",true)
    ASP("bkbuilder","Schwarzer Ritter","Das war ich. @cr Wir sind zwar in einer schwierigen Lage, doch die Zeit musste ich mir nehmen.", true)
    ASP("dariostatue","Schwarzer Ritter","Außerdem konnte ich es nicht auf mir sitzen, dass es von Dario so eine Statue gibt, von Euch aber nicht!",true)
    ASP("Kerberos","Kerberos","Natürlich musste gerade die Statue die Angriffe überstehen...",true)

    briefing.finished = function ()
        ChangePlayer("bkbuilder",1)
    end

    StartBriefing(briefing);
end