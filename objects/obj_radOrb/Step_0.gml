event_inherited();

if (delay) exit;

if (!instance_exists(owner) or !owner.active) {

	instance_destroy();
	
}

//damage

if (pulse > 0) {

	pulse -= 0.01;
	
}

if (tick > 0) {

	tick --;
	
} else {
	
	tick = time;
	pulse = 1;
	
	var nearby = scr_hash_getNearby(sc.charHash, x, y);
	var len = array_length(nearby);
	
	for (var i = 0; i < len; i ++) {
	
		var char = nearby[i];
		
		if (!instance_exists(char)) continue;
		
		if (char.faction == faction) continue;
		
		var dist = point_distance(x, y, char.x, char.y);
		
		if (dist > radius) continue;
		
		if (!scr_physics_hasLineOfSight(x, y, char.x, char.y)) continue;
		
		scr_char_damage(char, damage, damageTypes.ability, true);
		
		if (scr_random_chance(irradiateChance)) scr_effects_applyIrradiated(char, irradiateDamage);
	
	}
	
	scr_audio_playSoundAt(snd_irradiated, x, y);
	
}

//movement

if (chooseDestTimer > 0) {

	chooseDestTimer --;
	
} else {

	chooseDestTimer = 220 + irandom_range(-30, 30);
	
	var tries = 0;
	var valid = false;

	var bestDist = -1;
	var bestX = destX;
	var bestY = destY;

	var playerX = destX;
	var playerY = destY;

	if (instance_exists(player)) {
		playerX = player.x;
		playerY = player.y;
	}

	while (tries < 60 and !valid) {

		tries++;

		var newDestX = irandom_range(0, room_width - 1);
		var newDestY = irandom_range(0, room_height - 1);

		if (point_distance(playerX, playerY, newDestX, newDestY) >= 1200) continue;

		//distance from closest orb destination
		var closest = infinity;

		with (obj_radOrb) {

			if (other.id == id) continue;

			var thisDist = point_distance(destX, destY, newDestX, newDestY);
			closest = min(closest, thisDist);

		}

		//ignore if worse than existing candidate
		if (closest <= bestDist) continue;

		//environment collision
		var blocked = false;
		var envs = scr_hash_getNearby(global.stageController.envHash, newDestX, newDestY);
		var envsLen = array_length(envs);

		for (var i = 0; i < envsLen; i++) {

			var env = envs[i];

			if (!instance_exists(env)) continue;
			if (!env.solid) continue;

			if (point_in_rectangle(newDestX, newDestY, env.bbox_left, env.bbox_top, env.bbox_right, env.bbox_bottom)) {
				blocked = true;
				break;
			}

		}

		if (blocked) continue;

		//store best candidate
		bestDist = closest;
		bestX = newDestX;
		bestY = newDestY;

		//stop searching if sufficiently spaced
		if (closest >= 400) valid = true;

	}

	destX = bestX;
	destY = bestY;
	
}

scr_obj_moveTowardsPoint(destX, destY, spd);

var destDist = point_distance(x, y, destX, destY);
if (destDist < moveSpd * 1.2) chooseDestTimer = min(8, chooseDestTimer);