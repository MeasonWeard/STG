// Inherit the parent event
event_inherited();

//spawn his brothers

if (spawnBros) {

	global.stageController.scripted = true;

	spawnBros = false;

	repeat(2) {
	
		var point = scr_randomPointInCircle(x, y, 200);
		
		var px = point.xx;
		var py = point.yy;
	
		var bro = scr_char_spawnChar(obj_mutantBossPhase1, px, py);
		
		scr_movement_updateCollisionHitBox(bro);
		scr_movement_updateMovementHitBox(bro);
		
		point = scr_char_chooseSpawnPoint(bro, x, y, 75, 300);
		
		bro.destX = point.xx;
		bro.destY= point.yy;
		
		bro.spawnBros = false;
	
	}
	
}