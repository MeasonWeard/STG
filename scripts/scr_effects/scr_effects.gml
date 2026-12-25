function scr_effects_bloodSplatter(xx, yy, col, force, particles, radius, splits, life){

	var inst = instance_create_layer(xx, yy, "Instances", obj_bloodSplatter);
	
	inst.x = xx;
	inst.y = yy;
	inst.col = col;
	inst.particles = particles;
	inst.rad = radius;
	inst.splits = splits;
	inst.life = life;
	
	var effectiveForce = force;

	if (effectiveForce > 20) {
		effectiveForce = 20 + power(effectiveForce - 20, 0.7) * 0.5;
	}

	inst.force = effectiveForce;
	
	return inst;

}

function scr_effects_bulletHitFlesh(source, char) {
	
	if (!instance_exists(source) or !instance_exists(char)) exit;
	//var force = source.damage * 0.75;
	var force = 10;
	var radius = 2 + force * 0.05;
	var particles = ceil(8 + force * 0.1);
	scr_effects_bloodSplatter(source.x, source.y, char.bloodCol, force, particles, radius, 3, 12);
	
}

function scr_effects_explosion(xx, yy, strength) {
	
	var rad = 20 * strength;
	var dam = 10 * strength;
	
	var damage = new damageProfile();
	damage.kin = dam;
	
	//scr_stats_calculateDamageProfileWeapon()

	var explosion = instance_create_layer(xx, yy, "Instances", obj_explosion);
	
	explosion.radius = rad;
	explosion.sounds = [snd_explosion];
	explosion.damage = damage;
	
	return explosion;
	
}

function scr_effects_bioBomb(char) {
	
	if (!variable_instance_exists(char, "bioBombData")) exit;

	var dat = char.bioBombData;
	
	var hp = char.maxHp;
	var damPerc = dat.damPerc;
	var pools = dat.pools;
	var poolDam = dat.poolDam;
	var poolLife = dat.poolLife;
	var poolRad = dat.poolRadius;
	var caster = dat.caster;
	var irradiateChance = dat.irradiateChance;
	var irradiateDamage = dat.irradiateDamage;
	
	var dam = hp * (damPerc * 0.01);
	var rad = clamp(10 * dam, 20, 240);
	
	var damage = new damageProfile();
	damage.chem = dam;
	
	if (variable_struct_exists(char.bioBombData, "radDamPerc")) {
	
		var dec = char.bioBombData.radDamPerc * 0.01;
		damage.rad = ceil(damage.chem * dec);
	
	}
	
	var explosion = instance_create_layer(char.x, char.y, "Instances", obj_explosion);
	
	explosion.radius = rad;
	explosion.sounds = [snd_fleshExplode1, snd_fleshExplode2, snd_fleshExplode3];
	explosion.damage = damage;
	explosion.irradiateChance  = irradiateChance;
	explosion.irradiateDamage = irradiateDamage;
	
	explosion.faction = char.faction;
	explosion.col = c_green;
	
	repeat(pools) {
	
		var pt = scr_randomPointInCircle(char.x, char.y, rad);

		var pool = instance_create_layer(pt.xx, pt.yy, "Instances", obj_acidPool);
		pool.caster = caster;
		pool.faction = char.faction;
		pool.life = poolLife;
		pool.damage = poolDam;
		pool.radius = poolRad;
		
	}
	
	return explosion;
	
}

function scr_effects_explodingProjectile(proj) {

	var rad = 75;
	
	if (variable_instance_exists(proj, "explosionRadius")) rad = proj.explosionRadius;

	var explosion = instance_create_layer(proj.x, proj.y, "Instances", obj_explosion);
	
	explosion.radius = rad;
	explosion.sounds = global.data.soundProfiles.microMissile;
	explosion.damage = variable_instance_exists(proj, "expDamage") ? proj.expDamage : proj.damage;
	explosion.faction = proj.faction;
	
	return explosion;
	
}

function scr_effects_antimatter(proj) {

	var irradiateChance = 0;
	var irradiateDamage = undefined;
	
	if (variable_instance_exists(proj, "irradiateChance")) irradiateChance = proj.irradiateChance;
	if (variable_instance_exists(proj, "irradiateDamage")) irradiateDamage = proj.irradiateDamage;
	
	var ex = scr_effects_explodingProjectile(proj);
	
	ex.irradiateChance = irradiateChance;
	ex.irradiateDamage = irradiateDamage;
	
}

function scr_effects_acidicBullet(att) {
	
	if (!instance_exists(att.source)) exit;
	
	var sk = scr_skills_findCharSkill("acidicBullets", att.source);
	
	if (is_undefined(sk)) exit;
	
	var chance = sk.chance;
	
	if (!scr_random_chance(chance)) exit;
	
	var damage = sk.damage;
	var radius = sk.radius;
	var life = sk.life;
	
	var xx = att.x;
	var yy = att.y;
	
	if (object_is_ancestor(att.object_index, obj_meleeAttack)) {
		xx = att.hitX;
		yy = att.hitY;
	}
	
	var pool = instance_create_layer(xx, yy, "Instances", obj_acidPool);
	
	pool.caster = att.source;
	pool.damage = damage;
	pool.radius = radius;
	pool.life = life;
	pool.faction = att.source.faction;
	
}

function scr_effects_incendiaryBullet(att) {

	if (!instance_exists(att.source)) exit;
	
	var sk = scr_skills_findCharSkill("incendiaryBullets", att.source);
	
	if (is_undefined(sk)) exit;
	
	var chance = sk.chance;

	if (!scr_random_chance(chance)) exit;
	
	var damage = sk.damage;
	var radius = sk.radius;
	var life = sk.life;
	
	var xx = att.x;
	var yy = att.y;
	
	if (object_is_ancestor(att.object_index, obj_meleeAttack)) {
		xx = att.hitX;
		yy = att.hitY;
	}
	
	var pool = instance_create_layer(xx, yy, "Instances", obj_burningGround);
	
	pool.damage = damage;
	pool.radius = radius;
	pool.life = life;
	pool.faction = att.source.faction;
	
}

function scr_effects_radioactiveBullet(att) {
		
	if (!instance_exists(att.source)) exit;
	
	var sk = scr_skills_findCharSkill("radioactiveBullets", att.source);
	
	if (is_undefined(sk)) exit;
	
	var chance = sk.chance;
	
	if (!scr_random_chance(chance)) exit;
	
	var damage = sk.damage;
	var radius = sk.radius;
	var radSick = scr_skills_getRadiationSicknessData(att.source, false);
	
	var xx = att.x;
	var yy = att.y;
	
	if (object_is_ancestor(att.object_index, obj_meleeAttack)) {
		xx = att.hitX;
		yy = att.hitY;
	}
	
	var flash = instance_create_layer(xx, yy, "Instances", obj_radiationFlash);
	
	flash.irradiateChance = radSick.chance;
	flash.irradiateDamage = radSick.damage;
	flash.damage = damage;
	flash.radius = radius;
	flash.faction = att.source.faction;
	
}

function scr_effects_kineticImpact(att) {

	if (!instance_exists(att.source)) exit;

	var sk = scr_skills_findCharSkill("kineticImpact", att.source);

	if (is_undefined(sk)) exit;
	if (!scr_random_chance(sk.chance)) exit;

	var range = sk.scale;

	scr_audio_playSoundAt(snd_kin1, att.x, att.y);

	var eff = instance_create_layer(att.x, att.y, "Instances", obj_kineticImpact);
	eff.scale = sk.scale;
	eff.maxScale = sk.scale + 12;

	var melee = att.object_index == obj_meleeAttack
		or object_is_ancestor(att.object_index, obj_meleeAttack);

	var xx = melee ? att.hitX : att.x + att.xspd;
	var yy = melee ? att.hitY : att.y + att.yspd;

	var nearby = scr_hash_getNearby(global.stageController.charHash, xx, yy);

	for (var i = 0; i < array_length(nearby); i++) {

		var char = nearby[i];

		if (!instance_exists(char)) continue;
		if (char.faction == att.source.faction) continue;
		if (array_contains(att.missedChars, char)) continue;

		if (melee) {

			if (char.x != xx or char.y != yy) continue;
			if (!scr_melee_alreadyHit(char, att)) continue;

		} else {

			if (!point_in_rectangle(
				xx, yy,
				char.colLeft, char.colTop,
				char.colRight, char.colBottom
			)) continue;

		}

		var type = melee ? damageTypes.melee : damageTypes.projectile;

		var enemies = scr_hash_getNearby(
			global.stageController.charHash, char.x, char.y
		);

		var targets = [];
		var multipliers = [0.5, 0.5, 0.25, 0.25];

		// Find the four closest additional enemies
		for (var n = 0; n < array_length(multipliers); n++) {

			var nearest = noone;
			var nearestDist = infinity;

			for (var j = 0; j < array_length(enemies); j++) {

				var enemy = enemies[j];

				if (!instance_exists(enemy)) continue;
				if (enemy == char) continue;
				if (enemy.faction == att.source.faction) continue;
				if (array_contains(targets, enemy)) continue;

				var dist = point_distance(char.x, char.y, enemy.x, enemy.y);

				if (dist <= range and dist < nearestDist) {

					nearest = enemy;
					nearestDist = dist;

				}

			}

			if (nearest == noone) break;

			array_push(targets, nearest);

		}

		// Repeat original damage
		scr_char_damage(char, att.damage, type, true, 1);

		// Damage additional enemies
		for (var j = 0; j < array_length(targets); j++) {

			var enemy = targets[j];

			if (!instance_exists(enemy)) continue;

			var mult = multipliers[j];
			var damage = variable_clone(att.damage, 0);
			var damTypes = ["kin", "fire", "chem", "elec", "rad"];

			for (var d = 0; d < array_length(damTypes); d++) {

				var key = damTypes[d];

				damage[$ key] = round(damage[$ key] * mult);
				damage[$ key + "Min"] = round(damage[$ key + "Min"] * mult);
				damage[$ key + "Max"] = round(damage[$ key + "Max"] * mult);

			}

			scr_char_damage(enemy, damage, type, true, 1);

		}

		break;

	}

}

function scr_effects_electricBullet(att) {
		
	if (!instance_exists(att.source)) exit;
	
	var sk = scr_skills_findCharSkill("electricBullets", att.source);
	
	if (is_undefined(sk)) exit;
	
	var chance = sk.chance;

	if (!scr_random_chance(chance)) exit;
	
	var damage = sk.damage;
	var targets = sk.targets;
	
	var xx = att.x;
	var yy = att.y;
	
	if (object_is_ancestor(att.object_index, obj_meleeAttack)) {
		xx = att.hitX;
		yy = att.hitY;
	}
	
	var shock = instance_create_layer(xx, yy, "Instances", obj_shock);
	
	shock.damage = damage;
	shock.targets = targets;
	shock.faction = att.source.faction;
	
}

function scr_effects_applyDot(tagString, char, damage, ticks, type = obj_dot, spr = undefined) {

	if (!instance_exists(char)) exit;
	if (!object_is_ancestor(type, obj_dot) and type != obj_dot) exit;
	
	if (!variable_instance_exists(char, tagString)) {
		variable_instance_set(char, tagString, noone);
	}

	var dot = variable_instance_get(char, tagString);
	
	if (!instance_exists(dot)) {
	
		var thisDot = instance_create_layer(char.x, char.y, "Instances", type);
	
		variable_instance_set(char, tagString, thisDot);
		
		thisDot.name = tagString;
		thisDot.owner = char;
		
		thisDot.ticks = ticks;
		thisDot.damage = damage;
		
		if (!is_undefined(spr)) thisDot.sprite_index = spr;
		
		return thisDot;

	} else {
		
		dot.ticks = ticks;
		
		var newDamage = scr_stats_getDamageTotal(damage);
		var oldDamage = scr_stats_getDamageTotal(dot.damage);
		
		if (newDamage > oldDamage) {
			dot.damage = damage;
		}
		
		return dot;
		
	}
	
}

function scr_effects_applyBurn(char, damage) {

	var burn = scr_effects_applyDot("burn", char, damage, 8, obj_burn);
	burn.owner = char;
	return burn;
	
}

function scr_effects_applyCorrode(char, damage) {
	
	var corrode = scr_effects_applyDot("corrode", char, damage, 8, obj_corrode);
	corrode.owner = char;
	return corrode;
	
}

function scr_effects_applyIrradiated(char, damage) {
	
	var irradiated = scr_effects_applyDot("irradiated", char, damage, 12, obj_irradiated);
	irradiated.owner = char;
	return irradiated;
	
}