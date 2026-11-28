// Inherit the parent event
event_inherited();

name = name ?? scr_names_alienBoss(level);

alert = true;

//switch weapons
if (alert and instance_exists(target)) {

	var dist = point_distance(x, y, target.x, target.y);
	
	if (weaponIndex == 1 and dist > 290) scr_weapons_equipWeapon(self, 0);
	if (weaponIndex == 0 and dist <= 290) scr_weapons_equipWeapon(self, 1);
	
}

//lay eggs

if (newEggsTimer > 0) {

	newEggsTimer --;
	
} else {

	var dummyCount = instance_number(obj_dummy);
	var enemyCount = instance_number(obj_enemy) - 1 - dummyCount;
	
	if (enemyCount <= maxEnemies - eggsPerCycle) {
	
		newEggsTimer = newEggsTime;
		eggs = eggsPerCycle;
		
		if (scr_random_chance(extraEggChance)) eggs ++;
		
	}
	
}

if (eggs > 0) {

	if (eggTimer > 0) {
	
		eggTimer --;
	
	} else {
	
		eggTimer = eggTime;
		eggs--;
		
		instance_create_layer(x, y, "Instances", obj_alienEgg);
		
		scr_audio_playSoundAt(snd_layEgg, x, y);
	
	}
	
}

//create orbs
var hpPerc = (hp / maxHp) * 100;

if (orbs == 0 and hpPerc <= 88) {
	
	createOrb();
	
}

if (orbs < 2 and hpPerc <= 66) {
	
	createOrb();
	
}

if (orbs < 3 and hpPerc <= 44) {
	
	createOrb();
	
}

if (orbs < 4 and hpPerc <= 22) {
	
	createOrb();
	
}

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

	chooseDestTimer = 300 + irandom_range(-30, 30);
	
	var tries = 0;
	var valid = false;
	
	while(tries < 60 and valid == false) {
	
		tries++;
	
		var newDestX = irandom_range(0, room_width - 1);
		var newDestY = irandom_range(0, room_height - 1);
		
		var dist = point_distance(destX, destY, newDestX, newDestY);
	
		if (dist > 600) {
			valid = true;
		} else {
			continue;	
		}
	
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
if (destDist < baseStats.spd * 1.2) chooseDestTimer = min(8, chooseDestTimer);