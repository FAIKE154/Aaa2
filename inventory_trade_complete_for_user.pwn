
#include <a_samp>
#include <a_players>
#include <a_chat>
#include <a_commands>

#define MAX_INV_SLOTS 36 // 3 páginas * 12 slots = 36
#define SLOTS_PER_PAGE 12
#define MAX_INVENTORY_TD 22

// Forwards
forward ShowPlayerInventory(playerid);
forward ClosePlayerInventory(playerid);
forward UpdateInventoryPageIndicator(playerid);
forward RefreshInventoryItems(playerid);
forward UpdateItemHighlight(playerid);
forward OnPlayerClickPlayerTextDraw(playerid, PlayerText:playertextid);
forward UseSelectedItem(playerid, slot);
forward DropSelectedItem(playerid, slot);
forward ShowNearbyPlayersForTrade(playerid);
forward OnDialogResponse(playerid, dialogid, response, listitem, inputtext[]);
forward OnPlayerCommandText(playerid, cmdtext[]);
forward StartTrade(playerA, playerB);
forward ShowTradeUI(playerid);
forward ToggleTradeOffer(playerid, slot);
forward CompleteTrade(pA, pB);
forward CancelTrade(playerid);
forward EndTradeSession(pA, pB);
forward CommandGPS(playerid);
forward OpenHelpMenu(playerid);
forward OnPlayerKeyStateChange(playerid, newkeys, oldkeys);

// Include the user's TextDraws (global + player creation function)
// We'll wrap the player textdraw creation in a function CreatePlayerInventoryTextDraws(playerid)
// The uploaded file contained both global and player textdraw code; we'll adapt.


public CreateGlobalTextDraws()
{
    //Global TextDraws: 
    new Text:InvPlayer[6];
    InvPlayer[0] = TextDrawCreate(82.799972, 149.679962, "box");
    TextDrawLetterSize(InvPlayer[0], 0.000000, 16.479993);
    TextDrawTextSize(InvPlayer[0], 505.000000, 0.000000);
    TextDrawAlignment(InvPlayer[0], 1);
    TextDrawColor(InvPlayer[0], -1);
    TextDrawUseBox(InvPlayer[0], 1);
    TextDrawBoxColor(InvPlayer[0], 200);
    TextDrawSetShadow(InvPlayer[0], 0);
    TextDrawBackgroundColor(InvPlayer[0], 255);
    TextDrawFont(InvPlayer[0], 1);
    TextDrawSetProportional(InvPlayer[0], 1);
    InvPlayer[1] = TextDrawCreate(198.199996, 153.326797, "box");
    TextDrawLetterSize(InvPlayer[1], 0.000000, 15.520082);
    TextDrawTextSize(InvPlayer[1], 499.000000, 0.000000);
    TextDrawAlignment(InvPlayer[1], 1);
    TextDrawColor(InvPlayer[1], -1);
    TextDrawUseBox(InvPlayer[1], 1);
    TextDrawBoxColor(InvPlayer[1], 41215);
    TextDrawSetShadow(InvPlayer[1], 0);
    TextDrawBackgroundColor(InvPlayer[1], 255);
    TextDrawFont(InvPlayer[1], 1);
    TextDrawSetProportional(InvPlayer[1], 1);
    InvPlayer[2] = TextDrawCreate(514.199523, 169.006820, "box");
    TextDrawLetterSize(InvPlayer[2], 0.000000, 1.440078);
    TextDrawTextSize(InvPlayer[2], 589.000000, 0.000000);
    TextDrawAlignment(InvPlayer[2], 1);
    TextDrawColor(InvPlayer[2], -1);
    TextDrawUseBox(InvPlayer[2], 1);
    TextDrawBoxColor(InvPlayer[2], 41215);
    TextDrawSetShadow(InvPlayer[2], 0);
    TextDrawBackgroundColor(InvPlayer[2], 255);
    TextDrawFont(InvPlayer[2], 1);
    TextDrawSetProportional(InvPlayer[2], 1);
    InvPlayer[3] = TextDrawCreate(514.303833, 193.253509, "box");
    TextDrawLetterSize(InvPlayer[3], 0.000000, 1.440078);
    TextDrawTextSize(InvPlayer[3], 590.199462, 0.000000);
    TextDrawAlignment(InvPlayer[3], 1);
    TextDrawColor(InvPlayer[3], -1);
    TextDrawUseBox(InvPlayer[3], 1);
    TextDrawBoxColor(InvPlayer[3], 41215);
    TextDrawSetShadow(InvPlayer[3], 0);
    TextDrawBackgroundColor(InvPlayer[3], 255);
    TextDrawFont(InvPlayer[3], 1);
    TextDrawSetProportional(InvPlayer[3], 1);
    InvPlayer[4] = TextDrawCreate(514.303833, 218.155029, "box");
    TextDrawLetterSize(InvPlayer[4], 0.000000, 1.440078);
    TextDrawTextSize(InvPlayer[4], 590.199462, 0.000000);
    TextDrawAlignment(InvPlayer[4], 1);
    TextDrawColor(InvPlayer[4], -1);
    TextDrawUseBox(InvPlayer[4], 1);
    TextDrawBoxColor(InvPlayer[4], 41215);
    TextDrawSetShadow(InvPlayer[4], 0);
    TextDrawBackgroundColor(InvPlayer[4], 255);
    TextDrawFont(InvPlayer[4], 1);
    TextDrawSetProportional(InvPlayer[4], 1);
    InvPlayer[5] = TextDrawCreate(460.402435, 302.839996, "LD_BEAT:chit");
    TextDrawTextSize(InvPlayer[5], 21.000000, 19.000000);
    TextDrawAlignment(InvPlayer[5], 1);
    TextDrawColor(InvPlayer[5], -2139062017);
    TextDrawSetShadow(InvPlayer[5], 0);
    TextDrawBackgroundColor(InvPlayer[5], 255);
    TextDrawFont(InvPlayer[5], 4);
    TextDrawSetProportional(InvPlayer[5], 0);
    TextDrawSetSelectable(InvPlayer[5], true);
    return 1;
}


public CreatePlayerInventoryTextDraws(playerid)
{
    //Player TextDraws: 
    new PlayerText:TDEditor_PTD[MAX_PLAYERS][22];
    TDEditor_PTD[playerid][0] = CreatePlayerTextDraw(playerid, 103.399406, 150.533477, "INVENTARIO");
    PlayerTextDrawLetterSize(playerid, TDEditor_PTD[playerid][0], 0.329598, 1.099732);
    PlayerTextDrawTextSize(playerid, TDEditor_PTD[playerid][0], -51.000000, 0.000000);
    PlayerTextDrawAlignment(playerid, TDEditor_PTD[playerid][0], 1);
    PlayerTextDrawColor(playerid, TDEditor_PTD[playerid][0], -1);
    PlayerTextDrawSetShadow(playerid, TDEditor_PTD[playerid][0], 0);
    PlayerTextDrawBackgroundColor(playerid, TDEditor_PTD[playerid][0], 255);
    PlayerTextDrawFont(playerid, TDEditor_PTD[playerid][0], 1);
    PlayerTextDrawSetProportional(playerid, TDEditor_PTD[playerid][0], 1);
    TDEditor_PTD[playerid][1] = CreatePlayerTextDraw(playerid, 91.499694, 160.579421, "");
    PlayerTextDrawTextSize(playerid, TDEditor_PTD[playerid][1], 90.000000, 90.000000);
    PlayerTextDrawAlignment(playerid, TDEditor_PTD[playerid][1], 1);
    PlayerTextDrawColor(playerid, TDEditor_PTD[playerid][1], -1);
    PlayerTextDrawSetShadow(playerid, TDEditor_PTD[playerid][1], 0);
    PlayerTextDrawBackgroundColor(playerid, TDEditor_PTD[playerid][1], 41215);
    PlayerTextDrawFont(playerid, TDEditor_PTD[playerid][1], 5);
    PlayerTextDrawSetProportional(playerid, TDEditor_PTD[playerid][1], 0);
    PlayerTextDrawSetPreviewModel(playerid, TDEditor_PTD[playerid][1], 0);
    PlayerTextDrawSetPreviewRot(playerid, TDEditor_PTD[playerid][1], 0.000000, 0.000000, 0.000000, 1.000000);
    TDEditor_PTD[playerid][2] = CreatePlayerTextDraw(playerid, 88.300521, 255.080368, "ajuda");
    PlayerTextDrawLetterSize(playerid, TDEditor_PTD[playerid][2], 0.400000, 1.600000);
    PlayerTextDrawTextSize(playerid, TDEditor_PTD[playerid][2], 141.000000, 0.000000);
    PlayerTextDrawAlignment(playerid, TDEditor_PTD[playerid][2], 1);
    PlayerTextDrawColor(playerid, TDEditor_PTD[playerid][2], -1);
    PlayerTextDrawUseBox(playerid, TDEditor_PTD[playerid][2], 1);
    PlayerTextDrawBoxColor(playerid, TDEditor_PTD[playerid][2], 41215);
    PlayerTextDrawSetShadow(playerid, TDEditor_PTD[playerid][2], 0);
    PlayerTextDrawBackgroundColor(playerid, TDEditor_PTD[playerid][2], 255);
    PlayerTextDrawFont(playerid, TDEditor_PTD[playerid][2], 2);
    PlayerTextDrawSetProportional(playerid, TDEditor_PTD[playerid][2], 1);
    PlayerTextDrawSetSelectable(playerid, TDEditor_PTD[playerid][2], true);
    TDEditor_PTD[playerid][3] = CreatePlayerTextDraw(playerid, 88.100524, 277.181701, "gps");
    PlayerTextDrawLetterSize(playerid, TDEditor_PTD[playerid][3], 0.400000, 1.600000);
    PlayerTextDrawTextSize(playerid, TDEditor_PTD[playerid][3], 122.000000, 0.000000);
    PlayerTextDrawAlignment(playerid, TDEditor_PTD[playerid][3], 1);
    PlayerTextDrawColor(playerid, TDEditor_PTD[playerid][3], -1);
    PlayerTextDrawUseBox(playerid, TDEditor_PTD[playerid][3], 1);
    PlayerTextDrawBoxColor(playerid, TDEditor_PTD[playerid][3], 41215);
    PlayerTextDrawSetShadow(playerid, TDEditor_PTD[playerid][3], 0);
    PlayerTextDrawBackgroundColor(playerid, TDEditor_PTD[playerid][3], 255);
    PlayerTextDrawFont(playerid, TDEditor_PTD[playerid][3], 2);
    PlayerTextDrawSetProportional(playerid, TDEditor_PTD[playerid][3], 1);
    PlayerTextDrawSetSelectable(playerid, TDEditor_PTD[playerid][3], true);
    TDEditor_PTD[playerid][4] = CreatePlayerTextDraw(playerid, 528.897705, 168.921096, "usar");
    PlayerTextDrawLetterSize(playerid, TDEditor_PTD[playerid][4], 0.400000, 1.430000);
    PlayerTextDrawTextSize(playerid, TDEditor_PTD[playerid][4], 572.000000, 0.000000);
    PlayerTextDrawAlignment(playerid, TDEditor_PTD[playerid][4], 1);
    PlayerTextDrawColor(playerid, TDEditor_PTD[playerid][4], -1);
    PlayerTextDrawUseBox(playerid, TDEditor_PTD[playerid][4], 1);
    PlayerTextDrawBoxColor(playerid, TDEditor_PTD[playerid][4], 41215);
    PlayerTextDrawSetShadow(playerid, TDEditor_PTD[playerid][4], 0);
    PlayerTextDrawBackgroundColor(playerid, TDEditor_PTD[playerid][4], 255);
    PlayerTextDrawFont(playerid, TDEditor_PTD[playerid][4], 2);
    PlayerTextDrawSetProportional(playerid, TDEditor_PTD[playerid][4], 1);
    PlayerTextDrawSetSelectable(playerid, TDEditor_PTD[playerid][4], true);
    TDEditor_PTD[playerid][5] = CreatePlayerTextDraw(playerid, 519.402648, 192.781356, "dropar");
    PlayerTextDrawLetterSize(playerid, TDEditor_PTD[playerid][5], 0.400000, 1.500000);
    PlayerTextDrawTextSize(playerid, TDEditor_PTD[playerid][5], 584.000000, 0.000000);
    PlayerTextDrawAlignment(playerid, TDEditor_PTD[playerid][5], 1);
    PlayerTextDrawColor(playerid, TDEditor_PTD[playerid][5], -1);
    PlayerTextDrawUseBox(playerid, TDEditor_PTD[playerid][5], 1);
    PlayerTextDrawBoxColor(playerid, TDEditor_PTD[playerid][5], 41215);
    PlayerTextDrawSetShadow(playerid, TDEditor_PTD[playerid][5], 0);
    PlayerTextDrawBackgroundColor(playerid, TDEditor_PTD[playerid][5], 255);
    PlayerTextDrawFont(playerid, TDEditor_PTD[playerid][5], 2);
    PlayerTextDrawSetProportional(playerid, TDEditor_PTD[playerid][5], 1);
    PlayerTextDrawSetSelectable(playerid, TDEditor_PTD[playerid][5], true);
    TDEditor_PTD[playerid][6] = CreatePlayerTextDraw(playerid, 524.308654, 218.321395, "trade");
    PlayerTextDrawLetterSize(playerid, TDEditor_PTD[playerid][6], 0.400000, 1.360000);
    PlayerTextDrawTextSize(playerid, TDEditor_PTD[playerid][6], 581.000000, 0.000000);
    PlayerTextDrawAlignment(playerid, TDEditor_PTD[playerid][6], 1);
    PlayerTextDrawColor(playerid, TDEditor_PTD[playerid][6], -1);
    PlayerTextDrawUseBox(playerid, TDEditor_PTD[playerid][6], 1);
    PlayerTextDrawBoxColor(playerid, TDEditor_PTD[playerid][6], 41215);
    PlayerTextDrawSetShadow(playerid, TDEditor_PTD[playerid][6], 0);
    PlayerTextDrawBackgroundColor(playerid, TDEditor_PTD[playerid][6], 255);
    PlayerTextDrawFont(playerid, TDEditor_PTD[playerid][6], 2);
    PlayerTextDrawSetProportional(playerid, TDEditor_PTD[playerid][6], 1);
    PlayerTextDrawSetSelectable(playerid, TDEditor_PTD[playerid][6], true);
    TDEditor_PTD[playerid][7] = CreatePlayerTextDraw(playerid, 198.599975, 156.493347, "");
    PlayerTextDrawTextSize(playerid, TDEditor_PTD[playerid][7], 71.000000, 42.000000);
    PlayerTextDrawAlignment(playerid, TDEditor_PTD[playerid][7], 1);
    PlayerTextDrawColor(playerid, TDEditor_PTD[playerid][7], -1);
    PlayerTextDrawSetShadow(playerid, TDEditor_PTD[playerid][7], 0);
    PlayerTextDrawBackgroundColor(playerid, TDEditor_PTD[playerid][7], 255);
    PlayerTextDrawFont(playerid, TDEditor_PTD[playerid][7], 5);
    PlayerTextDrawSetProportional(playerid, TDEditor_PTD[playerid][7], 0);
    PlayerTextDrawSetSelectable(playerid, TDEditor_PTD[playerid][7], true);
    PlayerTextDrawSetPreviewModel(playerid, TDEditor_PTD[playerid][7], 18631);
    PlayerTextDrawSetPreviewRot(playerid, TDEditor_PTD[playerid][7], 0.000000, 0.000000, 0.000000, 1.000000);
    TDEditor_PTD[playerid][8] = CreatePlayerTextDraw(playerid, 274.304595, 156.493347, "");
    PlayerTextDrawTextSize(playerid, TDEditor_PTD[playerid][8], 71.000000, 42.000000);
    PlayerTextDrawAlignment(playerid, TDEditor_PTD[playerid][8], 1);
    PlayerTextDrawColor(playerid, TDEditor_PTD[playerid][8], -1);
    PlayerTextDrawSetShadow(playerid, TDEditor_PTD[playerid][8], 0);
    PlayerTextDrawBackgroundColor(playerid, TDEditor_PTD[playerid][8], 255);
    PlayerTextDrawFont(playerid, TDEditor_PTD[playerid][8], 5);
    PlayerTextDrawSetProportional(playerid, TDEditor_PTD[playerid][8], 0);
    PlayerTextDrawSetSelectable(playerid, TDEditor_PTD[playerid][8], true);
    PlayerTextDrawSetPreviewModel(playerid, TDEditor_PTD[playerid][8], 18631);
    PlayerTextDrawSetPreviewRot(playerid, TDEditor_PTD[playerid][8], 0.000000, 0.000000, 0.000000, 1.000000);
    TDEditor_PTD[playerid][9] = CreatePlayerTextDraw(playerid, 350.009216, 156.493347, "");
    PlayerTextDrawTextSize(playerid, TDEditor_PTD[playerid][9], 71.000000, 42.000000);
    PlayerTextDrawAlignment(playerid, TDEditor_PTD[playerid][9], 1);
    PlayerTextDrawColor(playerid, TDEditor_PTD[playerid][9], -1);
    PlayerTextDrawSetShadow(playerid, TDEditor_PTD[playerid][9], 0);
    PlayerTextDrawBackgroundColor(playerid, TDEditor_PTD[playerid][9], 255);
    PlayerTextDrawFont(playerid, TDEditor_PTD[playerid][9], 5);
    PlayerTextDrawSetProportional(playerid, TDEditor_PTD[playerid][9], 0);
    PlayerTextDrawSetSelectable(playerid, TDEditor_PTD[playerid][9], true);
    PlayerTextDrawSetPreviewModel(playerid, TDEditor_PTD[playerid][9], 18631);
    PlayerTextDrawSetPreviewRot(playerid, TDEditor_PTD[playerid][9], 0.000000, 0.000000, 0.000000, 1.000000);
    TDEditor_PTD[playerid][10] = CreatePlayerTextDraw(playerid, 426.113861, 156.493347, "");
    PlayerTextDrawTextSize(playerid, TDEditor_PTD[playerid][10], 71.000000, 42.000000);
    PlayerTextDrawAlignment(playerid, TDEditor_PTD[playerid][10], 1);
    PlayerTextDrawColor(playerid, TDEditor_PTD[playerid][10], -1);
    PlayerTextDrawSetShadow(playerid, TDEditor_PTD[playerid][10], 0);
    PlayerTextDrawBackgroundColor(playerid, TDEditor_PTD[playerid][10], 255);
    PlayerTextDrawFont(playerid, TDEditor_PTD[playerid][10], 5);
    PlayerTextDrawSetProportional(playerid, TDEditor_PTD[playerid][10], 0);
    PlayerTextDrawSetSelectable(playerid, TDEditor_PTD[playerid][10], true);
    PlayerTextDrawSetPreviewModel(playerid, TDEditor_PTD[playerid][10], 18631);
    PlayerTextDrawSetPreviewRot(playerid, TDEditor_PTD[playerid][10], 0.000000, 0.000000, 0.000000, 1.000000);
    TDEditor_PTD[playerid][11] = CreatePlayerTextDraw(playerid, 198.599975, 202.796173, "");
    PlayerTextDrawTextSize(playerid, TDEditor_PTD[playerid][11], 71.000000, 42.000000);
    PlayerTextDrawAlignment(playerid, TDEditor_PTD[playerid][11], 1);
    PlayerTextDrawColor(playerid, TDEditor_PTD[playerid][11], -1);
    PlayerTextDrawSetShadow(playerid, TDEditor_PTD[playerid][11], 0);
    PlayerTextDrawBackgroundColor(playerid, TDEditor_PTD[playerid][11], 255);
    PlayerTextDrawFont(playerid, TDEditor_PTD[playerid][11], 5);
    PlayerTextDrawSetProportional(playerid, TDEditor_PTD[playerid][11], 0);
    PlayerTextDrawSetSelectable(playerid, TDEditor_PTD[playerid][11], true);
    PlayerTextDrawSetPreviewModel(playerid, TDEditor_PTD[playerid][11], 18631);
    PlayerTextDrawSetPreviewRot(playerid, TDEditor_PTD[playerid][11], 0.000000, 0.000000, 0.000000, 1.000000);
    TDEditor_PTD[playerid][12] = CreatePlayerTextDraw(playerid, 274.204589, 202.796173, "");
    PlayerTextDrawTextSize(playerid, TDEditor_PTD[playerid][12], 71.000000, 42.000000);
    PlayerTextDrawAlignment(playerid, TDEditor_PTD[playerid][12], 1);
    PlayerTextDrawColor(playerid, TDEditor_PTD[playerid][12], -1);
    PlayerTextDrawSetShadow(playerid, TDEditor_PTD[playerid][12], 0);
    PlayerTextDrawBackgroundColor(playerid, TDEditor_PTD[playerid][12], 255);
    PlayerTextDrawFont(playerid, TDEditor_PTD[playerid][12], 5);
    PlayerTextDrawSetProportional(playerid, TDEditor_PTD[playerid][12], 0);
    PlayerTextDrawSetSelectable(playerid, TDEditor_PTD[playerid][12], true);
    PlayerTextDrawSetPreviewModel(playerid, TDEditor_PTD[playerid][12], 18631);
    PlayerTextDrawSetPreviewRot(playerid, TDEditor_PTD[playerid][12], 0.000000, 0.000000, 0.000000, 1.000000);
    TDEditor_PTD[playerid][13] = CreatePlayerTextDraw(playerid, 350.009216, 202.796173, "");
    PlayerTextDrawTextSize(playerid, TDEditor_PTD[playerid][13], 71.000000, 42.000000);
    PlayerTextDrawAlignment(playerid, TDEditor_PTD[playerid][13], 1);
    PlayerTextDrawColor(playerid, TDEditor_PTD[playerid][13], -1);
    PlayerTextDrawSetShadow(playerid, TDEditor_PTD[playerid][13], 0);
    PlayerTextDrawBackgroundColor(playerid, TDEditor_PTD[playerid][13], 255);
    PlayerTextDrawFont(playerid, TDEditor_PTD[playerid][13], 5);
    PlayerTextDrawSetProportional(playerid, TDEditor_PTD[playerid][13], 0);
    PlayerTextDrawSetSelectable(playerid, TDEditor_PTD[playerid][13], true);
    PlayerTextDrawSetPreviewModel(playerid, TDEditor_PTD[playerid][13], 18631);
    PlayerTextDrawSetPreviewRot(playerid, TDEditor_PTD[playerid][13], 0.000000, 0.000000, 0.000000, 1.000000);
    TDEditor_PTD[playerid][14] = CreatePlayerTextDraw(playerid, 425.813842, 202.049499, "");
    PlayerTextDrawTextSize(playerid, TDEditor_PTD[playerid][14], 71.000000, 42.000000);
    PlayerTextDrawAlignment(playerid, TDEditor_PTD[playerid][14], 1);
    PlayerTextDrawColor(playerid, TDEditor_PTD[playerid][14], -1);
    PlayerTextDrawSetShadow(playerid, TDEditor_PTD[playerid][14], 0);
    PlayerTextDrawBackgroundColor(playerid, TDEditor_PTD[playerid][14], 255);
    PlayerTextDrawFont(playerid, TDEditor_PTD[playerid][14], 5);
    PlayerTextDrawSetProportional(playerid, TDEditor_PTD[playerid][14], 0);
    PlayerTextDrawSetSelectable(playerid, TDEditor_PTD[playerid][14], true);
    PlayerTextDrawSetPreviewModel(playerid, TDEditor_PTD[playerid][14], 18631);
    PlayerTextDrawSetPreviewRot(playerid, TDEditor_PTD[playerid][14], 0.000000, 0.000000, 0.000000, 1.000000);
    TDEditor_PTD[playerid][15] = CreatePlayerTextDraw(playerid, 198.599975, 248.598968, "");
    PlayerTextDrawTextSize(playerid, TDEditor_PTD[playerid][15], 71.000000, 42.000000);
    PlayerTextDrawAlignment(playerid, TDEditor_PTD[playerid][15], 1);
    PlayerTextDrawColor(playerid, TDEditor_PTD[playerid][15], -1);
    PlayerTextDrawSetShadow(playerid, TDEditor_PTD[playerid][15], 0);
    PlayerTextDrawBackgroundColor(playerid, TDEditor_PTD[playerid][15], 255);
    PlayerTextDrawFont(playerid, TDEditor_PTD[playerid][15], 5);
    PlayerTextDrawSetProportional(playerid, TDEditor_PTD[playerid][15], 0);
    PlayerTextDrawSetSelectable(playerid, TDEditor_PTD[playerid][15], true);
    PlayerTextDrawSetPreviewModel(playerid, TDEditor_PTD[playerid][15], 18631);
    PlayerTextDrawSetPreviewRot(playerid, TDEditor_PTD[playerid][15], 0.000000, 0.000000, 0.000000, 1.000000);
    TDEditor_PTD[playerid][16] = CreatePlayerTextDraw(playerid, 274.004577, 248.598968, "");
    PlayerTextDrawTextSize(playerid, TDEditor_PTD[playerid][16], 71.000000, 42.000000);
    PlayerTextDrawAlignment(playerid, TDEditor_PTD[playerid][16], 1);
    PlayerTextDrawColor(playerid, TDEditor_PTD[playerid][16], -1);
    PlayerTextDrawSetShadow(playerid, TDEditor_PTD[playerid][16], 0);
    PlayerTextDrawBackgroundColor(playerid, TDEditor_PTD[playerid][16], 255);
    PlayerTextDrawFont(playerid, TDEditor_PTD[playerid][16], 5);
    PlayerTextDrawSetProportional(playerid, TDEditor_PTD[playerid][16], 0);
    PlayerTextDrawSetSelectable(playerid, TDEditor_PTD[playerid][16], true);
    PlayerTextDrawSetPreviewModel(playerid, TDEditor_PTD[playerid][16], 18631);
    PlayerTextDrawSetPreviewRot(playerid, TDEditor_PTD[playerid][16], 0.000000, 0.000000, 0.000000, 1.000000);
    TDEditor_PTD[playerid][17] = CreatePlayerTextDraw(playerid, 350.209228, 248.598968, "");
    PlayerTextDrawTextSize(playerid, TDEditor_PTD[playerid][17], 71.000000, 42.000000);
    PlayerTextDrawAlignment(playerid, TDEditor_PTD[playerid][17], 1);
    PlayerTextDrawColor(playerid, TDEditor_PTD[playerid][17], -1);
    PlayerTextDrawSetShadow(playerid, TDEditor_PTD[playerid][17], 0);
    PlayerTextDrawBackgroundColor(playerid, TDEditor_PTD[playerid][17], 255);
    PlayerTextDrawFont(playerid, TDEditor_PTD[playerid][17], 5);
    PlayerTextDrawSetProportional(playerid, TDEditor_PTD[playerid][17], 0);
    PlayerTextDrawSetSelectable(playerid, TDEditor_PTD[playerid][17], true);
    PlayerTextDrawSetPreviewModel(playerid, TDEditor_PTD[playerid][17], 18631);
    PlayerTextDrawSetPreviewRot(playerid, TDEditor_PTD[playerid][17], 0.000000, 0.000000, 0.000000, 1.000000);
    TDEditor_PTD[playerid][18] = CreatePlayerTextDraw(playerid, 426.313873, 248.598968, "");
    PlayerTextDrawTextSize(playerid, TDEditor_PTD[playerid][18], 71.000000, 42.000000);
    PlayerTextDrawAlignment(playerid, TDEditor_PTD[playerid][18], 1);
    PlayerTextDrawColor(playerid, TDEditor_PTD[playerid][18], -1);
    PlayerTextDrawSetShadow(playerid, TDEditor_PTD[playerid][18], 0);
    PlayerTextDrawBackgroundColor(playerid, TDEditor_PTD[playerid][18], 255);
    PlayerTextDrawFont(playerid, TDEditor_PTD[playerid][18], 5);
    PlayerTextDrawSetProportional(playerid, TDEditor_PTD[playerid][18], 0);
    PlayerTextDrawSetSelectable(playerid, TDEditor_PTD[playerid][18], true);
    PlayerTextDrawSetPreviewModel(playerid, TDEditor_PTD[playerid][18], 18631);
    PlayerTextDrawSetPreviewRot(playerid, TDEditor_PTD[playerid][18], 0.000000, 0.000000, 0.000000, 1.000000);
    TDEditor_PTD[playerid][19] = CreatePlayerTextDraw(playerid, 459.500549, 132.059967, "FECHAR");
    PlayerTextDrawLetterSize(playerid, TDEditor_PTD[playerid][19], 0.350398, 1.137065);
    PlayerTextDrawTextSize(playerid, TDEditor_PTD[playerid][19], 505.000000, 0.000000);
    PlayerTextDrawAlignment(playerid, TDEditor_PTD[playerid][19], 1);
    PlayerTextDrawColor(playerid, TDEditor_PTD[playerid][19], -1);
    PlayerTextDrawUseBox(playerid, TDEditor_PTD[playerid][19], 1);
    PlayerTextDrawBoxColor(playerid, TDEditor_PTD[playerid][19], 255);
    PlayerTextDrawSetShadow(playerid, TDEditor_PTD[playerid][19], 0);
    PlayerTextDrawBackgroundColor(playerid, TDEditor_PTD[playerid][19], 255);
    PlayerTextDrawFont(playerid, TDEditor_PTD[playerid][19], 1);
    PlayerTextDrawSetProportional(playerid, TDEditor_PTD[playerid][19], 1);
    PlayerTextDrawSetSelectable(playerid, TDEditor_PTD[playerid][19], true);
    TDEditor_PTD[playerid][20] = CreatePlayerTextDraw(playerid, 420.199981, 302.839996, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, TDEditor_PTD[playerid][20], 21.000000, 19.000000);
    PlayerTextDrawAlignment(playerid, TDEditor_PTD[playerid][20], 1);
    PlayerTextDrawColor(playerid, TDEditor_PTD[playerid][20], 41215);
    PlayerTextDrawSetShadow(playerid, TDEditor_PTD[playerid][20], 0);
    PlayerTextDrawBackgroundColor(playerid, TDEditor_PTD[playerid][20], 255);
    PlayerTextDrawFont(playerid, TDEditor_PTD[playerid][20], 4);
    PlayerTextDrawSetProportional(playerid, TDEditor_PTD[playerid][20], 0);
    PlayerTextDrawSetSelectable(playerid, TDEditor_PTD[playerid][20], true);
    TDEditor_PTD[playerid][21] = CreatePlayerTextDraw(playerid, 439.901184, 302.839996, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, TDEditor_PTD[playerid][21], 21.000000, 19.000000);
    PlayerTextDrawAlignment(playerid, TDEditor_PTD[playerid][21], 1);
    PlayerTextDrawColor(playerid, TDEditor_PTD[playerid][21], -2139062017);
    PlayerTextDrawSetShadow(playerid, TDEditor_PTD[playerid][21], 0);
    PlayerTextDrawBackgroundColor(playerid, TDEditor_PTD[playerid][21], 255);
    PlayerTextDrawFont(playerid, TDEditor_PTD[playerid][21], 4);
    PlayerTextDrawSetProportional(playerid, TDEditor_PTD[playerid][21], 0);
    PlayerTextDrawSetSelectable(playerid, TDEditor_PTD[playerid][21], true);
    //Total textdraws exported: 28 (6 global textdraws / 22 player textdraws) ~ 11/2/2025 ~ 18:22:26
    TDEditor V1.18 BY ADRI1
    return 1;
}



// Inventory data
new PlayerText:TDEditor_PTD[MAX_PLAYERS][MAX_INVENTORY_TD];
new Text:InvPlayer[6];

new bool:PlayerInventoryOpened[MAX_PLAYERS];
new PlayerInventoryPage[MAX_PLAYERS];
new SelectedItem[MAX_PLAYERS]; // slot atual selecionado (0..35) ou -1
new InventoryItemID[MAX_PLAYERS][MAX_INV_SLOTS];
new InventoryItemModel[MAX_PLAYERS][MAX_INV_SLOTS];
new InventoryItemName[MAX_PLAYERS][MAX_INV_SLOTS][32];

// Trade
new IsTrading[MAX_PLAYERS];
new TradePartner[MAX_PLAYERS];
new TradeOffer[MAX_PLAYERS][MAX_INV_SLOTS];
new TradeConfirmed[MAX_PLAYERS];
new TradeSelectDialogId[MAX_PLAYERS];

// ---------- UTILIDADES INICIAIS ----------
public OnGameModeInit()
{
    CreateGlobalTextDraws();
    // nothing else for now
    return 1;
}

stock SetInventoryItem(playerid, slot, itemid, model, const name[])
{
    if(slot < 0 || slot >= MAX_INV_SLOTS) return 0;
    InventoryItemID[playerid][slot] = itemid;
    InventoryItemModel[playerid][slot] = model;
    strmid(InventoryItemName[playerid][slot], name, 0, 31);
    return 1;
}

stock ClearInventoryItem(playerid, slot)
{
    if(slot < 0 || slot >= MAX_INV_SLOTS) return 0;
    InventoryItemID[playerid][slot] = 0;
    InventoryItemModel[playerid][slot] = 0;
    InventoryItemName[playerid][slot][0] = '\0';
    return 1;
}

// Persistence
SavePlayerInventory(playerid)
{
    new filename[64];
    format(filename, sizeof(filename), "filterscripts/inv_player_%d.txt", playerid);
    new file = fopen(filename, io_write);
    if(!file) return 0;
    for(new s = 0; s < MAX_INV_SLOTS; s++)
    {
        new line[128];
        format(line, sizeof(line), "%d,%d,%d,%s\n", s, InventoryItemID[playerid][s], InventoryItemModel[playerid][s], InventoryItemName[playerid][s]);
        fwrite(file, line);
    }
    fclose(file);
    return 1;
}

LoadPlayerInventory(playerid)
{
    new filename[64];
    format(filename, sizeof(filename), "filterscripts/inv_player_%d.txt", playerid);
    new file = fopen(filename, io_read);
    if(!file) return 0;
    new buffer[256];
    while(!feof(file))
    {
        if(fgets(buffer, sizeof(buffer), file) == NULL) break;
        new s, itemid, model;
        new name[32];
        sscanf(buffer, "%d,%d,%d,%s", s, itemid, model, name);
        InventoryItemID[playerid][s] = itemid;
        InventoryItemModel[playerid][s] = model;
        strmid(InventoryItemName[playerid][s], name, 0, 31);
    }
    fclose(file);
    return 1;
}

// OnPlayerConnect/Disconnect
public OnPlayerConnect(playerid)
{
    CreatePlayerInventoryTextDraws(playerid);
    LoadPlayerInventory(playerid);
    return 1;
}

public OnPlayerDisconnect(playerid, reason)
{
    SavePlayerInventory(playerid);
    return 1;
}

// Show/Close inventory
public ShowPlayerInventory(playerid)
{
    if(!IsPlayerConnected(playerid)) return 0;
    if(PlayerInventoryOpened[playerid]) return 0;
    PlayerInventoryOpened[playerid] = true;

    for(new i = 0; i < MAX_INVENTORY_TD; i++)
        ShowPlayerTextDraw(playerid, TDEditor_PTD[playerid][i]);

    // preview model update: slot 7 used as main preview in your layout
    PlayerTextDrawSetPreviewModel(playerid, TDEditor_PTD[playerid][7], GetPlayerSkin(playerid));

    PlayerInventoryPage[playerid] = 0;
    SelectedItem[playerid] = -1;
    UpdateInventoryPageIndicator(playerid);
    RefreshInventoryItems(playerid);
    return 1;
}

public ClosePlayerInventory(playerid)
{
    if(!IsPlayerConnected(playerid)) return 0;
    if(!PlayerInventoryOpened[playerid]) return 0;

    if(IsTrading[playerid] && TradePartner[playerid] != -1)
    {
        CancelTrade(playerid);
    }

    PlayerInventoryOpened[playerid] = false;
    for(new i = 0; i < MAX_INVENTORY_TD; i++)
        HidePlayerTextDraw(playerid, TDEditor_PTD[playerid][i]);

    SelectedItem[playerid] = -1;
    return 1;
}

// Pages indicator (assuming TDEditor_PTD[playerid][20..22] are the dots, adjust if needed)
UpdateInventoryPageIndicator(playerid)
{
    for(new i = 0; i < 3; i++)
    {
        new idx = 20 + i; // adjust if your indices differ
        if(idx >= MAX_INVENTORY_TD) break;
        new td = TDEditor_PTD[playerid][idx];
        if(PlayerInventoryPage[playerid] == i)
            PlayerTextDrawColor(playerid, td, 0x00BFFFEE);
        else
            PlayerTextDrawColor(playerid, td, 0xAAAAAAEE);
    }
}

// Refresh items display (slots 7..18)
RefreshInventoryItems(playerid)
{
    new page = PlayerInventoryPage[playerid];
    new startSlot = page * SLOTS_PER_PAGE;

    for(new i = 0; i < SLOTS_PER_PAGE; i++)
    {
        new invslot = startSlot + i;
        new td = TDEditor_PTD[playerid][7 + i];
        if(InventoryItemID[playerid][invslot] != 0)
            PlayerTextDrawSetPreviewModel(playerid, td, InventoryItemModel[playerid][invslot]);
        else
            PlayerTextDrawSetPreviewModel(playerid, td, 18631);
        PlayerTextDrawColor(playerid, td, -1);
    }

    // if trading, show partner panel
    if(IsTrading[playerid] && TradePartner[playerid] != -1)
        UpdateTradePreviewForPartner(playerid);

    return 1;
}

UpdateTradePreviewForPartner(playerid)
{
    new partner = TradePartner[playerid];
    if(partner == -1 || !IsPlayerConnected(partner)) return 0;
    new partnerPage = PlayerInventoryPage[partner];
    new start = partnerPage * SLOTS_PER_PAGE;
    // fill right half 13..18 with partner models (adjust indices if needed)
    for(new i = 0; i < 6; i++)
    {
        new invslot = start + (i + 6);
        new td = TDEditor_PTD[playerid][13 + i];
        if(InventoryItemID[partner][invslot] != 0)
            PlayerTextDrawSetPreviewModel(playerid, td, InventoryItemModel[partner][invslot]);
        else
            PlayerTextDrawSetPreviewModel(playerid, td, 18631);
    }
    return 1;
}

UpdateItemHighlight(playerid)
{
    new page = PlayerInventoryPage[playerid];
    new startSlot = page * SLOTS_PER_PAGE;
    for(new i = 0; i < SLOTS_PER_PAGE; i++)
    {
        new td = TDEditor_PTD[playerid][7 + i];
        new slot = startSlot + i;
        if(SelectedItem[playerid] == slot)
            PlayerTextDrawColor(playerid, td, 0x00BFFFEE);
        else
            PlayerTextDrawColor(playerid, td, -1);
    }
}

// Click handling
public OnPlayerClickPlayerTextDraw(playerid, PlayerText:playertextid)
{
    if(!PlayerInventoryOpened[playerid]) return 0;

    if(playertextid == TDEditor_PTD[playerid][2]) // ajuda
    {
        ClosePlayerInventory(playerid);
        OpenHelpMenu(playerid);
        return 1;
    }
    if(playertextid == TDEditor_PTD[playerid][3]) // gps
    {
        ClosePlayerInventory(playerid);
        CommandGPS(playerid);
        return 1;
    }
    if(playertextid == TDEditor_PTD[playerid][4]) // usar
    {
        if(SelectedItem[playerid] != -1)
            UseSelectedItem(playerid, SelectedItem[playerid]);
        else
            SendClientMessage(playerid, 0xFF0000FF, "Nenhum item selecionado!");
        return 1;
    }
    if(playertextid == TDEditor_PTD[playerid][5]) // dropar
    {
        if(SelectedItem[playerid] != -1)
            DropSelectedItem(playerid, SelectedItem[playerid]);
        else
            SendClientMessage(playerid, 0xFF0000FF, "Nenhum item selecionado!");
        return 1;
    }
    if(playertextid == TDEditor_PTD[playerid][6]) // trade
    {
        ShowNearbyPlayersForTrade(playerid);
        return 1;
    }
    if(playertextid == TDEditor_PTD[playerid][19]) // fechar
    {
        ClosePlayerInventory(playerid);
        return 1;
    }
    // page dots: assuming indices 20,21,22 are dots
    if(playertextid == TDEditor_PTD[playerid][20])
    {
        PlayerInventoryPage[playerid] = 0;
        UpdateInventoryPageIndicator(playerid);
        RefreshInventoryItems(playerid);
        SelectedItem[playerid] = -1;
        UpdateItemHighlight(playerid);
        return 1;
    }
    if(playertextid == TDEditor_PTD[playerid][21])
    {
        PlayerInventoryPage[playerid] = 1;
        UpdateInventoryPageIndicator(playerid);
        RefreshInventoryItems(playerid);
        SelectedItem[playerid] = -1;
        UpdateItemHighlight(playerid);
        return 1;
    }
    if(playertextid == TDEditor_PTD[playerid][22])
    {
        PlayerInventoryPage[playerid] = 2;
        UpdateInventoryPageIndicator(playerid);
        RefreshInventoryItems(playerid);
        SelectedItem[playerid] = -1;
        UpdateItemHighlight(playerid);
        return 1;
    }

    // item slots 7..18 clickable
    for(new i = 0; i < SLOTS_PER_PAGE; i++)
    {
        if(playertextid == TDEditor_PTD[playerid][7 + i])
        {
            new slotGlobal = PlayerInventoryPage[playerid] * SLOTS_PER_PAGE + i;
            if(!IsTrading[playerid])
            {
                SelectedItem[playerid] = slotGlobal;
                UpdateItemHighlight(playerid);
            }
            else
            {
                if(i < 6)
                    ToggleTradeOffer(playerid, slotGlobal);
                else
                    SendClientMessage(playerid, 0xFFAAAAFF, "Esse painel pertence ao outro jogador.");
            }
            return 1;
        }
    }
    return 1;
}

// Use / Drop
UseSelectedItem(playerid, slot)
{
    if(slot < 0 || slot >= MAX_INV_SLOTS) return 0;
    if(InventoryItemID[playerid][slot] == 0)
    {
        SendClientMessage(playerid, 0xFF0000FF, "Slot vazio!");
        return 0;
    }
    new msg[128];
    format(msg, sizeof(msg), "Você usou: %s", InventoryItemName[playerid][slot]);
    SendClientMessage(playerid, 0x00FF00FF, msg);
    // if consumable, remove:
    // ClearInventoryItem(playerid, slot);
    RefreshInventoryItems(playerid);
    return 1;
}

DropSelectedItem(playerid, slot)
{
    if(slot < 0 || slot >= MAX_INV_SLOTS) return 0;
    if(InventoryItemID[playerid][slot] == 0)
    {
        SendClientMessage(playerid, 0xFF0000FF, "Slot vazio!");
        return 0;
    }
    new Float:x, Float:y, Float:z;
    GetPlayerPos(playerid, x, y, z);
    CreatePickup(1272, 3, x, y, z, -1);
    new msg[128];
    format(msg, sizeof(msg), "Você dropou: %s", InventoryItemName[playerid][slot]);
    SendClientMessage(playerid, 0x00FF00FF, msg);
    ClearInventoryItem(playerid, slot);
    RefreshInventoryItems(playerid);
    return 1;
}

// Trade functions: show nearby players, dialogs, start, toggle offer, confirm, complete, cancel
ShowNearbyPlayersForTrade(playerid)
{
    new list[4096];
    list[0] = '\0';
    new count = 0;
    new Float:px, Float:py, Float:pz;
    GetPlayerPos(playerid, px, py, pz);
    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(!IsPlayerConnected(i) || i == playerid) continue;
        new Float:ox, Float:oy, Float:oz;
        GetPlayerPos(i, ox, oy, oz);
        new Float:dist = GetDistance3D(px, py, pz, ox, oy, oz);
        if(dist <= 10.0)
        {
            new tmp[64];
            format(tmp, sizeof(tmp), "%s (id:%d)\n", GetPlayerName(i), i);
            strcat(list, tmp, sizeof(list));
            count++;
        }
    }
    if(count == 0)
    {
        SendClientMessage(playerid, 0xFF0000FF, "Nenhum jogador próximo para trade.");
        return 0;
    }
    TradeSelectDialogId[playerid] = ShowPlayerDialog(playerid, 900 + playerid, DIALOG_STYLE_LIST, "Escolha jogador próximo", list, "Selecionar", "Cancelar");
    return 1;
}

public OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
    if(dialogid == 900 + playerid)
    {
        if(response)
        {
            // map listitem -> player
            new players[64];
            new count = 0;
            new Float:px, Float:py, Float:pz;
            GetPlayerPos(playerid, px, py, pz);
            for(new i = 0; i < MAX_PLAYERS; i++)
            {
                if(!IsPlayerConnected(i) || i == playerid) continue;
                new Float:ox, Float:oy, Float:oz;
                GetPlayerPos(i, ox, oy, oz);
                new Float:dist = GetDistance3D(px, py, pz, ox, oy, oz);
                if(dist <= 10.0)
                {
                    players[count] = i;
                    count++;
                }
            }
            if(listitem >= 0 && listitem < count)
            {
                new target = players[listitem];
                SendClientMessage(playerid, 0xFFFFFF00, "Pedido de trade enviado para %s (id:%d).", GetPlayerName(target), target);
                SendClientMessage(target, 0x00FF00FF, "{FFFFFF}[TRADE] Você recebeu um pedido de trade de {00BFFF}%s{FFFFFF}. Use /tradeaccept %d para aceitar.", GetPlayerName(playerid), playerid);
                return 1;
            }
        }
        else
        {
            SendClientMessage(playerid, 0xFF0000FF, "Trade cancelado.");
        }
        TradeSelectDialogId[playerid] = -1;
        return 1;
    }
    return 1;
}

public OnPlayerCommandText(playerid, cmdtext[])
{
    new cmd[32];
    gettok(cmdtext, cmd, sizeof(cmd), 1, " ");
    if(strcmp("/trade", cmd, true) == 0)
    {
        new targetStr[16];
        if(gettok(cmdtext, targetStr, sizeof(targetStr), 2, " ") == 0)
        {
            SendClientMessage(playerid, 0xFF0000FF, "Use: /trade <playerid>");
            return 1;
        }
        new target = strval(targetStr);
        if(!IsPlayerConnected(target))
        {
            SendClientMessage(playerid, 0xFF0000FF, "Player não conectado.");
            return 1;
        }
        SendClientMessage(target, 0x00FF00FF, "{FFFFFF}[TRADE] Você recebeu um pedido de trade de {00BFFF}%s{FFFFFF}. Use /tradeaccept %d para aceitar.", GetPlayerName(playerid), playerid);
        SendClientMessage(playerid, 0xFFFFFF00, "Pedido de trade enviado para %s.", GetPlayerName(target));
        return 1;
    }
    else if(strcmp("/tradeaccept", cmd, true) == 0)
    {
        new targetStr[16];
        if(gettok(cmdtext, targetStr, sizeof(targetStr), 2, " ") == 0)
        {
            SendClientMessage(playerid, 0xFF0000FF, "Use: /tradeaccept <playerid>");
            return 1;
        }
        new target = strval(targetStr);
        if(!IsPlayerConnected(target))
        {
            SendClientMessage(playerid, 0xFF0000FF, "Player não conectado.");
            return 1;
        }
        StartTrade(target, playerid);
        return 1;
    }
    else if(strcmp("/tradeconfirm", cmd, true) == 0)
    {
        if(!IsTrading[playerid])
        {
            SendClientMessage(playerid, 0xFF0000FF, "Você não está em uma trade.");
            return 1;
        }
        TradeConfirmed[playerid] = 1;
        SendClientMessage(playerid, 0x00FF00FF, "Você confirmou a trade. Aguardando o outro jogador...");
        new partner = TradePartner[playerid];
        if(partner != -1 && TradeConfirmed[partner])
        {
            CompleteTrade(playerid, partner);
        }
        return 1;
    }
    else if(strcmp("/tradecancel", cmd, true) == 0)
    {
        if(IsTrading[playerid])
            CancelTrade(playerid);
        else
            SendClientMessage(playerid, 0xFF0000FF, "Você não está em trade.");
        return 1;
    }
    return 0;
}

StartTrade(playerA, playerB)
{
    if(IsTrading[playerA] || IsTrading[playerB])
    {
        SendClientMessage(playerA, 0xFF0000FF, "Um dos jogadores já está em trade.");
        return 0;
    }
    IsTrading[playerA] = true;
    IsTrading[playerB] = true;
    TradePartner[playerA] = playerB;
    TradePartner[playerB] = playerA;
    TradeConfirmed[playerA] = 0;
    TradeConfirmed[playerB] = 0;

    for(new s = 0; s < MAX_INV_SLOTS; s++)
    {
        TradeOffer[playerA][s] = 0;
        TradeOffer[playerB][s] = 0;
    }

    ShowTradeUI(playerA);
    ShowTradeUI(playerB);

    SendClientMessage(playerA, 0x00FF00FF, "Trade iniciado com %s. Adicione itens clicando nos seus slots (metade esquerda), confirme quando pronto.", GetPlayerName(playerB));
    SendClientMessage(playerB, 0x00FF00FF, "Trade iniciado com %s. Adicione itens clicando nos seus slots (metade esquerda), confirme quando pronto.", GetPlayerName(playerA));
    return 1;
}

ShowTradeUI(playerid)
{
    ShowPlayerInventory(playerid);
    SendClientMessage(playerid, 0xFFFFFF00, "Você está em trade. Clique nos seus slots (metade esquerda) para adicionar itens à oferta. Use /tradeconfirm para confirmar ou /tradecancel para cancelar.");
    return 1;
}

ToggleTradeOffer(playerid, slot)
{
    if(!IsTrading[playerid]) return 0;
    if(slot < 0 || slot >= MAX_INV_SLOTS) return 0;
    if(InventoryItemID[playerid][slot] == 0)
    {
        SendClientMessage(playerid, 0xFF0000FF, "Slot vazio!");
        return 0;
    }
    TradeOffer[playerid][slot] = !TradeOffer[playerid][slot];

    new page = PlayerInventoryPage[playerid];
    new start = page * SLOTS_PER_PAGE;
    if(slot >= start && slot < start + SLOTS_PER_PAGE)
    {
        new localIndex = slot - start;
        new td = TDEditor_PTD[playerid][7 + localIndex];
        if(TradeOffer[playerid][slot])
            PlayerTextDrawColor(playerid, td, 0x00FF00AA);
        else
            PlayerTextDrawColor(playerid, td, -1);
    }

    TradeConfirmed[playerid] = 0;
    new partner = TradePartner[playerid];
    if(partner != -1) TradeConfirmed[partner] = 0;

    SendClientMessage(playerid, 0x00FF00FF, "Oferta atualizada.");
    return 1;
}

CompleteTrade(pA, pB)
{
    if(!IsPlayerConnected(pA) || !IsPlayerConnected(pB)) return 0;

    new offeredA[36], offeredModelA[36];
    new offeredNameA[36][32];
    new cntA = 0;
    for(new s = 0; s < MAX_INV_SLOTS; s++)
    {
        if(TradeOffer[pA][s] && InventoryItemID[pA][s] != 0)
        {
            offeredA[cntA] = InventoryItemID[pA][s];
            offeredModelA[cntA] = InventoryItemModel[pA][s];
            strmid(offeredNameA[cntA], InventoryItemName[pA][s], 0, 31);
            cntA++;
        }
    }

    new offeredB[36], offeredModelB[36];
    new offeredNameB[36][32];
    new cntB = 0;
    for(new s = 0; s < MAX_INV_SLOTS; s++)
    {
        if(TradeOffer[pB][s] && InventoryItemID[pB][s] != 0)
        {
            offeredB[cntB] = InventoryItemID[pB][s];
            offeredModelB[cntB] = InventoryItemModel[pB][s];
            strmid(offeredNameB[cntB], InventoryItemName[pB][s], 0, 31);
            cntB++;
        }
    }

    for(new s = 0; s < MAX_INV_SLOTS; s++)
    {
        if(TradeOffer[pA][s]) ClearInventoryItem(pA, s);
        if(TradeOffer[pB][s]) ClearInventoryItem(pB, s);
    }

    new idx;
    for(new i = 0; i < cntA; i++)
    {
        idx = FindEmptySlot(pB);
        if(idx != -1)
            SetInventoryItem(pB, idx, offeredA[i], offeredModelA[i], offeredNameA[i]);
        else
            SendClientMessage(pB, 0xFF0000FF, "Inventário cheio! Item perdido (não há slot vazio).");
    }
    for(new i = 0; i < cntB; i++)
    {
        idx = FindEmptySlot(pA);
        if(idx != -1)
            SetInventoryItem(pA, idx, offeredB[i], offeredModelB[i], offeredNameB[i]);
        else
            SendClientMessage(pA, 0xFF0000FF, "Inventário cheio! Item perdido (não há slot vazio).");
    }

    SendClientMessage(pA, 0x00FF00FF, "Trade concluída com sucesso!");
    SendClientMessage(pB, 0x00FF00FF, "Trade concluída com sucesso!");

    EndTradeSession(pA, pB);
    return 1;
}

FindEmptySlot(playerid)
{
    for(new s = 0; s < MAX_INV_SLOTS; s++)
    {
        if(InventoryItemID[playerid][s] == 0) return s;
    }
    return -1;
}

CancelTrade(playerid)
{
    if(!IsTrading[playerid]) return 0;
    new partner = TradePartner[playerid];
    if(partner != -1 && IsPlayerConnected(partner))
    {
        SendClientMessage(partner, 0xFF0000FF, "Trade cancelada pelo outro jogador.");
        IsTrading[partner] = false;
        TradePartner[partner] = -1;
        TradeConfirmed[partner] = 0;
        for(new s = 0; s < MAX_INV_SLOTS; s++) TradeOffer[partner][s] = 0;
        ClosePlayerInventory(partner);
    }

    SendClientMessage(playerid, 0xFF0000FF, "Trade cancelada.");
    IsTrading[playerid] = false;
    TradePartner[playerid] = -1;
    TradeConfirmed[playerid] = 0;
    for(new s = 0; s < MAX_INV_SLOTS; s++) TradeOffer[playerid][s] = 0;
    ClosePlayerInventory(playerid);
    return 1;
}

EndTradeSession(pA, pB)
{
    IsTrading[pA] = false; TradePartner[pA] = -1; TradeConfirmed[pA] = 0;
    IsTrading[pB] = false; TradePartner[pB] = -1; TradeConfirmed[pB] = 0;
    for(new s = 0; s < MAX_INV_SLOTS; s++) { TradeOffer[pA][s] = 0; TradeOffer[pB][s] = 0; }
    RefreshInventoryItems(pA);
    RefreshInventoryItems(pB);
    ClosePlayerInventory(pA);
    ClosePlayerInventory(pB);
    return 1;
}

// GPS and Help
CommandGPS(playerid)
{
    SendClientMessage(playerid, 0xFFFFFF00, "Comando /GPS aberto!");
    return 1;
}

OpenHelpMenu(playerid)
{
    SendClientMessage(playerid, 0x00FF00FF, "=== MENU DE AJUDA ===");
    SendClientMessage(playerid, 0xFFFFFF00, "1. Como jogar");
    SendClientMessage(playerid, 0xFFFFFF00, "2. Comandos do servidor");
    SendClientMessage(playerid, 0xFFFFFF00, "3. Contato com Admins");
    return 1;
}

// Key Y to open/close inventory
public OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
    if((newkeys & KEY_YES) && !(oldkeys & KEY_YES))
    {
        if(!PlayerInventoryOpened[playerid])
            ShowPlayerInventory(playerid);
        else
            ClosePlayerInventory(playerid);
        return 1;
    }
    return 1;
}
