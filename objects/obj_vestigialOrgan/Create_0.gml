owner = noone;
life = 0;

damage = undefined;

hitSounds = [snd_whipCrack];
swingSounds = [snd_whipSwing];

range = 400;

charHashKeys = array_create(9);
charHash = global.stageController.charHash;

hashCellX = -1;
hashCellY = -1;

setup = true;
moved = false;
prevX = x;
prevY = y;

prevRoom = room;

xx = x;
yy = y;

offY = 32;

attackCool = 0;
attackRate = 2;

maxTargets = 8;

attack = function(target) {

	if (!instance_exists(target)) return noone;
	if (!instance_exists(owner)) return noone;

	var meleeX = xx;
	var meleeY = yy;
	var aimX = irandom_range(target.colLeft, target.colRight);
	var aimY = irandom_range(target.colTop, target.colBottom);

	var offset = min(16, point_distance(meleeX, meleeY, aimX, aimY));
	var dir = point_direction(meleeX, meleeY, aimX, aimY);
	
	//dir += irandom_range(-30, 30);

	var attackX = meleeX + lengthdir_x(offset, dir);
	var attackY = meleeY + lengthdir_y(offset, dir);
	
	var endX = meleeX + lengthdir_x(range, dir);
	var endY = meleeY + lengthdir_y(range, dir);

	// Visual effect
	var att = instance_create_layer(attackX, attackY, "Instances", obj_tailAttack);

	att.image_angle = dir;
	att.depth = min(owner.depth, target.depth) - 1;

	var snd = scr_audio_randomSoundFromProfile(swingSounds);

	if (snd != undefined) {
		audio_play_sound_at(snd, x, y, 0, MIN_FALLOFF, MAX_FALLOFF, FALLOFF_FACTOR, false, 0);
	}

	// Find enemies intersecting the attack line
	var targets = [];

	for (var k = 0; k < 9; k++) {

		if (array_length(targets) >= maxTargets) break;
	
		var key = charHashKeys[k];

		if (!variable_struct_exists(charHash, key)) continue;

		var nearby = charHash[$ key];
		var len = array_length(nearby);

		for (var i = 0; i < len; i++) {

			var char = nearby[i];

			if (!instance_exists(char)) continue;
			if (char == owner) continue;
			if (char.faction == owner.faction) continue;
			if (array_contains(targets, char)) continue;

			if (scr_physics_collisionLineRectangle(
				meleeX, meleeY,
				endX, endY,
				char.colLeft, char.colTop,
				char.colRight, char.colBottom
			)) {

				array_push(targets, char);
				if (array_length(targets) >= maxTargets) break;

			}

		}

	}

	// Apply damage
	for (var i = 0; i < array_length(targets); i++) {

		var char = targets[i];

		if (!instance_exists(char)) continue;

		var hitOutcome = scr_stats_hitOutcome(
			owner.finalStats.oa, char.finalStats.da
		);

		if (hitOutcome == 0) continue;

		snd = scr_audio_randomSoundFromProfile(hitSounds);

		if (snd != undefined) {
			audio_play_sound_at(snd, char.x, char.y, 0, MIN_FALLOFF, MAX_FALLOFF, FALLOFF_FACTOR, false, 0);
		}

		scr_char_damage(char, damage, damageTypes.melee, false, hitOutcome);

	}

	return att;


	
}