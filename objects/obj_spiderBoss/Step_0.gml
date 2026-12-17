// Inherit the parent event
event_inherited();

if (!alert) exit;

//aim
var reaim = scr_randomIntermittent(12, 45);

if (reaim) {

	scr_ai_aimAtTarget(self, target, aimAngle, aimBias);
	
}

//skills
if (phase == "normal" and scr_timeSlicing_isMyTurn("skillCheck", skillCheckIndex)) {

	if (hp < teleportChunk) scr_char_castSkillAtDist(self, skills.skill1, 2000, true);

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

//teleport
if (setupTeleport) {

	setupTeleport = false;
	
	teleportChunk = round(maxHp * 0.15);
	teleportThreshold = maxHp - teleportChunk;
	
}

if (phase == "normal" and hp < teleportThreshold) {

	phase = "teleport";
	teleportTick = teleportTime;
	teleports = maxTeleports;
	antimatterTick = antimatterTime;

	teleportThreshold -= teleportChunk;
	
	var loc = chooseTeleportLocation();
	teleport(loc);
	
	createMines();
	
	var recharge = ceil(maxEnergy * 0.25);
	scr_char_rechargeEnergy(self, recharge);
	
}

if (phase == "teleport") {

	with (obj_trapDoorControllerRobots) {
	
		active = false;
	
	}

	if (teleportTick > 0) {
		
		teleportTick --;
		
	} else {
	
		teleportTick = teleportTime;
		
		var loc = chooseTeleportLocation();
		teleport(loc);
		
		teleports--;
		antimatterTick = antimatterTime;
		
	}
	
	if (antimatterTick > 0) {
	
		antimatterTick--;
		
	} else if (antimatterTick == 0) {
	
		antimatterBlast();
		antimatterTick = -1;
	
	}
	
	if (rechargeTick > 0) {
	
		rechargeTick--;
	
	} else {
		
		rechargeTick = rechargeTime;
		
		scr_char_rechargeEnergy(self, rechargeAmount);
		
	}
	
	if (teleports == 0) {
		
		with (obj_trapDoorControllerRobots) {
	
			active = true;
			spawnTimer = 8;
	
		}
		
		if (firstTrapDoorActivate) {
			
			firstTrapDoorActivate = false;	
			
		} else {
		
			with(obj_trapDoorControllerRobots) {
			
				spawnTime = max(99, spawnTime - 6);
			
			}
		
		}
		
		phase = "farming";
		auraFarmingTick = auraFarmingTime;
		auraShieldRegenTick = auraShieldRegenTime;
		startedFarmingWithHp = hp;
		
		var centreX = room_width * 0.5;
		var centreY = room_height * 0.5;
		
		var loc = {
			
			xx: centreX,
			yy: centreY
			
		}
		
		teleport(loc);
		
		
		
	}
	
}

//electric balls
if (hp < maxHp * 0.85) {

	var balls = instance_number(obj_robotElectricBall);

	var extraRate = 0;

	if (phase == "teleport") {
		
		extraRate = 0.003;
		
	}

	if (hp <= maxHp * 0.5) {
	
		electricBallsMax = 3;
		electricBallChargeRate = 0.005 + extraRate;
	
	}

	if (hp <= maxHp * 0.33) {
	
		electricBallsMax = 5;
		electricBallChargeRate = 0.007 + extraRate;
	
	}

	if (hp < teleportChunk) {
	
		electricBallsMax = 6;
		electricBallChargeRate = 0.011 + extraRate;
	
	}
	


	if (balls < electricBallsMax and instance_exists(target)) {

		electricBallCharges = min(4, electricBallCharges + electricBallChargeRate);
	
		if (energy >= 10) {
			
			var dist = point_distance(x, y, target.x, target.y);
	
			if (dist < 1200 and electricBallCharges >= 1) {
		
				energy = max(0, energy - 10);
				electricBallCharges -= 1.01;
		
				var point = scr_randomPointInCircle(target.x, target.y, 280);
				
				var px = clamp(point.xx, 64, room_width - 64);
				var py = clamp(point.yy, 64, room_height - 64);
		
				var ball = instance_create_layer(px, py, "Instances", obj_robotElectricBall);
				
				ball.owner = self;
				ball.faction = faction;
				ball.damage = electricBallDamage;
				ball.radius = electricBallRadius;
	
			}
		
		}
	
	}

}

