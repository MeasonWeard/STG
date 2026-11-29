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
	
} else {

	chooseDestTimer = 280 + irandom_range(-30, 30);
	
	var tries = 0;
	var valid = false;
	
	while(tries < 60 and valid == false) {
	
		tries++;
	
		var newDestX = irandom_range(0, room_width - 1);
		var newDestY = irandom_range(0, room_height - 1);
		
		var dist = point_distance(destX, destY, newDestX, newDestY);
	
		if (dist > 300) {
			valid = true;
		} else {
			continue;
		}
		
		if (instance_exists(player)) {
		
			dist = point_distance(player.x, player.y, newDestX, newDestY);
	
			if (dist > 200 and dist < 1600) {
				valid = true;
			} else {
				continue;
			}
		
		}
		
		with (obj_mutantBossPhase1) {
			
			if (other.id == self.id) continue;
			
			dist = point_distance(destX, destY, newDestX, newDestY);
			
			if (dist < 120) {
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

scr_ai_moveTowardsPointAvoid(destX, destY, spd, 200);

var destDist = point_distance(x, y, destX, destY);
if (destDist < baseStats.spd * 1.2) chooseDestTimer --;