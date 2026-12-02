// Inherit the parent event
event_inherited();

if (state == "closing") {

	image_speed = -1;
	
	if (image_index == 0) {
	
		state = "closed";
		image_speed = 0;
	
	}
	
	
}

if (state == "opening") {

	image_speed = 1;
	
	if (image_index == image_number - 1) {
	
		repeat (spawnAmount) {
		
			var obj = obj_bertha;
			
			var rand = irandom_range(0, 99);
			
			if (rand <= celiaChance) obj = obj_celia;
			if (rand <= fourGunsChance) obj = obj_fourGuns;
		
			var xx = irandom_range(bbox_left, bbox_right);
			var yy = irandom_range(bbox_top, bbox_bottom);
			
			var char = scr_char_spawnChar(obj, xx, yy);
			char.alert = true;
			char.dropOnDestroy = false;
		
		}
		
		spawnAmount = 0;
		state = "closing";
	
	}
	
}