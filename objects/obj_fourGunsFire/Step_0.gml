// Inherit the parent event
event_inherited();

if (alert) {

	var reaim = scr_randomIntermittent(12, 45);

	if (reaim) {

		scr_ai_aimAtTarget(self, target, aimAngle, aimBias);
	
	}
	
	if (instance_exists(target)) {
	
		var dist = point_distance(x, y, target.x, target.y);
	
		if (weaponIndex == 1 and dist > 290) scr_weapons_equipWeapon(self, 0);
		if (weaponIndex == 0 and dist <= 290) scr_weapons_equipWeapon(self, 1);
	
	}

}