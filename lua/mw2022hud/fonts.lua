surface.CreateFont("MW2022CompassText", {
    font = "Stratum2 BETA Medium",
    size = 24 * MW2022HUD.Scale,
    weight = 15,
})
surface.CreateFont("MW2022CompassAngles", {
    font = "Stratum2 BETA Medium",
    size = 23 * MW2022HUD.CompassScale,
    weight = 500,
})
surface.CreateFont("MW2022CompassAnglesSmall", {
    font = "Stratum2 BETA Medium",
    size = 14 * MW2022HUD.CompassScale,
    weight = 500,
})
surface.CreateFont("MW2022AmmoLarge", {
    font = "Stratum2 BETA Medium",
    size = 42 * MW2022HUD.Scale,
    weight = 15,
})
surface.CreateFont("MW2022AmmoSmall", {
    font = "Stratum2 BETA Medium",
    size = 24 * MW2022HUD.Scale,
    weight = 15,
})
surface.CreateFont("MW2022AmmoNotice", {
    font = "Stratum2 BETA Medium",
    size = 29 * MW2022HUD.Scale,
    weight = 15,
})
surface.CreateFont("MW2022AmmoType", {
    font = "Stratum2 BETA Medium",
    size = 21 * MW2022HUD.Scale,
    weight = 15,
})
surface.CreateFont("MW2022GamemodeName", {
    font = "Stratum2 BETA Medium",
    size = 18 * MW2022HUD.Scale,
    weight = 15,
    additive = true
})
surface.CreateFont("MW2022GamemodeTime", {
    font = "Stratum2 BETA Medium",
    size = 24 * MW2022HUD.Scale,
    weight = 15,
})
surface.CreateFont("MW2022ScoreWinning", {
    font = "Bahnschrift SemiLight Condensed",
    size = 46 * MW2022HUD.Scale,
    weight = 15,
})
surface.CreateFont("MW2022ScoreLosing", {
    font = "Bahnschrift Light Condensed",
    size = 46 * MW2022HUD.Scale,
    weight = 15,
})
surface.CreateFont("MW2022ScoreState", {
    font = "Stratum2 BETA Medium",
    size = 19 * MW2022HUD.Scale,
    weight = 15,
})
surface.CreateFont("MW2022PlayerName", {
    font = "Noto Sans",
    size = 20 * MW2022HUD.Scale,
    weight = 10,
})
surface.CreateFont("MW2022ScorePlayerName", {
    font = "Noto Sans",
    size = 25 * MW2022HUD.Scale,
    weight = 10,
})
surface.CreateFont("MW2022KillfeedPlayerName", {
    font = "Noto Sans",
    size = 28 * MW2022HUD.Scale,
    weight = 10,
})
surface.CreateFont("MW2022CallCardPlayerName", {
    font = "Noto Sans SemiCondensed",
    size = 39 * MW2022HUD.Scale,
    weight = 10,
})
surface.CreateFont("MW2022CallCardComment", {
    font = "Bahnschrift Condensed",
    size = 28 * MW2022HUD.Scale,
    weight = 10,
})
surface.CreateFont("MW2022Keybinds", {
    font = "Noto Sans Bold",
    size = 24 * MW2022HUD.Scale,
    weight = 15,
})
surface.CreateFont("MW2022FiremodeNotice", {
    font = "Bahnschrift SemiCondensed",
    size = 30 * MW2022HUD.Scale,
    weight = 15,
})

MW2022HUD.MsgC(Color(191,191,191), "Initialized all fonts\n")