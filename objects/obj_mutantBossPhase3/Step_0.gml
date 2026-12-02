// Inherit the parent event
event_inherited();

name = name ?? scr_names_alienBoss(level);

alert = true;

////switch weapons
//if (alert and instance_exists(target)) {

//	var dist = point_distance(x, y, target.x, target.y);
	
//	if (weaponIndex == 1 and dist > 290) scr_weapons_equipWeapon(self, 0);
//	if (weaponIndex == 0 and dist <= 290) scr_weapons_equipWeapon(self, 1);
	
//}

//attack

scr_ai_attackTarget(
	self,
	target,
	aimOnReload
);
	
//movement

if (chooseDestTimer > 0) {

	chooseDestTimer --;
	
} else if (rush <= 0) {

	chooseDestTimer = 90 + irandom_range(-15, 15);
	
	var tries = 0;
	var valid = false;
	
	if (instance_exists(target)) {
	
		while(tries < 60 and valid == false) {
	
			tries++;

			var point = scr_randomPointInCircle(target.x, target.y, 380);
		
			var newDestX = point.xx;
			var newDestY = point.yy;
		
			var dist = point_distance(destX, destY, newDestX, newDestY);
	
			if (dist > 40) {
				valid = true;
			} else {
				continue;
			}
		
			with (obj_mutantBossPhase1) {
			
				if (other.id == self.id) continue;
			
				dist = point_distance(destX, destY, newDestX, newDestY);
			
				if (dist < 80) {
					valid = false;	
				}
			
			}
		
			if (valid == false) continue;
		
			var envs = scr_hash_getNearby(global.stageController.envHash, newDestX, newDestY);
			var envsLen = array_length(envs);
		
			for (var i = 0; i < envsLen; i ++) {
		
				var env = envs[i];
		
				if (!instance_exists(env)) continue;
				if (!env.solid) continue;
		
				var col = newDestX >= env.bbox_left and newDestX <= env.bbox_right and newDestY >= env.bbox_top and newDestY <= env.bbox_bottom;
		
				if (col) {
					valid = false;
					break;
				}
		
			}
		
			if (valid) {
		
				destX = newDestX;
				destY = newDestY;
		
			}
		
	
		}
	
	}
	
}

scr_ai_moveTowardsPointAvoid(destX, destY, spd, 200);

var destDist = point_distance(x, y, destX, destY);
if (destDist < baseStats.spd * 1.2) chooseDestTimer --;

//rush

if (rush > 0) {

	rush--;

	if (rush == 0) {

		rushCool = 192 + irandom_range(-16, 16);
		baseStats.spd = rushSpeed;
		setupStats = true;
		
	}

} else if (rushCool > 0) {

	rushCool--;

} else {

	rush = 116;
	baseStats.spd = normalSpeed;
	
	if (instance_exists(target)) {
		
		var point = scr_randomPointInCircle(target.x, target.y, 80);
		
		destX = point.xx;
		destY = point.yy;
		
	}
	
	setupStats = true;

}

//skill
if (scr_timeSlicing_isMyTurn("skillCheck", skillCheckIndex)) {
	warning.radius = skills.skill1.radius;
	scr_char_castSkillAtDist(self, skills.skill1, 200, true, warning);
}