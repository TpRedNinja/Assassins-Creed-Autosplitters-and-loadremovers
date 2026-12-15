//Assassins Creed IV Black Flag Version: 3.0.0 Autosplitter made by TpRedNinja
//Thanks for the help from tasz for testing all versions of my autosplitter and getting the percentage values for everything

state("AC4BFSP")
{
    //--stuff for loading & starting stuff--//
        int MainMenu: 0x04A1A6CC, 0x688; //1 when in main menu 0 when not
        int loading: 0x04A1A6CC, 0x7D8; //0 when not loading 1 when u are loading
    //--for knowing how far your are and for splitting--//
        int Percentage: 0x049D9774, 0x284; //Shows the total current percentage
        float PercentageF: 0x049F1EE8, 0x74; //Shows the total current percentage but in a float
        int Sequence: 0x049F1EE8, 0x20, 0x0, 0x0, 0x30; //Shows how many sequences you have completed.
    //--Mission stuff--//
        ulong CurrentMissionID: 0x026C1418, 0x14, 0x124, 0x0, 0xC; // Current mission id its for most stuff but not all
        byte CurrentMissionState: 0x026C1418, 0x14, 0x124, 0x0, 0x0, 0x21; // current mission state
    //--100% stuff--//
        int totalForts: 0x049F1EE8, 0x8, 0x4F0, 0xC30, 0x30; //Tracks total number of forts completed
        int totalViewpoints: 0x026BEC04, 0x30C, 0x4C18, 0x18; //Tracks total number of viewpoints completed
        int totalTaverns: 0x026BEC04, 0x30C, 0x5208, 0x18; //Tracks total number of taverns completed
        int MyanStele: 0x026BEC04, 0x30C, 0x564, 0x18; //Tracks total number of MyanStele completed
        int BuriedTreasure: 0x026BEC04, 0x30C, 0x14C8, 0x18; //Tracks total number of BuriedTreasure collected
        int WaterChests: 0x026BEC04, 0x30C, 0x58C, 0x18; //Tracks total number of chests underwater collected
        int totalAssassinContracts: 0x026BEC04, 0x30C, 0x12AC, 0x18; //Tracks total number of Assassin Contracts completed
        int KabahRuins: 0x026BEC04, 0x30C, 0x2A51C, 0x48; //Tracks wether the Kabah Ruins is completed 0 for not 2 for completed
        int DevilEyeCaverns: 0x026BEC04, 0x30C, 0x2A530, 0x48; //Tracks wether the Devil's Eye Caverns is completed 0 for not 2 for completed
        int LaConcepcion: 0x026BEC04, 0x30C, 0x2A544, 0x48; //Tracks wether the La Concepcion is completed 0 for not 2 for completed
        int TheBlueHole: 0x026BEC04, 0x30C, 0x2A558, 0x48; //Tracks wether the Blue Hole is completed 0 for not 2 for completed
        int SanIgnacio: 0x026BEC04, 0x30C, 0x2A56C, 0x48; //Tracks wether the San Ignacio is completed 0 for not 2 for completed
        int AntochaWreck: 0x026BEC04, 0x30C, 0x2A580, 0x48; //Tracks wether the Antocha Wreck is completed 0 for not 2 for completed
        int TheBlackTrench: 0x026BEC04, 0x30C, 0x2A594, 0x48; //Tracks wether the Black Trench is completed 0 for not 2 for completed
}

startup
{
    vars.AutoSplitterVersion = "3.0.0"; // version variable
    timer.Run.Metadata.SetCustomVariable("Auto Splitter Version", vars.AutoSplitterVersion);
    //not splitting settings
    settings.Add("Splits", false, "Split Options");
    settings.SetToolTip("Splits", "Contains Options for what to split on");
        settings.Add("Any%", false, "Any%", "Splits");
        settings.SetToolTip("Any%", "This will split for all main missions in the game including the modern day missions.");
        settings.Add("Sequences", false, "Sequences", "Splits");
        settings.SetToolTip("Sequences", "Choose which missions from each sequence you want to split on.");
            settings.Add("Sequence Splits", false, "Sequence Splits", "Sequences");
            settings.SetToolTip("Sequence Splits", "This will split after completing a sequence. Will not split for modern day missions. Works for IL Runs.");
        settings.Add("100%", false, "100%", "Splits");
        settings.SetToolTip("100%", "This will split for all missions(main/side/modern) in the game and all collectibles and side activities.");
        settings.Add("100% Options", false, "100% Split options", "Splits");
        settings.SetToolTip("100% Options", "Contains split options for 100% runs.\nNote this is more for if u dont want to split on everything and want to pick and choose what to split on.");
            settings.Add("Templar Hunts", false, "Templar Hunts", "100% Options");
            settings.SetToolTip("Templar Hunts", "Contains all the Templar Hunt missions in the game.");
                settings.Add("All Templar", false, "All Templar Hunts", "Templar Hunts");
                settings.SetToolTip("All Templar", "This will split on all the Templar Hunt missions in the game.");   
            settings.Add("Legendary Ships", false, "Legendary Ships", "100% Options");
            settings.SetToolTip("Legendary Ships", "Contains all the Legendary Ship missions in the game.");
                settings.Add("All Legendary Ships", false, "All Legendary Ships", "Legendary Ships");
                settings.SetToolTip("All Legendary Ships", "This will split on all the Legendary Ship missions in the game.");   
            settings.Add("Naval Contracts", false, "Naval Contracts", "100% Options");
            settings.SetToolTip("Naval Contracts", "Contains all the Naval Contract missions in the game.");
                settings.Add("All Naval Contracts", false, "All Naval Contracts", "Naval Contracts");
                settings.SetToolTip("All Naval Contracts", "This will split on all the Naval Contract missions in the game.");
            settings.Add("Viewpoints", false, "Viewpoints", "100% Options");
            settings.SetToolTip("Viewpoints", "This will split on all the Viewpoints in the game.");
            settings.Add("Taverns", false, "Taverns", "100% Options");
            settings.SetToolTip("Taverns", "This will split on all the Taverns in the game.");
            settings.Add("Forts", false, "Forts", "100% Options");
            settings.SetToolTip("Forts", "This will split on all the Forts in the game.");
            settings.Add("Assassin Contracts", false, "Assassin Contracts", "100% Options");
            settings.SetToolTip("Assassin Contracts", "This will split on all the Assassin Contract missions in the game.");
            settings.Add("Shipwrecks", false, "Shipwrecks", "100% Options");
            settings.SetToolTip("Shipwrecks", "This contains all shipwreck locations");
                settings.Add("All Shipwrecks", false, "All Shipwrecks", "Shipwrecks");
                settings.SetToolTip("All Shipwrecks", "This will split on all the shipwrecks in the game.");
                settings.Add("Kabah Ruins", false, "Kabah Ruins", "Shipwrecks");
                settings.SetToolTip("Kabah Ruins", "This will split on completing Kabah Ruins shipwreck.");
                settings.Add("Devil's Eye Caverns", false, "Devil's Eye Caverns", "Shipwrecks");
                settings.SetToolTip("Devil's Eye Caverns", "This will split on completing Devil's Eye Caverns shipwreck.");
                settings.Add("La Concepcion", false, "La Concepcion", "Shipwrecks");
                settings.SetToolTip("La Concepcion", "This will split on completing La Concepcion shipwreck.");
                settings.Add("Blue Hole", false, "Blue Hole", "Shipwrecks");
                settings.SetToolTip("Blue Hole", "This will split on completing Blue Hole shipwreck.");
                settings.Add("San Ignacio", false, "San Ignacio", "Shipwrecks");
                settings.SetToolTip("San Ignacio", "This will split on completing San Ignacio shipwreck.");
                settings.Add("Antocha Wreck", false, "Antocha Wreck", "Shipwrecks");
                settings.SetToolTip("Antocha Wreck", "This will split on completing Antocha Wreck shipwreck.");
                settings.Add("Black Trench", false, "Black Trench", "Shipwrecks");
                settings.SetToolTip("Black Trench", "This will split on completing Black Trench shipwreck.");
            settings.Add("Mayan Stones", false, "Mayan Stones", "100% Options");
            settings.SetToolTip("Mayan Stones", "This will split on all the Mayan Stones in the game.");
            settings.Add("Buried Treasure", false, "Buried Treasure", "100% Options");
            settings.SetToolTip("Buried Treasure", "This will split on all the Buried Treasure in the game.");
    settings.Add("Debug", false, "Debug");
    settings.SetToolTip("Debug", "This is to show debug stuff meant for the dev");
        settings.Add("Calculator", false, "Calculator","Debug");
        settings.SetToolTip("Calculator", "This will show how much the percentage increased by for doing anything");
    settings.Add("Percentage", false, "Percentage Display");
    settings.SetToolTip("Percentage", "This will show the current percentage on your layout");
        //settings.Add("Collectibles", false, "Collectibles Display");
        //settings.SetToolTip("Collectibles Display", "This will show how many of each collectible you have on your layout");
    
    /*for any future settings i want to add
    settings.Add("", false, "", "Splits");
    settings.SetToolTip("", "Splits when ");
    */
    vars.completedsplits = new List<string>();
    vars.Stopwatch = new Stopwatch();
    vars.SplitTime = null;
    vars.TotalTimeWatch = new Stopwatch();
    vars.TotalTime = null;
    vars.Splits = 0;
    vars.IsStopwatchStop = false;

    vars.Missions = new Dictionary<ulong, string>{
        // -- sequence 1 -- Mission Group id: 0x0000000669E09D87//    
        {0x669E09D8F, "Edward Kennway"}, {0x669E09D91, "Welcome to Abstergo Entertainment"},
        // -- sequence 2 -- Mission Group id: 0x0000000669E09DB9//    
        {0x669E09DC0, "Lively Havana"}, {0x669E09DC1, "...And My Sugar?"}, {0x669E09DC2, "Mister Walpole, I Presume?"},
        {0x669E09DC3, "A Man They Call the Sage"}, {0x669E09DC4, "Claiming Whats Due"}, {0x669E09DC5, "The Treasure Fleet"},
        // -- sequence 3 -- Mission Group id: 0x0000000669E09E22//   
        {0x8F9362F2C, "This Tyro Captain"}, {0x669E09E2D, "Now Hiring"}, {0x6BB638CCE, "Prizes and Plunder"},
        {0x669E09E2F, "Raise the Black Flag"}, {0x78611BF7C, "Sugarcane and Its Yields"},
        {0x669E09E30, "Proper Defense"}, {0x669E09E31, "A Single Madman"},
        // -- sequence 4 -- Mission Group id: 0x0000000669E09E23//  
        {0x669E0A115, "A Small Favour"},  {0x669E09E38, "This Old Cove"}, {0x669E09E39, "Nothing is True..."},
        {0x669E09E3A, "The Sage's Buried Secret"}, {0x669E09E3B, "Overrun and Outnumbered"},
        // -- sequence 5 -- Mission Group id: 0x0000000669E09E24//   
        {0x669E09E42, "The Forts"}, {0x669E09E43, "Traveling Salesman"}, {0x669E09E44, "Unmanned"},
        // -- sequence 6 -- Mission Group id: 0x0000000669E09E25//   
        {0x40DA6747F, "Diving For Medicines"}, {0x669E09E4E, "Devil's Advocate"}, {0x669E09E4F, "The Siege of Charles-Town"},
        // -- sequence 7 -- Mission Group id: 0x0000000669E09E26//
        {0x669E09E45, "Coporate Pressure"}, {0x669E09E56, "We Demand a Parley"},
        {0x669E09E58, "The Gunpowder Plot"}, {0x669E09E57, "Commodore Eighty-Sixed"},
        {0x669E09E59, "The Fireship"},
        // -- sequence 8 -- Mission Group id: 0x0000000669E09F79//
        {0x669E09F81, "Do Not Go Gently..."}, {0x669E09F82, "Vainglorious Bastards"}, {0x669E09F83, "Marooned"},
        // -- sequence 9 -- Mission Group id: 0x0000000669E09F7A//
        {0x669E09F8A, "Imagine My Surprise"}, {0x669E09F8B, "Trust is Earned"},
        // -- sequence 10 -- Mission Group id: 0x0000000669E09FE9//
        {0x669E09F8C, "Black Bart's Gambit"}, {0x669E09FF4, "Murder and Mayhem"}, {0x669E09FF3, "The Observatory"},
        // -- sequence 11 -- Mission Group id: 0x0000000669E09FEA//
        {0x669E09F8D, "The Bunker"}, {0x669E09FFB, "To Suffer Without Dying"},
        {0x669E09FFC, "Delirium"}, {0x669E0A004, "...Everything is Permitted"},
        // -- sequence 12 -- Mission Group id: 0x0000000669E09FEB//
        {0x669E0A005, "A Governor No Longer"}, {0x669E0A085, "Royal Misfortune"},
        {0x669E0A00C, "Tainted Blood"}, {0x669E0A084, "Ever a Splinter"},
        // -- sequence 13 -- Mission Group id: 0x0000000669E0A0D0//
        {0x669E09FFD, "A Face From The Past"}, {0x669E0A08D, "...The End"}, {0x669E0A08E, "How Grand Master Kennway"}
    };
    vars.Sequences = new Dictionary<int, List<string>>{
        {1, new List<string> {"Edward Kennway", "Welcome to Abstergo Entertainment"}},
        {2, new List<string> {"Lively Havana", "...And My Sugar?", "Mister Walpole, I Presume?", "A Man They Call the Sage", "Claiming Whats Due", "The Treasure Fleet"}},
        {3, new List<string> {"This Tyro Captain", "Now Hiring", "Prizes and Plunder", "Raise the Black Flag", "Sugarcane and Its Yields", "Proper Defense", "A Single Madman"}},
        {4, new List<string> {"A Small Favour", "This Old Cove", "Nothing is True...", "The Sage's Buried Secret", "Overrun and Outnumbered"}},
        {5, new List<string> {"The Forts", "Traveling Salesman", "Unmanned"}},
        {6, new List<string> {"Diving For Medicines", "Devil's Advocate", "The Siege of Charles-Town"}},
        {7, new List<string> {"Coporate Pressure", "We Demand a Parley", "The Gunpowder Plot", "Commodore Eighty-Sixed", "The Fireship"}},
        {8, new List<string> {"Do Not Go Gently...", "Vainglorious Bastards", "Marooned"}},
        {9, new List<string> {"Imagine My Surprise", "Trust is Earned"}},
        {10, new List<string> {"Black Bart's Gambit", "Murder and Mayhem", "The Observatory"}},
        {11, new List<string> {"The Bunker", "To Suffer Without Dying", "Delirium", "...Everything is Permitted"}},
        {12, new List<string> {"A Governor No Longer", "Royal Misfortune", "Tainted Blood", "Ever a Splinter"}},
        {13, new List<string> {"A Face From The Past", "...The End", "How Grand Master Kennway"}}
    };
    vars.TemplarHuntMissions = new Dictionary<ulong, string>{
        // -- Opia Hunt -- //
        {0x7CF54644E, "The Taino Assassin"}, {0x7CF54644F, "Templar Ships"}, 
        {0x7CF546450, "Right-Hand Man"}, {0x7CF546451, "The trail of Lucia Marquez"},
        // -- Rhona Hunt -- //
        {0x7D890CA17, "Bureau under attack"}, {0x7D890CA18, "A Thief in the Market"}, 
        {0x7D890CA19, "Arms Race"}, {0x7DDCF3143, "Flint's End"},
        // -- Anto Hunt -- //
        {0x7D890CA1B, "The Maroon Assassin"}, {0x7D890CA1C, "Recruiting Maroons"}, 
        {0x7D890CA1D, "Under attack"}, {0x7D890CA1E, "The Commander's ruse"},
        // -- Upton Hunt -- //
        {0x7CF546459, "Oh Brother..."}, {0x7CF54645A, "The Other Brother"}, 
        {0x7CF54645B, "Uptons Sorrow"}, {0x7CF54645C, "Queen of Pirates, King of Fools"}
    };
    vars.TemplarHunts = new Dictionary<string, List<string>>{
        {"Opia Hunt", new List<string>{"The Taino Assassin", "Templar Ships", "Right-Hand Man", "The trail of Lucia Marquez"}},
        {"Rhona Hunt", new List<string>{"Bureau under attack", "A Thief in the Market", "Arms Race", "Flint's End"}},
        {"Anto Hunt", new List<string>{"The Maroon Assassin", "Recruiting Maroons", "Under attack", "The Commander's ruse"}},
        {"Upton Hunt", new List<string>{"Oh Brother...", "The Other Brother", "Uptons Sorrow", "Queen of Pirates, King of Fools"}}
    };
    vars.LegendaryShipsIDs = new Dictionary<ulong, string>{
        {0x7AED431FF, "La Dama Negra"}, {0x7AED43200, "HMS Prince"}, 
        {0x7AED43201, "El Impoluto"}, {0x7AED43202, "The Brother-In-Arms"}
    };
    vars.NavalContractIDs = new Dictionary<ulong, string>{
        // -- Naval Contracts 1 to 5 -- //
        {0x7C4A545D6, "Eye For An Eye"}, {0x7C4A545D7, "The Law Of The Ocean"},
        {0x7C4A545D8, "A Spanish Plague"}, {0x7C4A545D9, "Driftwood"},
        {0x7C4A545DA, "Silk On The Waves"},
        // -- Naval Contracts 6 to 10 -- //
        {0x7C4A545DB, "Contraband"}, {0x7C4A545DC, "Private Escort"},
        {0x7C04028A9, "Blind Justice"}, {0x7C4A545DD, "The Final Contract"},
        {0x78A27193C, "The Realities Of War"},
        // -- Naval Contracts 11 to 15 -- //
        {0x7C4A545DE, "Hunter Gatherer"}, {0x7C4A545DF, "Papers, Please"},
        {0x78A27193D, "Weathering The Storm"}, {0x7C4A5466D, "Smuggler's Den"},
        {0x7C4A5466E, "A Personal Matter"}
    };
    // add settings for each sequence and its missions
    for (int i = 1; i < 14; i++)
    {
        string Sequence = "Sequence " + i;
        settings.Add(Sequence, false, Sequence, "Sequences");
        settings.SetToolTip(Sequence, "Contains all the missions in sequence " + i);

        for (int j = 0; j < vars.Sequences[i].Count; j++)
        {
            string Mission = vars.Sequences[i][j];
            settings.Add(Mission, false, Mission, Sequence);
            settings.SetToolTip(Mission, "This will split on the completion of " + Mission);
        }
        
    }
    // add settings for each templar hunt and its missions
    foreach (var hunt in vars.TemplarHunts)
    {
        string huntName = hunt.Key;
        settings.Add(huntName, false, huntName, "Templar Hunts");
        settings.SetToolTip(huntName, "Contains all the missions in " + huntName);

        foreach (var mission in hunt.Value)
        {
            settings.Add(mission, false, mission, huntName);
            settings.SetToolTip(mission, "This will split on the completion of " + mission);
        }
    }
    // add settings for each legendary ship
    foreach (var ship in vars.LegendaryShipsIDs)
    {
        string shipName = ship.Value;
        settings.Add(shipName, false, shipName, "Legendary Ships");
        settings.SetToolTip(shipName, "This will split on defeating " + shipName);
    }
    // add settings for each naval contract
    foreach (var contract in vars.NavalContractIDs)
    {
        string contractName = contract.Value;
        settings.Add(contractName, false, contractName, "Naval Contracts");
        settings.SetToolTip(contractName, "This will split on the completion of " + contractName);
    }

}

init
{
    vars.completedsplits = new List<string>();
    vars.PercentDiff = 0.0f;
    vars.Splits = 0;

    if (current.MainMenu == 1 && current.loading == 0)
    {
        timer.IsGameTimePaused = true;
    }

    if (vars.IsStopwatchStop == true)
    {
        vars.Stopwatch.Start();
        vars.IsStopwatchStop = false; 
    }

    vars.GetBitField = (Func<byte, int, int, int>)((value, offset, length) =>
    {
        var mask = (1 << length) - 1;
        return (value >> offset) & mask;
    });
}

update
{
    vars.PercentDiff = current.PercentageF - old.PercentageF;
    current.CurrentMissionState = vars.GetBitField(current.CurrentMissionState, 2, 4);

    if (current.Percentage < 100)
    {
        current.PercentageF = Math.Round(current.PercentageF, 5);
    }
    vars.SplitTime = (int)vars.Stopwatch.Elapsed.TotalSeconds;
    vars.TotalTime = (float)vars.TotalTimeWatch.Elapsed.TotalSeconds;

    if (timer.CurrentPhase == TimerPhase.Paused || timer.IsGameTimePaused == true)
    {
        vars.TotalTimeWatch.Stop();
        vars.Stopwatch.Stop();
    } else if (vars.TotalTimeWatch.IsRunning == false && vars.Stopwatch.IsRunning == false && timer.CurrentPhase == TimerPhase.Running && timer.IsGameTimePaused == false)
    {
        vars.TotalTimeWatch.Start();
        vars.Stopwatch.Start();
    }

    if (settings["Percentage"])
    {
        if (current.PercentageF != null){
            timer.Run.Metadata.SetCustomVariable("Percentage", current.PercentageF + "%");
        } else
        {
            timer.Run.Metadata.SetCustomVariable("Percentage", null + "%");
        }
    }

    if (settings["Debug"])
    {
        string formattedTime = string.Format("{0:00}:{1:00}:{2:00}.{3:000}",
        vars.TotalTimeWatch.Elapsed.Hours, vars.TotalTimeWatch.Elapsed.Minutes,
        vars.TotalTimeWatch.Elapsed.Seconds, vars.TotalTimeWatch.Elapsed.Milliseconds);

        //vars.SetTextComponent("", current. + "/"); for extras in the future
        if (current.MainMenu != null && current.loading != null)
        {
            timer.Run.Metadata.SetCustomVariable("CurrentMission", "0x" + current.CurrentMissionID.ToString("X"));
            timer.Run.Metadata.SetCustomVariable("Loading", current.loading.ToString() + "/1");
            timer.Run.Metadata.SetCustomVariable("MissionStatus", current.CurrentMissionState.ToString());
            timer.Run.Metadata.SetCustomVariable("RunTime", formattedTime);
            timer.Run.Metadata.SetCustomVariable("Splits", vars.Splits + "/2");
            timer.Run.Metadata.SetCustomVariable("Sequence", current.Sequence + "/13");
            if (settings["Calculator"])
            {
                if (current.PercentageF > old.PercentageF)
                {
                    timer.Run.Metadata.SetCustomVariable("Percentage increased by ", current.PercentageF - old.PercentageF + "%");
                }
            }
        }

    }
    
    //print(modules.First().ModuleMemorySize.ToString());
}

start
{
    //should start after accepting the save file
    if (current.MainMenu == 0 && old.MainMenu == 1 && current.PercentageF < 1)
    {
        return true;
    }
}

onStart
{
    vars.Stopwatch.Restart();
    vars.TotalTimeWatch.Restart();
}

split
{
    // Any% split - splits on all main missions and modern day missions
    if (settings["Any%"] && current.CurrentMissionState == 6 && old.CurrentMissionState == 5 && vars.Missions.ContainsKey(current.CurrentMissionID) && 
    !vars.completedsplits.Contains(vars.Missions[current.CurrentMissionID]))
    {
        vars.completedsplits.Add(vars.Missions[current.CurrentMissionID]);
        return true;
    }

    // Sequence split - splits on the completion of a sequence
    if (settings["Sequence Splits"] && current.Sequence > old.Sequence && current.loading == 0)
    {
        return true;
    } 

    // Individual mission splits - splits on all missions that are checked in the settings
    for (int i = 1; i < 14; i++)
    {
        string Sequence = "Sequence " + i;
        for (int j = 0; j < vars.Sequences[i].Count; j++)
        {
            string Mission = vars.Sequences[i][j];
            if (settings[Mission] && current.CurrentMissionState == 6 && old.CurrentMissionState == 5 && vars.Missions.ContainsKey(current.CurrentMissionID) && 
            !vars.completedsplits.Contains(Mission))
            {
                vars.completedsplits.Add(Mission);
                return true;
            }
        }
    }

    // 100% split - splits on everything
    if(settings["100%"] && current.PercentageF > old.PercentageF && current.loading == 0)
    {
        return true;
    }

    // All Templar Hunt split - splits on all templar hunt missions
    if (settings["All Templar"] && current.CurrentMissionState == 6 && old.CurrentMissionState == 5 && 
    vars.TemplarHuntMissions.ContainsKey(current.CurrentMissionID) && !vars.completedsplits.Contains(vars.TemplarHuntMissions[current.CurrentMissionID]))
    {
        vars.completedsplits.Add(vars.TemplarHuntMissions[current.CurrentMissionID]);
        return true;
    }

    // Templar Hunt splits - splits on all templar hunt missions that are checked in the settings
    foreach (var hunt in vars.TemplarHunts)
    {
        foreach (var mission in hunt.Value)
        {
            if (settings[mission] && current.CurrentMissionState == 6 && old.CurrentMissionState == 5 && vars.TemplarHuntMissions.ContainsKey(current.CurrentMissionID) && 
            !vars.completedsplits.Contains(mission))
            {
                vars.completedsplits.Add(mission);
                return true;
            }
        }
    }
    // All Legendary Ship split - splits on all legendary ship missions
    if (settings["All Legendary Ships"] && current.CurrentMissionState == 6 && old.CurrentMissionState == 5 && vars.LegendaryShipsIDs.ContainsKey(current.CurrentMissionID) && 
    !vars.completedsplits.Contains(vars.LegendaryShipsIDs[current.CurrentMissionID]))
    {
        vars.completedsplits.Add(vars.LegendaryShipsIDs[current.CurrentMissionID]);
        return true;
    }
    // Legendary Ship splits - splits on all legendary ship missions that are checked in the settings
    foreach (var ship in vars.LegendaryShipsIDs)
    {
        string shipName = ship.Value;
        if (settings[shipName] && current.CurrentMissionState == 6 && old.CurrentMissionState == 5 && vars.LegendaryShipsIDs.ContainsKey(current.CurrentMissionID) && 
        !vars.completedsplits.Contains(shipName))
        {
            vars.completedsplits.Add(shipName);
            return true;
        }
    }
    // All Naval Contract split - splits on all naval contract missions
    if (settings["All Naval Contracts"] && current.CurrentMissionState == 6 && old.CurrentMissionState == 5 && 
    vars.NavalContractIDs.ContainsKey(current.CurrentMissionID) && !vars.completedsplits.Contains(vars.NavalContractIDs[current.CurrentMissionID]))
    {
        vars.completedsplits.Add(vars.NavalContractIDs[current.CurrentMissionID]);
        return true;
    }
    // Naval Contract splits - splits on all naval contract missions that are checked in the settings
    foreach (var contract in vars.NavalContractIDs)
    {
        string contractName = contract.Value;
        if (settings[contractName] && current.CurrentMissionState == 6 && old.CurrentMissionState == 5 && contract.Key == current.CurrentMissionID && !vars.completedsplits.Contains(contractName))
        {
            vars.completedsplits.Add(contractName);
            return true;
        }
    }

    // Shipwreck splits - splits when the shipwreck is completed
    if (settings["All Shipwrecks"])
    {
        if(current.KabahRuins == 2 && old.KabahRuins != 2 && !vars.completedsplits.Contains("Kabah Ruins") && current.loading == 0)
        {
            vars.completedsplits.Add("Kabah Ruins");
            return true;
        } else if(current.DevilEyeCaverns == 2 && old.DevilEyeCaverns != 2 && !vars.completedsplits.Contains("Devil's Eye Caverns") && current.loading == 0)
        {
            vars.completedsplits.Add("Devil's Eye Caverns");
            return true;
        } else if(current.LaConcepcion == 2 && old.LaConcepcion != 2 && !vars.completedsplits.Contains("La Concepcion") && current.loading == 0)
        {
            vars.completedsplits.Add("La Concepcion");
            return true;
        } else if(current.TheBlueHole == 2 && old.TheBlueHole != 2 && !vars.completedsplits.Contains("Blue Hole") && current.loading == 0)
        {
            vars.completedsplits.Add("Blue Hole");
            return true;
        } else if(current.SanIgnacio == 2 && old.SanIgnacio != 2 && !vars.completedsplits.Contains("San Ignacio") && current.loading == 0)
        {
            vars.completedsplits.Add("San Ignacio");
            return true;
        } else if(current.AntochaWreck == 2 && old.AntochaWreck != 2 && !vars.completedsplits.Contains("Antocha Wreck") && current.loading == 0)
        {
            vars.completedsplits.Add("Antocha Wreck");
            return true;
        } else if(current.TheBlackTrench == 2 && old.TheBlackTrench != 2 && !vars.completedsplits.Contains("Black Trench") && current.loading == 0)
        {
            vars.completedsplits.Add("Black Trench");
            return true;
        }
    }

    // Individual shipwreck splits - splits when the shipwreck is completed and checked in the settings
    if (settings["Kabah Ruins"] && current.KabahRuins == 2 && old.KabahRuins != 2 && !vars.completedsplits.Contains("Kabah Ruins") && current.loading == 0)
    {
        vars.completedsplits.Add("Kabah Ruins");
        return true;
    } else if (settings["Devil's Eye Caverns"] && current.DevilEyeCaverns == 2 && old.DevilEyeCaverns != 2 && 
    !vars.completedsplits.Contains("Devil's Eye Caverns") && current.loading == 0)
    {
        vars.completedsplits.Add("Devil's Eye Caverns");
        return true;
    } else if (settings["La Concepcion"] && current.LaConcepcion == 2 && old.LaConcepcion != 2 && 
    !vars.completedsplits.Contains("La Concepcion") && current.loading == 0)
    {
        vars.completedsplits.Add("La Concepcion");
        return true;
    } else if (settings["Blue Hole"] && current.TheBlueHole == 2 && old.TheBlueHole != 2 && !vars.completedsplits.Contains("Blue Hole") && current.loading == 0)
    {
        vars.completedsplits.Add("Blue Hole");
        return true;
    } else if (settings["San Ignacio"] && current.SanIgnacio == 2 && old.SanIgnacio != 2 && !vars.completedsplits.Contains("San Ignacio") && current.loading == 0)
    {
        vars.completedsplits.Add("San Ignacio");
        return true;
    } else if (settings["Antocha Wreck"] && current.AntochaWreck == 2 && old.AntochaWreck != 2 && 
    !vars.completedsplits.Contains("Antocha Wreck") && current.loading == 0)
    {
        vars.completedsplits.Add("Antocha Wreck");
        return true;
    } else if (settings["Black Trench"] && current.TheBlackTrench == 2 && old.TheBlackTrench != 2 && 
    !vars.completedsplits.Contains("Black Trench") && current.loading == 0)
    {
        vars.completedsplits.Add("Black Trench");
        return true;
    }

    // Viewpoint split - splits on every viewpoint
    if (settings["Viewpoints"] && current.totalViewpoints > old.totalViewpoints && current.loading == 0)
    {
        return true;
    }

    // Tavern split - splits on every tavern
    if (settings["Taverns"] && current.totalTaverns > old.totalTaverns && current.loading == 0)
    {
        return true;
    }

    // Fort split - splits on every fort
    if (settings["Forts"] && current.totalForts > old.totalForts && current.loading == 0)
    {
        return true;
    }

    // Assassin Contract split - splits on every assassin contract
    if (settings["Assassin Contracts"] && current.totalAssassinContracts > old.totalAssassinContracts && current.loading == 0)
    {
        return true;
    }

    // Mayan Stone split - splits on every mayan stone
    if (settings["Mayan Stones"] && current.MyanStele > old.MyanStele && current.loading == 0)
    {
        return true;
    }

    // Buried Treasure split - splits on every buried treasure
    if (settings["Buried Treasure"] && current.BuriedTreasure > old.BuriedTreasure && current.loading == 0)
    {
        return true;
    }
}

onSplit
{
    vars.Stopwatch.Restart();
}

onReset
{
    vars.completedsplits.Clear();
    vars.Splits = 0;
    vars.Stopwatch.Stop();
    vars.Stopwatch.Reset();
    vars.TotalTimeWatch.Stop();
    vars.TotalTimeWatch.Reset();
}

isLoading
{
    if (current.loading == 1 || current.MainMenu == 1)
    {
        vars.TotalTimeWatch.Stop();
        vars.Stopwatch.Stop();
        vars.IsStopwatchStop = true;
        return true;
    } else if (vars.IsStopwatchStop == true && current.loading == 0 && current.MainMenu != 1)
    {
        vars.Stopwatch.Start();
        vars.TotalTimeWatch.Start();
        vars.IsStopwatchStop = false;
    } else
    {
        return false;
    }
}

exit
{
    //pauses timer if the game crashes
	timer.IsGameTimePaused = true;
    vars.IsStopwatchStop = true;
}

/*
    -- original splitting code --
    //splitting for shipwrecks
        if (current.WaterChests == 6 && old.WaterChests != 6 && !vars.completedsplits.Contains("san Ignacio"))
        {
            vars.completedsplits.Add("san Ignacio");
            return true;
        }

        if (current.WaterChests == 13 && old.WaterChests != 13 && !vars.completedsplits.Contains("blue hole"))
        {
            vars.completedsplits.Add("blue hole");
            return true;
        }

        if (current.WaterChests == 20 && old.WaterChests != 20 && !vars.completedsplits.Contains("antocha wreck"))
        {
            vars.completedsplits.Add("antocha wreck");
            return true;
        }

        if (current.WaterChests == 28 && old.WaterChests != 28 && !vars.completedsplits.Contains("Devils eye caverns"))
        {
            vars.completedsplits.Add("Devils eye caverns");
            return true;
        }

        if (current.WaterChests == 35 && old.WaterChests != 35 && !vars.completedsplits.Contains("La Concepcion"))
        {
            vars.completedsplits.Add("La Concepcion");
            return true;
        }

        if (current.WaterChests == 42 && old.WaterChests != 42 && !vars.completedsplits.Contains("Black trench"))
        {
            vars.completedsplits.Add("Black trench");
            return true;
        }

        if (current.WaterChests == 50 && old.WaterChests != 50 && !vars.completedsplits.Contains("Kabah ruins"))
        {
            vars.completedsplits.Add("Kabah ruins");
            return true;
        }

*/
