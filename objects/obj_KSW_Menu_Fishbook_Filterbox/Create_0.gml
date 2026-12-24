///@description Create

#region Initialize Variables
playerNum = 0;
selected = "None";
selectedX = 0;
selectedY = 0;
selectedXOffset = 0;

currentGrid = 0;
column1 = ["None", "Anywhere", "Grass Beach", "Cream Crevasse", "Hallow Reen", "Serrano Springs", "Android Port", "Cloudy Park"];
column2 = ["None ", "0 Stars", "1 Star", "2 Stars", "3 Stars"];
column3 = ["None  ", "Anytime", "Day", "Afternoon", "Night"];
column4 = ["None   ", "Uncaught", "Caught", "Shiny", "Unshiny"];
column5 = ["Default", "Name", "Series", "Grams"];
filterGrid1 = [column1, column2, column3];
filterGrid2 = [column4, column5];
fullGrid = [filterGrid1, filterGrid2];

filterGrid = fullGrid[currentGrid];
choiceGrid = obj_KSW_Menu_Fishbook.sortChoiceGrid;

scaleSpd = .05;
isClosed = false;
closeOffset = 0;
inputDelayTimer = -1;
destroyTimer = -1;
destroyTimerMax = 30;
nextText = "Select";
nextScript = undefined;
backText = "Back";
backScript = undefined;
pageText = "Page ";

entryX = 60;
entryY = 15;
panelPaddingX = 1.2;
panelPaddingY = 1.15;

xScale = 0;
yScale = 0;
peakColumn = 0;

xx = 0;
yy = 0;
xxUI = 0;
yyUI = 0;

overlayAlpha = .75;

mousePressed = false;

upIcon = undefined;
downIcon = undefined;
leftIcon = undefined;
rightIcon = undefined;

AIcon = undefined;
BIcon = undefined;
XIcon = undefined;
YIcon = undefined;

LIcon = undefined;
RIcon = undefined;
LTIcon = undefined;
RTIcon = undefined;

startIcon = undefined;
selectIcon = undefined;
#endregion