function scr_KSW_Menu_Fishbook_Sort_Dynamic(stage, rarity, phase, status, sort){
	var sortedList = [];
	for (var i = 0; i < global.KSW_FishCount; i++) {
		var qualifier = true;
		
		#region Stage Check
		if stage == "Anywhere" and global.KSW_FishList[i].stage != -1 qualifier = false;
		if stage == "Grass Beach" and global.KSW_FishList[i].stage != global.KSW_StageIDs[? "grassBeach"] qualifier = false;
		if stage == "Cream Crevasse" and global.KSW_FishList[i].stage != global.KSW_StageIDs[? "creamCrevasse"] qualifier = false;
		if stage == "Hallow Reen" and global.KSW_FishList[i].stage != global.KSW_StageIDs[? "hallowReen"] qualifier = false;
		if stage == "Serrano Springs" and global.KSW_FishList[i].stage != global.KSW_StageIDs[? "serranoSprings"] qualifier = false;
		if stage == "Android Port" and global.KSW_FishList[i].stage != global.KSW_StageIDs[? "androidPort"] qualifier = false;
		if stage == "Cloudy Park" and global.KSW_FishList[i].stage != global.KSW_StageIDs[? "cloudyPark"] qualifier = false;
		#endregion
		
		#region Rarity Check
		if rarity == "0 Stars" and global.KSW_FishList[i].rarity != 0 qualifier = false;
		if rarity == "1 Star" and global.KSW_FishList[i].rarity != 1 qualifier = false;
		if rarity == "2 Stars" and global.KSW_FishList[i].rarity != 2 qualifier = false;
		if rarity == "3 Stars" and global.KSW_FishList[i].rarity != 3 qualifier = false;
		#endregion
		
		#region Phase Check
		if phase == "Anytime" and global.KSW_FishList[i].phase != KSW_Phases.none qualifier = false;
		if phase == "Day" and global.KSW_FishList[i].phase != KSW_Phases.day qualifier = false;
		if phase == "Afternoon" and global.KSW_FishList[i].phase != KSW_Phases.afternoon qualifier = false;
		if phase == "Night" and global.KSW_FishList[i].phase != KSW_Phases.night qualifier = false;
		#endregion
		
		#region Status Check
		if status == "Uncaught" and global.KSW_FishList[i].isCaught != 0 qualifier = false;
		if status == "Caught" and global.KSW_FishList[i].isCaught <= 0 qualifier = false;
		if status == "Shiny" and global.KSW_FishList[i].isCaughtShiny <= 0 qualifier = false;
		if status == "Unshiny" and global.KSW_FishList[i].isCaughtShiny != 0 qualifier = false;
		#endregion
		
		if qualifier array_push(sortedList,i);
	}
	
	if array_length(sortedList) <= 0 {
		scr_KSW_UI_StealthTutorial_Create_Custom(global.gameWidth / 2,global.gameHeight / 2,"Nothing matches those filters!",60,.2,fa_center,fa_middle);
		scr_KSW_Menu_Component_CreateSelectionList(global.KSW_FishCount);
		array_copy(sortChoiceGrid,0,sortChoiceGridBase,0,array_length(sortChoiceGridBase));
		return;
	}
	
	#region Sort Check
	if sort == "Name" {
		array_sort(sortedList,function(a,b)
		{
		    var nameA = global.KSW_FishList[a].displayedName;
		    var nameB = global.KSW_FishList[b].displayedName;
		
			if (nameA < nameB) return -1;
		    if (nameA > nameB) return 1;
		    return 0;
		});
	} else if sort == "Series" {
		array_sort(sortedList,function(a,b)
		{
		    var seriesA = global.KSW_FishList[a].series;
		    var seriesB = global.KSW_FishList[b].series;
    
		    return seriesA - seriesB;
		});
	} else if sort == "Grams" {
		array_sort(sortedList,function(a,b)
		{
		    var gramA = global.KSW_FishList[a].gram;
		    var gramB = global.KSW_FishList[b].gram;
    
		    return gramA - gramB;
		});
	}
	
	
	#endregion
	scr_KSW_Menu_Component_CreateSelectionList(array_length(sortedList),false,true,sortedList);
}