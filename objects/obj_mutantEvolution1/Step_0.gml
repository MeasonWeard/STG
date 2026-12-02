event_inherited();

scale += 0.006;

if (scale > 1.5) {

	instance_destroy();
	
	var char = scr_char_spawnChar(obj_mutantBossPhase2, x, y);
	char.charName = charName;
	
}