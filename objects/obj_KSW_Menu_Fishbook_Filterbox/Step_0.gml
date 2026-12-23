///@description Main

#region Selection
var swipeResult = scr_KSW_Menu_Component_Swipe();
#endregion

#region Variables
selectedXOffset = 0;

for (var i = 0; i < array_length(fullGrid); i++) {
	if i < currentGrid {
		for (var j = 0; j < array_length(fullGrid[i]); j++) {
			selectedXOffset += 1;
		}
	}
}
#endregion

#region Scale
image_xscale = min(image_xscale + (xScale * scaleSpd),xScale);
image_yscale = min(image_yscale + (yScale * scaleSpd),yScale);
#endregion

#region Close Offset
closeOffset = lerp(closeOffset,isClosed * 160,.1);
#endregion

#region Destroy Timer
if (destroyTimer != -1)
{
	destroyTimer = max(destroyTimer - speedMultFinal,0);
	if (destroyTimer == 0)
	{
		var nextNotif = ds_list_find_value(global.KSW_PopupQueue,0);
		if (nextNotif != undefined)
		{
			scr_KSW_UI_Notif_Create(ds_list_find_value(global.KSW_PopupQueue,0));
			
			ds_list_delete(global.KSW_PopupQueue,0);
		}
		
		instance_destroy();
		
		destroyTimer = -1;
	}
}
#endregion

#region Overlay
overlayAlpha = lerp(overlayAlpha,!isClosed * .75,.1);
#endregion

#region Texture
textureX = (textureX + textureSpd) % textureWidth;
#endregion

var xSize = sprite_get_width(spr_KSW_Menu_Fishbook_Filterbox_Back) * (image_xscale / 2);
var ySize = sprite_get_height(spr_KSW_Menu_Fishbook_Filterbox_Back) * (image_yscale / 2);

if (inputDelayTimer == -1)
{
	#region Up
	if ((!isClosed) and input_check_pressed("up",playerNum))
	{
		mousePressed = true;
		scr_PlaySfx(snd_KSW_BossHealth);
		
		selectedY -= 1;
		if selectedY < 0 selectedY = array_length(filterGrid[selectedX]) - 1;
		selected = filterGrid[selectedX][selectedY];
	}
	#endregion
	
	#region Down
	if ((!isClosed) and input_check_pressed("down",playerNum))
	{
		mousePressed = true;
		scr_PlaySfx(snd_KSW_BossHealth);
		
		selectedY += 1;
		if selectedY > array_length(filterGrid[selectedX]) - 1 selectedY = 0;
		selected = filterGrid[selectedX][selectedY];
	}
	#endregion
	
	#region Left
	if ((!isClosed) and input_check_pressed("left",playerNum))
	{
		mousePressed = true;
		scr_PlaySfx(snd_KSW_BossHealth);
		
		selectedX -= 1;
		if selectedX < 0 selectedX = array_length(filterGrid) - 1;
		
		if selectedY > array_length(filterGrid[selectedX]) - 1 selectedY = array_length(filterGrid[selectedX]) - 1;
		selected = filterGrid[selectedX][selectedY];
	}
	#endregion
	
	#region Right
	if ((!isClosed) and input_check_pressed("right",playerNum))
	{
		mousePressed = true;
		scr_PlaySfx(snd_KSW_BossHealth);
		
		selectedX += 1;
		if selectedX > array_length(filterGrid) - 1 selectedX = 0;
		
		if selectedY > array_length(filterGrid[selectedX]) - 1 selectedY = array_length(filterGrid[selectedX]) - 1;
		selected = filterGrid[selectedX][selectedY];
	}
	#endregion
	
	#region Check Click
	var drawPositionX = xx;
	var drawPositionY = yy;
	
	for (var i = 0; i < array_length(filterGrid); i++) 
	{
		for (var j = 0; j < array_length(filterGrid[i]); j++) {
			if (scr_MouseIsInbetween(drawPositionX - entryX / 2, drawPositionY - entryY / 2, drawPositionX + entryX / 2, drawPositionY + entryY / 2)) and (mouse_check_button_pressed(mb_left)) {
				mousePressed = true;
				scr_PlaySfx(snd_KSW_BossHealth);
				
				selectedX = array_get_index(filterGrid, filterGrid[i]);
				selectedY = array_get_index(filterGrid[i], filterGrid[i][j]);
				if selected == filterGrid[selectedX][selectedY] {
					choiceGrid[selectedX + selectedXOffset] = selected;
				}
				selected = filterGrid[selectedX][selectedY];
			}
			
			drawPositionY += entryY;
		}
		drawPositionX += entryX;
		drawPositionY = yy;
	}
	#endregion
	
	#region Switch Page
	if ((input_check_pressed("L",playerNum)) or ((scr_MouseIsInbetween(71,3,82,15)) and (mouse_check_button_pressed(mb_left))) or (swipeResult == -1))
	{
		scr_PlaySfx(snd_KSW_ButtonChange);
		currentGrid -= 1;
		if currentGrid < 0 currentGrid = array_length(fullGrid) - 1;
		filterGrid = fullGrid[currentGrid];
		
		selectedX = array_length(filterGrid) - 1;
		selectedY = array_length(filterGrid[selectedX]) - 1;
		
		selectedXOffset = 0;

		for (var i = 0; i < array_length(fullGrid); i++) {
			if i < currentGrid {
				for (var j = 0; j < array_length(fullGrid[i]); j++) {
					selectedXOffset += 1;
				}
			}
		}
	}
	if ((input_check_pressed("R",playerNum)) or ((scr_MouseIsInbetween(156,3,167,15)) and (mouse_check_button_pressed(mb_left))) or (swipeResult == 1))
	{
		scr_PlaySfx(snd_KSW_ButtonChange);
		currentGrid += 1;
		if currentGrid > array_length(fullGrid) - 1 currentGrid = 0;
		filterGrid = fullGrid[currentGrid];
		
		selectedX = 0;
		selectedY = 0;
		selectedXOffset = 0;

		for (var i = 0; i < array_length(fullGrid); i++) {
			if i < currentGrid {
				for (var j = 0; j < array_length(fullGrid[i]); j++) {
					selectedXOffset += 1;
				}
			}
		}
	}
	selected = filterGrid[selectedX][selectedY];
	#endregion
	
	#region Back
	if ((!isClosed) and ((input_check_pressed("B",playerNum) or input_check_pressed("LT",playerNum)) or ((!mousePressed) and (scr_MouseIsInbetween(xxUI - xSize + 2,yyUI + ySize - 5, xxUI - xSize + 2 + 39, yyUI + ySize - 5 + 12)) and (mouse_check_button_pressed(mb_left)))))
	{
		mousePressed = true;
		scr_PlaySfx(snd_KSW_ButtonChange);
		
		if (backScript != undefined) { script_execute(backScript); }
		else
		{
			isClosed = true;
			obj_KSW_Menu_Fishbook.sortChoiceGrid = choiceGrid;
			obj_KSW_Menu_Fishbook.sortList = true;
			destroyTimer = destroyTimerMax;
		}
	}
	#endregion
	
	#region Next
	if ((!isClosed) and ((input_check_pressed("A",playerNum)) or ((!mousePressed) and (scr_MouseIsInbetween(xxUI + xSize - 2 - 39,yyUI + ySize - 5,xxUI + xSize - 2,yyUI + ySize - 5 + 12)) and (mouse_check_button_pressed(mb_left)))))
	{
		mousePressed = true;
		scr_PlaySfx(snd_KSW_ButtonChange);
		
		choiceGrid[selectedX + selectedXOffset] = filterGrid[selectedX][selectedY];
	}
	#endregion
} else
{
	#region Input Delay Timer
	inputDelayTimer = max(inputDelayTimer - speedMultFinal,0);
	if (inputDelayTimer == 0)
	{
		inputDelayTimer = -1;
	}
	#endregion
}

#region Icon Binds
upIcon = global.UI_IconBindings[? string(input_binding_get("up"))];
if (upIcon != undefined) upIcon = "[" + sprite_get_name(upIcon) + "]";

downIcon = global.UI_IconBindings[? string(input_binding_get("down"))];
if (downIcon != undefined) downIcon = "[" + sprite_get_name(downIcon) + "]";

leftIcon = global.UI_IconBindings[? string(input_binding_get("left"))];
if (leftIcon != undefined) leftIcon = "[" + sprite_get_name(leftIcon) + "]";

rightIcon = global.UI_IconBindings[? string(input_binding_get("right"))];
if (rightIcon != undefined) rightIcon = "[" + sprite_get_name(rightIcon) + "]";

AIcon = global.UI_IconBindings[? string(input_binding_get("A"))];
if (AIcon != undefined) AIcon = "[" + sprite_get_name(AIcon) + "]";

BIcon = global.UI_IconBindings[? string(input_binding_get("B"))];
if (BIcon != undefined) BIcon = "[" + sprite_get_name(BIcon) + "]";

XIcon = global.UI_IconBindings[? string(input_binding_get("X"))];
if (XIcon != undefined) XIcon = "[" + sprite_get_name(XIcon) + "]";

YIcon = global.UI_IconBindings[? string(input_binding_get("Y"))];
if (YIcon != undefined) YIcon = "[" + sprite_get_name(YIcon) + "]";

LIcon = global.UI_IconBindings[? string(input_binding_get("L"))];
if (LIcon != undefined) LIcon = "[" + sprite_get_name(LIcon) + "]";

RIcon = global.UI_IconBindings[? string(input_binding_get("R"))];
if (RIcon != undefined) RIcon = "[" + sprite_get_name(RIcon) + "]";

LTIcon = global.UI_IconBindings[? string(input_binding_get("LT"))];
if (LTIcon != undefined) LTIcon = "[" + sprite_get_name(LTIcon) + "]";

RTIcon = global.UI_IconBindings[? string(input_binding_get("RT"))];
if (RTIcon != undefined) RTIcon = "[" + sprite_get_name(RTIcon) + "]";

startIcon = global.UI_IconBindings[? string(input_binding_get("start"))];
if (startIcon != undefined) startIcon = "[" + sprite_get_name(startIcon) + "]";

selectIcon = global.UI_IconBindings[? string(input_binding_get("select"))];
if (selectIcon != undefined) selectIcon = "[" + sprite_get_name(selectIcon) + "]";
#endregion