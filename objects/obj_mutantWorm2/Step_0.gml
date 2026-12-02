event_inherited();

if (instance_exists(target)) {

	if (spd != target.baseStats.spd) spd = target.baseStats.spd * 1.2 +  0.5;

	var dist = point_distance(x, y, target.x, target.y);
	
	scr_obj_moveTowardsPoint(target.x, target.y, spd);
	
	if (dist <= spd * 1.2) {
	
		var name1 = charName;
		var name2 = target.charName;
		var newName = scr_names_mutantBossPhase3(name1, name2);
	
		instance_destroy(target, false);
		instance_destroy(self);
		
		var me = instance_create_layer(target.x, target.y, "Instances", obj_mutantEvolution2);
		me.charName = newName;
	
	}
	
} else {

	with (obj_mutantBossPhase2) {
	
		other.target = self;
	
	}
	
}