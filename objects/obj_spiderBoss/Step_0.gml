// Inherit the parent event
event_inherited();

if (!alert) exit;

//aim
var reaim = scr_randomIntermittent(12, 45);

if (reaim) {

	scr_ai_aimAtTarget(self, target, aimAngle, aimBias);
	
}

//teleport
if (setupTeleport) {

	setupTeleport = false;
	
	teleportChunk = round(maxHp * 0.15);
	teleportThreshold = maxHp - teleportChunk;
	
}

if (hp < teleportThreshold) {

	teleportThreshold -= teleportChunk;
	
	with (obj_trapDoorControllerRobots) {
	
		active = true;
	
	}

	var tries = 0;
	
	var loc = scr_randomElement(teleportLocations);
	var point = scr_randomPointInCircle(loc.xx, loc.yy, 120);
	
	var same = loc == lastTeleportLocation;
	
	while (same and tries < 60) {
		
		tries ++;
		
		loc = scr_randomElement(teleportLocations);
		point = scr_randomPointInCircle(loc.xx, loc.yy, 120);
		
		if (loc != lastTeleportLocation) break;
	
	}
	
	lastTeleportLocation = loc;
	
	var px = point.xx;
	var py = point.yy;
	
	var mir1 = instance_create_layer(x, y, "Instances", obj_teleportMirage);
	var mir2 = instance_create_layer(px, py, "Instances", obj_teleportMirage);
	
	mir1.image_index = image_index;
	mir2.image_index = image_index;
	
	mir1.sprite_index = spr_spiderBoss;
	mir2.sprite_index = spr_spiderBoss;
	
	scr_audio_playSoundAt(snd_teleport, x, y);
	scr_audio_playSoundAt(snd_teleport, px, py);
	
	scr_movement_teleport(self, px, py);
	
	auraFarmingTick = auraFarmingTime;
	teleportEnemies = true;
	teleportEnemies2 = true;
	teleportedWithHp = hp;
	alert = false;
	standardAI = false;
	
	var mc = instance_create_layer(x, y, "Instances", obj_mineCreator);
	mc.damage = mineDamage;
	mc.faction = faction;
	mc.mines = mines;
	mc.maxMines = maxMines;

}

if (teleportEnemies and hp < teleportedWithHp - 50) {
	
	teleportEnemies = false;
	
	var enemies = instance_number(obj_enemy) - 1;
	var num = max(0, ceil(enemies * 0.5) - 1);
	
	if (num > 0) {
	
		with (obj_enemy) {
	
			if (!instance_exists(self)) continue;
			if (id == other.id) continue;
		
			var loc = other.lastTeleportLocation;
		
			var point = scr_randomPointInCircle(loc.xx, loc.yy, 90);
			
			var m1 = instance_create_layer(x, y, "Instances", obj_teleportMirage);
			var m2 = instance_create_layer(point.xx, point.yy, "Instances", obj_teleportMirage);
			
			m1.sprite_index = sprite_index;
			m1.image_index = image_index;
			
			m2.sprite_index = sprite_index;
			m2.image_index = image_index;
			
			scr_movement_teleport(self, point.xx, point.yy);
		
			num --;
		
			if (num <= 0) break;
	
		}
	
	}
	
}

//skills
if (scr_timeSlicing_isMyTurn("skillCheck", skillCheckIndex)) {

	scr_char_castSkillAtDist(self, skills.skill1, 1500, true);
	
	if (skills.skill2.canCast(self)) {
		
		var dist = infinity;
		
		if (instance_exists(target)) dist = point_distance(x, y, target.x, target.y);
		
		if (dist < 800) {
		
			var tries = 0;

			while(tries < 60) {
		
				tries ++;
		
				var point = scr_randomPointInCircle(x, y, 800);
			
				if (!scr_physics_hasLineOfSight(x, y, point.xx, point.yy)) continue;
				
				aimX = point.xx;
				aimY = point.yy;
			
				break;
			
			}
			
			skills.skill2.cast(self);
			
			scr_ai_aimAtTarget(self, target, aimAngle, aimBias);
		
		}
		
	}
	
}

if (teleportEnemies2 and hp < teleportThreshold + teleportChunk * 0.75) {

	if (teleportEnemies2Tick > 0) {
	
		teleportEnemies2Tick --;
	
	} else {
	
		teleportEnemies2Tick = 420;

	    var enemies = [];

	    with (obj_enemy) {

	        if (id == other.id) continue;

	        array_push(enemies, id);

	    }

	    enemies = array_shuffle(enemies);

	    var len = array_length(enemies);
	    var num = ceil(len * 0.5);

	    for (var i = 0; i < len and num > 0; i++) {

	        var enemy = enemies[i];

	        if (!instance_exists(enemy)) continue;

	        with (enemy) {

	            var see = scr_physics_hasLineOfSight(x, y, other.x, other.y);

	            if (see) {

	                var dist = point_distance(x, y, other.x, other.y);

	                if (dist < 500) continue;

	            }

	            var loc = other.lastTeleportLocation;
	            var point = scr_randomPointInCircle(loc.xx, loc.yy, 90);

	            var m1 = instance_create_layer(x, y, "Instances", obj_teleportMirage);
	            var m2 = instance_create_layer(point.xx, point.yy, "Instances", obj_teleportMirage);

	            m1.sprite_index = sprite_index;
	            m1.image_index = image_index;

	            m2.sprite_index = sprite_index;
	            m2.image_index = image_index;

	            scr_movement_teleport(self, point.xx, point.yy);

	            num--;

	        }

	    }
	
	}
	
}

//electric balls
if (hp < maxHp * 0.85) {

	var balls = instance_number(obj_robotElectricBall);

	if (hp <= maxHp * 0.5) {
	
		electricBallsMax = 3;
		electricBallChargeRate = 0.005;
	
	}

	if (hp <= maxHp * 0.25) {
	
		electricBallsMax = 5;
		electricBallChargeRate = 0.007;
	
	}

	if (balls < electricBallsMax and instance_exists(target)) {

		var dist = point_distance(x, y, target.x, target.y);
	
		electricBallCharges = min(4, electricBallCharges + electricBallChargeRate);
	
		if (dist < 1200 and electricBallCharges >= 1) {
		
			electricBallCharges -= 1.01;
		
			var point = scr_randomPointInCircle(target.x, target.y, 300);
		
			var ball = instance_create_layer(point.xx, point.yy, "Instances", obj_robotElectricBall);
			ball.owner = self;
			ball.faction = faction;
			ball.damage = electricBallDamage;
			ball.radius = electricBallRadius;
	
		}
	
	}

}