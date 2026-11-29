// Inherit the parent event
event_inherited();

if (hatchTimer > 0) {

	hatchTimer--;
	
} else {

	image_speed = 1;
	
	if (!is_undefined(spawn) and image_index == image_number - 1) {
	
		var inst = scr_char_spawnChar(spawn, x, y);
	
		//var inst = instance_create_layer(x, y, "Instances", spawn);
		
		inst.dropOnDestroy = false;
		inst.alert = true;
		
		hp = 0;
		image_speed = 0;
	
	}
	
}