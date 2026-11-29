event_inherited();

if (instance_exists(target)) {

	var dist = point_distance(x, y, target.x, target.y);
	
	scr_obj_moveTowardsPoint(target.x, target.y, spd);
	
	if (dist <= spd * 1.2) {
	
		instance_destroy(target, false);
		instance_destroy(self);
		
		instance_create_layer(target.x, target.y, "Instances", obj_mutantEvolution1);
	
	}
	
}