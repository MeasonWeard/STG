event_inherited();

charName = "Node";
tags = ["bio"];
bloodCol = #C3D9B6;

bulletHitFunc = scr_effects_bulletHitFlesh;
deathFunc = scr_char_fleshExplosion;

standardAI = false;

dir = choose(-1, 1);

oxTime = 30;
oxTick = 30 + irandom_range(-8, 8);

hunger = 1;

metre = noone;

with (obj_oxMetre) {

	other.metre = self;
	
}

sprites = {

	up: spr_plantNode,
	down: spr_plantNode,
	left: spr_plantNode,
	right: spr_plantNode,
	death: spr_plantNode,
	spawn: spr_plantNode
	
}

//stats
baseStats.spd = 0;

baseStats.maxHp = 220;
baseStats.hpRegen = 6;

baseStats.chemRes = 6;
baseStats.kinRes = 1;
baseStats.fireRes = -8;
baseStats.elecRes = 5;
baseStats.radRes = 1;

levelUpFunc = function() {

	if (level > 2) baseStats.maxHpPerc += 9;
	
	if (level mod 10 == 0) {
		//baseStats.kinDam += 1;
		//baseStats.chemDam += 2;
	}
	
	if (level mod 3 == 0) {

		baseStats.chemRes += 2;
		baseStats.elecRes ++;
		
	}

	
	if (level mod 4 == 0) {

		baseStats.kinRes ++;
		baseStats.radRes ++;
		
	}

	baseStats.hpRegen += 0.65;

	baseStats.oa ++;
	baseStats.da ++;
	
}