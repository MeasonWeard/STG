event_inherited();

scale += 0.0045;

if (scale > 1.75) {

	instance_destroy();
	
	var char = scr_char_spawnChar(obj_mutantBossPhase3, x, y);
	char.charName = charName;
	
	
}