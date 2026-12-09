// Inherit the parent event
event_inherited();

if (sc.alertDelay > 0) exit;

alert = true;

if (instance_exists(target)) {

	var dist = point_distance(x, y, target.x, target.y);
	
	if (weaponIndex == 1 and dist > 500) scr_weapons_equipWeapon(self, 0);
	if (weaponIndex == 0 and dist <= 500) scr_weapons_equipWeapon(self, 1);
	
}

//attack

scr_ai_attackTarget(
	self,
	target,
	aimOnReload
);
	
//movement
// --- it doesn't movement

//skill
if (scr_timeSlicing_isMyTurn("skillCheck", skillCheckIndex)) {

	scr_char_castSkillAtDist(self, skills.skill1, 840, true);
	
	if (skills.skill2.canCast(self)) {
		
		var chars = scr_hash_getNearbyCell(charHash, hashCellX, hashCellY);
		var charsLen = array_length(chars);
			
		for (var i = 0; i < charsLen; i ++) {
			
			var char = chars[i];
			
			if (!instance_exists(char)) continue;
			if (char.faction != faction) continue;
			if (!scr_char_hasTag(char, "bio")) continue;
			
			if (char.id == id) {
			
				if (hp < maxHp * 0.6) {
					scr_char_castSkill(self, skills.skill2);
				}
				
				continue;
			
			}
			
			if (char.hp < char.maxHp * 0.8) {
				scr_char_castSkill(self, skills.skill2);
				break;
			}
				
		}
		
	}
	
}

//spawn nodes
var nodes = instance_number(obj_plantNode);

if (emergencySpawn and hp < maxHp * 0.45) {
	
	var heal = round(maxHp * 0.1);
	scr_char_heal(self, heal);

	spawnWait = 0;
	emergencySpawn = false;
	
}

if (spawnAmount <= 0) {

    if (nodes <= minNodes) {

        if (spawnWait > 0) {
			
            spawnWait--;
			
        } else {
			
			var theMin = max(0, spawnMin - nodes);
			var theMax = max(0, spawnMax - nodes);

			spawnAmount = irandom_range(theMin, theMax);
			spawnWait = spawnWaitTime + irandom_range(-30, 30);
			
			var heal = round(maxHp * 0.03);
			scr_char_heal(self, heal);
			
			emergencySpawn = false;
			
        }

    } else {
	
		spawnWait = spawnWaitTime;
	
	}

} else {

    if (spawnTick > 0) {

        spawnTick--;

    } else {

        spawnAmount--;
        spawnTick = spawnTickTime;

        var point = scr_randomElement(spawnPoints);

        var px = point.xx;
        var py = point.yy;

        var tries = 0;

        var sx = px;
        var sy = py;

        while (tries < 60) {

            tries++;

            var sp = scr_randomPointInCircle(px, py, spawnRad);

            if (sp.xx < 1 or sp.xx > room_width - 1) continue;
            if (sp.yy < 1 or sp.yy > room_height - 1) continue;

            var col = false;

            with (obj_plantNode) {

                var dist = point_distance(x, y, sp.xx, sp.yy);

                if (dist < 80) {
                    col = true;
                    break;
				}

            }

            if (col) continue;

            sx = sp.xx;
            sy = sp.yy;

            break;

        }

		audio_play_sound(snd_mutantBossTransform1, 0, false); // TO DO: not this sound
        var char = scr_char_spawnChar(obj_plantNode, sx, sy);

		scr_char_createArrow(char);

    }

}

//spawn plants
if (nodes >= minNodes + 1) {

	if (plantSpawnTick > 0) {
	
		plantSpawnTick --;
	
	} else {
	
		plantSpawnTick = plantSpawnTime + irandom_range(-12, 12);
		
		var plants = instance_number(obj_enemy) - nodes - 1;
		
		if (plants < maxPlants) {
		
			var amount = 1;
			if (scr_random_chance(75)) amount ++;
		
			repeat(amount) {
			
				var obj = obj_plantGuy;
				if (scr_random_chance(treeChance)) obj = obj_treeGuy;
				
				var xx = x + irandom_range(-10, 10);
				var yy = y + irandom_range(-10, 10);
				
				var char = scr_char_spawnChar(obj, xx, yy);
				char.alert = true;
				char.dropOnDestroy = false;
			
			}
		
		}
	
	}
	
}

//extra heal
if (hp <= maxHp * 0.75) {

	if (extraHealTick > 0) {
		extraHealTick --;
		
	} else {
		
		extraHealTick = extraHealTime;
		
		var missingPerc = 1 - (hp / maxHp);
	    var quarters = floor(missingPerc * 4);
	    var heal = ceil(maxHp * 0.0012 * quarters);
		
		scr_char_heal(self, heal);
		
	}

}