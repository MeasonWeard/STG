// Inherit the parent event
event_inherited();

if (pickSpawn) {

	pickSpawn = false;
	
	var rand = 100;
	
	if (rand < 10) {
	
		spawn = obj_bigAlien;
	
	} else {
	
		spawn = obj_alien;
	
	}
	
}