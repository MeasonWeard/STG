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
	//warning.radius = skills.skill1.radius;
	scr_char_castSkillAtDist(self, skills.skill1, 840, true);
}

//spawns
var nodes = instance_number(obj_plantNode);

if (spawnAmount <= 0) {

    if (nodes <= minNodes) {

        if (spawnWait > 0) {
			
            spawnWait--;
			
        } else {
			
			var theMin = max(0, spawnMin - nodes);
			var theMax = max(0, spawnMax - nodes);

			spawnAmount = irandom_range(theMin, theMax);
			spawnWait = spawnWaitTime + irandom_range(-30, 30);
			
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
		char.hunger = hunger;

		scr_char_createArrow(char);

    }

}