///@description Create

#region Game States
enum KSW_GameStates
{
	idle_Ready,
	idle,
	waiting_Ready,
	waiting,
	waiting_End,
	catching,
	catchAnimation,
	catched
}
#endregion

#region Initialize Variables
#region Component Setup
scr_Component_ButtonInputTimer_Setup(5);
#endregion

#region Gameplay Variables
playerNum = 0;

state = KSW_GameStates.idle_Ready;

global.KSW_ForcedPhase = global.KSW_StageList[global.KSW_CurrentStageID].forcedPhase;
global.KSW_CurrentPhase = scr_KSW_Game_UpdatePhase();

passStageCheck = false;
blockNewFish = false;

currentFishPool = scr_KSW_Game_SetPool(playerNum);
currentEventPool = scr_KSW_Game_SetEventPool();
currentFish = -1;
currentFishIsNew = false;
currentFishIsShiny = false;

findFishTimer = -1;
findFishTimerMinDefault = 60;
findFishTimerMaxDefault = 400;
findFishTimerMin = findFishTimerMinDefault;
findFishTimerMax = findFishTimerMaxDefault;

catchInput_UpBubble_X = 174;
catchInput_UpBubble_Y = 40;
catchInput_DownBubble_X = 174;
catchInput_DownBubble_Y = 88;
catchInput_LeftBubble_X = 150;
catchInput_LeftBubble_Y = 64;
catchInput_RightBubble_X = 198;
catchInput_RightBubble_Y = 64;
catchInput_CurrentList = -1;
catchInput_CurrentLine = -1;
catchInput_SoundCount = -1;
catchInput_CurrentLineMax = -1;
catchInput_Sfx = [snd_KSW_CatchInput1,snd_KSW_CatchInput2,snd_KSW_CatchInput3,snd_KSW_CatchInput4,snd_KSW_CatchInput5,snd_KSW_CatchInput6,snd_KSW_CatchInput7];
catchInput_SfxIndex = 0;
catchInput_NextLineTimer = -1;
if global.KSW_Gamemode == KSW_Gamemodes.turbo {
	catchInput_NextLineTimerMax = 0;
} else if global.KSW_Gamemode == KSW_Gamemodes.expert {
	catchInput_NextLineTimerMax = 20;
} else if global.KSW_Gamemode == KSW_Gamemodes.normal {
	catchInput_NextLineTimerMax = 60;
}
catchInput_NextLineTimerEMin = 2;
catchInput_NextLineTimerEMax = 30;
catchInput_UpTriggered = false;
catchInput_DownTriggered = false;
catchInput_LeftTriggered = false;
catchInput_RightTriggered = false;
catchInput_Mult = 1;
catchInput_HasAllInputs = false;
catchInput_HasRoulette = false;
catchInput_RouletteDir = 1;
catchInput_RouletteTimer = -1;
catchInput_RouletteTimerTarget = -1;
catchInput_RouletteTimerMax = 30;
catchInput_RouletteTimerMin = 5;
catchInput_HasInputCoins = false;

canGoToMenu = false;
canGoToFishbook = false;
canOpenCustomize = false;

exitTarget = rm_KSW_Menu_TitleScreen;
exitTimer = -1;
exitTimerMax = 20;

stateReadyTimer = 30;
stateReadyTimerMax = 15;

displayedScore = global.levelScoreCurrent;
displayedScore_YOffsetTimer = -1;
displayedScore_YOffsetTimerMax = 4;

displayedCoins = global.KSW_CurrentCoins;
displayedCoins_YOffsetTimer = -1;
displayedCoins_YOffsetTimerMax = 4;

catchCombo_YOffsetTimer = -1;
catchCombo_YOffsetTimerMax = 4;

failTimer = -1;
failTimerTarget = -1;
if global.KSW_Gamemode == KSW_Gamemodes.turbo {
	failTimerMaxDefault = 135;
} else if global.KSW_Gamemode == KSW_Gamemodes.expert {
	failTimerMaxDefault = 140;
} else if global.KSW_Gamemode == KSW_Gamemodes.normal {
	failTimerMaxDefault = 150;
}
failTimerMinDefault = 10;
failTimerOffsetDefault = 1;
failTimerMax = failTimerMaxDefault;
failTimerMin = failTimerMinDefault;
failTimerOffset = failTimerOffsetDefault;

failTimerEMin = 20;

failBarBackDefault = spr_KSW_UI_FailTimerBar_Back;
failBarTextureDefault = spr_KSW_UI_FailTimerBar_Texture;
failBarBack = failBarBackDefault;
failBarTexture = failBarTextureDefault;

failTimerBarTextureX = 0;
failTimerBarTextureWidth = 16;

phaseTimerMax = 3600;
phaseTimer = phaseTimerMax;

decorTimerMin = 7200;
decorTimerMax = 72000;
decorTimer = irandom_range(decorTimerMin,decorTimerMax);

catchAnimationState = 0;
catchAnimationTimer = -1;

flag_ScoreSfx = false;

coinMult = 1;

coinsInQueue = 0;

canOffset = false;
hintOffset = 0;

bubbleIndex = 0;
bubbleSpd = sprite_get_speed(spr_KSW_UI_CatchInput_Active) / 60;
bubbleNumber = sprite_get_number(spr_KSW_UI_CatchInput_Active);

queuedEvent = -1;
eventTimer = -1;

bonusPityRate = 0;
pityRateMult = 1;
bonusShinyPityRate = 0;
shinyPityRateMult = 1;

pityCount = 0;
pityValues0 = [1, 1, 2, 2, 3, 3, 4];
pityValues1 = [1, 2, 2, 3, 6, 6, 8];
pityValues2 = [2, 3, 5, 8, 10, 10, 20];
pityValues3 = [3, 8, 20, 30, 50, 75, 125];
pityValues4 = [10, 25, 35, 45, 75, 150, 225];
pityValues = [pityValues0, pityValues1, pityValues2, pityValues3, pityValues4];

mousePressed = false;

autocatcher = false;
#endregion

#region Shiny Charm Failsafe
if !global.KSW_AchievementList[global.KSW_AchievementIDs[? "getAllStars"]].isObtained global.KSW_ShinyCharmActive = false;
#endregion
#endregion

#region Randomizers
if global.KSW_EquippedCharacterShuffle[playerNum] {
	var availableCharacters = [];
	for (var i = 0; i < array_length(global.KSW_CharacterList); i++) {
		if global.KSW_CharacterList[i].isUnlocked array_push(availableCharacters,i);
	}
	global.playerCharacter[playerNum] = availableCharacters[irandom_range(0,array_length(availableCharacters) - 1)];
}

if global.KSW_PlayerEquippedSprayPaintShuffle[playerNum] {
	var availableSprays = [];
	for (var i = 0; i < array_length(global.KSW_CharacterList[global.playerCharacter[playerNum]].sprayPaints); i++) {
		if global.KSW_CharacterList[global.playerCharacter[playerNum]].sprayPaints[i].isUnlocked array_push(availableSprays,i);
	}
	global.KSW_PlayerEquippedSprayPaintID[playerNum][global.playerCharacter[playerNum]] = availableSprays[irandom_range(0,array_length(availableSprays) - 1)];
}

if global.KSW_PlayerEquippedHatShuffle[playerNum] {
	var availableHats = [];
	for (var i = 0; i < array_length(global.KSW_CharacterList[global.playerCharacter[playerNum]].hats); i++) {
		if global.KSW_CharacterList[global.playerCharacter[playerNum]].hats[i].isUnlocked array_push(availableHats,i);
	}
	global.KSW_PlayerEquippedHatID[playerNum][global.playerCharacter[playerNum]] = availableHats[irandom_range(0,array_length(availableHats) - 1)];
}
#endregion

#region Update Discord
scr_KSW_Game_UpdateDiscord();
#endregion