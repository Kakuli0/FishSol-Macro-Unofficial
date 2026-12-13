#Requires AutoHotkey v1.1
#NoEnv
#SingleInstance Force
SetWorkingDir %A_ScriptDir%
CoordMode, Mouse, Screen
CoordMode, Pixel, Screen
iniFilePath := A_ScriptDir "\settings.ini"
iconFilePath := A_ScriptDir "\img\icon.ico"
if (FileExist(iconFilePath)) {
    Menu, Tray, Icon, %iconFilePath%
}

res := "1080p"
maxLoopCount := 15
fishingLoopCount := 15
sellAllToggle := false
advancedFishingDetection := false
pathingMode := "Vip Pathing"
azertyPathing := false
autoUnequip := false
strangeController := false
pauseAutoRoll := false
limitedPathing := false
biomeRandomizer := false
biomeSelector := false
selectedBiome := "Windy"
luckypotion := false
speedpotion := false
luckypotionAmount := 1
speedpotionAmount := 1
forcedRespawnCheck := true
failsafeWebhook := false
pathingWebhook := false
itemWebhook := false
autoCraftWebhook := false
FishedMaxFish := 56
forcedRespawnPending := 0

if (FileExist(iniFilePath)) {
    IniRead, tempBiomeSelector, %iniFilePath%, "Macro", "biomeSelector", 0
    biomeSelector := (tempBiomeSelector = "true" || tempBiomeSelector = "1")
    IniRead, tempSelectedBiome, %iniFilePath%, "Macro", "selectedBiome"
    if (tempSelectedBiome != "ERROR")
    {
        selectedBiome := tempSelectedBiome
    }
}
strangeControllerTime := 0
biomeRandomizerTime := 0
strangeControllerInterval := 1260000
biomeRandomizerInterval := 2160000
biomeSelectorInterval := 3660000
biomeSelectorTime := 0
biomeSelectorLastRun := 0
elapsed := 0
strangeControllerLastRun := 0
biomeRandomizerLastRun := 0
privateServerLink := ""
globalFailsafeTimer := 0
fishingFailsafeTime := 31
pathingFailsafeTime := 61
advancedFishingThreshold := 25
webhookURL := ""
biomesPrivateServerLink := ""
biomeDetectionRunning := false
auroraDetection := false

; Biome Detection Variables
prevBiome := "None"
prevState := "None"
currentBiome := "None"
EnvGet, LocalAppData, LOCALAPPDATA
ROBLOX_LOGS := LocalAppData "\Roblox\logs\*.log"

if (FileExist(iniFilePath)) {
    IniRead, tempRes, %iniFilePath%, "Macro", "resolution"
    if (tempRes != "ERROR")
    {
        res := tempRes
    }
    IniRead, tempMaxLoop, %iniFilePath%, "Macro", "maxLoopCount"
    if (tempMaxLoop != "ERROR" && tempMaxLoop > 0)
    {
        maxLoopCount := tempMaxLoop
    }
    IniRead, tempFishingLoop, %iniFilePath%, "Macro", "fishingLoopCount"
    if (tempFishingLoop != "ERROR" && tempFishingLoop > 0)
    {
        fishingLoopCount := tempFishingLoop
    }
    IniRead, tempSellAll, %iniFilePath%, "Macro", "sellAllToggle"
    if (tempSellAll != "ERROR")
    {
        sellAllToggle := (tempSellAll = "true" || tempSellAll = "1")
    }
    IniRead, tempPathing, %iniFilePath%, "Macro", "pathingMode"
    if (tempPathing != "ERROR")
    {
        pathingMode := tempPathing
    }
    IniRead, tempAzerty, %iniFilePath%, "Macro", "azertyPathing"
    if (tempAzerty != "ERROR")
    {
        azertyPathing := (tempAzerty = "true" || tempAzerty = "1")
    }
    IniRead, tempPrivateServer, %iniFilePath%, "Macro", "privateServerLink"
    if (tempPrivateServer != "ERROR")
    {
        privateServerLink := tempPrivateServer
    }
    IniRead, tempAdvancedDetection, %iniFilePath%, "Macro", "advancedFishingDetection"
    if (tempAdvancedDetection != "ERROR")
    {
        advancedFishingDetection := (tempAdvancedDetection = "true" || tempAdvancedDetection = "1")
    }
    IniRead, tempFishingFailsafe, %iniFilePath%, "Macro", "fishingFailsafeTime"
    if (tempFishingFailsafe != "ERROR" && tempFishingFailsafe > 0)
    {
        fishingFailsafeTime := tempFishingFailsafe
    }
    IniRead, tempPathingFailsafe, %iniFilePath%, "Macro", "pathingFailsafeTime"
    if (tempPathingFailsafe != "ERROR" && tempPathingFailsafe > 0)
    {
        pathingFailsafeTime := tempPathingFailsafe
    }
    IniRead, tempAutoUnequip, %iniFilePath%, "Macro", "autoUnequip"
    if (tempAutoUnequip != "ERROR")
    {
        autoUnequip := (tempAutoUnequip = "true" || tempAutoUnequip = "1")
    }
    IniRead, tempAzerty, %iniFilePath%, "Macro", "azertyPathing"
    if (tempAzerty != "ERROR")
    {
        azertyPathing := (tempAzerty = "true" || tempAzerty = "1")
    }
    IniRead, tempAdvancedThreshold, %iniFilePath%, "Macro", "advancedFishingThreshold"
    if (tempAdvancedThreshold != "ERROR" && tempAdvancedThreshold >= 0 && tempAdvancedThreshold <= 40)
    {
        advancedFishingThreshold := tempAdvancedThreshold
    }
    IniRead, tempStrangeController, %iniFilePath%, "Macro", "strangeController"
    if (tempStrangeController != "ERROR")
    {
        strangeController := (tempStrangeController = "true" || tempStrangeController = "1")
    }
    IniRead, tempBiomeRandomizer, %iniFilePath%, "Macro", "biomeRandomizer"
    if (tempBiomeRandomizer != "ERROR")
    {
        biomeRandomizer := (tempBiomeRandomizer = "true" || tempBiomeRandomizer = "1")
    }
    IniRead, tempWebhook, %iniFilePath%, "Macro", "webhookURL"
    if (tempWebhook != "ERROR")
    {
        webhookURL := tempWebhook
    }
    IniRead, tempBiomesPS, %iniFilePath%, "Biomes", "privateServerLink"
    if (tempBiomesPS != "ERROR")
    {
        biomesPrivateServerLink := tempBiomesPS
    }
    IniRead, tempFsWebhook, %iniFilePath%, "Macro", "failsafeWebhook"
    if (tempFsWebhook != "ERROR")
    {
        failsafeWebhook := (tempFsWebhook = "true" || tempFsWebhook = "1")
    }
    IniRead, tempPathingWebhook, %iniFilePath%, "Macro", "pathingWebhook"
    if (tempPathingWebhook != "ERROR")
    {
        pathingWebhook := (tempPathingWebhook = "true" || tempPathingWebhook = "1")
    }
    IniRead, tempItemWebhook, %iniFilePath%, "Macro", "itemWebhook"
    if (tempItemWebhook != "ERROR")
    {
        itemWebhook := (tempItemWebhook = "true" || tempItemWebhook = "1")
    }
    IniRead, tempAutoCraftWebhook, %iniFilePath%, "Macro", "autoCraftWebhook"
    if (tempAutoCraftWebhook != "ERROR")
    {
        autoCraftWebhook := (tempAutoCraftWebhook = "true" || tempAutoCraftWebhook = "1")
    }
    IniRead, tempForcedRespawnPending, %iniFilePath%, "ForcedRespawn", "forcedRespawnPending", 0
    forcedRespawnPending := (tempForcedRespawnPending = "true" || tempForcedRespawnPending = "1")
    IniRead, tempLuckyPotion, %iniFilePath%, "Macro", "luckypotion"
    if (tempLuckyPotion != "ERROR")
    {
        luckypotion := (tempLuckyPotion = "true" || tempLuckyPotion = "1")
    }
    IniRead, tempSpeedPotion, %iniFilePath%, "Macro", "speedpotion"
    if (tempSpeedPotion != "ERROR")
    {
        speedpotion := (tempSpeedPotion = "true" || tempSpeedPotion = "1")
    }
    IniRead, tempLuckyPotionAmount, %iniFilePath%, "Macro", "luckypotionAmount"
    if (tempLuckyPotionAmount != "ERROR" && tempLuckyPotionAmount > 0)
    {
        luckypotionAmount := tempLuckyPotionAmount
    }
    IniRead, tempSpeedPotionAmount, %iniFilePath%, "Macro", "speedpotionAmount"
    if (tempSpeedPotionAmount != "ERROR" && tempSpeedPotionAmount > 0)
    {
        speedpotionAmount := tempSpeedPotionAmount
    }
    IniRead, tempForcedRespawnCheck, %iniFilePath%, "Macro", "forcedRespawnCheck"
    if (tempForcedRespawnCheck != "ERROR")
    {
        forcedRespawnCheck := (tempForcedRespawnCheck = "true" || tempForcedRespawnCheck = "1")
    }
    IniRead, tempPauseAutoRoll, %iniFilePath%, "Macro", "pauseAutoRoll", 0
    pauseAutoRoll := (tempPauseAutoRoll= "1" || tempPauseAutoRoll= "true")
    IniRead, tempLimitedPathing, %iniFilePath%, "Macro", "limitedPathing", 0
    limitedPathing := (tempLimitedPathing= "1" || tempLimitedPathing= "true")
}

; checks plugin folder
hasBiomesPlugin := FileExist(A_ScriptDir "\plugins\biomes.ahk")
hasAutoCraftPlugin := FileExist(A_ScriptDir "\plugins\auto.crafter.ahk")

code := ""
if RegExMatch(privateServerLink, "code=([^&]+)", m)
{
    code := m1
}

Random,, A_TickCount
Random, shuffle, 1, 6
Random, messageRand, 1, 10

if (messageRand = 1) {
    randomMessage := "Go catch some fish IRL sometime!"
} else if (messageRand = 2) {
    randomMessage := "Also try FishScope!"
} else if (messageRand = 3) {
    randomMessage := "Also try maxstellar's Biome Macro!"
} else if (messageRand = 4) {
    randomMessage := "Also try MultiScope!"
} else if (messageRand = 5) {
    randomMessage := "Patch notes: Fixed a Geneva Convention violation"
} else if (messageRand = 6) {
    randomMessage := "Patch notes: Removed Herobrine"
} else if (messageRand = 7) {
    randomMessage := "oof"
} else if (messageRand = 8) {
    randomMessage := "Now with 100% more fishing!"
} else if (messageRand = 9) {
    randomMessage := "Gone fishing"
} else {
    randomMessage := "No fish were harmed in the making of this macro"
}

if (shuffle = 1) {
    dev1_name := "maxstellar"
    dev1_discord := "Twitch"
    dev1_role := "Lead Developer"
    dev2_name := "ivelchampion249"
    dev2_discord := "YouTube"
    dev2_role := "Original Creator"
    dev3_name := "cresqnt"
    dev3_discord := "Scope Development (other macros)"
    dev3_role := "Frontend Developer"
} else if (shuffle = 2) {
    dev1_name := "maxstellar"
    dev1_discord := "Twitch"
    dev1_role := "Lead Developer"
    dev2_name := "cresqnt"
    dev2_discord := "Scope Development (other macros)"
    dev2_role := "Frontend Developer"
    dev3_name := "ivelchampion249"
    dev3_discord := "YouTube"
    dev3_role := "Original Creator"
} else if (shuffle = 3) {
    dev1_name := "cresqnt"
    dev1_discord := "Scope Development (other macros)"
    dev1_role := "Frontend Developer"
    dev2_name := "ivelchampion249"
    dev2_discord := "YouTube"
    dev2_role := "Original Creator"
    dev3_name := "maxstellar"
    dev3_discord := "Twitch"
    dev3_role := "Lead Developer"
} else if (shuffle = 4) {
    dev1_name := "cresqnt"
    dev1_discord := "Scope Development (other macros)"
    dev1_role := "Frontend Developer"
    dev2_name := "maxstellar"
    dev2_discord := "Twitch"
    dev2_role := "Lead Developer"
    dev3_name := "ivelchampion249"
    dev3_discord := "YouTube"
    dev3_role := "Original Creator"
} else if (shuffle = 5) {
    dev1_name := "ivelchampion249"
    dev1_discord := "YouTube"
    dev1_role := "Original Creator"
    dev2_name := "maxstellar"
    dev2_discord := "Twitch"
    dev2_role := "Lead Developer"
    dev3_name := "cresqnt"
    dev3_discord := "Scope Development (other macros)"
    dev3_role := "Frontend Developer"
} else {
    dev1_name := "ivelchampion249"
    dev1_discord := "YouTube"
    dev1_role := "Original Creator"
    dev2_name := "cresqnt"
    dev2_discord := "Scope Development (other macros)"
    dev2_role := "Frontend Developer"
    dev3_name := "maxstellar"
    dev3_discord := "Twitch"
    dev3_role := "Lead Developer"
}

dev1_img := ""
dev2_img := ""
dev3_img := ""

if (dev1_name = "ivelchampion249") {
    dev1_img := A_ScriptDir . "\img\Ivel.png"
} else if (dev1_name = "maxstellar") {
    dev1_img := A_ScriptDir . "\img\maxstellar.png"
} else if (dev1_name = "cresqnt") {
    dev1_img := A_ScriptDir . "\img\cresqnt.png"
}

if (dev2_name = "ivelchampion249") {
    dev2_img := A_ScriptDir . "\img\Ivel.png"
} else if (dev2_name = "maxstellar") {
    dev2_img := A_ScriptDir . "\img\maxstellar.png"
} else if (dev2_name = "cresqnt") {
    dev2_img := A_ScriptDir . "\img\cresqnt.png"
}

if (dev3_name = "ivelchampion249") {
    dev3_img := A_ScriptDir . "\img\Ivel.png"
} else if (dev3_name = "maxstellar") {
    dev3_img := A_ScriptDir . "\img\maxstellar.png"
} else if (dev3_name = "cresqnt") {
    dev3_img := A_ScriptDir . "\img\cresqnt.png"
}

Gui, Color, 0x1E1E1E
Gui, Font, s17 cWhite Bold, Segoe UI
Gui, Add, Text, x0 y10 w600 h45 Center BackgroundTrans c0x00D4FF, FishSol v2.3

Gui, Font, s9 cWhite Normal, Segoe UI

Gui, Color, 0x1E1E1E
Gui, Add, Picture, x440 y600 w27 h19, %A_ScriptDir%\img\Discord.png
Gui, Add, Picture, x533 y601 w18 h19, %A_ScriptDir%\img\Robux.png


Gui, Font, s11 cWhite Bold Underline, Segoe UI
Gui, Add, Text, x425 y600 w150 h38 Center BackgroundTrans c0x00FF00 gDonateClick, Donate!
Gui, Add, Text, x325 y600 w138 h38 Center BackgroundTrans c0x00D4FF gNeedHelpClick, Need Help?

Gui, Font, s10 cWhite Normal Bold

; adds plugin to tab list
tabList := "Main|Misc|Failsafes|Webhook"
if (hasBiomesPlugin)
    tabList .= "|Biomes"
if (hasAutoCraftPlugin)
    tabList .= "|AutoCraft"
tabList .= "|Credits"

Gui, Add, Tab3, x15 y55 w570 h600 vMainTabs gTabChange c0xFFFFFF, %tabList%

Gui, Tab, Main

Gui, Add, Picture, x14 y60 w574 h590, %A_ScriptDir%\gui\Main.png

Gui, Color, 0x1E1E1E
Gui, Add, Picture, x440 y600 w27 h19 vIMAGE_HANDLE_PNG_DISCORD_%discord_counter%
Gui, Add, Picture, x533 y601 w18 h19 vIMAGE_HANDLE_PNG_ROBLOX_%discord_counter%
discord_counter+=1

Gui, Font, s11 cWhite Bold Underline, Segoe UI
Gui, Add, Text, x425 y600 w150 h38 Center BackgroundTrans c0x00FF00 gDonateClick, Donate!
Gui, Add, Text, x325 y600 w138 h38 Center BackgroundTrans c0x00D4FF gNeedHelpClick, Need Help?


Gui, Font, s11 cWhite Normal Bold
Gui, Add, Text, x45 y110 w60 h25 BackgroundTrans, Status:
Gui, Add, Text, x98 y110 w150 h25 vStatusText BackgroundTrans c0xFF4444, Stopped

Gui, Font, s10 cWhite Bold, Segoe UI
Gui, Add, Button, x45 y140 w70 h35 gStartScript vStartBtn c0x00AA00 +0x8000, Start
Gui, Add, Button, x125 y140 w70 h35 gPauseScript vPauseBtn c0xFFAA00 +0x8000, Pause
Gui, Add, Button, x205 y140 w70 h35 gCloseScript vStopBtn c0xFF4444 +0x8000, Stop

Gui, Font, s8 c0xCCCCCC
Gui, Add, Text, x45 y185 w240 h15 BackgroundTrans, Hotkeys: F1=Start - F2=Pause - F3=Stop



Gui, Font, s10 cWhite Bold, Segoe UI
Gui, Font, s10 cWhite Bold
Gui, Add, Text, x320 y110 w80 h25 BackgroundTrans, Resolution:
Gui, Add, DropDownList, x320 y135 w120 h200 vResolution gSelectRes, 1080p|1440p|1366x768

Gui, Font, s9 cWhite Bold, Segoe UI
Gui, Add, Text, x320 y165 w220 h25 vResStatusText BackgroundTrans, Ready

Gui, Font, s10 cWhite Bold
Gui, Add, Button, x450 y135 w100 h25 gToggleSellAll vSellAllBtn, Toggle Sell All
Gui, Font, s8 c0xCCCCCC
Gui, Add, Text, x450 y165 w100 h25 vSellAllStatus BackgroundTrans, OFF

Gui, Font, s10 cWhite Bold, Segoe UI
Gui, Font, s10 cWhite Bold
Gui, Add, Text, x45 y240 w180 h25 BackgroundTrans, Fishing Loop Count:
Gui, Add, Edit, x220 y238 w60 h25 vMaxLoopInput gUpdateLoopCount Number Background0xD3D3D3 cBlack, %maxLoopCount%
Gui, Font, s8 c0xCCCCCC
Gui, Add, Text, x285 y242 w270 h15 BackgroundTrans, (Fishing Cycles Before Reset - default: 15)
Gui, Font, s10 cWhite Bold
Gui, Add, Text, x45 y270 w180 h25 BackgroundTrans, Sell Loop Count:
Gui, Add, Edit, x220 y268 w60 h25 vFishingLoopInput gUpdateLoopCount Number Background0xD3D3D3 cBlack, %fishingLoopCount%
Gui, Font, s8 c0xCCCCCC
Gui, Add, Text, x285 y272 w270 h15 BackgroundTrans, (Sell Cycles  -  If Sell All: 56)
Gui, Font, s10 cWhite Bold
Gui, Add, Text, x45 y301 w120 h25 BackgroundTrans, Pathing Mode:
Gui, Add, DropDownList, x145 y298 w135 h200 vPathingMode gSelectPathing, Vip Pathing|Non Vip Pathing|Abyssal Pathing

Gui, Add, Text, x295 y301 w120 h25 BackgroundTrans, AZERTY Pathing:
Gui, Add, Button, x415 y298 w80 h25 gToggleAzertyPathing vAzertyPathingBtn, Toggle
Gui, Font, s10 c0xCCCCCC Bold, Segoe UI
Gui, Add, Text, x510 y303 w60 h25 vAzertyPathingStatus BackgroundTrans, OFF

Gui, Font, s10 cWhite Bold

Gui, Color, 0x1E1E1E
Gui, Font, s10 cWhite Bold, Segoe UI

Gui, Font, s11 c0xFF2C00 Bold
Gui, Font, s10 cWhite Bold
Gui, Add, Button, x270 y380 w80 h25 gToggleAdvancedFishingDetection vAdvancedFishingDetectionBtn, Toggle
Gui, Font, s10 c0xCCCCCC Bold, Segoe UI
Gui, Add, Text, x360 y384 w60 h25 vAdvancedFishingDetectionStatus BackgroundTrans, OFF

Gui, Font, s9 cWhite Bold, Segoe UI
Gui, Add, Text, x270 y415 w260 cWhite BackgroundTrans, Advanced Detection Threshold -
Gui, Font, s9 cWhite Normal
Gui, Add, Text, x270 y435 w270 h40 BackgroundTrans c0xCCCCCC, Customize how many pixels are left in the fishing range before clicking.
Gui, Font, s10 cWhite Bold
Gui, Add, Text, x400 y384 w80 h25 BackgroundTrans, Pixels:
Gui, Font, s9 cWhite Bold
Gui, Add, Text, x453 y416 w120 BackgroundTrans c0xFF4444, Max : 40 Pixels
Gui, Font, s10 cWhite Bold
Gui, Add, Edit, x455 y380 w75 h25 vAdvancedThresholdInput gUpdateAdvancedThreshold Number Background0xD3D3D3 cBlack, %advancedFishingThreshold%

Gui, Font, s9 c0xCCCCCC Normal
Gui, Add, Text, x50 y470 w515 h30 BackgroundTrans, Advanced Fishing Detection uses a system that clicks slightly before the bar exits the fish range, making the catch rate higher than ever.

Gui, Font, s9 c0x00D4FF Bold
Gui, Add, Text, x307 y485 w515 h30 BackgroundTrans c0x00D4FF, [ Recommended For Lower End Devices ]

Gui, Font, s11 cWhite Bold, Segoe UI
Gui, Add, Text, x50 y375 w100 h30 BackgroundTrans, Runtime:
Gui, Add, Text, x120 y375 w120 h30 vRuntimeText BackgroundTrans c0x00DD00, 00:00:00

Gui, Add, Text, x50 y405 w100 h30 BackgroundTrans, Cycles:
Gui, Add, Text, x102 y405 w120 h30 vCyclesText BackgroundTrans c0x00DD00, 0

Gui, Font, s9 c0xCCCCCC Normal
Gui, Add, Text, x50 y545 w500 h20 BackgroundTrans, Requirements: 100`% Windows scaling - Roblox in fullscreen mode
Gui, Add, Text, x50 y563 w500 h20 BackgroundTrans, For best results, make sure you have good internet and avoid screen overlays

Gui, Color, 0x1E1E1E
Gui, Add, Picture, x440 y600 w27 h19, %A_ScriptDir%\img\Discord.png
Gui, Add, Picture, x533 y601 w18 h19, %A_ScriptDir%\img\Robux.png

Gui, Tab, Misc

Gui, Add, Picture, x14 y80 w574 h590, %A_ScriptDir%\gui\Misc.png

Gui, Font, s10 cWhite Bold, Segoe UI
Gui, Font, s9 cWhite Normal
Gui, Add, Text, x45 y385 h45 w250 BackgroundTrans c0xCCCCCC, Automatically unequips rolled auras every pathing cycle, preventing lag and pathing issues.
Gui, Font, s10 cWhite Bold
Gui, Add, Button, x45 y438 w80 h25 gToggleAutoUnequip vAutoUnequipBtn, Toggle
Gui, Font, s10 c0xCCCCCC Bold, Segoe UI
Gui, Add, Text, x140 y442 w60 h25 vAutoUnequipStatus BackgroundTrans, OFF
Gui, Font, s10 cWhite Bold, Segoe UI

Gui, Font, s11 cWhite Bold
Gui, Add, Text, x45 y140 w150 h25 BackgroundTrans, Strange Controller:
Gui, Add, Text, x45 y183 w190 h25 BackgroundTrans, Biome Randomizer:
Gui, Font, s10 cWhite Bold
Gui, Add, Button, x200 y150 w80 h25 gToggleStrangeController vStrangeControllerBtn, Toggle
Gui, Add, Button, x200 y194 w80 h25 gToggleBiomeRandomizer vBiomeRandomizerBtn, Toggle
Gui, Font, s11 cWhite Bold
Gui, Add, Text, x45 y226 w150 h25 BackgroundTrans, Biome Selector:
Gui, Font, s10 cWhite Bold
Gui, Add, Button, x200 y237 w80 h25 gToggleBiomeSelector vBiomeSelectorBtn, Toggle
Gui, Font, s10 c0xCCCCCC Bold, Segoe UI
Gui, Add, Text, x290 y240 w60 h25 vBiomeSelectorStatus BackgroundTrans, OFF
Gui, Font, s11 cWhite Bold
Gui, Add, Text, x45 y280 w150 h25 BackgroundTrans, Select Biome:
Gui, Font, s10 cWhite Bold
Gui, Add, DropDownList, x200 y277 w100 h200 vSelectedBiome gUpdateSelectedBiome, Windy|Snowy|Rainy|Heaven|Hell|Starfall|Corruption|SandStorm|Null|Radiant Forest|Lost Forest
Gui, Font, s10 cWhite Normal
Gui, Add, Text, x315 y273 w250 h100 BackgroundTrans, Select what biome you want to be used with the Biome Selector.
Gui, Add, Text, x315 y305 w250 h100 BackgroundTrans, Aswell as what biome you would like to not use any items in.
Gui, Font, s10 c0xCCCCCC Bold, Segoe UI
Gui, Add, Text, x290 y155 w60 h25 vStrangeControllerStatus BackgroundTrans, OFF
Gui, Add, Text, x290 y199 w60 h25 vBiomeRandomizerStatus BackgroundTrans, OFF

Gui, Add, Progress, x41 y150 w1 h27 Background696868
Gui, Add, Progress, x190 y150 w1 h27 Background696868
Gui, Add, Progress, x41 y176 w149 h1 Background696868
Gui, Add, Progress, x184 y149 w7 h1 Background696868
Gui, Font, s10 cWhite Normal
Gui, Add, Text, x47 y158 w500 h40 BackgroundTrans c0xCCCCCC, Uses every 21 minutes.

Gui, Font, s10 cWhite Normal
Gui, Add, Text, x327 y155 w500 h15 BackgroundTrans, Automatically uses Strange Controller.

Gui, Add, Progress, x41 y193 w1 h27 Background696868
Gui, Add, Progress, x190 y193 w1 h27 Background696868
Gui, Add, Progress, x41 y219 w149 h1 Background696868
Gui, Add, Progress, x184 y193 w7 h1 Background696868
Gui, Font, s10 cWhite Normal
Gui, Add, Text, x47 y201 w500 h40 BackgroundTrans c0xCCCCCC, Uses every 36 minutes.

Gui, Font, s10 cWhite Normal
Gui, Add, Text, x327 y199 w500 h15 BackgroundTrans, Automatically uses Biome Randomizer.

Gui, Add, Progress, x41 y236 w1 h27 Background696868
Gui, Add, Progress, x190 y236 w1 h27 Background696868
Gui, Add, Progress, x41 y262 w149 h1 Background696868
Gui, Add, Progress, x159 y236 w32 h1 Background696868
Gui, Font, s10 cWhite Normal
Gui, Add, Text, x47 y242 w500 h40 BackgroundTrans c0xCCCCCC, Uses every 60 minutes.

Gui, Font, s10 cWhite Normal
Gui, Add, Text, x327 y240 w500 h15 BackgroundTrans, Automatically uses Biome Selector.

Gui, Color, 0x1E1E1E
Gui, Add, Picture, x445 y600 w27 h19, %A_ScriptDir%\img\Discord.png
Gui, Add, Picture, x538 y601 w18 h19, %A_ScriptDir%\img\Robux.png

Gui, Font, s11 cWhite Bold Underline, Segoe UI
Gui, Add, Text, x430 y600 w150 h38 Center BackgroundTrans c0x00FF00 gDonateClick, Donate!
Gui, Add, Text, x330 y600 w138 h38 Center BackgroundTrans c0x00D4FF gNeedHelpClick, Need Help?

Gui, Tab, Failsafes

Gui, Add, Picture, x14 y80 w574 h590, %A_ScriptDir%\gui\Failsafes.png

Gui, Font, s9 cWhite Normal
Gui, Add, Text, x45 y140 w230 h40 BackgroundTrans c0xCCCCCC, Customize how long until the Fishing Failsafe triggers. (Default : 31)

Gui, Font, s11 cWhite Bold
Gui, Add, Text, x45 y183 w150 h35 BackgroundTrans, Seconds:
Gui, Add, Edit, x125 y181 w150 h25 vFishingFailsafeInput gUpdateFishingFailsafe Number Background0xD3D3D3 cBlack, %fishingFailsafeTime%

Gui, Font, s10 cWhite Bold, Segoe UI

Gui, Font, s9 cWhite Normal
Gui, Add, Text, x320 y140 w230 h45 BackgroundTrans c0xCCCCCC, Customize how long until the Pathing Failsafe triggers. (Default : 61)

Gui, Font, s11 cWhite Bold
Gui, Add, Text, x320 y183 w150 h35 BackgroundTrans, Seconds:
Gui, Add, Edit, x400 y181 w150 h25 vPathingFailsafeInput gUpdatePathingFailsafe Number Background0xD3D3D3 cBlack, %pathingFailsafeTime%

Gui, Color, 0x1E1E1E
Gui, Add, Picture, x445 y600 w27 h19, %A_ScriptDir%\img\Discord.png
Gui, Add, Picture, x538 y601 w18 h19, %A_ScriptDir%\img\Robux.png

Gui, Font, s11 cWhite Bold Underline, Segoe UI
Gui, Add, Text, x430 y600 w150 h38 Center BackgroundTrans c0x00FF00 gDonateClick, Donate!
Gui, Add, Text, x330 y600 w138 h38 Center BackgroundTrans c0x00D4FF gNeedHelpClick, Need Help?

if (hasBiomesPlugin) {
    Gui, Tab, Biomes

    Gui, Add, Picture, x14 y80 w574 h590, %A_ScriptDir%\gui\Biomes.png

    Gui, Font, s9 cWhite Normal, Segoe UI
    Gui, Add, Text, x50 y299 w500 h20 BackgroundTrans c0xCCCCCC, Choose which biomes are sent to Discord:

    Gui, Font, s11 cWhite Bold, Segoe UI
    Gui, Add, CheckBox, x50 y320 w140 h25 vBiomeWindy gSaveBiomeToggles Checked1 cWhite, Windy
    Gui, Add, CheckBox, x50 y350 w140 h25 vBiomeSnowy gSaveBiomeToggles Checked1 cWhite, Snowy
    Gui, Add, CheckBox, x50 y380 w140 h25 vBiomeRainy gSaveBiomeToggles Checked1 cWhite, Rainy
    Gui, Add, CheckBox, x50 y410 w140 h25 vBiomeHeaven gSaveBiomeToggles Checked1 cWhite, Heaven
    Gui, Add, CheckBox, x50 y440 w140 h25 vBiomeRadiantForest gSaveBiomeToggles Checked1 cWhite, Radiant Forest

    Gui, Add, CheckBox, x250 y320 w140 h25 vBiomeHell gSaveBiomeToggles Checked1 cWhite, Hell
    Gui, Add, CheckBox, x250 y350 w140 h25 vBiomeStarfall gSaveBiomeToggles Checked1 cWhite, Starfall
    Gui, Add, CheckBox, x250 y380 w140 h25 vBiomeCorruption gSaveBiomeToggles Checked1 cWhite, Corruption
    Gui, Add, CheckBox, x250 y410 w140 h25 vBiomeSingularity gSaveBiomeToggles Checked1 cWhite, Singularity

    Gui, Add, CheckBox, x420 y320 w140 h25 vBiomeNormal gSaveBiomeToggles Checked1 cWhite, Normal
    Gui, Add, CheckBox, x420 y350 w140 h25 vBiomeSandStorm gSaveBiomeToggles Checked1 cWhite, Sand Storm
    Gui, Add, CheckBox, x420 y380 w140 h25 vBiomeNull gSaveBiomeToggles Checked1 cWhite, Null
    Gui, Add, CheckBox, x420 y410 w140 h25 vBiomeLostForest gSaveBiomeToggles Checked1 cWhite, Lost Forest

    Gui, Font, s14 cWhite Bold
    Gui, Add, Text, x45 y475 c0x65FF65, Glitched
    Gui, Add, Text, x+2 y475, ,
    Gui, Add, Text, x+8 y475 c0xFF7DFF, Dreamspace
    Gui, Add, Text, x+8 y475, and
    Gui, Add, Text, x+8 y475 c0x00ddff, Cyberspace
    Gui, Add, Text, x+8 y475, are always on.

    Gui, Font, s10 cWhite Bold
    Gui, Add, Text, x50 y155 w200 h25 BackgroundTrans, Private Server Link:
    Gui, Add, Edit, x50 y185 w500 h25 vBiomesPrivateServerInput gUpdateBiomesPrivateServer Background0xD3D3D3 cBlack, %biomesPrivateServerLink%
    Gui, Font, s8 c0xCCCCCC Normal
    Gui, Add, Text, x50 y215 w500 h15 BackgroundTrans, Paste your Roblox private server link here for biome notifications.

    Gui, Font, s10 cWhite Bold
    Gui, Add, Button, x425 y520 w115 h40 gClearRobloxCache, Clear Cache

    Gui, Color, 0x1E1E1E
    Gui, Add, Picture, x445 y600 w27 h19, %A_ScriptDir%\img\Discord.png
    Gui, Add, Picture, x538 y601 w18 h19, %A_ScriptDir%\img\Robux.png

    Gui, Font, s11 cWhite Bold Underline, Segoe UI
    Gui, Add, Text, x430 y600 w150 h38 Center BackgroundTrans c0x00FF00 gDonateClick, Donate!
    Gui, Add, Text, x330 y600 w138 h38 Center BackgroundTrans c0x00D4FF gNeedHelpClick, Need Help?
}

Gui, Tab, Webhook

Gui, Add, Picture, x14 y80 w574 h590, %A_ScriptDir%\gui\Webhook.png

Gui, Font, s10 cWhite Normal Bold
Gui, Add, Text, x50 y125 w200 h25 BackgroundTrans, Discord Webhook URL:
Gui, Add, Edit, x50 y150 w500 h25 vWebhookInput gUpdateWebhook Background0xD3D3D3 cBlack, %webhookURL%
Gui, Font, s8 c0xCCCCCC Normal
Gui, Add, Text, x50 y180 w500 h15 BackgroundTrans, Paste your Discord webhook URL here to be notified of actions happening in real time.

Gui, Font, s10 cWhite Normal
Gui, Add, Text, x60 y246 w500 h40 BackgroundTrans c0xCCCCCC, When toggled, this sends a message when a failsafe triggers.
Gui, Add, Text, x60 y316 w500 h40 BackgroundTrans c0xCCCCCC, When toggled, this sends a message when the macro paths to auto-sell.
Gui, Add, Text, x60 y386 w500 h40 BackgroundTrans c0xCCCCCC, When toggled, this sends a message when items are used (eg. Strange Controller, Biome Randomizer).
Gui, Add, Text, x60 y472 w500 h40 BackgroundTrans c0xCCCCCC, When pressed, this sends a test message to your webhook to confirm it's working.

Gui, Font, s10 cWhite Bold
Gui, Add, Button, x60 y216 w80 h25 gToggleFailsafeWebhook vFailsafeWebhookBtn, Toggle
Gui, Add, Text, x150 y220 w60 h25 vfailsafeWebhookStatus BackgroundTrans, OFF
Gui, Add, Button, x60 y286 w80 h25 gTogglePathingWebhook vPathingWebhookBtn, Toggle
Gui, Add, Text, x150 y290 w60 h25 vpathingWebhookStatus BackgroundTrans, OFF
Gui, Add, Button, x60 y356 w80 h25 gToggleItemWebhook vItemWebhookBtn, Toggle
Gui, Add, Text, x150 y360 w60 h25 vitemWebhookStatus BackgroundTrans, OFF

Gui, Font, s10 cWhite Bold
Gui, Add, Button, x60 y436 w120 h30 gTestWebhook vTestWebhookBtn, Webhook Test

Gui, Color, 0x1E1E1E
Gui, Add, Picture, x445 y600 w27 h19, %A_ScriptDir%\img\Discord.png
Gui, Add, Picture, x538 y601 w18 h19, %A_ScriptDir%\img\Robux.png

Gui, Font, s11 cWhite Bold Underline, Segoe UI
Gui, Add, Text, x430 y600 w150 h38 Center BackgroundTrans c0x00FF00 gDonateClick, Donate!
Gui, Add, Text, x330 y600 w138 h38 Center BackgroundTrans c0x00D4FF gNeedHelpClick, Need Help?

Gui, Tab, Credits
Gui, Add, Picture, x14 y80 w574 h590, %A_ScriptDir%\gui\Credits.png
Gui, Font, s10 cWhite Normal
Gui, Add, Picture, x50 y130 w50 h50, %dev1_img%
Gui, Font, s11 cWhite Normal Bold
if (dev1_name = "cresqnt") {
    Gui, Add, Text, x110 y135 w200 h20 BackgroundTrans c0x0088FF gDev1NameClick, %dev1_name%
} else {
    Gui, Add, Text, x110 y135 w200 h20 BackgroundTrans c0x00DD00, %dev1_name%
}
Gui, Font, s9 c0xCCCCCC Normal
Gui, Add, Text, x110 y155 w200 h15 BackgroundTrans, %dev1_role%
Gui, Font, s9 c0xCCCCCC Normal Underline
Gui, Add, Text, x110 y170 w200 h15 BackgroundTrans c0x0088FF gDev1LinkClick, %dev1_discord%

Gui, Font, s11 cWhite Normal Bold
Gui, Add, Picture, x50 y195 w50 h50, %dev2_img%
if (dev2_name = "cresqnt") {
    Gui, Add, Text, x110 y200 w200 h20 BackgroundTrans c0x0088FF gDev2NameClick, %dev2_name%
} else {
    Gui, Add, Text, x110 y200 w200 h20 BackgroundTrans c0x00DD00, %dev2_name%
}
Gui, Font, s9 c0xCCCCCC Normal
Gui, Add, Text, x110 y220 w200 h15 BackgroundTrans, %dev2_role%
Gui, Font, s9 c0xCCCCCC Normal Underline
Gui, Add, Text, x110 y235 w200 h15 BackgroundTrans c0x0088FF gDev2LinkClick, %dev2_discord%

Gui, Add, Picture, x50 y260 w50 h50, %dev3_img%
Gui, Font, s11 cWhite Normal Bold
if (dev3_name = "cresqnt") {
    Gui, Add, Text, x110 y265 w200 h20 BackgroundTrans c0x0088FF gDev3NameClick, %dev3_name%
} else {
    Gui, Add, Text, x110 y265 w200 h20 BackgroundTrans c0x00DD00, %dev3_name%
}
Gui, Font, s9 c0xCCCCCC Normal
Gui, Add, Text, x110 y285 w200 h15 BackgroundTrans, %dev3_role%
Gui, Font, s9 c0xCCCCCC Normal Underline
Gui, Add, Text, x110 y300 w200 h15 BackgroundTrans c0x0088FF gDev3LinkClick, %dev3_discord%

IfNotExist, ./img/nadir.png
    UrlDownloadToFile, https://github.com/FishSol-Development/FishSol-Legacy/blob/main/assets/img/nadir.png?raw=true, ./img/nadir.png
goto jump
Dev4NameClick:
    Run, https://www.twitch.tv/nadirrift
Return
jump:
Gui, Add, Picture, x490 y260 w50 h50, ./img/nadir.png
Gui, Font, s11 cWhite Normal Bold
Gui, Add, Text, x280 y265 w200 h20 BackgroundTrans c0x00DD00 0x202, NadirRift
Gui, Font, s9 c0xCCCCCC Normal
Gui, Add, Text, x280 y285 w200 h15 BackgroundTrans 0x202, General Programmer
Gui, Font, s9 c0xCCCCCC Normal Underline
Gui, Add, Text, x280 y300 w200 h15 BackgroundTrans c0x0088FF gDev4NameClick 0x202, Twitch

url := "https://raw.githubusercontent.com/ivelchampion249/FishSol-Macro/refs/heads/main/DONATORS.txt"

Http := ComObjCreate("WinHttp.WinHttpRequest.5.1")
Http.Open("GET", url, false)
Http.Send()

content := RTrim(Http.ResponseText, " `t`n`r")

Gui, Font, s10 cWhite Normal Bold
Gui, Add, Text, x50 y345 w200 h20 BackgroundTrans, Thank you to our donators!
Gui, Font, s9 c0xCCCCCC Normal
Gui, Add, Edit, x50 y370 w480 h125 vDonatorsList -Wrap +ReadOnly +VScroll -WantReturn -E0x200 Background0x2D2D2D c0xCCCCCC, %content%

if (hasAutoCraftPlugin) {
    Gui, Tab, AutoCraft

    Gui, Add, Picture, x14 y80 w574 h590, %A_ScriptDir%\gui\Craft.png

    Gui, Font, s11 cWhite Bold
    Gui, Add, Text, x60 y230 w150 h25 BackgroundTrans, Lucky Potion:
    Gui, Add, Button, x175 y226 w80 h25 gToggleLuckyPotion vLuckyPotionBtn, Toggle
    Gui, Font, s10 c0xCCCCCC Bold, Segoe UI
    Gui, Add, Text, x265 y231 w60 h25 vLuckyPotionStatus BackgroundTrans, OFF
    Gui, Font, s10 cWhite Bold
    Gui, Add, Text, x60 y260 w60 h25 BackgroundTrans, Amount:
    Gui, Font, s10 cWhite Bold
    Gui, Add, Edit, x120 y255 w50 h25 vLuckyPotionAmountInput gUpdateLuckyPotionAmount Number Background0xD3D3D3 cBlack, %luckypotionAmount%
    Gui, Font, s9 c0xCCCCCC Normal
    Gui, Add, Text, x60 y285 w500 h80 BackgroundTrans, Customise the amount of Lucky Potions per Auto Craft cycle you buy.

    Gui, Font, s11 cWhite Bold
    Gui, Add, Text, x60 y320 w150 h25 BackgroundTrans, Speed Potion:
    Gui, Add, Button, x175 y316 w80 h25 gToggleSpeedPotion vSpeedPotionBtn, Toggle
    Gui, Font, s10 c0xCCCCCC Bold, Segoe UI
    Gui, Add, Text, x265 y321 w60 h25 vSpeedPotionStatus BackgroundTrans, OFF
    Gui, Font, s10 cWhite Bold
    Gui, Add, Text, x60 y350 w60 h25 BackgroundTrans, Amount:
    Gui, Font, s10 cWhite Bold
    Gui, Add, Edit, x120 y345 w50 h25 vSpeedPotionAmountInput gUpdateSpeedPotionAmount Number Background0xD3D3D3 cBlack, %speedpotionAmount%
    Gui, Font, s9 c0xCCCCCC Normal
    Gui, Add, Text, x60 y375 w500 h80 BackgroundTrans, Customise the amount of Speed Potions per Auto Craft cycle you buy.

    Gui, Add, Button, x60 y148 w80 h25 gToggleForcedRespawnCheck vForcedRespawnCheckBtn, Toggle
    Gui, Font, s10 c0xCCCCCC Bold, Segoe UI
    Gui, Add, Text, x150 y154 w60 h25 vForcedRespawnCheckStatus BackgroundTrans, ON
    Gui, Font, s9 c0xCCCCCC Normal
    Gui, Add, Text, x60 y180 w500 h80 BackgroundTrans, When Toggled, this will automatically detect when the "Potion Crafted" text that appears. Automatically pathing to the fishing shop to buy the remaining lucky or speed potions for the next Auto Craft.

    Gui, Font, s11 cWhite Bold
    Gui, Add, Button, x60 y450 w80 h25 gToggleAutoCraftWebhook vAutoCraftWebhookBtn, Toggle
    Gui, Font, s10 c0xCCCCCC Bold, Segoe UI
    Gui, Add, Text, x150 y456 w60 h25 vAutoCraftWebhookStatus BackgroundTrans, OFF
    Gui, Font, s9 c0xCCCCCC Normal
    Gui, Add, Text, x60 y480 w500 h80 BackgroundTrans, When toggled, you will recieve a webhook message every Auto Craft pathing loop.

    Gui, Color, 0x1E1E1E
    Gui, Add, Picture, x445 y600 w27 h19, %A_ScriptDir%\img\Discord.png
    Gui, Add, Picture, x538 y601 w18 h19, %A_ScriptDir%\img\Robux.png

    Gui, Font, s11 cWhite Bold Underline, Segoe UI
    Gui, Add, Text, x430 y600 w150 h38 Center BackgroundTrans c0x00FF00 gDonateClick, Donate!
    Gui, Add, Text, x330 y600 w138 h38 Center BackgroundTrans c0x00D4FF gNeedHelpClick, Need Help?
}

Gui, Tab, Credits

Gui, Font, s8 c0xCCCCCC Normal
Gui, Add, Text, x50 y518 w500 h15 BackgroundTrans, FishSol v2.3 - %randomMessage%

Gui, Show, w600 h670, FishSol v2.3

Gui, Color, 0x1E1E1E
Gui, Add, Picture, x445 y600 w27 h19, %A_ScriptDir%\img\Discord.png
Gui, Add, Picture, x538 y601 w18 h19, %A_ScriptDir%\img\Robux.png

Gui, Font, s11 cWhite Bold Underline, Segoe UI
Gui, Add, Text, x430 y600 w150 h38 Center BackgroundTrans c0x00FF00 gDonateClick, Donate!
Gui, Add, Text, x330 y600 w138 h38 Center BackgroundTrans c0x00D4FF gNeedHelpClick, Need Help?

LoadBiomeToggles()

if (res = "1080p") {
    GuiControl, Choose, Resolution, 1
} else if (res = "1440p") {
    GuiControl, Choose, Resolution, 2
} else if (res = "1366x768") {
    GuiControl, Choose, Resolution, 3
} else {
    GuiControl, Choose, Resolution, 1
    res := "1080p"
}

if (sellAllToggle) {
    GuiControl,, SellAllStatus, ON
    GuiControl, +c0x00DD00, SellAllStatus
} else {
    GuiControl,, SellAllStatus, OFF
    GuiControl, +c0xFF4444, SellAllStatus
}

if (advancedFishingDetection) {
    GuiControl,, AdvancedFishingDetectionStatus, ON
    GuiControl, +c0x00DD00, AdvancedFishingDetectionStatus
} else {
    GuiControl,, AdvancedFishingDetectionStatus, OFF
    GuiControl, +c0xFF4444, AdvancedFishingDetectionStatus
}

if (pathingMode = "Vip Pathing") {
    GuiControl, Choose, PathingMode, 1
} else if (pathingMode = "Non Vip Pathing") {
    GuiControl, Choose, PathingMode, 2
} else if (pathingMode = "Abyssal Pathing") {
    GuiControl, Choose, PathingMode, 3
} else {
    GuiControl, Choose, PathingMode, 1
    pathingMode := "Vip Pathing"
}

if (azertyPathing) {
    GuiControl,, AzertyPathingStatus, ON
    GuiControl, +c0x00DD00, AzertyPathingStatus
} else {
    GuiControl,, AzertyPathingStatus, OFF
    GuiControl, +c0xFF4444, AzertyPathingStatus
}

if (autoUnequip) {
    GuiControl,, AutoUnequipStatus, ON
    GuiControl, +c0x00DD00, AutoUnequipStatus
} else {
    GuiControl,, AutoUnequipStatus, OFF
    GuiControl, +c0xFF4444, AutoUnequipStatus
}

if (strangeController) {
    GuiControl,, StrangeControllerStatus, ON
    GuiControl, +c0x00DD00, StrangeControllerStatus
} else {
    GuiControl,, StrangeControllerStatus, OFF
    GuiControl, +c0xFF4444, StrangeControllerStatus
}

if (biomeRandomizer) {
    GuiControl,, BiomeRandomizerStatus, ON
    GuiControl, +c0x00DD00, BiomeRandomizerStatus
} else {
    GuiControl,, BiomeRandomizerStatus, OFF
    GuiControl, +c0xFF4444, BiomeRandomizerStatus
}
if (biomeSelector) {
    GuiControl,, BiomeSelectorStatus, ON
    GuiControl, +c0x00DD00, BiomeSelectorStatus
} else {
    GuiControl,, BiomeSelectorStatus, OFF
    GuiControl, +c0xFF4444, BiomeSelectorStatus
}

if (luckypotion) {
    GuiControl,, LuckyPotionStatus, ON
    GuiControl, +c0x00DD00, LuckyPotionStatus
} else {
    GuiControl,, LuckyPotionStatus, OFF
    GuiControl, +c0xFF4444, LuckyPotionStatus
}

if (speedpotion) {
    GuiControl,, SpeedPotionStatus, ON
    GuiControl, +c0x00DD00, SpeedPotionStatus
} else {
    GuiControl,, SpeedPotionStatus, OFF
    GuiControl, +c0xFF4444, SpeedPotionStatus
}

if (forcedRespawnCheck) {
    GuiControl,, ForcedRespawnCheckStatus, ON
    GuiControl, +c0x00DD00, ForcedRespawnCheckStatus
} else {
    GuiControl,, ForcedRespawnCheckStatus, OFF
    GuiControl, +c0xFF4444, ForcedRespawnCheckStatus
}

if (failsafeWebhook) {
    GuiControl,, failsafeWebhookStatus, ON
    GuiControl, +c0x00DD00, failsafeWebhookStatus
} else {
    GuiControl,, failsafeWebhookStatus, OFF
    GuiControl, +c0xFF4444, failsafeWebhookStatus
}

if (pathingWebhook) {
    GuiControl,, pathingWebhookStatus, ON
    GuiControl, +c0x00DD00, pathingWebhookStatus
} else {
    GuiControl,, pathingWebhookStatus, OFF
    GuiControl, +c0xFF4444, pathingWebhookStatus
}

if (itemWebhook) {
    GuiControl,, itemWebhookStatus, ON
    GuiControl, +c0x00DD00, itemWebhookStatus
} else {
    GuiControl,, itemWebhookStatus, OFF
    GuiControl, +c0xFF4444, itemWebhookStatus
}

if (autoCraftWebhook) {
    GuiControl,, autoCraftWebhookStatus, ON
    GuiControl, +c0x00DD00, autoCraftWebhookStatus
} else {
    GuiControl,, autoCraftWebhookStatus, OFF
    GuiControl, +c0xFF4444, autoCraftWebhookStatus
}

GuiControl, ChooseString, SelectedBiome, %selectedBiome%
SetBatchLines, %BatchLine_Default%
return

UpdateSelectedBiome:
Gui, Submit, nohide
selectedBiome := SelectedBiome
IniWrite, %selectedBiome%, %iniFilePath%, "Macro", "selectedBiome"

GuiControl,, StatusText, Biome updated to: %selectedBiome%
Sleep, 100
GuiControl,, StatusText, %status%

biomeSelectorLastRun := 0
biomeRandomizerLastRun := 0
strangeControllerLastRun := 0

currentBiome := "None"
prevBiome := "None"

return

GuiClose:
if (biomeDetectionRunning) {
    DetectHiddenWindows, On
    SetTitleMatchMode, 2

    target := "biomes.ahk"
    WinGet, id, ID, %target% ahk_class AutoHotkey
    if (id) {
        WinClose, ahk_id %id%
    }
    biomeDetectionRunning := false
}
try SendWebhook(":red_circle: Macro Stopped.", "14495300")
ExitApp

toggle := false
firstLoop := true
startTick := 0
cycleCount := 0

TabChange:
return

UpdateLoopCount:
Gui, Submit, nohide
if (MaxLoopInput > 0) {
    maxLoopCount := MaxLoopInput
    IniWrite, %maxLoopCount%, %iniFilePath%, "Macro", "maxLoopCount"
}
if (FishingLoopInput > 0) {
    fishingLoopCount := FishingLoopInput
    IniWrite, %fishingLoopCount%, %iniFilePath%, "Macro", "fishingLoopCount"
}
return

UpdatePrivateServer:
Gui, Submit, nohide
privateServerLink := PrivateServerInput
IniWrite, %privateServerLink%, %iniFilePath%, "Macro", "privateServerLink"
return

UpdateFishingFailsafe:
Gui, Submit, nohide
if (FishingFailsafeInput > 0) {
    fishingFailsafeTime := FishingFailsafeInput
    IniWrite, %fishingFailsafeTime%, %iniFilePath%, "Macro", "fishingFailsafeTime"
}
return

UpdatePathingFailsafe:
Gui, Submit, nohide
if (PathingFailsafeInput > 0) {
    pathingFailsafeTime := PathingFailsafeInput
    IniWrite, %pathingFailsafeTime%, %iniFilePath%, "Macro", "pathingFailsafeTime"
}
return

UpdateWebhook:
Gui, Submit, nohide
webhookURL := WebhookInput
IniWrite, %webhookURL%, %iniFilePath%, "Macro", "webhookURL"
return

UpdateAdvancedThreshold:
Gui, Submit, nohide
if (AdvancedThresholdInput >= 0 && AdvancedThresholdInput <= 40) {
    advancedFishingThreshold := AdvancedThresholdInput
    IniWrite, %advancedFishingThreshold%, %iniFilePath%, "Macro", "advancedFishingThreshold"
}
return

UpdateBiomesPrivateServer:
Gui, Submit, nohide
biomesPrivateServerLink := BiomesPrivateServerInput
IniWrite, %biomesPrivateServerLink%, %iniFilePath%, "Biomes", "privateServerLink"
return

ToggleSellAll:
sellAllToggle := !sellAllToggle
if (sellAllToggle) {
    GuiControl,, SellAllStatus, ON
    GuiControl, +c0x00DD00, SellAllStatus
    IniWrite, true, %iniFilePath%, "Macro", "sellAllToggle"
} else {
    GuiControl,, SellAllStatus, OFF
    GuiControl, +c0xFF4444, SellAllStatus
    IniWrite, false, %iniFilePath%, "Macro", "sellAllToggle"
}
return

ToggleAdvancedFishingDetection:
advancedFishingDetection := !advancedFishingDetection
if (advancedFishingDetection) {
    GuiControl,, AdvancedFishingDetectionStatus, ON
    GuiControl, +c0x00DD00, AdvancedFishingDetectionStatus
    IniWrite, true, %iniFilePath%, "Macro", "advancedFishingDetection"
} else {
    GuiControl,, AdvancedFishingDetectionStatus, OFF
    GuiControl, +c0xFF4444, AdvancedFishingDetectionStatus
    IniWrite, false, %iniFilePath%, "Macro", "advancedFishingDetection"
}
return

ToggleAzertyPathing:
azertyPathing := !azertyPathing
if (azertyPathing) {
    GuiControl,, AzertyPathingStatus, ON
    GuiControl, +c0x00DD00, AzertyPathingStatus
    IniWrite, true, %iniFilePath%, "Macro", "azertyPathing"
} else {
    GuiControl,, AzertyPathingStatus, OFF
    GuiControl, +c0xFF4444, AzertyPathingStatus
    IniWrite, false, %iniFilePath%, "Macro", "azertyPathing"
}
return

ToggleAutoUnequip:
autoUnequip := !autoUnequip
if (autoUnequip) {
    GuiControl,, AutoUnequipStatus, ON
    GuiControl, +c0x00DD00, AutoUnequipStatus
    IniWrite, true, %iniFilePath%, "Macro", "autoUnequip"
} else {
    GuiControl,, AutoUnequipStatus, OFF
    GuiControl, +c0xFF4444, AutoUnequipStatus
    IniWrite, false, %iniFilePath%, "Macro", "autoUnequip"
}
return

ToggleStrangeController:
strangeController := !strangeController
if (strangeController) {
    GuiControl,, StrangeControllerStatus, ON
    GuiControl, +c0x00DD00, StrangeControllerStatus
    IniWrite, true, %iniFilePath%, "Macro", "strangeController"
} else {
    GuiControl,, StrangeControllerStatus, OFF
    GuiControl, +c0xFF4444, StrangeControllerStatus
    IniWrite, false, %iniFilePath%, "Macro", "strangeController"
}
return

ToggleBiomeRandomizer:
biomeRandomizer := !biomeRandomizer
if (biomeRandomizer) {
    GuiControl,, BiomeRandomizerStatus, ON
    GuiControl, +c0x00DD00, BiomeRandomizerStatus
    IniWrite, true, %iniFilePath%, "Macro", "biomeRandomizer"
} else {
    GuiControl,, BiomeRandomizerStatus, OFF
    GuiControl, +c0xFF4444, BiomeRandomizerStatus
    IniWrite, false, %iniFilePath%, "Macro", "biomeRandomizer"
}
return

ToggleBiomeSelector:
biomeSelector := !biomeSelector
if (biomeSelector) {
    GuiControl,, BiomeSelectorStatus, ON
    GuiControl, +c0x00DD00, BiomeSelectorStatus
    IniWrite, true, %iniFilePath%, "Macro", "biomeSelector"
} else {
    GuiControl,, BiomeSelectorStatus, OFF
    GuiControl, +c0xFF4444, BiomeSelectorStatus
    IniWrite, false, %iniFilePath%, "Macro", "biomeSelector"
}
return

ToggleLuckyPotion:
luckypotion := !luckypotion
if (luckypotion) {
    GuiControl,, LuckyPotionStatus, ON
    GuiControl, +c0x00DD00, LuckyPotionStatus
    IniWrite, true, %iniFilePath%, "Macro", "luckypotion"
} else {
    GuiControl,, LuckyPotionStatus, OFF
    GuiControl, +c0xFF4444, LuckyPotionStatus
    IniWrite, false, %iniFilePath%, "Macro", "luckypotion"
}
return

ToggleSpeedPotion:
speedpotion := !speedpotion
if (speedpotion) {
    GuiControl,, SpeedPotionStatus, ON
    GuiControl, +c0x00DD00, SpeedPotionStatus
    IniWrite, true, %iniFilePath%, "Macro", "speedpotion"
} else {
    GuiControl,, SpeedPotionStatus, OFF
    GuiControl, +c0xFF4444, SpeedPotionStatus
    IniWrite, false, %iniFilePath%, "Macro", "speedpotion"
}
return

ToggleForcedRespawnCheck:
forcedRespawnCheck := !forcedRespawnCheck
if (forcedRespawnCheck) {
    GuiControl,, ForcedRespawnCheckStatus, ON
    GuiControl, +c0x00DD00, ForcedRespawnCheckStatus
    IniWrite, true, %iniFilePath%, "Macro", "forcedRespawnCheck"
} else {
    GuiControl,, ForcedRespawnCheckStatus, OFF
    GuiControl, +c0xFF4444, ForcedRespawnCheckStatus
    IniWrite, false, %iniFilePath%, "Macro", "forcedRespawnCheck"
    IniWrite, 0, %iniFilePath%, "ForcedRespawn", "forcedRespawnPending"
}
return

UpdateLuckyPotionAmount:
Gui, Submit, nohide
if (LuckyPotionAmountInput > 0) {
    luckypotionAmount := LuckyPotionAmountInput
    IniWrite, %luckypotionAmount%, %iniFilePath%, "Macro", "luckypotionAmount"
}
return

UpdateSpeedPotionAmount:
Gui, Submit, nohide
if (SpeedPotionAmountInput > 0) {
    speedpotionAmount := SpeedPotionAmountInput
    IniWrite, %speedpotionAmount%, %iniFilePath%, "Macro", "speedpotionAmount"
}
return

return


TogglePauseAutoRoll:
pauseAutoRoll := !pauseAutoRoll
if (pauseAutoRoll) {
    GuiControl,, PauseAutoRollStatus, ON
    GuiControl, +c0x00DD00, PauseAutoRollStatus
    IniWrite, true, %iniFilePath%, "Macro", "pauseAutoRoll"
} else {
    GuiControl,, PauseAutoRollStatus, OFF
    GuiControl, +c0xFF4444, PauseAutoRollStatus
    IniWrite, false, %iniFilePath%, "Macro", "pauseAutoRoll"
}
return


ToggleLimitedPathing:
limitedPathing := !limitedPathing
if (limitedPathing) {
    GuiControl,, LimitedPathingStatus, ON
    GuiControl, +c0x00DD00, LimitedPathingStatus
    IniWrite, true, %iniFilePath%, "Macro", "limitedPathing"
} else {
    GuiControl,, LimitedPathingStatus, OFF
    GuiControl, +c0xFF4444, LimitedPathingStatus
    IniWrite, false, %iniFilePath%, "Macro", "limitedPathing"
}
return







; VIP Minigame Pathing


; Non-VIP Minigame Pathing

; Abyssal Minigame Pathing

; VIP Summer Pathing


; Non-VIP Summer Pathing

; Abyssal Summer Pathing




; Biome Detection Function
ProcessExist(Name) {
    IfWinActive, ahk_exe %name%
        return true
    for process in ComObjGet("winmgmts:").ExecQuery("Select * from Win32_Process")
        if (process.Name = Name)
            return true
    return false
}

CheckBiome:
    global ROBLOX_LOGS
    currentBiome := "None"
    if (!ProcessExist("RobloxPlayerBeta.exe"))
        return

    newestTime := 0
    newestFile := ""

    ; Find latest log file
    Loop, Files, %ROBLOX_LOGS%, F
    {
        if (A_LoopFileTimeModified > newestTime) {
            newestTime := A_LoopFileTimeModified
            newestFile := A_LoopFileFullPath
        }
    }

    if !newestFile
        return

    file := FileOpen(newestFile, "r")
    if !IsObject(file)
        return

    size := file.Length
    chunkSize := 10240
    if (size > chunkSize)
        file.Seek(-chunkSize, 2)
    content := file.Read()
    file.Close()

    lines := StrSplit(content, "`n")
    foundRPC := false

    Loop % lines.MaxIndex()
    {
        line := lines[lines.MaxIndex() - A_Index + 1]
        if InStr(line, "[BloxstrapRPC]")
        {
            foundRPC := true
            if RegExMatch(line, """state"":""((?:\\.|[^""])*)"".*?""largeImage"":\{""hoverText"":""((?:\\.|[^""])*)""", m) {
                biome := m2
                break
            }
        }
    }

    if (biome and biome != "" and biome != prevBiome) {
        currentBiome := biome
        prevBiome    := biome
    }
    else if (!biome or biome = "") {
        currentBiome := "None"
    }
return

; 1440p Auto Crafter
RunForcedRespawnCheck() {
    global forcedRespawnPending
    global iniFilePath
    Loop 3
    {
        checkY := 1111 - ((A_Index - 1) * 149)
        PixelGetColor, detectedColor, 2277, %checkY%, RGB
        if (detectedColor = 0x6fb5ff) {
            forcedRespawnPending := 1
            IniWrite, 1, %iniFilePath%, "ForcedRespawn", "forcedRespawnPending"
            break
        }
    }
}

; 1080p Auto Crafter
RunForcedRespawnCheck_1080p() {
    global forcedRespawnPending
    global iniFilePath
    Loop 3
    {
        checkY := 833 - ((A_Index - 1) * 113)
        PixelGetColor, detectedColor, 1707, %checkY%, RGB
        if (detectedColor = 0x6fb5ff) {
            forcedRespawnPending := 1
            IniWrite, 1, %iniFilePath%, "ForcedRespawn", "forcedRespawnPending"
            break
        }
    }
}

; 1366x768 Auto Crafter
RunForcedRespawnCheck_768p() {
    global forcedRespawnPending
    global iniFilePath
    Loop 3
    {
        checkY := 592 - ((A_Index - 1) * 83)
        PixelGetColor, detectedColor, 1215, %checkY%, RGB
        if (detectedColor = 0x6fb5ff) {
            forcedRespawnPending := 1
            IniWrite, 1, %iniFilePath%, "ForcedRespawn", "forcedRespawnPending"
            break
        }
    }
}

ForcedRespawnCheckTimer:
    if (forcedRespawnCheck) {
        if (res = "1080p")
            RunForcedRespawnCheck_1080p()
        else if (res = "1440p")
            RunForcedRespawnCheck()
        else if (res = "1366x768")
            RunForcedRespawnCheck_768p()
    }
return

; Biome Selector Toggle
RunBiomeSelector() {
    global res
    global itemWebhook
    global selectedBiome
    global currentBiome
    global failsafeWebhook
    SetBatchLines, -1
    gosub, CheckBiome
    if (selectedBiome = "") {
        return
    }

    StringUpper, normalizedSelected, % StrReplace(selectedBiome, " ", "")
    StringUpper, normalizedCurrent, % StrReplace(currentBiome, " ", "")


    if (normalizedSelected = normalizedCurrent && currentBiome != "None") {
        return
    }

    tryCount := 0

    biomeDetected := false

    Starfall := "0x1C73FF"
    Hell := "0xFF3737"
    Null := "0xFFFFFF"
    Corruption := "0x972EFF"
    SandStorm := "0xFFBC86"
    Snowy := "0x9EECFF"
    Rainy := "0x589BFF"
    Windy := "0x8AFFBD"
    Heaven := "0xFFCE80"
    RadiantForest := "0x00FF00"
    LostForest := "0x228B22"

    switch selectedBiome
    {
        case "Starfall":
            COLOR := Starfall
        case "Hell":
            COLOR := Hell
        case "Null":
            COLOR := Null
        case "Corruption":
            COLOR := Corruption
        case "SandStorm":
            COLOR := SandStorm
        case "Snowy":
            COLOR := Snowy
        case "Rainy":
            COLOR := Rainy
        case "Windy":
            COLOR := Windy
        case "Heaven":
            COLOR := Heaven
        case "Radiant Forest":
            COLOR := RadiantForest
        case "Lost Forest":
            COLOR := LostForest
    }

    if (res = "1080p") {
        MouseMove, 36, 513, 3
        sleep 200
        MouseClick, Left
        sleep 200
        MouseMove, 1272, 338, 3
        sleep 300
        MouseClick, Left
        sleep 300
        MouseMove, 1104, 368, 3
        sleep 300
        MouseClick, Left
        sleep 150
        Clipboard := "Biome Selector"
        sleep 150
        Send, ^v
        sleep 300
        MouseMove, 848, 479, 3
        sleep 300
        MouseClick, Left
        sleep 500
        Loop 3
        {
            if (CheckItemDescription1080p(10, 0x47c8ff, 0xff5f1f, 0xf8ac73, 0x9580ff)) {
                MouseMove, 685, 580, 3
                sleep 200
                MouseClick, Left
                inController := true
                X_Start  := 612
                X_End    := 614
                Y_Start  := 370
                Y_End    := 710
                DRIVE_HEIGHT   := 31
                X_Button_Center := 880
                ConfirmX := 775
                ConfirmY := 605
                X_Close := 1305
                Y_Close := 350
                break
            } else {
                ; BS failsafe
                MouseMove, 1270, 338, 3
                sleep 300
                MouseClick, Left
                sleep 300
                MouseMove, 1104, 368, 3
                sleep 300
                MouseClick, Left
                sleep 150
                Clipboard := "Biome Selector"
                sleep 150
                Send, ^v
                sleep 300
                MouseMove, 848, 479, 3
                sleep 300
                MouseClick, Left
                sleep 500
            }
        }
        if (!inController) {
            MouseMove, 1305, 350, 3
            sleep 300
            MouseClick, Left
            if (failsafeWebhook and itemWebhook)
                try SendWebhook(":joystick: Biome Selector couldn't be Found after retries!", "3225405")
            return
        }
    }
    else if (res = "1440p") {
        MouseMove, 52, 693, 3
        sleep 300
        MouseClick, Left
        sleep 300
        MouseMove, 1690, 450, 3
        sleep 300
        MouseClick, Left
        sleep 300
        MouseMove, 1473, 489, 3
        sleep 300
        MouseClick, Left
        sleep 150
        Clipboard := "Biome Selector"
        sleep 150
        Send, ^v
        sleep 300
        MouseMove, 1130, 640, 3
        sleep 300
        MouseClick, Left
        sleep 500
        Loop 3
        {
            if (CheckItemDescription1440p(10, 0x47c8ff,0xff5f1f,0xf8ac73,0x9580ff)) {
                MouseMove, 908, 768, 3
                sleep 200
                MouseClick, Left
                inController := true
                X_Start  := 817
                X_End    := 819
                Y_Start  := 500
                Y_End    := 950
                DRIVE_HEIGHT   := 41
                X_Button_Center := 1180
                ConfirmX := 1030
                ConfirmY := 805
                X_Close := 1740
                Y_Close := 470
                break
            } else {
                ; BS failsafe
                MouseMove, 1690, 450, 3
                sleep 300
                MouseClick, Left
                sleep 300
                MouseMove, 1473, 489, 3
                sleep 300
                MouseClick, Left
                sleep 150
                Clipboard := "Biome Selector"
                sleep 150
                Send, ^v
                sleep 300
                MouseMove, 1130, 640, 3
                sleep 300
                MouseClick, Left
                sleep 500
            }
        }
        if (!inController) {
            MouseMove, 1740, 470, 3
            sleep 300
            MouseClick, Left
            if (failsafeWebhook and itemWebhook)
                try SendWebhook(":joystick: Biome Selector couldn't be Found after retries!", "3225405")
            return
        }
    }
    else if (res = "1366x768") {
        MouseMove, 29, 365, 3
        sleep 200
        MouseClick, Left
        sleep 200
        MouseMove, 903, 240, 3
        sleep 300
        MouseClick, Left
        sleep 300
        MouseMove, 785, 260, 3
        sleep 300
        MouseClick, Left
        sleep 150
        Clipboard := "Biome Selector"
        sleep 150
        Send, ^v
        sleep 300
        MouseMove, 605, 340, 3
        sleep 300
        MouseClick, Left
        sleep 500
        Loop 3
        {
            if (CheckItemDescription768p(10, 0x47c8ff,0xff5f1f,0xf8ac73,0x9580ff)) {
                MouseMove, 480, 410, 3
                sleep 200
                MouseClick, Left
                inController := true
                X_Start  := 435
                X_End    := 437
                Y_Start  := 265
                Y_End    := 505
                DRIVE_HEIGHT   := 21
                X_Button_Center := 630
                ConfirmX := 550
                ConfirmY := 430
                X_Close := 927
                Y_Close := 248
                break
            } else {
                ; BS Failsafe
                MouseMove, 905, 240, 3
                sleep 300
                MouseClick, Left
                sleep 300
                MouseMove, 785, 260, 3
                sleep 300
                MouseClick, Left
                sleep 150
                Clipboard := "Biome Selector"
                sleep 150
                Send, ^v
                sleep 300
                MouseMove, 605, 340, 3
                sleep 300
                MouseClick, Left
                sleep 300
            }
        }
        if (!inController) {
            MouseMove, 927, 248, 3
            sleep 300
            MouseClick, Left
            if (failsafeWebhook and itemWebhook)
                try SendWebhook(":joystick: Biome Selector couldn't be Found after retries!", "3225405")
            return
        }
    }

    if (inController)
    {
        MouseMove, %X_Button_Center%, 100, 0
        sleep 3000
        if (selectedBiome = "Heaven")
        {
            MouseMove, % A_ScreenWidth / 2, % A_ScreenHeight / 2, 3
            sleep 300
            Click, WheelDown
            sleep 30
            MouseMove, %X_Button_Center%, 100, 3
            sleep 3000
        }
        loop, 3
        {
            ErrorLevel := 0
            PixelSearch, px, py, %X_Start%, %Y_Start%, %X_End%, %Y_End%, %COLOR%, 0, Fast RGB
            if (ErrorLevel = 0)
            {
                PixelGetColor, out_color, %px%, %py%, RGB
                if (COLOR = out_color)
                {
                    MouseMove, %X_Button_Center%, % py + (DRIVE_HEIGHT / 2), 2
                    sleep 300
                    MouseClick, Left
                    biomeDetected := true
                    break
                }
            }
            Else
            {
                MouseMove, % A_ScreenWidth / 2, % A_ScreenHeight / 2, 3
                sleep 300
                Click, % A_Index = 1 ? "WheelDown" : "WheelUp"
                sleep 30
                MouseMove, %X_Button_Center%, 100, 3
                sleep 3000
            }
        }

        if (!biomeDetected) {
            MouseMove, %X_Close%, %Y_Close%, 3
            sleep 300
            MouseClick, Left
            if (failsafeWebhook and itemWebhook)
                try SendWebhook(":joystick: Biome Selector is Missing a Drive!", "3225405")
            Return
        }
        else
        {
            sleep 1000
            pixelsearch, x, y, % X_Close + 50, % Y_Close + 50, % X_Close - 50, % Y_Close - 50, %Color%, 0, Fast RGB
            if (ErrorLevel != 0)
            {
                MouseMove, %X_Close%, %Y_Close%, 3
                sleep 300
                MouseClick, Left
                if (failsafeWebhook and itemWebhook)
                    try SendWebhook(":joystick: Biome Selector is Recharging!", "3225405")
            }
            else
            {
                MouseMove, %ConfirmX%, %ConfirmY%, 3
                sleep 300
                MouseClick, Left
                if (itemWebhook)
                    try SendWebhook(":joystick: Biome Selector was used to select " . selectedBiome . ".", "3225405")
            }
        }
        sleep 3000
    }Else{
        if (failsafeWebhook and itemWebhook) {
            try SendWebhook(":joystick: Biome Selector couldn't be Found!.", "3225405")
        }
    }
}

ToggleFailsafeWebhook:
failsafeWebhook := !failsafeWebhook
if (failsafeWebhook) {
    GuiControl,, failsafeWebhookStatus, ON
    GuiControl, +c0x00DD00, failsafeWebhookStatus
    IniWrite, true, %iniFilePath%, "Macro", "failsafeWebhook"
} else {
    GuiControl,, failsafeWebhookStatus, OFF
    GuiControl, +c0xFF4444, failsafeWebhookStatus
    IniWrite, false, %iniFilePath%, "Macro", "failsafeWebhook"
}
return

TogglePathingWebhook:
pathingWebhook := !pathingWebhook
if (pathingWebhook) {
    GuiControl,, pathingWebhookStatus, ON
    GuiControl, +c0x00DD00, pathingWebhookStatus
    IniWrite, true, %iniFilePath%, "Macro", "pathingWebhook"
} else {
    GuiControl,, pathingWebhookStatus, OFF
    GuiControl, +c0xFF4444, pathingWebhookStatus
    IniWrite, false, %iniFilePath%, "Macro", "pathingWebhook"
}
return

ToggleItemWebhook:
itemWebhook := !itemWebhook
if (itemWebhook) {
    GuiControl,, itemWebhookStatus, ON
    GuiControl, +c0x00DD00, itemWebhookStatus
    IniWrite, true, %iniFilePath%, "Macro", "itemWebhook"
} else {
    GuiControl,, itemWebhookStatus, OFF
    GuiControl, +c0xFF4444, itemWebhookStatus
    IniWrite, false, %iniFilePath%, "Macro", "itemWebhook"
}
return

ToggleAutoCraftWebhook:
autoCraftWebhook := !autoCraftWebhook
if (autoCraftWebhook) {
    GuiControl,, autoCraftWebhookStatus, ON
    GuiControl, +c0x00DD00, autoCraftWebhookStatus
    IniWrite, true, %iniFilePath%, "Macro", "autoCraftWebhook"
} else {
    GuiControl,, autoCraftWebhookStatus, OFF
    GuiControl, +c0xFF4444, autoCraftWebhookStatus
    IniWrite, false, %iniFilePath%, "Macro", "autoCraftWebhook"
}
return

; webhooks!
TestWebhook:
webhookStatus := ""
try webhookStatus := SendWebhook("Webhook Test Message.", "43775")
; Discord answers 2xx when the message was accepted
if (webhookStatus >= 200 && webhookStatus < 300) {
    MsgBox, 64, Webhook Test, The test message was sent.
} else {
    MsgBox, 48, Webhook Test, The test message could not be sent.`nCheck the webhook URL and your internet connection.
}
return

SendWebhook(title, color := "16777215") {
    global webhookURL
    if (!InStr(webhookURL, "discord")) {
        return
    }
    time := A_NowUTC
    timestamp := SubStr(time,1,4) "-" SubStr(time,5,2) "-" SubStr(time,7,2) "T" SubStr(time,9,2) ":" SubStr(time,11,2) ":" SubStr(time,13,2) ".000Z"

    json := "{"
    . """embeds"": ["
    . "{"
    . "    ""title"": """ title ""","
    . "    ""color"": " color ","
    . "    ""footer"": {""text"": ""FishSol v2.3"", ""icon_url"": ""https://purestellenium.github.io/fishSol%20icon.png""},"
    . "    ""timestamp"": """ timestamp """"
    . "  }"
    . "],"
    . """content"": """""
    . "}"

    http := ComObjCreate("WinHttp.WinHttpRequest.5.1")
    ; Time limits (ms) so a bad connection cannot hang the macro, e.g. on close
    http.SetTimeouts(2000, 2000, 2000, 3000)
    http.Open("POST", webhookURL, false)
    http.SetRequestHeader("Content-Type", "application/json")
    http.Send(json)
    return http.Status
}

; Forced Respawn Action
RunForcedRespawnAction() {
    global res
    global iniFilePath
    global keyW
    global keyA
    global luckypotion
    global speedpotion
    global forcedRespawnPending
    global luckypotionAmount
    global speedpotionAmount
    global autoCraftWebhook

    if (autoCraftWebhook) {
        try SendWebhook(":tools: Starting Auto Craft Pathing.", "16743168")
    }

    Send, {Esc}
    Sleep, 650
    Send, R
    Sleep, 650
    Send, {Enter}
    Sleep, 2600

    if (res = "1080p") {
        MouseMove, 47, 467, 3
        sleep 220
        Click, Left
        sleep 220
        MouseMove, 382, 126, 3
        sleep 220
        Click, Left
        sleep 220
    }

    else if (res = "1366x768") {
        MouseMove, 26, 325, 3
        sleep 220
        Click, Left
        sleep 220
        MouseMove, 273, 106, 3
        sleep 220
        Click, Left
        sleep 220
    }

    else if (res = "1440p") {
        MouseMove, 52, 621, 3
        sleep 220
        Click, Left
        sleep 220
        MouseMove, 525, 158, 3
        sleep 220
        Click, Left
        sleep 220
    }

    Send, {i Down}
    sleep 2000
    Send, {i Up}
    sleep 300
    Send, {o Down}
    sleep 1000
    Send, {o Up}
    sleep 500

    Send, {%keyW% Down}
    Send, {%keyA% Down}
    sleep 4150
    Send, {%keyW% Up}
    sleep 600
    Send {%keyA% Up}
    sleep 200
    Send {%keyW% Down}
    sleep 400
    Send {%keyW% Up}
    sleep 300
    Send {d Down}
    sleep 180
    Send {d Up}
    sleep 150
    Send {%keyW% Down}
    sleep 1100
    Send {%keyW% Up}
    sleep 300
    Send {s Down}
    sleep 200
    Send {s Up}
    sleep 300
    Send {Space Down}
    sleep 25
    Send {%keyW% Down}
    sleep 1200
    Send {Space Up}
    sleep 100
    Send {%keyW% Up}
    sleep 300
    Send {e Down}
    sleep 300
    Send {e Up}

    ; 1080p
    if (res = "1080p") {

        MouseMove, 956, 803, 3
        sleep 50
        MouseClick, Left
        sleep 50
        MouseClick, Left
        sleep 200
        MouseMove, 654, 943, 3
        sleep 200
        MouseClick, Left
        sleep 800

        if (luckypotion) {
            sleep 300
            MouseMove, 845, 409, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 590, 800, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 1118, 506, 3
            sleep 300
            MouseClick, Left
            sleep 150
            Clipboard := luckypotionAmount
            sleep 150
            Send, ^v
            sleep 300
            MouseMove, 1120, 615, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 1256, 393, 3
            sleep 300
            MouseClick, Left
            sleep 300
        }
        if (speedpotion) {
            sleep 300
            MouseMove, 1027, 409, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 590, 800, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 1118, 506, 3
            sleep 300
            MouseClick, Left
            sleep 150
            Clipboard := speedpotionAmount
            sleep 150
            Send, ^v
            sleep 300
            MouseMove, 1118, 615, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 1256, 393, 3
            sleep 300
            MouseClick, Left
            sleep 300
        }

        sleep 300
        MouseMove, 1458, 266, 3
        sleep 300
        MouseClick, Left
        sleep 300

    }
    ; 1440p
    else if (res = "1440p") {

        sleep 300
        MouseMove, 1308, 1073, 3
        sleep 50
        MouseClick, Left
        sleep 50
        MouseClick, Left
        sleep 200
        MouseMove, 870, 1264, 3
        sleep 200
        MouseClick, Left
        sleep 800

        if (luckypotion) {
            sleep 300
            MouseMove, 1126, 543, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 784, 1069, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 1490, 674, 3
            sleep 300
            MouseClick, Left
            sleep 150
            Clipboard := luckypotionAmount
            sleep 150
            Send, ^v
            sleep 300
            MouseMove, 1500, 820, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 1675, 524, 3
            sleep 300
            MouseClick, Left
            sleep 300
        }
        if (speedpotion) {
            sleep 300
            MouseMove, 1370, 543, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 784, 1069, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 1490, 674, 3
            sleep 300
            MouseClick, Left
            sleep 150
            Clipboard := speedpotionAmount
            sleep 150
            Send, ^v
            sleep 300
            MouseMove, 1490, 820, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 1675, 524, 3
            sleep 300
            MouseClick, Left
            sleep 300
        }

        sleep 800
        MouseMove, 1945, 355, 3
        sleep 300
        MouseClick, Left
        sleep 300

    }
    ; 1366x768
    else if (res = "1366x768") {

        MouseMove, 682, 563, 3
        sleep 50
        MouseClick, Left
        sleep 50
        MouseClick, Left
        sleep 200
        MouseMove, 465, 675, 3
        sleep 200
        MouseClick, Left
        sleep 800

        if (luckypotion) {
            sleep 300
            MouseMove, 601, 290, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 420, 570, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 796, 359, 3
            sleep 300
            MouseClick, Left
            sleep 150
            Clipboard := luckypotionAmount
            sleep 150
            Send, ^v
            sleep 300
            MouseMove, 769, 437, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 893, 279, 3
            sleep 300
            MouseClick, Left
            sleep 300
        }
        if (speedpotion) {
            sleep 300
            MouseMove, 730, 290, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 420, 570, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 796, 359, 3
            sleep 300
            MouseClick, Left
            sleep 150
            Clipboard := speedpotionAmount
            sleep 150
            Send, ^v
            sleep 300
            MouseMove, 796, 437, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 893, 279, 3
            sleep 300
            MouseClick, Left
            sleep 300
        }

        sleep 300
        MouseMove, 1037, 189, 3
        sleep 300
        MouseClick, Left
        sleep 300

    }

    Send, {%keyA% Down}
    sleep 1400
    Send, {%keyA% Up}
    sleep 75
    Send, {%keyW% Down}
    sleep 2670
    Send, {%keyW% Up}

    forcedRespawnPending := 0
    IniWrite, 0, %iniFilePath%, "ForcedRespawn", "forcedRespawnPending"
}

; Auto Craft Pathing - Non VIP
RunForcedRespawnAction_NonVIP() {
    global res
    global iniFilePath
    global keyW
    global keyA
    global luckypotion
    global speedpotion
    global forcedRespawnPending
    global luckypotionAmount
    global speedpotionAmount
    global autoCraftWebhook

    if (autoCraftWebhook) {
        try SendWebhook(":tools: Starting Auto Craft Pathing.", "16743168")
    }

    Send, {Esc}
    Sleep, 650
    Send, R
    Sleep, 650
    Send, {Enter}
    Sleep, 2600

    if (res = "1080p") {
        MouseMove, 47, 467, 3
        sleep 220
        Click, Left
        sleep 220
        MouseMove, 382, 126, 3
        sleep 220
        Click, Left
        sleep 220
    }

    else if (res = "1366x768") {
        MouseMove, 26, 325, 3
        sleep 220
        Click, Left
        sleep 220
        MouseMove, 273, 106, 3
        sleep 220
        Click, Left
        sleep 220
    }

    else if (res = "1440p") {
        MouseMove, 52, 621, 3
        sleep 220
        Click, Left
        sleep 220
        MouseMove, 525, 158, 3
        sleep 220
        Click, Left
        sleep 220
    }

    Send, {i Down}
    sleep 2000
    Send, {i Up}
    sleep 300
    Send, {o Down}
    sleep 1000
    Send, {o Up}
    sleep 500

    Send, {%keyW% Down}
    Send, {%keyA% Down}
    sleep 5190
    Send, {%keyW% Up}
    sleep 800
    Send {%keyA% Up}
    sleep 200
    Send {%keyW% Down}
    sleep 550
    Send {%keyW% Up}
    sleep 300
    Send {d Down}
    sleep 240
    Send {d Up}
    sleep 150
    Send {%keyW% Down}
    sleep 1450
    Send {%keyW% Up}
    sleep 300
    Send {s Down}
    sleep 300
    Send {s Up}
    sleep 300
    Send {Space Down}
    sleep 25
    Send {%keyW% Down}
    sleep 1100
    Send {Space Up}
    sleep 520
    Send {%keyW% Up}
    sleep 300
    Send {e Down}
    sleep 300
    Send {e Up}

    ; 1080p
    if (res = "1080p") {

        MouseMove, 956, 803, 3
        sleep 50
        MouseClick, Left
        sleep 50
        MouseClick, Left
        sleep 200
        MouseMove, 654, 943, 3
        sleep 200
        MouseClick, Left
        sleep 800

        if (luckypotion) {
            sleep 300
            MouseMove, 845, 409, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 590, 800, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 1118, 506, 3
            sleep 300
            MouseClick, Left
            sleep 150
            Clipboard := luckypotionAmount
            sleep 150
            Send, ^v
            sleep 300
            MouseMove, 1120, 615, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 1256, 393, 3
            sleep 300
            MouseClick, Left
            sleep 300
        }
        if (speedpotion) {
            sleep 300
            MouseMove, 1027, 409, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 590, 800, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 1118, 506, 3
            sleep 300
            MouseClick, Left
            sleep 150
            Clipboard := speedpotionAmount
            sleep 150
            Send, ^v
            sleep 300
            MouseMove, 1118, 615, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 1256, 393, 3
            sleep 300
            MouseClick, Left
            sleep 300
        }

        sleep 300
        MouseMove, 1458, 266, 3
        sleep 300
        MouseClick, Left
        sleep 300

    }
    ; 1440p
    else if (res = "1440p") {

        sleep 300
        MouseMove, 1308, 1073, 3
        sleep 50
        MouseClick, Left
        sleep 50
        MouseClick, Left
        sleep 200
        MouseMove, 870, 1264, 3
        sleep 200
        MouseClick, Left
        sleep 800

        if (luckypotion) {
            sleep 300
            MouseMove, 1126, 543, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 784, 1069, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 1490, 674, 3
            sleep 300
            MouseClick, Left
            sleep 150
            Clipboard := luckypotionAmount
            sleep 150
            Send, ^v
            sleep 300
            MouseMove, 1500, 820, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 1675, 524, 3
            sleep 300
            MouseClick, Left
            sleep 300
        }
        if (speedpotion) {
            sleep 300
            MouseMove, 1370, 543, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 784, 1069, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 1490, 674, 3
            sleep 300
            MouseClick, Left
            sleep 150
            Clipboard := speedpotionAmount
            sleep 150
            Send, ^v
            sleep 300
            MouseMove, 1490, 820, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 1675, 524, 3
            sleep 300
            MouseClick, Left
            sleep 300
        }
    }
    ; 1366x768
    else if (res = "1366x768") {

        MouseMove, 682, 563, 3
        sleep 50
        MouseClick, Left
        sleep 50
        MouseClick, Left
        sleep 200
        MouseMove, 465, 675, 3
        sleep 200
        MouseClick, Left
        sleep 800

        if (luckypotion) {
            sleep 300
            MouseMove, 601, 290, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 420, 570, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 796, 359, 3
            sleep 300
            MouseClick, Left
            sleep 150
            Clipboard := luckypotionAmount
            sleep 150
            Send, ^v
            sleep 300
            MouseMove, 769, 437, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 893, 279, 3
            sleep 300
            MouseClick, Left
            sleep 300
        }
        if (speedpotion) {
            sleep 300
            MouseMove, 730, 290, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 420, 570, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 796, 359, 3
            sleep 300
            MouseClick, Left
            sleep 150
            Clipboard := speedpotionAmount
            sleep 150
            Send, ^v
            sleep 300
            MouseMove, 796, 437, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 893, 279, 3
            sleep 300
            MouseClick, Left
            sleep 300
        }

        sleep 300
        MouseMove, 1037, 189, 3
        sleep 300
        MouseClick, Left
        sleep 300

    }

    Send, {%keyA% Down}
    sleep 1400
    Send, {%keyA% Up}
    sleep 75
    Send, {%keyW% Down}
    sleep 3300
    Send, {%keyW% Up}

    forcedRespawnPending := 0
    IniWrite, 0, %iniFilePath%, "ForcedRespawn", "forcedRespawnPending"
}

; Auto Craft Pathing - Abyssal
RunForcedRespawnAction_Abyssal() {
    global res
    global iniFilePath
    global keyW
    global keyA
    global luckypotion
    global speedpotion
    global forcedRespawnPending
    global luckypotionAmount
    global speedpotionAmount
    global autoCraftWebhook

    if (autoCraftWebhook) {
        try SendWebhook(":tools: Starting Auto Craft Pathing.", "16743168")
    }

    Send, {Esc}
    Sleep, 650
    Send, R
    Sleep, 650
    Send, {Enter}
    Sleep, 2600

    if (res = "1080p") {
        MouseMove, 47, 467, 3
        sleep 220
        Click, Left
        sleep 220
        MouseMove, 382, 126, 3
        sleep 220
        Click, Left
        sleep 220
    }

    else if (res = "1366x768") {
        MouseMove, 26, 325, 3
        sleep 220
        Click, Left
        sleep 220
        MouseMove, 273, 106, 3
        sleep 220
        Click, Left
        sleep 220
    }

    else if (res = "1440p") {
        MouseMove, 52, 621, 3
        sleep 220
        Click, Left
        sleep 220
        MouseMove, 525, 158, 3
        sleep 220
        Click, Left
        sleep 220
    }

    Send, {i Down}
    sleep 2000
    Send, {i Up}
    sleep 300
    Send, {o Down}
    sleep 1000
    Send, {o Up}
    sleep 500

    MouseMove, 30, 406, 3
    sleep 200
    MouseClick, Left
    sleep 200
    MouseMove, 947, 335, 3
    sleep 200
    MouseClick, Left
    sleep 100
    MouseMove, 1102, 367, 3
    sleep 100
    MouseClick, Left
    sleep 100
    ClipBoard := "Abyssal Hunter"
    sleep 100
    Send, ^v
    sleep 200
    MouseMove, 819, 434, 3
    sleep 200
    Loop, 100
        {
        Click, WheelUp
        sleep 0
    }
    sleep 200
    MouseClick, Left
    sleep 200

    ErrorLevel := 0
    PixelSearch, px, py, 576, 626, 666, 645, 0xfc7f98, 3, Fast RGB
    if (ErrorLevel != 0) {
        MouseMove, 623, 634, 3
        sleep 200
        MouseClick, Left
    }

    sleep 200
    MouseMove, 1412, 296, 3
    sleep 200
    MouseClick, Left
    sleep 200

    Send, {%keyW% Down}
    sleep 500
    Send, {%keyA% Down}
    sleep 2650
    Send, {%keyW% Up}
    sleep 600
    Send {%keyA% Up}
    sleep 200
    Send {%keyW% Down}
    sleep 500
    Send {%keyW% Up}
    sleep 200
    Send {s Down}
    sleep 120
    Send {s Up}
    sleep 100
    Send {d Down}
    sleep 280
    Send {d Up}
    sleep 200
    Send {%keyA% Down}
    sleep 50
    Send {Space Down}
    sleep 730
    Send {Space Up}
    sleep 200
    Send {%keyA% Up}
    sleep 100
    Send {%keyW% Down}
    sleep 810
    Send {%keyW% Up}
    sleep 150
    Send {space Down}
    sleep 15
    Send {d Down}
    sleep 150
    Send {space Up}
    sleep 580
    Send {d Up}
    sleep 100
    Send {e Down}
    sleep 300
    Send {e Up}
    sleep 300

    ; 1080p
    if (res = "1080p") {

        MouseMove, 956, 803, 3
        sleep 50
        MouseClick, Left
        sleep 50
        MouseClick, Left
        sleep 200
        MouseMove, 654, 943, 3
        sleep 200
        MouseClick, Left
        sleep 800

        if (luckypotion) {
            sleep 300
            MouseMove, 845, 409, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 590, 800, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 1118, 506, 3
            sleep 300
            MouseClick, Left
            sleep 150
            Clipboard := luckypotionAmount
            sleep 150
            Send, ^v
            sleep 300
            MouseMove, 1120, 615, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 1256, 393, 3
            sleep 300
            MouseClick, Left
            sleep 300
        }
        if (speedpotion) {
            sleep 300
            MouseMove, 1027, 409, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 590, 800, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 1118, 506, 3
            sleep 300
            MouseClick, Left
            sleep 150
            Clipboard := speedpotionAmount
            sleep 150
            Send, ^v
            sleep 300
            MouseMove, 1118, 615, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 1256, 393, 3
            sleep 300
            MouseClick, Left
            sleep 300
        }

        sleep 300
        MouseMove, 1458, 266, 3
        sleep 300
        MouseClick, Left
        sleep 300

    }
    ; 1440p
    else if (res = "1440p") {

        sleep 300
        MouseMove, 1308, 1073, 3
        sleep 50
        MouseClick, Left
        sleep 50
        MouseClick, Left
        sleep 200
        MouseMove, 870, 1264, 3
        sleep 200
        MouseClick, Left
        sleep 800

        if (luckypotion) {
            sleep 300
            MouseMove, 1126, 543, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 784, 1069, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 1490, 674, 3
            sleep 300
            MouseClick, Left
            sleep 150
            Clipboard := luckypotionAmount
            sleep 150
            Send, ^v
            sleep 300
            MouseMove, 1500, 820, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 1675, 524, 3
            sleep 300
            MouseClick, Left
            sleep 300
        }
        if (speedpotion) {
            sleep 300
            MouseMove, 1370, 543, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 784, 1069, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 1490, 674, 3
            sleep 300
            MouseClick, Left
            sleep 150
            Clipboard := speedpotionAmount
            sleep 150
            Send, ^v
            sleep 300
            MouseMove, 1490, 820, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 1675, 524, 3
            sleep 300
            MouseClick, Left
            sleep 300
        }
    }
    ; 1366x768
    else if (res = "1366x768") {

        MouseMove, 682, 563, 3
        sleep 50
        MouseClick, Left
        sleep 50
        MouseClick, Left
        sleep 200
        MouseMove, 465, 675, 3
        sleep 200
        MouseClick, Left
        sleep 800

        if (luckypotion) {
            sleep 300
            MouseMove, 601, 290, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 420, 570, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 796, 359, 3
            sleep 300
            MouseClick, Left
            sleep 150
            Clipboard := luckypotionAmount
            sleep 150
            Send, ^v
            sleep 300
            MouseMove, 769, 437, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 893, 279, 3
            sleep 300
            MouseClick, Left
            sleep 300
        }
        if (speedpotion) {
            sleep 300
            MouseMove, 730, 290, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 420, 570, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 796, 359, 3
            sleep 300
            MouseClick, Left
            sleep 150
            Clipboard := speedpotionAmount
            sleep 150
            Send, ^v
            sleep 300
            MouseMove, 796, 437, 3
            sleep 300
            MouseClick, Left
            sleep 300
            MouseMove, 893, 279, 3
            sleep 300
            MouseClick, Left
            sleep 300
        }

        sleep 300
        MouseMove, 1037, 189, 3
        sleep 300
        MouseClick, Left
        sleep 300

    }

    Send, {%keyA% Down}
    sleep 800
    Send, {%keyA% Up}
    sleep 100
    Send, {%keyW% Down}
    sleep 1760
    Send, {%keyW% Up}

    forcedRespawnPending := 0
    IniWrite, 0, %iniFilePath%, "ForcedRespawn", "forcedRespawnPending"
}

failCount := 0

; SC toggle
RunStrangeController() {
    global res
    global itemWebhook
    global selectedBiome
    global currentBiome
    tryCount := 0
    gosub, CheckBiome

    if (selectedBiome != "") {
        StringUpper, normalizedSelected, % StrReplace(selectedBiome, " ", "")
        StringUpper, normalizedCurrent, % StrReplace(currentBiome, " ", "")

        if (normalizedSelected = normalizedCurrent && currentBiome != "None") {
            return
        }
    }
    ; 1080p
    if (res = "1080p") {
        sleep 300
        MouseMove, 46, 520, 3
        sleep 300
        MouseClick, Left
        sleep 300
        MouseMove, 1279, 342, 3
        sleep 300
        MouseClick, Left
        sleep 300
        MouseMove, 1104, 368, 3
        sleep 300
        MouseClick, Left
        Clipboard := "Strange Controller"
        sleep 300
        Send, ^v
        sleep 300
        MouseMove, 848, 479, 3
        sleep 300
        MouseClick, Left
        sleep 300

        colorsFound := false
        Loop {
            PixelSearch, Px, Py, 488, 611, 610, 710, 0xff2312, 3, Fast RGB
            err1 := ErrorLevel
            PixelSearch, Px, Py, 560, 710, 700, 610, 0xffb176, 3, Fast RGB
            err2 := ErrorLevel
            if (err1 = 0 || err2 = 0) {
                colorsFound := true
                break
            } else {
                failCount++
                if (failCount >= 5) {
                    break
                }
                MouseMove, 1279, 342, 3
                sleep 300
                MouseClick, Left
                sleep 300
                MouseMove, 848, 479, 3
                sleep 300
                MouseClick, Left
                sleep 300
            }
        }
        if (colorsFound) {
            MouseMove, 682, 578, 3
            sleep 300
            MouseClick, Left
            sleep 300
        }
        MouseMove, 1413, 297, 3
        sleep 300
        MouseClick, Left
        sleep 300
    }
    ; 1440p
    else if (res = "1440p") {
        sleep 300
        MouseMove, 52, 693, 3
        sleep 300
        MouseClick, Left
        sleep 300
        MouseMove, 1704, 452, 3
        sleep 300
        MouseClick, Left
        sleep 300
        MouseMove, 1473, 489, 3
        sleep 300
        MouseClick, Left
        Clipboard := "Strange Controller"
        sleep 300
        Send, ^v
        sleep 300
        MouseMove, 1144, 643, 3
        sleep 300
        MouseClick, Left
        sleep 300

        colorsFound := false
        Loop {
            PixelSearch, Px, Py, 650, 815, 766, 958, 0xff2312, 3, Fast RGB
            err1 := ErrorLevel
            PixelSearch, Px, Py, 703, 958, 917, 813, 0xffb176, 3, Fast RGB
            err2 := ErrorLevel
            if (err1 = 0 || err2 = 0) {
                colorsFound := true
                break
            } else {
                failCount++
                if (failCount >= 5) {
                    break
                }
                sleep 300
                MouseMove, 1704, 452, 3
                sleep 300
                MouseClick, Left
                sleep 300
                MouseMove, 1473, 489, 3
                sleep 300
                MouseClick, Left
                sleep 150
                Clipboard := "Strange Controller"
                sleep 150
                Send, ^v
                sleep 300
                MouseMove, 1144, 643, 3
                sleep 300
                MouseClick, Left
                sleep 300
            }
        }
        if (colorsFound) {
            MouseMove, 920, 774, 3
            sleep 300
            MouseClick, Left
            sleep 300
        }
        MouseMove, 1896, 403, 3
        sleep 300
        MouseClick, Left
        sleep 300
    }
    ; 1366x768
    else if (res = "1366x768") {
        sleep 300
        MouseMove, 42, 376, 3
        sleep 300
        MouseClick, Left
        sleep 300
        MouseMove, 911, 242, 3
        sleep 300
        MouseClick, Left
        sleep 300
        MouseMove, 785, 262, 3
        sleep 300
        MouseClick, Left
        Clipboard := "Strange Controller"
        sleep 300
        Send, ^v
        sleep 300
        MouseMove, 616, 347, 3
        sleep 300
        MouseClick, Left
        sleep 300

        colorsFound := false
        Loop {
            PixelSearch, Px, Py, 348, 436, 433, 503, 0xff2312, 3, Fast RGB
            err1 := ErrorLevel
            PixelSearch, Px, Py, 392, 467, 539, 564, 0xf9ad73, 3, Fast RGB
            err2 := ErrorLevel
            if (err1 = 0 || err2 = 0) {
                colorsFound := true
                break
            } else {
                failCount++
                if (failCount >= 5) {
                    break
                }
                MouseMove, 911, 242, 3
                sleep 300
                MouseClick, Left
                sleep 300
                MouseMove, 616, 347, 3
                sleep 300
                MouseClick, Left
                sleep 300
            }
        }
        if (colorsFound) {
            MouseMove, 486, 413, 3
            sleep 300
            MouseClick, Left
            sleep 300
        }
        MouseMove, 1017, 214, 3
        sleep 300
        MouseClick, Left
        sleep 300
    }
    if (itemWebhook) {
        try SendWebhook(":joystick: Strange Controller was used.", "3225405")
    }
}

; BR Toggle
RunBiomeRandomizer() {
    global res
    global itemWebhook
    global selectedBiome
    global currentBiome
    tryCount := 0
    gosub, CheckBiome

    if (selectedBiome != "") {
        StringUpper, normalizedSelected, % StrReplace(selectedBiome, " ", "")
        StringUpper, normalizedCurrent, % StrReplace(currentBiome, " ", "")

        if (normalizedSelected = normalizedCurrent && currentBiome != "None") {
            return
        }
    }
    ; 1080p
    if (res = "1080p") {
        sleep 300
        MouseMove, 46, 520, 3
        sleep 300
        MouseClick, Left
        sleep 300
        MouseMove, 1279, 342, 3
        sleep 300
        MouseClick, Left
        sleep 300
        MouseMove, 1104, 368, 3
        sleep 300
        MouseClick, Left
        Clipboard := "Biome Randomizer"
        sleep 300
        Send, ^v
        sleep 300
        MouseMove, 848, 479, 3
        sleep 300
        MouseClick, Left
        sleep 300

        colorsFound := false
        Loop {
            PixelSearch, Px, Py, 488, 611, 622, 708, 0x5af8e2, 3, Fast RGB
            err1 := ErrorLevel
            PixelSearch, Px, Py, 622, 708, 759, 611, 0xf82212, 3, Fast RGB
            err2 := ErrorLevel
            if (err1 = 0 || err2 = 0) {
                colorsFound := true
                break
            } else {
                failCount++
                if (failCount >= 5) {
                    break
                }
                MouseMove, 1279, 342, 3
                sleep 300
                MouseClick, Left
                sleep 300
                MouseMove, 848, 479, 3
                sleep 300
                MouseClick, Left
                sleep 300
            }
        }
        if (colorsFound) {
            MouseMove, 682, 578, 3
            sleep 300
            MouseClick, Left
            sleep 300
        }
        MouseMove, 1413, 297, 3
        sleep 300
        MouseClick, Left
        sleep 300
    }
    ; 1440p
    else if (res = "1440p") {
        sleep 300
        MouseMove, 52, 693, 3
        sleep 300
        MouseClick, Left
        sleep 300
        MouseMove, 1704, 452, 3
        sleep 300
        MouseClick, Left
		sleep 300
        MouseMove, 1473, 489, 3
        sleep 300
        MouseClick, Left
        sleep 150
        Clipboard := "Biome Randomizer"
        sleep 150
        Send, ^v
        sleep 300
        MouseMove, 1144, 643, 3
        sleep 300
        MouseClick, Left
        sleep 300

        colorsFound := false
        Loop {
            PixelSearch, Px, Py, 650, 815, 831, 958, 0x5cffe8, 3, Fast RGB
            err1 := ErrorLevel
            PixelSearch, Px, Py, 831, 958, 1013, 815, 0xe42010, 3, Fast RGB
            err2 := ErrorLevel
            if (err1 = 0 || err2 = 0) {
                colorsFound := true
                break
            } else {
                failCount++
                if (failCount >= 5) {
                    break
                }
                MouseMove, 1704, 452, 3
                sleep 300
                MouseClick, Left
                sleep 300
                MouseMove, 1470, 490, 3
                sleep 300
                MouseClick, Left
                sleep 150
                Clipboard := "Biome Randomizer"
                sleep 150
                Send, ^v
                sleep 300
                MouseMove, 1144, 643, 3
                sleep 300
                MouseClick, Left
                sleep 300
            }
        }
        if (colorsFound) {
            MouseMove, 920, 774, 3
            sleep 300
            MouseClick, Left
            sleep 300
        }
        MouseMove, 1896, 403, 3
        sleep 300
        MouseClick, Left
        sleep 300
    }
    ; 1366x768
    else if (res = "1366x768") {
        sleep 300
        MouseMove, 42, 376, 3
        sleep 300
        MouseClick, Left
        sleep 300
        MouseMove, 911, 242, 3
        sleep 300
        MouseClick, Left
        sleep 300
        MouseMove, 785, 262, 3
        sleep 300
        MouseClick, Left
        Clipboard := "Biome Randomizer"
        sleep 300
        Send, ^v
        sleep 300
        MouseMove, 616, 347, 3
        sleep 300
        MouseClick, Left
        sleep 300

        colorsFound := false
        Loop {
            PixelSearch, Px, Py, 346, 435, 455, 495, 0x5cffe8, 3, Fast RGB
            err1 := ErrorLevel
            PixelSearch, Px, Py, 455, 495, 540, 435, 0xff2312, 3, Fast RGB
            err2 := ErrorLevel
            if (err1 = 0 || err2 = 0) {
                colorsFound := true
                break
            } else {
                failCount++
                if (failCount >= 5) {
                    break
                }
                MouseMove, 911, 242, 3
                sleep 300
                MouseClick, Left
                sleep 300
                MouseMove, 616, 347, 3
                sleep 300
                MouseClick, Left
                sleep 300
            }
        }
        if (colorsFound) {
            MouseMove, 486, 413, 3
            sleep 300
            MouseClick, Left
            sleep 300
        }
        MouseMove, 1017, 214, 3
        sleep 300
        MouseClick, Left
        sleep 300
    }
    if (itemWebhook) {
        try SendWebhook(":joystick: Biome Randomizer was used.", "3225405")
    }
}

UpdateGUI:
if (toggle) {
    GuiControl,, StatusText, Running
    GuiControl, +c0x00DD00, StatusText
    GuiControl,, ResStatusText, Active - %res%

    elapsed := A_TickCount - startTick
    hours := elapsed // 3600000
    minutes := (elapsed - hours * 3600000) // 60000
    seconds := (elapsed - hours * 3600000 - minutes * 60000) // 1000
    timeStr := Format("{:02d}:{:02d}:{:02d}", hours, minutes, seconds)
    GuiControl,, RuntimeText, %timeStr%
    GuiControl, +c0x00DD00, RuntimeText
    GuiControl,, CyclesText, %cycleCount%
    GuiControl, +c0x00DD00, CyclesText


} else {
    GuiControl,, StatusText, Stopped
    GuiControl, +c0xFF4444, StatusText
    GuiControl,, ResStatusText, Ready
}
return

ManualGUIUpdate() {
    global toggle, res, startTick, cycleCount
    if (toggle) {
        GuiControl,, StatusText, Running
        GuiControl, +c0x00DD00, StatusText
        GuiControl,, ResStatusText, Active - %res%

        elapsed := A_TickCount - startTick
        hours := elapsed // 3600000
        minutes := (elapsed - hours * 3600000) // 60000
        seconds := (elapsed - hours * 3600000 - minutes * 60000) // 1000
        timeStr := Format("{:02d}:{:02d}:{:02d}", hours, minutes, seconds)
        GuiControl,, RuntimeText, %timeStr%
        GuiControl, +c0x00DD00, RuntimeText
        GuiControl,, CyclesText, %cycleCount%
        GuiControl, +c0x00DD00, CyclesText


    } else {
        GuiControl,, StatusText, Stopped
        GuiControl, +c0xFF4444, StatusText
        GuiControl,, ResStatusText, Ready
    }
}

F1::
if (!res) {
    res := "1080p"
}
if (!toggle) {
    Gui, Submit, nohide
    if (MaxLoopInput > 0) {
        maxLoopCount := MaxLoopInput
    }
    if (FishingLoopInput > 0) {
        fishingLoopCount := FishingLoopInput
    }
    toggle := true
    if (hasBiomesPlugin) {
    Run, "%A_ScriptDir%\plugins\biomes.ahk"
    biomeDetectionRunning := true
    }
    strangeControllerLastRun := 0
    biomeRandomizerLastRun := 0
    if (startTick = "") {
        startTick := A_TickCount
    }
    if (cycleCount = "") {
        cycleCount := 0
    }
    strangeControllerLastRun := 0
    biomeRandomizerLastRun := 0
    IniWrite, %res%, %iniFilePath%, "Macro", "resolution
    IniWrite, %maxLoopCount%, %iniFilePath%, "Macro", "maxLoopCount"
    IniWrite, %fishingLoopCount%, %iniFilePath%, "Macro", "fishingLoopCount"

    WinActivate, ahk_exe RobloxPlayerBeta.exe
    ManualGUIUpdate()
    SetTimer, UpdateGUI, 1000
    SetTimer, ForcedRespawnCheckTimer, 1000
    if (res = "1080p") {
        SetTimer, DoMouseMove, 100
    } else if (res = "1440p") {
    SetTimer, DoMouseMove2, 100
    } else if (res = "1366x768") {
        SetTimer, DoMouseMove3, 100
    }
    try SendWebhook(":green_circle: Macro Started!", "7909721")
}
Return

F2::
if (toggle) {
    if (biomeDetectionRunning) {
        DetectHiddenWindows, On
        SetTitleMatchMode, 2

        target := "biomes.ahk"
        WinGet, id, ID, %target% ahk_class AutoHotkey
        if (id) {
            WinClose, ahk_id %id%
        }
        biomeDetectionRunning := false
    }
    toggle := false
    firstLoop := true
    SetTimer, DoMouseMove, Off
    SetTimer, DoMouseMove2, Off
    SetTimer, DoMouseMove3, Off
    SetTimer, UpdateGUI, Off
    SetTimer, ForcedRespawnCheckTimer, Off
    GuiControl,, StatusText, Stopped
    GuiControl, +c0xFF4444, StatusText
    GuiControl,, ResStatusText, Ready
    ToolTip
    forcedRespawnPending := 0
    IniWrite, 0, %iniFilePath%, "ForcedRespawn", "forcedRespawnPending"
    try SendWebhook(":yellow_circle: Macro Paused", "16632664")
}
Return

F3::

Send, {w up}
Send, {a up}
Send, {s up}
Send, {d up}
Send, {space up}
Send, {e up}
Send, {esc up}
Send, {r up}

if (biomeDetectionRunning) {
    DetectHiddenWindows, On
    SetTitleMatchMode, 2

    target := "biomes.ahk"
    WinGet, id, ID, %target% ahk_class AutoHotkey
    if (id) {
        WinClose, ahk_id %id%
    }
    biomeDetectionRunning := false
}
SetTimer, ForcedRespawnCheckTimer, Off
forcedRespawnPending := 0
IniWrite, 0, %iniFilePath%, "ForcedRespawn", "forcedRespawnPending"
try SendWebhook(":red_circle: Macro Stopped.", "14495300")
ExitApp

;1080p
DoMouseMove:
if (toggle) {

    global pathingMode
    global privateServerLink
    global globalFailsafeTimer
    global azertyPathing
    global autoUnequip
    global code
    global strangeController
    global biomeRandomizer
    global strangeControllerTime
    global biomeRandomizerTime
    global strangeControllerInterval
    global biomeRandomizerInterval
    global strangeControllerLastRun
    global biomeRandomizerLastRun
    global startTick
    global failsafeWebhook
    global pathingWebhook
    loopCount := 0
    keyW := azertyPathing ? "z" : "w"
    keyA := azertyPathing ? "q" : "a"
    restartPathing := false
    Loop {
        if (!toggle) {
            break
        }

        RunForcedRespawnCheck_1080p()

        ; SC Toggle
        if (strangeController) {
            elapsed := A_TickCount - startTick
            if (strangeControllerLastRun = 0 && elapsed >= strangeControllerTime) {
                RunStrangeController()
                strangeControllerLastRun := elapsed
            } else if (strangeControllerLastRun > 0 && (elapsed - strangeControllerLastRun) >= strangeControllerInterval) {
                RunStrangeController()
                strangeControllerLastRun := elapsed
            }
        }

        ; BR Toggle
        if (biomeRandomizer) {
            elapsed := A_TickCount - startTick
            if (biomeRandomizerLastRun = 0 && elapsed >= biomeRandomizerTime) {
                RunBiomeRandomizer()
                biomeRandomizerLastRun := elapsed
            } else if (biomeRandomizerLastRun > 0 && (elapsed - biomeRandomizerLastRun) >= biomeRandomizerInterval) {
                RunBiomeRandomizer()
                biomeRandomizerLastRun := elapsed
            }
        }

        ; Biome Selector Toggle
        if (biomeSelector) {
            elapsed := A_TickCount - startTick
            if (biomeSelectorLastRun = 0 && elapsed >= biomeSelectorTime) {
                RunBiomeSelector()
                biomeSelectorLastRun := elapsed
            } else if (biomeSelectorLastRun > 0 && (elapsed - biomeSelectorLastRun) >= biomeSelectorInterval) {
                RunBiomeSelector()
                biomeSelectorLastRun := elapsed
            }
        }

        ; Auto-Sell Pathing
        loopCount++
        if (loopCount > maxLoopCount || restartPathing) {
            restartPathing := false

            if (pathingWebhook) {
                try SendWebhook(":moneybag: Starting Auto-Sell Pathing...", "16636040")
            }

            if (autoUnequip) {
            sleep 100
            MouseMove, 45, 412, 3
            sleep 300
            Click, Left
            sleep 300
            MouseMove, 830, 441, 3
            sleep 300
            Loop, 100
                {
                Click, WheelUp
                sleep 0
            }
            sleep 300
            Click, Left
            sleep 300
            MouseMove, 634, 638, 3
            sleep 300
            Click, Left
            sleep 1200
            Click, Left
            sleep 300
            MouseMove, 1425, 303, 3
            sleep 300
            Click, Left
            sleep 300
        }

        Send, {Esc}
        Sleep, 650
        Send, R
        Sleep, 650
        Send, {Enter}
        sleep 2600
        MouseMove, 47, 467, 3
        sleep 220
        Click, Left
        sleep 220
        MouseMove, 382, 126, 3
        sleep 220
        Click, Left
        sleep 220
        ; Daily Reward Failsafe
        Loop 3 {
        PixelSearch, px, py, 920, 658, 999, 679, 0x7bff8e, 3, Fast RGB
        if (ErrorLevel != 1) {
            MouseMove, 960, 670, 3
            sleep 200
            MouseClick, Left
            sleep 200
            MouseMove, 1417, 395, 3
            sleep 200
            MouseClick, Left
            sleep 200
        }
        Else
        {
            Break
        }
        }
        Loop, 80
            {
            Click, WheelUp
            sleep 25
        }
        sleep 500
        Loop, 45
            {
            Click, WheelDown
            sleep 25
        }
        sleep 300

        if (pathingMode = "Non Vip Pathing") {
            ; Non VIP Pathing
            Send, {%keyW% Down}
            Send, {%keyA% Down}
            sleep 5190
            Send, {%keyW% Up}
            sleep 800
            Send {%keyA% Up}
            sleep 200
            Send {%keyW% Down}
            sleep 550
            Send {%keyW% Up}
            sleep 300
            Send {d Down}
            sleep 240
            Send {d Up}
            sleep 150
            Send {%keyW% Down}
            sleep 1450
            Send {%keyW% Up}
            sleep 300
            Send {s Down}
            sleep 300
            Send {s Up}
            sleep 300
            Send {Space Down}
            sleep 25
            Send {%keyW% Down}
            sleep 1100
            Send {Space Up}
            sleep 520
            Send {%keyW% Up}
            sleep 300
            Send {e Down}
            sleep 300
            Send {e Up}
            sleep 300
            MouseMove, 956, 803, 3
            sleep 50
            MouseClick, Left
            sleep 50
            MouseClick, Left
            sleep 200
            MouseMove, 956, 938, 3
            sleep 200
            MouseClick, Left
            sleep 800
            loopCount := 0

            while (loopCount < fishingLoopCount) {
                MouseMove, 828, 404, 3
                sleep 200
                MouseClick, Left
                sleep 200
                if (sellAllToggle) {
                    MouseMove, 680, 804, 3
                } else {
                    MouseMove, 512, 804, 3
                }
                sleep 200
                MouseClick, Left
                sleep 300
                MouseMove, 801, 626, 3
                sleep 200
                MouseClick, Left
                sleep 1000
                loopCount++
            }

            MouseMove, 1458, 266, 3
            sleep 200
            MouseClick, Left
            sleep 200
            Send, {%keyA% Down}
            sleep 1500
            Send, {%keyA% Up}
            sleep 94
            Send, {%keyW% Down}
            sleep 2750
            Send, {%keyA% Down}
            sleep 1063
            Send, {%keyA% Up}
            sleep 375
            Send, {%keyW% Up}
            loopCount := 0
        } else if (pathingMode = "Vip Pathing") {
            ; VIP Pathing
            Send, {%keyW% Down}
            Send, {%keyA% Down}
            sleep 4150
            Send, {%keyW% Up}
            sleep 600
            Send {%keyA% Up}
            sleep 200
            Send {%keyW% Down}
            sleep 400
            Send {%keyW% Up}
            sleep 300
            Send {d Down}
            sleep 180
            Send {d Up}
            sleep 150
            Send {%keyW% Down}
            sleep 1100
            Send {%keyW% Up}
            sleep 300
            Send {s Down}
            sleep 300
            Send {s Up}
            sleep 300
            Send {Space Down}
            sleep 25
            Send {%keyW% Down}
            sleep 1200
            Send {Space Up}
            sleep 200
            Send {%keyW% Up}
            sleep 300
            Send {e Down}
            sleep 300
            Send {e Up}
            sleep 300
            MouseMove, 956, 803, 3
            sleep 50
            MouseClick, Left
            sleep 50
            MouseClick, Left
            sleep 200
            MouseMove, 956, 938, 3
            sleep 200
            MouseClick, Left
            sleep 800
            loopCount := 0

            while (loopCount < fishingLoopCount) {
                MouseMove, 828, 404, 3
                sleep 200
                MouseClick, Left
                sleep 200
                if (sellAllToggle) {
                    MouseMove, 680, 804, 3
                } else {
                    MouseMove, 512, 804, 3
                }
                sleep 200
                MouseClick, Left
                sleep 300
                MouseMove, 801, 626, 3
                sleep 200
                MouseClick, Left
                sleep 1000
                loopCount++
            }

            MouseMove, 1458, 266, 3
            sleep 200
            MouseClick, Left
            sleep 200
            Send, {%keyA% Down}
            sleep 1200
            Send, {%keyA% Up}
            sleep 75
            Send, {%keyW% Down}
            sleep 2200
            Send, {%keyA% Down}
            sleep 850
            Send, {%keyA% Up}
            sleep 300
            Send, {%keyW% Up}
            loopCount := 0
        } else if (pathingMode = "Abyssal Pathing") {
            ; Abyssal Pathing
            MouseMove, 30, 406, 3
            sleep 200
            MouseClick, Left
            sleep 200
            MouseMove, 947, 335, 3
            sleep 200
            MouseClick, Left
            sleep 100
            MouseMove, 1102, 367, 3
            sleep 100
            MouseClick, Left
            sleep 100
            ClipBoard := "Abyssal Hunter"
            sleep 100
            Send, ^v
            sleep 200
            MouseMove, 819, 434, 3
            sleep 200
            Loop, 100
                {
                Click, WheelUp
                sleep 0
            }
            sleep 200
            MouseClick, Left
            sleep 200

            ErrorLevel := 0
            PixelSearch, px, py, 576, 626, 666, 645, 0xfc7f98, 3, Fast RGB
            if (ErrorLevel != 0) {
                MouseMove, 623, 634, 3
                sleep 200
                MouseClick, Left
            }

            sleep 200
            MouseMove, 1412, 296, 3
            sleep 200
            MouseClick, Left
            sleep 200

            Send, {%keyW% Down}
            sleep 500
            Send, {%keyA% Down}
            sleep 2650
            Send, {%keyW% Up}
            sleep 600
            Send {%keyA% Up}
            sleep 200
            Send {%keyW% Down}
            sleep 500
            Send {%keyW% Up}
            sleep 200
            Send {s Down}
            sleep 120
            Send {s Up}
            sleep 100
            Send {d Down}
            sleep 280
            Send {d Up}
            sleep 200
            Send {%keyA% Down}
            sleep 50
            Send {Space Down}
            sleep 730
            Send {Space Up}
            sleep 200
            Send {%keyA% Up}
            sleep 100
            Send {%keyW% Down}
            sleep 810
            Send {%keyW% Up}
            sleep 150
            Send {space Down}
            sleep 15
            Send {d Down}
            sleep 150
            Send {space Up}
            sleep 580
            Send {d Up}
            sleep 100
            Send {e Down}
            sleep 300
            Send {e Up}
            sleep 300

            MouseMove, 981, 805, 3
            sleep 50
            MouseClick, Left
            sleep 50
            MouseClick, Left
            sleep 200
            MouseMove, 967, 948, 3
            sleep 200
            MouseClick, Left
            sleep 800
            loopCount := 0

            while (loopCount < fishingLoopCount) {
                MouseMove, 828, 404, 3
                sleep 200
                MouseClick, Left
                sleep 200
                if (sellAllToggle) {
                    MouseMove, 680, 804, 3
                } else {
                    MouseMove, 512, 804, 3
                }
                sleep 200
                MouseClick, Left
                sleep 300
                MouseMove, 801, 626, 3
                sleep 200
                MouseClick, Left
                sleep 1000
                loopCount++
            }

            MouseMove, 1469, 271, 3
            sleep 200
            MouseClick, Left
            sleep 200
            Send, {%keyA% Down}
            sleep 800
            Send, {%keyA% Up}
            sleep 50
            Send, {%keyW% Down}
            sleep 1467
            Send, {%keyA% Down}
            sleep 567
            Send, {%keyA% Up}
            sleep 100
            Send, {%keyW% Up}
            loopCount := 0
        }
    }

        ; Auto Craft
        if (forcedRespawnPending) {
            if (pathingMode = "Non Vip Pathing") {
                RunForcedRespawnAction_NonVIP()
            } else if (pathingMode = "Abyssal Pathing") {
                RunForcedRespawnAction_Abyssal()
            } else {
                RunForcedRespawnAction()
            }
        }

        MouseMove, 862, 843, 3
        Sleep 300
        MouseClick, Left
        sleep 300
        barColor := 0
        otherBarColor := 0

        ; Check for white pixel
        startWhitePixelSearch := A_TickCount
        if (globalFailsafeTimer = 0) {
        globalFailsafeTimer := A_TickCount
        }
        fishingFailsafeRan := false
        Loop {
        PixelGetColor, color, 1176, 836, RGB
        if (color = 0xFFFFFF) {
        MouseMove, 950, 880, 3
        ; Get randomized bar color
        Sleep 50
        PixelGetColor, barColor, 955, 767, RGB
        SetTimer, DoMouseMove, Off
        globalFailsafeTimer := 0
        break
        }

        ; Fishing Failsafe
        if (A_TickCount - startWhitePixelSearch > (fishingFailsafeTime * 1000) && !fishingFailsafeRan) {
        MouseMove, 1268, 941, 3
        sleep 300
        MouseClick, Left
        sleep 300
        MouseMove, 1167, 476, 3
        sleep 300
        MouseClick, Left
        sleep 300
        MouseMove, 1113, 342, 3
        sleep 300
        MouseClick, left
        sleep 300
        MouseMove, 851, 832, 3
        sleep 300
        MouseClick, Left
        fishingFailsafeRan := true
        if (failsafeWebhook) {
            try SendWebhook(":grey_question: Fishing failsafe was triggered.", "13424349")
        }
        }
        ; Pathing Failsafe
        if (A_TickCount - startWhitePixelSearch > (pathingFailsafeTime * 1000)) {
        restartPathing := true
        if (failsafeWebhook) {
            try SendWebhook(":feet: Pathing failsafe was triggered.", "6693139")
        }
        break
        }
        if (!toggle) {
        Return
        }
        }


        ; PixelSearch loop
        startTime := A_TickCount
        Loop {
        if (!toggle)
        break
        if (A_TickCount - startTime > 9000)
        break

        ; Advanced detection
        if (advancedFishingDetection) {
            ErrorLevel := 0
            PixelSearch, leftX, leftY, 757, 767, 1161, 767, barColor, 5, Fast RGB
            if (ErrorLevel = 0) {
                rightX := leftX
                Loop {
                    testX := rightX + 1
                    if (testX > 1161)
                        break
                    PixelGetColor, testColor, %testX%, 767, RGB
                    if (Abs((testColor & 0xFF) - (barColor & 0xFF)) <= 10 && Abs(((testColor >> 8) & 0xFF) - ((barColor >> 8) & 0xFF)) <= 10 && Abs(((testColor >> 16) & 0xFF) - ((barColor >> 16) & 0xFF)) <= 10) {
                        rightX := testX
                    } else {
                        break
                    }
                }
                barWidth := rightX - leftX
                if (barWidth < advancedFishingThreshold) {
                    MouseClick, left
                    sleep 25
                }
            } else {
                MouseClick, left
            }
            sleep 10
        } else {
            ; Normal detection
            ErrorLevel := 0
            PixelSearch, FoundX, FoundY, 757, 762, 1161, 782, barColor, 5, Fast RGB
            if (ErrorLevel = 0) {
            } else {
                MouseClick, left
            }
        }
        }
        sleep 300
        MouseMove, 1113, 342, 3
        Sleep 700
        MouseClick, Left
        sleep 300
        cycleCount++
    }
}
Return

;1440p
DoMouseMove2:
if (toggle) {

    global pathingMode
    global privateServerLink
    global globalFailsafeTimer
    global azertyPathing
    global autoUnequip
    global code
    global strangeController
    global biomeRandomizer
    global strangeControllerTime
    global biomeRandomizerTime
    global strangeControllerInterval
    global biomeRandomizerInterval
    global strangeControllerLastRun
    global biomeRandomizerLastRun
    global startTick
    global failsafeWebhook
    global pathingWebhook
    loopCount := 0
    keyW := azertyPathing ? "z" : "w"
    keyA := azertyPathing ? "q" : "a"
    restartPathing := false
    Loop {
        if (!toggle) {
            break
        }

        RunForcedRespawnCheck()

        ; SC Toggle
        if (strangeController) {
            elapsed := A_TickCount - startTick
            if (strangeControllerLastRun = 0 && elapsed >= strangeControllerTime) {
                RunStrangeController()
                strangeControllerLastRun := elapsed
            } else if (strangeControllerLastRun > 0 && (elapsed - strangeControllerLastRun) >= strangeControllerInterval) {
                RunStrangeController()
                strangeControllerLastRun := elapsed
            }
        }

        ; BR Toggle
        if (biomeRandomizer) {
            elapsed := A_TickCount - startTick
            if (biomeRandomizerLastRun = 0 && elapsed >= biomeRandomizerTime) {
                RunBiomeRandomizer()
                biomeRandomizerLastRun := elapsed
            } else if (biomeRandomizerLastRun > 0 && (elapsed - biomeRandomizerLastRun) >= biomeRandomizerInterval) {
                RunBiomeRandomizer()
                biomeRandomizerLastRun := elapsed
            }
        }

        ; Biome Selector Toggle
        if (biomeSelector) {
            elapsed := A_TickCount - startTick
            if (biomeSelectorLastRun = 0 && elapsed >= biomeSelectorTime) {
                RunBiomeSelector()
                biomeSelectorLastRun := elapsed
            } else if (biomeSelectorLastRun > 0 && (elapsed - biomeSelectorLastRun) >= biomeSelectorInterval) {
                RunBiomeSelector()
                biomeSelectorLastRun := elapsed
            }
        }

        ; Auto-Sell Pathing
        loopCount++
        if (loopCount > maxLoopCount || restartPathing) {
            restartPathing := false

            if (pathingWebhook) {
                try SendWebhook(":moneybag: Starting Auto-Sell Pathing...", "16636040")
            }

            if (autoUnequip) {
            MouseMove, 41, 538, 3
            sleep 300
            Click, Left
            sleep 300
            MouseMove, 1089, 575, 3
            sleep 300
            Loop, 100
                {
                Click, WheelUp
                sleep 0
            }
            sleep 300
            Click, Left
            sleep 300
            MouseMove, 835, 845, 3
            sleep 300
            Click, Left
            sleep 1200
            Click, Left
            sleep 300
            MouseMove, 1882, 395, 3
            sleep 300
            Click, Left
            sleep 300
        }

        sleep 500
        Send, {Esc}
        sleep 650
        Send, {r}
        sleep 650
        Send, {Enter}
        sleep 2600
        MouseMove, 52, 621, 3
        sleep 220
        Click, Left
        sleep 220
        MouseMove, 525, 158, 3
        sleep 220
        Click, Left
        sleep 220
        ; Daily Reward Failsafe
        Loop 3 {
        PixelSearch, px, py, 1228, 879, 1331, 904, 0x7ffd90, 3, Fast RGB
        if (ErrorLevel != 1) {
            MouseMove, 1280, 895, 3
            sleep 200
            MouseClick, Left
            sleep 200
            MouseMove, 1890, 527, 3
            sleep 200
            MouseClick, Left
            sleep 200
        }
        Else
        {
            Break
        }
        }

		Loop, 80
            {
            Click, WheelUp
            sleep 25
        }
		sleep 500
		Loop, 35
            {
            Click, WheelDown
            sleep 25
        }
		sleep 300

        if (pathingMode = "Non Vip Pathing") {
            ; Non VIP Pathing
            Send, {%keyW% Down}
            Send, {%keyA% Down}
            sleep 5190
            Send, {%keyW% Up}
            sleep 800
            Send {%keyA% Up}
            sleep 200
            Send {%keyW% Down}
            sleep 550
            Send {%keyW% Up}
            sleep 300
            Send {d Down}
            sleep 240
            Send {d Up}
            sleep 150
            Send {%keyW% Down}
            sleep 1450
            Send {%keyW% Up}
            sleep 300
            Send {s Down}
            sleep 300
            Send {s Up}
            sleep 300
            Send {Space Down}
            sleep 25
            Send {%keyW% Down}
            sleep 1100
            Send {Space Up}
            sleep 520
            Send {%keyW% Up}
            sleep 300
            Send {e Down}
            sleep 300
            Send {e Up}
            sleep 300
            MouseMove, 1308, 1073, 3
            sleep 50
            MouseClick, Left
            sleep 50
            MouseClick, Left
            sleep 200
            MouseMove, 1289, 1264, 3
            sleep 200
            MouseClick, Left
            sleep 800
            loopCount := 0

            while (loopCount < fishingLoopCount) {
                MouseMove, 1117, 550, 3
                sleep 200
                MouseClick, Left
                sleep 200
                if (sellAllToggle) {
                    MouseMove, 904, 1080, 3
                } else {
                    MouseMove, 700, 1078, 3
                }
                sleep 200
                MouseClick, Left
                sleep 300
                MouseMove, 1002, 831, 3
                sleep 200
                MouseClick, Left
                sleep 1000
                loopCount++
            }

            MouseMove, 1958, 361, 3
            sleep 200
            MouseClick, Left
            sleep 200
            Send, {%keyA% Down}
            sleep 1500
            Send, {%keyA% Up}
            sleep 94
            Send, {%keyW% Down}
            sleep 2750
            Send, {%keyA% Down}
            sleep 1063
            Send, {%keyA% Up}
            sleep 375
            Send, {%keyW% Up}
            loopCount := 0
        } else if (pathingMode = "Vip Pathing") {
            ; VIP Pathing
            Send, {%keyW% Down}
            Send, {%keyA% Down}
            sleep 4150
            Send, {%keyW% Up}
            sleep 600
            Send {%keyA% Up}
            sleep 200
            Send {%keyW% Down}
            sleep 400
            Send {%keyW% Up}
            sleep 300
            Send {d Down}
            sleep 180
            Send {d Up}
            sleep 150
            Send {%keyW% Down}
            sleep 1100
            Send {%keyW% Up}
            sleep 300
            Send {s Down}
            sleep 300
            Send {s Up}
            sleep 300
            Send {Space Down}
            sleep 25
            Send {%keyW% Down}
            sleep 1200
            Send {Space Up}
            sleep 200
            Send {%keyW% Up}
            sleep 300
            Send {e Down}
            sleep 300
            Send {e Up}
            sleep 300
            MouseMove, 1308, 1073, 3
            sleep 50
            MouseClick, Left
            sleep 50
            MouseClick, Left
            sleep 200
            MouseMove, 1289, 1264, 3
            sleep 200
            MouseClick, Left
            sleep 800
            loopCount := 0

            while (loopCount < fishingLoopCount) {
                MouseMove, 1117, 550, 3
                sleep 200
                MouseClick, Left
                sleep 200
                if (sellAllToggle) {
                    MouseMove, 904, 1080, 3
                } else {
                    MouseMove, 700, 1078, 3
                }
                sleep 200
                MouseClick, Left
                sleep 300
                MouseMove, 1002, 831, 3
                sleep 200
                MouseClick, Left
                sleep 1000
                loopCount++
            }

            MouseMove, 1958, 361, 3
            sleep 200
            MouseClick, Left
            sleep 200
            Send, {%keyA% Down}
            sleep 1200
            Send, {%keyA% Up}
            sleep 75
            Send, {%keyW% Down}
            sleep 2200
            Send, {%keyA% Down}
            sleep 850
            Send, {%keyA% Up}
            sleep 300
            Send, {%keyW% Up}
            loopCount := 0
        } else if (pathingMode = "Abyssal Pathing") {
            ; Abyssal Pathing
            MouseMove, 40, 541, 3
            sleep 200
            MouseClick, Left
            sleep 200
            MouseMove, 1262, 447, 3
            sleep 200
            MouseClick, Left
            sleep 100
            MouseMove, 1469, 489, 3
            sleep 100
            MouseClick, Left
            sleep 100
            ClipBoard := "Abyssal Hunter"
            sleep 100
            Send, ^v
            sleep 200
            MouseMove, 1092, 579, 3
            sleep 200
            Loop, 100
                {
                Click, WheelUp
                sleep 0
            }
            sleep 200
            MouseClick, Left
            sleep 200

            ErrorLevel := 0
            PixelSearch, px, py, 768, 835, 888, 860, 0xfc7f98, 3, Fast RGB
            if (ErrorLevel != 0) {
                MouseMove, 830, 845, 3
                sleep 200
                MouseClick, Left
            }

            sleep 200
            MouseMove, 1883, 395, 3
            sleep 200
            MouseClick, Left
            sleep 200

            Send, {%keyW% Down}
            sleep 500
            Send, {%keyA% Down}
            sleep 2650
            Send, {%keyW% Up}
            sleep 600
            Send {%keyA% Up}
            sleep 200
            Send {%keyW% Down}
            sleep 500
            Send {%keyW% Up}
            sleep 200
            Send {s Down}
            sleep 120
            Send {s Up}
            sleep 100
            Send {d Down}
            sleep 280
            Send {d Up}
            sleep 200
            Send {%keyA% Down}
            sleep 50
            Send {Space Down}
            sleep 730
            Send {Space Up}
            sleep 200
            Send {%keyA% Up}
            sleep 100
            Send {%keyW% Down}
            sleep 810
            Send {%keyW% Up}
            sleep 150
            Send {space Down}
            sleep 15
            Send {d Down}
            sleep 150
            Send {space Up}
            sleep 580
            Send {d Up}
            sleep 100
            Send {e Down}
            sleep 300
            Send {e Up}
            sleep 300

            MouseMove, 1308, 1073, 3
            sleep 50
            MouseClick, Left
            sleep 50
            MouseClick, Left
            sleep 200
            MouseMove, 1289, 1264, 3
            sleep 200
            MouseClick, Left
            sleep 800
            loopCount := 0

            while (loopCount < fishingLoopCount) {
                MouseMove, 1117, 550, 3
                sleep 200
                MouseClick, Left
                sleep 200
                if (sellAllToggle) {
                    MouseMove, 904, 1080, 3
                } else {
                    MouseMove, 700, 1078, 3
                }
                sleep 200
                MouseClick, Left
                sleep 300
                MouseMove, 1002, 831, 3
                sleep 200
                MouseClick, Left
                sleep 1000
                loopCount++
            }

            MouseMove, 1958, 361, 3
            sleep 200
            MouseClick, Left
            sleep 200
            Send, {%keyA% Down}
            sleep 800
            Send, {%keyA% Up}
            sleep 50
            Send, {%keyW% Down}
            sleep 1467
            Send, {%keyA% Down}
            sleep 567
            Send, {%keyA% Up}
            sleep 100
            Send, {%keyW% Up}
            loopCount := 0
        }
    }
        ; Auto Craft
        if (forcedRespawnPending) {
            if (pathingMode = "Non Vip Pathing") {
                RunForcedRespawnAction_NonVIP()
            } else if (pathingMode = "Abyssal Pathing") {
                RunForcedRespawnAction_Abyssal()
            } else {
                RunForcedRespawnAction()
            }
        }

        MouseMove, 1161, 1124, 3
        Sleep 30
        MouseClick, Left
        sleep 300
        barColor := 0
        otherBarColor := 0

        ; Check for white pixel
        startWhitePixelSearch := A_TickCount
        if (globalFailsafeTimer = 0) {
        globalFailsafeTimer := A_TickCount
        }
        fishingFailsafeRan := false
        Loop {
        PixelGetColor, color, 1536, 1119, RGB
        if (color = 0xFFFFFF) {
        MouseMove, 1263, 1177, 3
        ; Get randomized bar color
        Sleep 50
        PixelGetColor, barColor, 1261, 1033, RGB
        SetTimer, DoMouseMove2, Off
        globalFailsafeTimer := 0
        break
        }

        ; Fishing Failsafe
        if (A_TickCount - startWhitePixelSearch > (fishingFailsafeTime * 1000) && !fishingFailsafeRan) {
        MouseMove, 1690, 1224, 3
        sleep 300
        MouseClick, Left
        sleep 300
        MouseMove, 1523, 649, 3
        sleep 300
        MouseClick, Left
        sleep 300
        MouseMove, 1457, 491, 3
        sleep 300
        MouseClick, left
        sleep 300
        MouseMove, 1163, 1126, 3
        sleep 300
        MouseClick, Left
        fishingFailsafeRan := true
        if (failsafeWebhook) {
            try SendWebhook(":grey_question: Fishing failsafe was triggered.", "13424349")
        }
        }

        ; Pathing Failsafe
        if (A_TickCount - startWhitePixelSearch > (pathingFailsafeTime * 1000)) {
        restartPathing := true
        if (failsafeWebhook) {
            try SendWebhook(":feet: Pathing failsafe was triggered.", "6693139")
        }
        break
        }

        if (!toggle) {
        Return
        }
        }


        ; PixelSearch loop
        startTime := A_TickCount
        Loop {
        if (!toggle)
        break
        if (A_TickCount - startTime > 9000)
        break

        ; Advanced detection
        if (advancedFishingDetection) {
            ErrorLevel := 0
            PixelSearch, leftX, leftY, 1043, 1033, 1519, 1033, barColor, 5, Fast RGB
            if (ErrorLevel = 0) {
                rightX := leftX
                Loop {
                    testX := rightX + 1
                    if (testX > 1519)
                        break
                    PixelGetColor, testColor, %testX%, 1033, RGB
                    if (Abs((testColor & 0xFF) - (barColor & 0xFF)) <= 10 && Abs(((testColor >> 8) & 0xFF) - ((barColor >> 8) & 0xFF)) <= 10 && Abs(((testColor >> 16) & 0xFF) - ((barColor >> 16) & 0xFF)) <= 10) {
                        rightX := testX
                    } else {
                        break
                    }
                }
                barWidth := rightX - leftX
                if (barWidth < advancedFishingThreshold) {
                    MouseClick, left
                    sleep 25
                }
            } else {
                MouseClick, left
            }
        } else {
            ; Normal detection
            ErrorLevel := 0
            PixelSearch, FoundX, FoundY, 1043, 1033, 1519, 1058, barColor, 5, Fast RGB
            if (ErrorLevel = 0) {
            } else {
                MouseClick, left
            }
        }
        }
        sleep 300
        MouseMove, 1457, 491, 3
        sleep 700
        MouseClick, Left
        sleep 300
        cycleCount++
    }
}
Return

;786p
DoMouseMove3:
if (toggle) {

    global pathingMode
    global privateServerLink
    global globalFailsafeTimer
    global azertyPathing
    global autoUnequip
    global code
    global strangeController
    global biomeRandomizer
    global strangeControllerTime
    global biomeRandomizerTime
    global strangeControllerInterval
    global biomeRandomizerInterval
    global strangeControllerLastRun
    global biomeRandomizerLastRun
    global startTick
    global failsafeWebhook
    global pathingWebhook
    loopCount := 0
    keyW := azertyPathing ? "z" : "w"
    keyA := azertyPathing ? "q" : "a"
    restartPathing := false
    Loop {
        if (!toggle) {
            break
        }

        RunForcedRespawnCheck_768p()

        ; SC Toggle
        if (strangeController) {
            elapsed := A_TickCount - startTick
            if (strangeControllerLastRun = 0 && elapsed >= strangeControllerTime) {
                RunStrangeController()
                strangeControllerLastRun := elapsed
            } else if (strangeControllerLastRun > 0 && (elapsed - strangeControllerLastRun) >= strangeControllerInterval) {
                RunStrangeController()
                strangeControllerLastRun := elapsed
            }
        }

        ; BR Toggle
        if (biomeRandomizer) {
            elapsed := A_TickCount - startTick
            if (biomeRandomizerLastRun = 0 && elapsed >= biomeRandomizerTime) {
                RunBiomeRandomizer()
                biomeRandomizerLastRun := elapsed
            } else if (biomeRandomizerLastRun > 0 && (elapsed - biomeRandomizerLastRun) >= biomeRandomizerInterval) {
                RunBiomeRandomizer()
                biomeRandomizerLastRun := elapsed
            }
        }

        ; Biome Selector Toggle
        if (biomeSelector) {
            elapsed := A_TickCount - startTick
            if (biomeSelectorLastRun = 0 && elapsed >= biomeSelectorTime) {
                RunBiomeSelector()
                biomeSelectorLastRun := elapsed
            } else if (biomeSelectorLastRun > 0 && (elapsed - biomeSelectorLastRun) >= biomeSelectorInterval) {
                RunBiomeSelector()
                biomeSelectorLastRun := elapsed
            }
        }


        ; Auto-Sell Pathing
        loopCount++
        if (loopCount > maxLoopCount || restartPathing) {
            restartPathing := false

            if (pathingWebhook) {
                try SendWebhook(":moneybag: Starting Auto-Sell Pathing...", "16636040")
            }

            if (autoUnequip) {
            MouseMove, 38, 292, 3
            sleep 300
            Click, Left
            sleep 300
            MouseMove, 594, 314, 3
            sleep 300
            Loop, 100
                {
                Click, WheelUp
                sleep 0
            }
            sleep 300
            Click, Left
            sleep 300
            MouseMove, 458, 457, 3
            sleep 300
            Click, Left
            sleep 1200
            Click, Left
            sleep 300
            MouseMove, 1016, 218, 3
            sleep 300
            Click, Left
            sleep 300
        }

        Send, {Esc}
        Sleep, 650
        Send, R
        Sleep, 650
        Send, {Enter}
        sleep 2600
        MouseMove, 26, 325, 3
        sleep 220
        Click, Left
        sleep 220
        MouseMove, 273, 106, 3
        sleep 220
        Click, Left
        sleep 220
        ; Daily Reward Failsafe
        Loop 3 {
        PixelSearch, px, py, 454, 467, 1331, 904, 0x7bff8d, 3, Fast RGB
        if (ErrorLevel != 1) {
            MouseMove, 680, 475, 3
            sleep 200
            MouseClick, Left
            sleep 200
            MouseMove, 1008, 280, 3
            sleep 200
            MouseClick, Left
            sleep 200
        }
        Else
        {
            Break
        }
        }
    

		Send, {i Down}
		sleep 2000
		Send, {i Up}
		sleep 300
        Send, {o Down}
        sleep 1000
        Send, {o Up}
        sleep 500

        if (pathingMode = "Non Vip Pathing") {
            ; Non VIP Pathing
            Send, {%keyW% Down}
            Send, {%keyA% Down}
            sleep 5190
            Send, {%keyW% Up}
            sleep 800
            Send {%keyA% Up}
            sleep 200
            Send {%keyW% Down}
            sleep 550
            Send {%keyW% Up}
            sleep 300
            Send {d Down}
            sleep 240
            Send {d Up}
            sleep 150
            Send {%keyW% Down}
            sleep 1450
            Send {%keyW% Up}
            sleep 300
            Send {s Down}
            sleep 300
            Send {s Up}
            sleep 300
            Send {Space Down}
            sleep 25
            Send {%keyW% Down}
            sleep 1100
            Send {Space Up}
            sleep 520
            Send {%keyW% Up}
            sleep 300
            Send {e Down}
            sleep 300
            Send {e Up}
            sleep 300
            MouseMove, 682, 563, 3
            sleep 50
            MouseClick, Left
            sleep 50
            MouseClick, Left
            sleep 200
            MouseMove, 682, 667, 3
            sleep 200
            MouseClick, Left
            sleep 800
            loopCount := 0

            while (loopCount < fishingLoopCount) {
                MouseMove, 586, 287, 3
                sleep 200
                MouseClick, Left
                sleep 200
                if (sellAllToggle) {
                    MouseMove, 486, 570, 3
                } else {
                    MouseMove, 365, 570, 3
                }
                sleep 200
                MouseClick, Left
                sleep 300
                MouseMove, 573, 447, 3
                sleep 200
                MouseClick, Left
                sleep 1000
                loopCount++
            }

            MouseMove, 1050, 197, 3
            sleep 200
            MouseClick, Left
            sleep 200
            Send, {%keyA% Down}
            sleep 1500
            Send, {%keyA% Up}
            sleep 94
            Send, {%keyW% Down}
            sleep 2750
            Send, {%keyA% Down}
            sleep 1063
            Send, {%keyA% Up}
            sleep 375
            Send, {%keyW% Up}
            loopCount := 0
        } else if (pathingMode = "Vip Pathing") {
            ; VIP Pathing
            Send, {%keyW% Down}
            Send, {%keyA% Down}
            sleep 4150
            Send, {%keyW% Up}
            sleep 600
            Send {%keyA% Up}
            sleep 200
            Send {%keyW% Down}
            sleep 400
            Send {%keyW% Up}
            sleep 300
            Send {d Down}
            sleep 180
            Send {d Up}
            sleep 150
            Send {%keyW% Down}
            sleep 1100
            Send {%keyW% Up}
            sleep 300
            Send {s Down}
            sleep 300
            Send {s Up}
            sleep 300
            Send {Space Down}
            sleep 25
            Send {%keyW% Down}
            sleep 1200
            Send {Space Up}
            sleep 200
            Send {%keyW% Up}
            sleep 300
            Send {e Down}
            sleep 300
            Send {e Up}
            sleep 300
            MouseMove, 682, 563, 3
            sleep 50
            MouseClick, Left
            sleep 50
            MouseClick, Left
            sleep 200
            MouseMove, 682, 667, 3
            sleep 200
            MouseClick, Left
            sleep 800
            loopCount := 0

            while (loopCount < fishingLoopCount) {
                MouseMove, 586, 287, 3
                sleep 200
                MouseClick, Left
                sleep 200
                if (sellAllToggle) {
                    MouseMove, 486, 570, 3
                } else {
                    MouseMove, 365, 570, 3
                }
                sleep 200
                MouseClick, Left
                sleep 300
                MouseMove, 573, 447, 3
                sleep 200
                MouseClick, Left
                sleep 1000
                loopCount++
            }

            MouseMove, 1050, 197, 3
            sleep 200
            MouseClick, Left
            sleep 200
            Send, {%keyA% Down}
            sleep 1200
            Send, {%keyA% Up}
            sleep 75
            Send, {%keyW% Down}
            sleep 2200
            Send, {%keyA% Down}
            sleep 850
            Send, {%keyA% Up}
            sleep 300
            Send, {%keyW% Up}
            loopCount := 0
        } else if (pathingMode = "Abyssal Pathing") {
            ; Abyssal Pathing
            MouseMove, 21, 289, 3
            sleep 200
            MouseClick, Left
            sleep 200
            MouseMove, 675, 239, 3
            sleep 200
            MouseClick, Left
            sleep 100
            MouseMove, 786, 261, 3
            sleep 100
            MouseClick, Left
            sleep 100
            ClipBoard := "Abyssal Hunter"
            sleep 100
            Send, ^v
            sleep 200
            MouseMove, 584, 310, 3
            sleep 200
            Loop, 100
                {
                Click, WheelUp
                sleep 0
            }
            sleep 200
            MouseClick, Left
            sleep 200

            ErrorLevel := 0
            PixelSearch, px, py, 411, 446, 475, 460, 0xed7389, 3, Fast RGB
            if (ErrorLevel != 0) {
                MouseMove, 444, 452, 3
                sleep 200
                MouseClick, Left
            }

            sleep 200
            MouseMove, 1007, 211, 3
            sleep 200
            MouseClick, Left
            sleep 200

            Send, {%keyW% Down}
            sleep 500
            Send, {%keyA% Down}
            sleep 2650
            Send, {%keyW% Up}
            sleep 600
            Send {%keyA% Up}
            sleep 200
            Send {%keyW% Down}
            sleep 500
            Send {%keyW% Up}
            sleep 200
            Send {s Down}
            sleep 120
            Send {s Up}
            sleep 100
            Send {d Down}
            sleep 280
            Send {d Up}
            sleep 200
            Send {%keyA% Down}
            sleep 50
            Send {Space Down}
            sleep 730
            Send {Space Up}
            sleep 200
            Send {%keyA% Up}
            sleep 100
            Send {%keyW% Down}
            sleep 810
            Send {%keyW% Up}
            sleep 150
            Send {space Down}
            sleep 15
            Send {d Down}
            sleep 150
            Send {space Up}
            sleep 580
            Send {d Up}
            sleep 100
            Send {e Down}
            sleep 300
            Send {e Up}
            sleep 300

            MouseMove, 699, 574, 3
            sleep 50
            MouseClick, Left
            sleep 50
            MouseClick, Left
            sleep 200
            MouseMove, 689, 676, 3
            sleep 200
            MouseClick, Left
            sleep 800
            loopCount := 0

            while (loopCount < fishingLoopCount) {
                MouseMove, 586, 287, 3
                sleep 200
                MouseClick, Left
                sleep 200
                if (sellAllToggle) {
                    MouseMove, 486, 570, 3
                } else {
                    MouseMove, 365, 570, 3
                }
                sleep 200
                MouseClick, Left
                sleep 300
                MouseMove, 573, 447, 3
                sleep 200
                MouseClick, Left
                sleep 1000
                loopCount++
            }

            MouseMove, 1047, 193, 3
            sleep 200
            MouseClick, Left
            sleep 200
            Send, {%keyA% Down}
            sleep 800
            Send, {%keyA% Up}
            sleep 50
            Send, {%keyW% Down}
            sleep 1467
            Send, {%keyA% Down}
            sleep 567
            Send, {%keyA% Up}
            sleep 100
            Send, {%keyW% Up}
            loopCount := 0
        }
    }
        ; Auto Craft
        if (forcedRespawnPending) {
            if (pathingMode = "Non Vip Pathing") {
                RunForcedRespawnAction_NonVIP()
            } else if (pathingMode = "Abyssal Pathing") {
                RunForcedRespawnAction_Abyssal()
            } else {
                RunForcedRespawnAction()
            }
        }

        MouseMove, 603, 597, 3
        Sleep 300
        MouseClick, Left
        sleep 300
        barColor := 0
        otherBarColor := 0

        ; Check for white pixel
        startWhitePixelSearch := A_TickCount
        if (globalFailsafeTimer = 0) {
        globalFailsafeTimer := A_TickCount
        }
        fishingFailsafeRan := false
        Loop {
        ErrorLevel := 0
        PixelSearch, px, py, 866, 593, 865, 593, 0xFFFFFF, 10, Fast RGB
        if (ErrorLevel = 0) {
        MouseMove, 676, 638, 3
        ; Determine randomized bar color
        Sleep 50
        PixelGetColor, barColor, 674, 533, RGB
        SetTimer, DoMouseMove3, Off
        break
        }

        ; Fishing Failsafe
        if (A_TickCount - startWhitePixelSearch > (fishingFailsafeTime * 1000) && !fishingFailsafeRan) {
        MouseMove, 902, 668, 3
        sleep 300
        MouseClick, Left
        sleep 300
        MouseMove, 858, 331, 3
        sleep 300
        MouseClick, Left
        sleep 300
        MouseMove, 817, 210, 3
        sleep 300
        MouseClick, left
        sleep 300
        MouseMove, 588, 588, 3
        sleep 300
        MouseClick, Left
        fishingFailsafeRan := true
        if (failsafeWebhook) {
            try SendWebhook(":grey_question: Fishing failsafe was triggered.", "13424349")
        }
        }
        ; Pathing Failsafe
        if (A_TickCount - startWhitePixelSearch > (pathingFailsafeTime * 1000)) {
        restartPathing := true
        if (failsafeWebhook) {
            try SendWebhook(":feet: Pathing failsafe was triggered.", "6693139")
        }
        break
        }
        if (!toggle) {
        Return
        }
        }


        ; PixelSearch loop
        startTime := A_TickCount
        Loop {
        if (!toggle)
        break
        if (A_TickCount - startTime > 9000)
        break

        ; Advanced detection
        if (advancedFishingDetection) {
            ErrorLevel := 0
            PixelSearch, leftX, leftY, 513, 531, 856, 549, barColor, 5, Fast RGB
            if (ErrorLevel = 0) {
                rightX := leftX
                Loop {
                    testX := rightX + 1
                    if (testX > 856)
                        break
                    PixelGetColor, testColor, %testX%, %leftY%, RGB
                    if (Abs((testColor & 0xFF) - (barColor & 0xFF)) <= 10 && Abs(((testColor >> 8) & 0xFF) - ((barColor >> 8) & 0xFF)) <= 10 && Abs(((testColor >> 16) & 0xFF) - ((barColor >> 16) & 0xFF)) <= 10) {
                        rightX := testX
                    } else {
                        break
                    }

                }
                barWidth := rightX - leftX
                if (barWidth < advancedFishingThreshold) {
                    MouseClick, left
                    sleep 25
                }
            } else {
                MouseClick, left
            }
            sleep 10
        } else {
            ; Normal detection
            ErrorLevel := 0
            PixelSearch, FoundX, FoundY, 513, 531, 856, 549, barColor, 5, Fast RGB
            if (ErrorLevel = 0) {
            } else {
                MouseClick, left
            }
        }
        }
        sleep 300
        MouseMove, 829, 218, 3
        Sleep 700
        MouseClick, Left
        sleep 300
        cycleCount++
    }
}
Return

StartScript:
if (!toggle) {
    Gui, Submit, nohide
    if (MaxLoopInput > 0) {
        maxLoopCount := MaxLoopInput
    }
    if (FishingLoopInput > 0) {
        fishingLoopCount := FishingLoopInput
    }
    toggle := true
    if (hasBiomesPlugin) {
        Run, "%A_ScriptDir%\plugins\biomes.ahk"
        biomeDetectionRunning := true
    }
    if (startTick = "") {
        startTick := A_TickCount
    }
    if (cycleCount = "") {
        cycleCount := 0
    }
    WinActivate, ahk_exe RobloxPlayerBeta.exe
    ManualGUIUpdate()
    SetTimer, UpdateGUI, 1000
    if (res = "1080p") {
        SetTimer, DoMouseMove, 100
    } else if (res = "1440p") {
    SetTimer, DoMouseMove2, 100
    } else if (res = "1366x768") {
        SetTimer, DoMouseMove3, 100
    }
    try SendWebhook(":green_circle: Macro Started!", "7909721")
}
return

StartScript(res) {
    if (!toggle) {
        Gui, Submit, nohide
        if (MaxLoopInput > 0) {
            maxLoopCount := MaxLoopInput
        }
        if (FishingLoopInput > 0) {
            fishingLoopCount := FishingLoopInput
        }
        toggle := true
        if (hasBiomesPlugin) {
            Run, "%A_ScriptDir%\plugins\biomes.ahk"
            biomeDetectionRunning := true
        }
        if (startTick = "") {
            startTick := A_TickCount
        }
        if (cycleCount = "") {
            cycleCount := 0
        }
        WinActivate, ahk_exe RobloxPlayerBeta.exe
        ManualGUIUpdate()
        SetTimer, UpdateGUI, 1000
        if (res = "1080p") {
            SetTimer, DoMouseMove, 100
        } else if (res = "1440p") {
            SetTimer, DoMouseMove2, 100
        } else if (res = "1366x768") {
            SetTimer, DoMouseMove3, 100
        }
        try SendWebhook(":green_circle: Macro Started!", "7909721")
    }
    return
}

PauseScript:
if (toggle) {
if (biomeDetectionRunning) {
    DetectHiddenWindows, On
    SetTitleMatchMode, 2

    target := "biomes.ahk"
    WinGet, id, ID, %target% ahk_class AutoHotkey
    if (id) {
        WinClose, ahk_id %id%
    }
    biomeDetectionRunning := false
}
toggle := false
firstLoop := true
SetTimer, DoMouseMove, Off
SetTimer, DoMouseMove2, Off
SetTimer, DoMouseMove3, Off
SetTimer, UpdateGUI, Off
GuiControl,, StatusText, Stopped
GuiControl, +c0xFF4444, StatusText
GuiControl,, ResStatusText, Ready
ToolTip
try SendWebhook(":yellow_circle: Macro Paused", "16632664")
}
return

CloseScript:
if (biomeDetectionRunning) {
    DetectHiddenWindows, On
    SetTitleMatchMode, 2

    target := "biomes.ahk"
    WinGet, id, ID, %target% ahk_class AutoHotkey
    if (id) {
        WinClose, ahk_id %id%
    }
    biomeDetectionRunning := false
}
try SendWebhook(":red_circle: Macro Stopped.", "14495300")
ExitApp
return

SelectRes:
Gui, Submit, nohide
res := Resolution
IniWrite, %res%, %iniFilePath%, "Macro", "resolution"
ManualGUIUpdate()
return

SelectPathing:
Gui, Submit, nohide
IniWrite, %PathingMode%, %iniFilePath%, "Macro", "pathingMode"
pathingMode := PathingMode
return


Dev1NameClick:
if (dev1_name = "cresqnt") {
    Run, https://cresqnt.com
}
return

Dev1LinkClick:
if (dev1_name = "maxstellar") {
    Run, https://www.twitch.tv/maxstellar
} else if (dev1_name = "cresqnt") {
    Run, https://scopedevelopment.tech
} else if (dev1_name = "ivelchampion249") {
    Run, https://www.youtube.com/@ivelchampion
}
return

Dev2NameClick:
if (dev2_name = "cresqnt") {
    Run, https://cresqnt.com
}
return

Dev2LinkClick:
if (dev2_name = "maxstellar") {
    Run, https://www.twitch.tv/maxstellar
} else if (dev2_name = "cresqnt") {
    Run, https://scopedevelopment.tech
} else if (dev2_name = "ivelchampion249") {
    Run, https://www.youtube.com/@ivelchampion
}
return

Dev3NameClick:
if (dev3_name = "cresqnt") {
    Run, https://cresqnt.com
}
return

Dev3LinkClick:
if (dev3_name = "maxstellar") {
    Run, https://www.twitch.tv/maxstellar
} else if (dev3_name = "cresqnt") {
    Run, https://scopedevelopment.tech
} else if (dev3_name = "ivelchampion249") {
    Run, https://www.youtube.com/@ivelchampion
}
return

DonateClick:
Run, https://www.roblox.com/games/106268429577845/fishSol-Donations#!/store
return

NeedHelpClick:
Run, https://discord.gg/nPvA54ShTm
return

ClearRobloxCache:
    EnvGet, TempDir, TEMP
    robloxCache := TempDir "\roblox"
    if FileExist(robloxCache)
    {
        FileRemoveDir, %robloxCache%, 1
        if ErrorLevel
        {
            MsgBox, 16, Error, Failed to clear Roblox cache.`nSome files may be in use.
        }
    }
    return

PressE:
    Send, {e Down}
    SetTimer, UnPressE, -50
Return

UnPressE:
    Send, {e Up}
Return

IMAGE_LOADER(path)
{
    global
    if FileExist(A_ScriptDir path)
        return "HBitmap:*" LoadPicture(A_ScriptDir path)
    Else
        throw {Message:"EXTRACT YOUR MACRO!", Extra:"File missing, """ path """!", What:"IMAGE_LOADER"}

}

imageLoad:
    SetBatchLines, -1
    PNG_MAIN_TAB := IMAGE_LOADER("\gui\Main.png")
    PNG_FAIL_TAB := IMAGE_LOADER("\gui\Failsafes.png")
    PNG_MISC_TAB := IMAGE_LOADER("\gui\Misc.png")
    PNG_BIOM_TAB := IMAGE_LOADER("\gui\Biomes.png")
    PNG_WEBH_TAB := IMAGE_LOADER("\gui\Webhook.png")
    PNG_CRED_TAB := IMAGE_LOADER("\gui\Credits.png")

    PNG_DISCORD  := IMAGE_LOADER("\img\Discord.png")
    PNG_ROBLOX   := IMAGE_LOADER("\img\Robux.png")

    GuiControl, , IMAGE_HANDLE_PNG_MAIN_TAB, %PNG_MAIN_TAB%
    GuiControl, , IMAGE_HANDLE_PNG_FAIL_TAB, %PNG_FAIL_TAB%
    GuiControl, , IMAGE_HANDLE_PNG_MISC_TAB, %PNG_MISC_TAB%
    GuiControl, , IMAGE_HANDLE_PNG_BIOM_TAB, %PNG_BIOM_TAB%
    GuiControl, , IMAGE_HANDLE_PNG_WEBH_TAB, %PNG_WEBH_TAB%
    GuiControl, , IMAGE_HANDLE_PNG_CRED_TAB, %PNG_CRED_TAB%

    loop, %discord_counter%
    {
        GuiControl, , IMAGE_HANDLE_PNG_DISCORD_%A_Index%, %PNG_DISCORD%
        GuiControl, , IMAGE_HANDLE_PNG_ROBLOX_%A_Index%, %PNG_ROBLOX%
    }
Return

LazyCheckItemDescription(senstivity, list*)
{
    global _
    SetBatchLines, -1
    switch res
    {
        case "1440p":
            CheckItemDescription1440p(senstivity, list)
        case "1080p":
            CheckItemDescription1080p(senstivity, list)
        case "1366x768":
            CheckItemDescription768p(senstivity, list)
    }
}



CheckItemDescription768p(senstivity, list*)
{
    global _
    SetBatchLines, -1
    for c, list_color in list
    {
        ErrorLevel := 0
        PixelSearch, x, y, 345, 435, 440, 565, %list_color%, %senstivity%, Fast RGB
        if ErrorLevel = 0
            Continue

        ErrorLevel := 0
        PixelSearch, x, y, 440, 435, 540, 565, %list_color%, %senstivity%, Fast RGB
        if ErrorLevel != 0
            return false
    }
    return true
}
/*
    Note from Nadir
    spliting pixelsearch into smaller areas to when searching whole description box to allow loop to end early if the color is found high up
    768p doesn't need as much splitting as 1080p and 1440p
*/
CheckItemDescription1080p(senstivity, list*)
{
    global _
    SetBatchLines, -1
    for c, list_color in list
    {
        ErrorLevel := 0
        PixelSearch, x, y, 490, 610, 625, 700, %list_color%, %senstivity%, Fast RGB
        if ErrorLevel = 0
            Continue

        ErrorLevel := 0
        PixelSearch, x, y, 625, 610, 760, 700, %list_color%, %senstivity%, Fast RGB
        if ErrorLevel = 0
            Continue

        ErrorLevel := 0
        PixelSearch, x, y, 490, 700, 625, 790, %list_color%, %senstivity%, Fast RGB
        if ErrorLevel = 0
            Continue

        ErrorLevel := 0
        PixelSearch, x, y, 625, 700, 760, 790, %list_color%, %senstivity%, Fast RGB
        if ErrorLevel != 0
            return false
    }
    return true
}

LoadBiomeToggles() {
    global
    local biomeKeys := ["Windy", "Snowy", "Rainy", "Heaven", "Hell", "Starfall", "Corruption", "Normal", "SandStorm", "Null", "Singularity", "Radiant Forest", "Lost Forest"]
    for i, biome in biomeKeys {
        varName := "Biome" biome
        IniRead, isEnabled, %iniFilePath%, "Biomes", %varName%, 1
        if (isEnabled = 1 || isEnabled = "true") {
            GuiControl,, %varName%, 1
        } else {
            GuiControl,, %varName%, 0
        }
    }
}
Return

SaveBiomeToggles:
    biomeKeys := ["Windy", "Snowy", "Rainy", "Heaven", "Hell", "Starfall", "Corruption", "Normal", "SandStorm", "Null", "Singularity", "Radiant Forest", "Lost Forest"]
    for i, biome in biomeKeys {
        varName := "Biome" biome
        GuiControlGet, isChecked, , %varName%
        IniWrite, %isChecked%, %iniFilePath%, "Biomes", %varName%
    }
Return

CheckItemDescription1440p(senstivity, list*)
{
    global _
    SetBatchLines, -1
    for c, list_color in list
    {
        ErrorLevel := 0
        PixelSearch, x, y, 650, 815, 850, 933, %list_color%, %senstivity%, Fast RGB
        if ErrorLevel = 0
            Continue

        ErrorLevel := 0
        PixelSearch, x, y, 850, 815, 1015, 933, %list_color%, %senstivity%, Fast RGB
        if ErrorLevel = 0
            Continue

        ErrorLevel := 0
        PixelSearch, x, y, 650, 933, 850, 1050, %list_color%, %senstivity%, Fast RGB
        if ErrorLevel = 0
            Continue

        ErrorLevel := 0
        PixelSearch, x, y, 850, 933, 1015, 1050, %list_color%, %senstivity%, Fast RGB
        if ErrorLevel != 0
            return false
    }
    return true
}
