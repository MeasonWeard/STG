// Inherit the parent event
event_inherited();

if (oxTick > 0) {

	oxTick --;
	
} else {
	
	oxTick = oxTime;
	
	if (instance_exists(metre)) {
	
		metre.ox -= hunger;
	
	}
	
}