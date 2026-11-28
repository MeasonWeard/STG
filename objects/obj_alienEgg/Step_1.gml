// Inherit the parent event
event_inherited();

if (pickSpawn) {

	pickSpawn = false;
	
	var rand = irandom_range(0, 99);
	
	if (rand < bigAlienChance) {
	
		spawn = obj_bigAlien;
	
	} else {
	
		spawn = obj_alien;
	
	}
	
}