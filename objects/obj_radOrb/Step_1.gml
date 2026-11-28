event_inherited();

if (setup) {

	setup = false;

	var ps = 1 / freq;
	time = round(ps * 60);
	tick = irandom_range(0, time);
	
	if (instance_exists(owner)) faction = owner.faction;
	
	//var sk = scr_skills_getRadiationSicknessData(caster, false);
	//irradiateChance = sk.chance;
	//irradiateDamage = sk.damage;
	
	//hash
	var cell = scr_hash_getCellAt(x, y);
	hashCellX = cell.xx;
	hashCellY = cell.yy;

	nearbyEnv =	scr_hash_getNearbyCell(
		global.stageController.envHash,
		hashCellX,
		hashCellY
	);
	
	avoidDist = ((sprite_width + sprite_height) * 0.5) * 1.2;
	
}