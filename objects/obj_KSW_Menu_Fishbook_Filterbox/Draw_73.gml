///@description Draw End

#region Variables

var xSize = sprite_get_width(spr_KSW_Menu_Fishbook_Filterbox_Back) * (image_xscale / 2);
var ySize = sprite_get_height(spr_KSW_Menu_Fishbook_Filterbox_Back) * (image_yscale / 2);

peakColumn = 0;
for (var i = 0; i < array_length(filterGrid); i++) {
	if array_length(filterGrid[i]) > peakColumn peakColumn = array_length(filterGrid[i]);
}

xx = camera_get_view_x(mainView) + (global.gameWidth / 2) - ((array_length(filterGrid) * entryX) / 2) + entryX / 2;
yy = camera_get_view_y(mainView) + (global.gameHeight / 2) + closeOffset - ((peakColumn * entryY) / 2) + entryY / 2;

xxUI = camera_get_view_x(mainView) + (global.gameWidth / 2)
yyUI = camera_get_view_y(mainView) + (global.gameHeight / 2) + closeOffset

xScale = (array_length(filterGrid) * entryX) / sprite_get_width(spr_KSW_Menu_Fishbook_Filterbox_Back) * panelPaddingX;
yScale = (peakColumn * entryY) / sprite_get_height(spr_KSW_Menu_Fishbook_Filterbox_Back) * panelPaddingY;

#endregion

#region Overlay
draw_set_alpha(overlayAlpha);
draw_rectangle_color(0,0,global.gameWidth,global.gameHeight,c_black,c_black,c_black,c_black,false);
draw_set_alpha(1);
#endregion

#region Back
draw_sprite_ext(spr_KSW_Menu_Fishbook_Filterbox_Back,0,xxUI,yyUI,image_xscale,image_yscale,image_angle,image_blend,image_alpha);
#endregion

#region Mask
scr_DrawMask_Begin();
scr_DrawMask_Mask(spr_KSW_Menu_Fishbook_Filterbox_Mask,0,xxUI,yyUI,global.gameWidth,global.gameHeight);
#endregion

#region Draw Options
xScale = (array_length(filterGrid) * entryX) / sprite_get_width(spr_KSW_Menu_Fishbook_Filterbox_Back) * panelPaddingX;
yScale = (peakColumn * entryY) / sprite_get_height(spr_KSW_Menu_Fishbook_Filterbox_Back) * panelPaddingY;

var drawPositionX = xx;
var drawPositionY = yy;

scribble_font_set_default("fnt_Advance_Small");

for (var i = 0; i < array_length(filterGrid); i++) 
{
	for (var j = 0; j < array_length(filterGrid[i]); j++) {
		var targetColor = "";
		if choiceGrid[i + selectedXOffset] == filterGrid[i][j] {
			//draw_sprite_ext(spr_KSW_UI_CaughtBox_Box_Big,0,drawPositionX - entryX / 2,drawPositionY - entryY / 2,entryX / sprite_get_width(spr_KSW_UI_CaughtBox_Box_Big),entryY / sprite_get_height(spr_KSW_UI_CaughtBox_Box_Big),0,-1,1);
			targetColor = "[#f1e25d]"
		}
		
		if selected == filterGrid[i][j] {
			targetColor = "[#FFFFFF]";
		} else if targetColor == "" targetColor = "[#585858]";
		
		scribble(targetColor + string_trim(filterGrid[i][j]) + "[/color]").align(fa_center,fa_middle).draw(drawPositionX, drawPositionY);
		drawPositionY += entryY;
	}
	drawPositionX += entryX;
	drawPositionY = yy;
}

scr_DrawMask_End();
#endregion

/*
#region Image
if (image[page] != undefined)
{
	draw_set_alpha(imageAlpha);
	draw_sprite(image[page],0,imageX,imageY);
	draw_set_alpha(1);
}
#endregion

#region Text
if (text[page] != undefined)
{
	scribble_font_set_default("fnt_Advance");
	
	var finalText = scr_String_ReplaceButtonSigns(text[page],upIcon,downIcon,leftIcon,rightIcon,AIcon,BIcon,XIcon,YIcon,LIcon,RIcon,LTIcon,RTIcon,startIcon,selectIcon);
	
	scribble("[alpha," + string(1) + "]" + finalText + "[/alpha]").wrap((sprite_get_width(spr_KSW_UI_NotifBox_Back) * image_xscale) - 16).draw(textX,textY,textTypist);
}
#endregion
*/

#region Button Hints
scribble_font_set_default("fnt_Advance")
var AIconFinal = "";
if (AIcon != undefined)  AIconFinal = AIcon;
var BIconFinal = "";
if (BIcon != undefined) BIconFinal = BIcon;
	
if (nextText != undefined) scribble(string(AIconFinal) + nextText).align(fa_right).draw(xxUI + xSize - 2,yyUI + ySize - 5);
if (backText != undefined) scribble(string(BIconFinal) + backText).draw(xxUI - xSize + 2,yyUI + ySize - 5);
#endregion

#region Page Title
scribble("PAGE " + string(currentGrid + 1)).align(fa_center).draw(room_width / 2,6);
#endregion

#region Button Hints
var targetIcon = global.UI_IconBindings[? string(input_binding_get("L"))];
if (targetIcon == undefined) targetIcon = spr_UI_Button_Keyboard_Left;
draw_sprite(targetIcon,0,72,3);
	
var targetIcon = global.UI_IconBindings[? string(input_binding_get("R"))];
if (targetIcon == undefined) targetIcon = spr_UI_Button_Keyboard_Right;
draw_sprite(targetIcon,0,157,3);
#endregion
#endregion