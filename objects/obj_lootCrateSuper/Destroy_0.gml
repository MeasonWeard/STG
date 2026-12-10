// Inherit the parent event
event_inherited();

var uniqueChance = instance_exists(global.runController) ? global.runController.uniqueChance : 1;
uniqueChance ++;

if (scr_random_chance(uniqueChance)) {

	if (instance_exists(global.runController)) global.runController.uniqueChance *= 0.5;
	
	var list = scr_genUnique_getAll();
	
	scr_loot_dropUniqueFromList(list);
	
}