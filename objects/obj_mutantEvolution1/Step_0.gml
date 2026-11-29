event_inherited();

scale += 0.006;

if (scale > 1.5) {

	instance_destroy();
	
	scr_char_spawnChar(obj_mutantBossPhase2, x, y);
	
	//if (instance_exists(owner)) {
		
	//	instance_destroy(owner);
	
	//}
	
}