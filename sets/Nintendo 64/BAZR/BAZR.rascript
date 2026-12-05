// ~Hack~ BAZR
// #ID = 33246

/*
Cheat Codes
On Title Screen, hold L and press 8 buttons in order.
BABAZABA - Mario Choir Title
RAZZBAZZ - Unlock All Decks
BARRAZZA - Green Demon Unnerf
ZABARABA - Free Stage Rerolls
BABARZAB - Big Head Mode
ZZBABABA - Skip Yapping
*/

function has_increased(addr) => addr > prev(addr)
function has_decreased(addr) => addr < prev(addr)
function has_changed(addr) => addr != prev(addr)
function hasnt_changed(addr) => addr == prev(addr)
function if_else(p, t, f) { if (p) { return t } else return f }
function is_even(v) => v % 2 == 0
function bitflag(addr,f) => bit(f%8, addr + f/8)
function rp_num(x) => rich_presence_value("Number", x)

STAGE_BOB =  1
STAGE_WF  =  2
STAGE_JRB =  3
STAGE_CCM =  4
STAGE_BBH =  5
STAGE_HMC =  6
STAGE_LLL =  7
STAGE_SSL =  8
STAGE_DDD =  9 // :(
STAGE_SL  = 10
STAGE_WDW = 11
STAGE_TTM = 12
STAGE_THI = 13
STAGE_TTC = 14
STAGE_RR  = 15

MAIN_STAGES = {
	STAGE_BOB: { "map": 0x09, "stars": 0x04CDA7, "vault": 0x04CDA6, },
	STAGE_WF : { "map": 0x18, "stars": 0x04CDA6, "vault": 0x04CDA5, },
	STAGE_JRB: { "map": 0x28, "stars": 0x04CDA5, "vault": 0x04CDA4, },
	STAGE_CCM: { "map": 0x05, "stars": 0x04CDA4, "vault": 0x04CDAB, },
	STAGE_BBH: { "map": 0x04, "stars": 0x04CDAB, "vault": 0x04CDAA, },
	STAGE_HMC: { "map": 0x07, "stars": 0x04CDAA, "vault": 0x04CDA9, },
	STAGE_LLL: { "map": 0x16, "stars": 0x04CDA9, "vault": 0x04CDA8, },
	STAGE_SSL: { "map": 0x08, "stars": 0x04CDA8, "vault": 0x04CDAF, },
	STAGE_SL:  { "map": 0x0a, "stars": 0x04CDAE, "vault": 0x04CDAD, },
	STAGE_WDW: { "map": 0x29, "stars": 0x04CDAD, "vault": 0x04CDAC, },
	STAGE_TTM: { "map": 0x24, "stars": 0x04CDAC, "vault": 0x04CDB3, },
	STAGE_THI: { "map": 0x0d, "stars": 0x04CDB3, "vault": 0x04CDB2, },
	STAGE_TTC: { "map": 0x0e, "stars": 0x04CDB2, "vault": 0x04CDB1, },
	STAGE_RR:  { "map": 0x0f, "stars": 0x04CDB1, "vault": 0x04CDB0, },
}

function gCurrLevelNum() => word(0x278eee)

function inHubWorld() => gCurrLevelNum() == 0x27

function subMapID() => word(0x292014)

function gRunActive() => byte(0x27b7e5)

function starsObtained() => word(0x297978)

function cheatRerolls() => byte(0x278a8b)

STARTER_MARIO = 0x00
STARTER_LUIGI = 0x01
STARTER_TOAD = 0x02
STARTER_PEACH = 0x03
STARTER_BABY = 0x04
STARTER_FALLOUT = 0x05
STARTER_PIZZA = 0x06
STARTER_MAY = 0x07
STARTER_SKELETON = 0x08
STARTER_ABC = 0x09
STARTER_DEMON = 0x0A
STARTER_SIMPLE = 0x0B
STARTER_WALKIES = 0x0C
STARTER_GOLD = 0x0D
STARTER_BOWSER = 0x0E
STARTER_TAS = 0x0F
STARTER_CHAOS = 0x10
STARTER_YOSHI = 0x11
STARTER_SONIC = 0x12
STARTER_GLASS = 0x13
STARTER_DIZZY = 0x14
STARTER_WARIO = 0x15
STARTER_BOMB = 0x16
STARTER_IRON = 0x17
STARTER_TEST = 0x18
function gLoadedCostume() => dword(0x287cc0)

function gCourseCompleteCoinsEqual() => byte(0x28684f)

function totalLosses() => byte(0x04ce66)
function totalWins() => byte(0x04ce67)

function gTotalCoins() => word(0x27b7ea)

function totalTime() => dword(0x04ce5c)

function laminatedCard(i) => byte(0x27b7f1 + 2 - i)

function gPaintingPenguinEntered() => byte(0x2883ed)

function gDialogState() => dword(0x297574)

function gCurrDialogID() => word(0x2869d6)

function luigiShopActive() => byte(0x292e7f)

function resettiTracker() => byte(0x04CF4A)

function numLives() => byte(0x29797e)

function deckCardType(i) => byte(0x293070 + 3 + (i * 8))

function runComplete() => prev(gCourseCompleteCoinsEqual()) == 0 && gCourseCompleteCoinsEqual() == 1

function sumCardsInDeck() => sum_of(range(0,49), i => deckCardType(i) / deckCardType(i))

function achDeckComplete(deck) => starsObtained() == 17 && 
    gLoadedCostume() == deck &&
    inHubWorld() && 
    gRunActive() == 1 && 
    cheatRerolls() == 0 &&
    runComplete()
    
function vault_card_collected(stage) => bit7(MAIN_STAGES[stage]["vault"])

function achVaultCardCollected(stage) => gCurrLevelNum() == MAIN_STAGES[stage]["map"] && 
    subMapID() == 1 && 
    has_increased(vault_card_collected(stage)) &&
    gRunActive() == 1 &&
    cheatRerolls() == 0

achievement(
    title = "The Gauntlet Awaits", points = 5, type="progression",
    description = "Collect 16 Stars in a single run",
    id = 514554, badge = "582212", published = "4/23/2025 7:34:35 PM", modified = "4/23/2025 7:34:35 PM",
    trigger = gCurrLevelNum() >= 4 && gRunActive() == 1 && prev(starsObtained()) == 15 && starsObtained() == 16 &&
              cheatRerolls() == 0
)

achievement(
    title = "You Have Now Played As Luigi", points = 10, type="win_condition",
    description = "Complete a run with the Luigi Deck",
    id = 514570, badge = "582227", published = "4/23/2025 7:34:40 PM", modified = "5/14/2025 4:44:20 PM",
    trigger = achDeckComplete(STARTER_LUIGI)
)

achievement(
    title = "Peach's Got It!", points = 10, type="win_condition",
    description = "Complete a run with the Peach Deck",
    id = 514571, badge = "582228", published = "4/23/2025 7:34:40 PM", modified = "5/14/2025 4:44:21 PM",
    trigger = achDeckComplete(STARTER_PEACH)
)

achievement(
    title = "War Never Changes...", points = 10, type="win_condition",
    description = "Complete a run with the Fallout Deck",
    id = 514572, badge = "582229", published = "4/23/2025 7:34:40 PM", modified = "5/14/2025 4:44:21 PM",
    trigger = achDeckComplete(STARTER_FALLOUT)
)

achievement(
    title = "Totsugeki! Totsugeki!", points = 10, type="win_condition",
    description = "Complete a run with the May Deck",
    id = 514573, badge = "582230", published = "4/23/2025 7:34:41 PM", modified = "5/14/2025 4:44:21 PM",
    trigger = achDeckComplete(STARTER_MAY)
)

achievement(
    title = "Never Go Full A Press", points = 10, type="win_condition",
    description = "Complete a run with the ABC Deck",
    id = 514574, badge = "582231", published = "4/23/2025 7:34:41 PM", modified = "5/14/2025 4:44:21 PM",
    trigger = achDeckComplete(STARTER_ABC)
)

achievement(
    title = "Shoutouts to Simpleflips", points = 10, type="win_condition",
    description = "Complete a run with the Simple Deck",
    id = 514575, badge = "582232", published = "4/23/2025 7:34:41 PM", modified = "5/14/2025 4:44:22 PM",
    trigger = achDeckComplete(STARTER_SIMPLE)
)

achievement(
    title = "Making It Rain", points = 10, type="win_condition",
    description = "Complete a run with the Golden Deck",
    id = 514576, badge = "582233", published = "4/23/2025 7:34:41 PM", modified = "5/14/2025 4:44:22 PM",
    trigger = achDeckComplete(STARTER_GOLD)
)

achievement(
    title = "Predetermined Draws", points = 10, type="win_condition",
    description = "Complete a run with the TAS Deck",
    id = 514577, badge = "582234", published = "4/23/2025 7:34:42 PM", modified = "5/14/2025 4:44:22 PM",
    trigger = achDeckComplete(STARTER_TAS)
)

/*
achievement(
    title = "_yoshi_deck", points = 10, type="win_condition",
    description = "Complete a run with the Yoshi Deck",
    trigger = achDeckComplete(STARTER_YOSHI)
)

achievement(
    title = "_sonic_deck", points = 10, type="win_condition",
    description = "Complete a run with the Sonic Deck",
    trigger = achDeckComplete(STARTER_SONIC)
)

achievement(
    title = "_glass_deck", points = 10, type="win_condition",
    description = "Complete a run with the Glass Deck",
    trigger = achDeckComplete(STARTER_GLASS)
)

achievement(
    title = "_dizzy_deck", points = 10, type="win_condition",
    description = "Complete a run with the Dizzy Deck",
    trigger = achDeckComplete(STARTER_DIZZY)
)

achievement(
    title = "_wario_deck", points = 10, type="win_condition",
    description = "Complete a run with the Wario Deck",
    trigger = achDeckComplete(STARTER_WARIO)
)

achievement(
    title = "_bomb_deck", points = 10, type="win_condition",
    description = "Complete a run with the Bob-omb Deck",
    trigger = achDeckComplete(STARTER_BOMB)
)

achievement(
    title = "_iron_deck", points = 10, type="win_condition",
    description = "Complete a run with the Iron Deck",
    trigger = achDeckComplete(STARTER_IRON)
)
*/

achievement(
    title = "Wartime Rations", points = 3,
    description = "Obtain an extra card in Bob-Omb Battlefield",
    id = 514562, badge = "582220", published = "4/23/2025 7:34:38 PM", modified = "4/28/2025 2:22:58 AM",
    trigger = achVaultCardCollected(STAGE_BOB)
)

achievement(
    title = "Plundered Fortress", points = 3,
    description = "Obtain an extra card in Whomp's Fortress",
    id = 514551, badge = "582209", published = "4/23/2025 7:34:34 PM", modified = "4/28/2025 2:22:58 AM",
    trigger = achVaultCardCollected(STAGE_WF)
)

achievement(
    title = "Bayside Findings", points = 3,
    description = "Obtain an extra card in Jolly Roger Bay",
    id = 514564, badge = "582222", published = "4/23/2025 7:34:38 PM", modified = "4/28/2025 2:22:58 AM",
    trigger = achVaultCardCollected(STAGE_JRB)
)

achievement(
    title = "Cool Card!", points = 3,
    description = "Obtain an extra card in Cool Cool Mountain",
    id = 514566, badge = "582224", published = "4/23/2025 7:34:39 PM", modified = "4/28/2025 2:22:58 AM",
    trigger = achVaultCardCollected(STAGE_CCM)
)

achievement(
    title = "Haunting Surprise", points = 3,
    description = "Obtain an extra card in Big Boo's Haunt",
    id = 514552, badge = "582210", published = "4/23/2025 7:34:35 PM", modified = "4/28/2025 2:22:59 AM",
    trigger = achVaultCardCollected(STAGE_BBH)
)

achievement(
    title = "Cavernous Treasure", points = 5,
    description = "Obtain an extra card in Hazy Maze Cave",
    id = 514568, badge = "582385", published = "4/23/2025 7:34:39 PM", modified = "4/28/2025 2:22:59 AM",
    trigger = achVaultCardCollected(STAGE_HMC)
)

achievement(
    title = "Scorching Prize", points = 2,
    description = "Obtain an extra card in Lethal Lava Land",
    id = 514549, badge = "582207", published = "4/23/2025 7:34:34 PM", modified = "4/28/2025 2:22:59 AM",
    trigger = achVaultCardCollected(STAGE_LLL)
)

achievement(
    title = "Treasure of the Nile", points = 3,
    description = "Obtain an extra card in Shifting Sand Land",
    id = 514558, badge = "582216", published = "4/23/2025 7:34:36 PM", modified = "4/28/2025 2:22:59 AM",
    trigger = achVaultCardCollected(STAGE_SSL)
)

achievement(
    title = "Frozen Vault", points = 3,
    description = "Obtain an extra card in Snowman's Land",
    id = 514569, badge = "582226", published = "4/23/2025 7:34:40 PM", modified = "4/28/2025 2:23:00 AM",
    trigger = achVaultCardCollected(STAGE_SL)
)

achievement(
    title = "Flooded Reward", points = 5,
    description = "Obtain an extra card in Wet-Dry World",
    id = 514567, badge = "582225", published = "4/23/2025 7:34:39 PM", modified = "4/28/2025 2:23:00 AM",
    trigger = achVaultCardCollected(STAGE_WDW)
)

achievement(
    title = "Precarious Ledge", points = 3,
    description = "Obtain an extra card in Tall, Tall Mountain",
    id = 514550, badge = "582208", published = "4/23/2025 7:34:34 PM", modified = "4/28/2025 2:23:00 AM",
    trigger = achVaultCardCollected(STAGE_TTM)
)

achievement(
    title = "Huge, Huge Hills", points = 3,
    description = "Obtain an extra card in Tiny-Huge Island",
    id = 514565, badge = "582223", published = "4/23/2025 7:34:38 PM", modified = "4/28/2025 2:23:00 AM",
    trigger = achVaultCardCollected(STAGE_THI)
)

achievement(
    title = "Time for a Bonus", points = 3,
    description = "Obtain an extra card in Tick Tock Clock",
    id = 514563, badge = "582221", published = "4/23/2025 7:34:38 PM", modified = "4/28/2025 2:23:01 AM",
    trigger = achVaultCardCollected(STAGE_TTC)
)

achievement(
    title = "Floating Ship's Bounty", points = 3,
    description = "Obtain an extra card in Rainbow Ride",
    id = 514561, badge = "582219", published = "4/23/2025 7:34:37 PM", modified = "4/28/2025 2:23:02 AM",
    trigger = achVaultCardCollected(STAGE_RR)
)

achievement(
    title = "Made of Gold", points = 5,
    description = "Have 500 total coins at once",
    id = 514556, badge = "582214", published = "4/23/2025 7:34:36 PM", modified = "4/28/2025 2:22:57 AM",
    trigger = inHubWorld() && subMapID() == 1 && gRunActive() == 1 && prev(gTotalCoins()) < 500 &&
              gTotalCoins() >= 500 && cheatRerolls() == 0
)

achievement(
    title = "Baby Steps", points = 10, type="missable",
    description = "Unlock the Baby Deck via 10 wins",
    id = 514559, badge = "582217", published = "4/23/2025 7:34:37 PM", modified = "4/28/2025 2:22:57 AM",
    trigger = totalWins() == 9 && totalLosses() < 10 && starsObtained() == 17 && inHubWorld() &&
              subMapID() == 1 && prev(gCourseCompleteCoinsEqual()) == 0 && gCourseCompleteCoinsEqual() == 1 && cheatRerolls() == 0
)

achievement(
    title = "First Try, Every Time", points = 5,
    description = "In one session, complete a run with any deck without losing any lives",
    id = 514560, badge = "582218", published = "4/23/2025 7:34:37 PM", modified = "4/28/2025 5:59:05 AM",
    trigger = once(inHubWorld() && subMapID() == 1 && totalTime() == 0 && gRunActive() > prev(gRunActive())) &&
              never((gLoadedCostume() != 10 && numLives() < 3)) &&
              never((gLoadedCostume() == 10 && numLives() < 30)) && never(gCurrLevelNum() < 4) &&
              never(gRunActive() == 0) &&
              trigger_when((starsObtained() == 17 && inHubWorld() && subMapID() == 1 &&
                  prev(gCourseCompleteCoinsEqual()) == 0 && gCourseCompleteCoinsEqual() == 1)
              ) && cheatRerolls() == 0
)

achievement(
    title = "Less Is More", points = 10,
    description = "Complete a run with fewer than 15 total cards in your deck",
    id = 514578, badge = "582235", published = "4/23/2025 7:34:42 PM", modified = "5/1/2025 5:49:01 AM",
    trigger = gRunActive() == 1 && starsObtained() == 17 && inHubWorld() && subMapID() == 1 &&
              prev(gCourseCompleteCoinsEqual()) == 0 && gCourseCompleteCoinsEqual() == 1 &&
              sumCardsInDeck() < 15 && cheatRerolls() == 0
)

achievement(
    title = "Capitalism, No!", points = 50,
    description = "In one session, start and complete a run with the Golden Deck without ever buying cards from Luigi's shop",
    id = 514557, badge = "582215", published = "4/23/2025 7:34:36 PM", modified = "4/28/2025 5:59:05 AM",
    trigger = once(inHubWorld() && totalTime() == 0 && subMapID() == 1 && gLoadedCostume() == 13 &&
                  gRunActive() > prev(gRunActive())
              ) && never(gCurrLevelNum() < 4) && never(gRunActive() == 0) &&
              never((luigiShopActive() != 0 && gTotalCoins() != prev(gTotalCoins()))) &&
              trigger_when((starsObtained() == 17 && inHubWorld() && subMapID() == 1 &&
                  prev(gCourseCompleteCoinsEqual()) == 0 && gCourseCompleteCoinsEqual() == 1)
              ) && cheatRerolls() == 0
)

achievement(
    title = "Severe Hangover", points = 10,
    description = "Complete any run with three laminated negative passive cards",
    id = 514579, badge = "582236", published = "4/23/2025 7:34:42 PM", modified = "5/9/2025 6:49:30 PM",
    trigger = gRunActive() == 1 && trigger_when(starsObtained() == 17) && trigger_when(inHubWorld()) &&
              trigger_when(subMapID() == 1) && trigger_when(prev(gCourseCompleteCoinsEqual()) == 0) &&
              trigger_when(gCourseCompleteCoinsEqual() == 1) && cheatRerolls() == 0 &&
              (laminatedCard(2) == 2 || laminatedCard(2) == 5 || laminatedCard(2) == 9 || laminatedCard(2) == 10 ||
                  laminatedCard(2) == 11 || laminatedCard(2) == 12 || laminatedCard(2) == 14 || laminatedCard(2) == 15 ||
                  laminatedCard(2) == 17 || laminatedCard(2) == 18 || laminatedCard(2) == 19 || laminatedCard(2) == 20 ||
                  laminatedCard(2) == 21 || laminatedCard(2) == 22 || laminatedCard(2) == 24 || laminatedCard(2) == 25 ||
                  laminatedCard(2) == 26 || laminatedCard(2) == 27 || laminatedCard(2) == 31 || laminatedCard(2) == 33 ||
                  laminatedCard(2) == 35
              ) &&
              (laminatedCard(1) == 2 || laminatedCard(1) == 5 || laminatedCard(1) == 9 || laminatedCard(1) == 10 ||
                  laminatedCard(1) == 11 || laminatedCard(1) == 12 || laminatedCard(1) == 14 || laminatedCard(1) == 15 ||
                  laminatedCard(1) == 17 || laminatedCard(1) == 18 || laminatedCard(1) == 19 || laminatedCard(1) == 20 ||
                  laminatedCard(1) == 21 || laminatedCard(1) == 22 || laminatedCard(1) == 24 || laminatedCard(1) == 25 ||
                  laminatedCard(1) == 26 || laminatedCard(1) == 27 || laminatedCard(1) == 31 || laminatedCard(1) == 33 ||
                  laminatedCard(1) == 35
              ) &&
              (laminatedCard(0) == 2 || laminatedCard(0) == 5 || laminatedCard(0) == 9 || laminatedCard(0) == 10 ||
                  laminatedCard(0) == 11 || laminatedCard(0) == 12 || laminatedCard(0) == 14 || laminatedCard(0) == 15 ||
                  laminatedCard(0) == 17 || laminatedCard(0) == 18 || laminatedCard(0) == 19 || laminatedCard(0) == 20 ||
                  laminatedCard(0) == 21 || laminatedCard(0) == 22 || laminatedCard(0) == 24 || laminatedCard(0) == 25 ||
                  laminatedCard(0) == 26 || laminatedCard(0) == 27 || laminatedCard(0) == 31 || laminatedCard(0) == 33 ||
                  laminatedCard(0) == 35
              )
)

achievement(
    title = "Return to Sender", points = 3,
    description = "Lead a baby penguin into the painting in Luigi's Casino",
    id = 514553, badge = "582211", published = "4/23/2025 7:34:35 PM", modified = "4/23/2025 7:34:35 PM",
    trigger = inHubWorld() && subMapID() == 1 && prev(gPaintingPenguinEntered()) == 0 && gPaintingPenguinEntered() == 1
)

achievement(
    title = "For Luigi's Sake", points = 1,
    description = "Hear Monty Mole's final plea to save your game",
    id = 514555, badge = "582213", published = "4/23/2025 7:34:36 PM", modified = "4/23/2025 7:34:36 PM",
    trigger = inHubWorld() && subMapID() == 1 && resettiTracker() >= 3 && gCurrDialogID() == 319 &&
              prev(gDialogState()) == 6 && gDialogState() == 0
)