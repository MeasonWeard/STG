event_inherited();

with (obj_mutantBossPhase1) {

	if (id == other.id) continue;

	//make bros invisible

	hp = maxHp;
	
	baseStats.hpRegen += 90;
	baseStats.projRes = 9999;
	baseStats.meleeRes = 9999;
	baseStats.kinRes = 9999;
	baseStats.chemRes = 9999;
	baseStats.fireRes = 9999;
	baseStats.elecRes = 9999;
	baseStats.radRes = 9999;
	
	weapons = [];
	
	equippedWeapon = undefined;
	equippedWeaponStats = undefined;
	
	setupStats = true;
	
	
	
	//make worms
	
	var worm = instance_create_layer(other.x, other.y, "Instances", obj_mutantWorm1);
	
	worm.target = self;
	worm.spd = spd + 2.2;
	worm.charName = other.charName;
	
}