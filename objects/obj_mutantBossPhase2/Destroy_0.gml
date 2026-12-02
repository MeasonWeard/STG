event_inherited();

with (obj_mutantBossPhase2) {

	if (id == other.id) continue;

	hp = maxHp;
	
	baseStats.hpRegen += 90;
	baseStats.projRes = 9999;
	baseStats.meleeRes = 9999;
	baseStats.kinRes = 9999;
	baseStats.chemRes = 9999;
	baseStats.fireRes = 9999;
	baseStats.elecRes = 9999;
	baseStats.radRes = 9999;
	
	setupStats = true;
	
}

var worm = instance_create_layer(x, y, "Instances", obj_mutantWorm2);
worm.charName = charName;