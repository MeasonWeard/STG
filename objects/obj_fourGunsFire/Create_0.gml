event_inherited();

charName = "Four Guns";
tags = ["bio","mech"];
bloodCol = #FF2700;

bulletHitFunc = scr_effects_bulletHitFlesh;
deathFunc = scr_char_fleshExplosion;

var gun1 = new gun_bigFireMutantGun(1, 1);
var melee = new melee_fourGunsChain(1, 1);

scr_weapons_collectWeapon(self, gun1, true);
scr_weapons_collectWeapon(self, melee, true);

sprites = {

	left: spr_fourGunsFire,
	right: spr_fourGunsFire,
	up: spr_fourGunsFire,
	down: spr_fourGunsFire,
	death: spr_fourGunsFire,
	spawn: spr_fourGunsFire
	
}

//targetMinDist = 30;
//targetMaxDist = 60;
//targetReaquireDist = 90;

//targetMinDist = 180;
//targetMaxDist = 360;
//targetReaquireDist = 450;

targetMinDist = 120;
targetMaxDist = 240;
targetReaquireDist = 320;

gunDist = 80;

//stats
baseStats.maxHp = 290;
baseStats.kinRes = 4;
baseStats.fireRes = 6;
baseStats.chemRes = 4;
baseStats.radRes = 4;
baseStats.spd += 1.5;
baseStats.da += 15;
baseStats.oa += 5;

levelUpFunc = function() {

	if (level > 2) baseStats.maxHpPerc += 10;
	
	if (level mod 10 == 0) {
		
			baseStats.kinDam += 2;
			
			baseStats.kinRes += 3;
			baseStats.fireRes += 3;
			baseStats.chemRes += 3;
			baseStats.elecRes += 2;
			baseStats.radRes += 3;
				
	}
	
	baseStats.kinDamPerc += 8;
	baseStats.fireDamPerc += 10;
	
	if (level > 5) baseStats.spd += 0.02;
	
	baseStats.oa ++;
	baseStats.da ++;
	
	if (level mod 2 == 0) {
		
		baseStats.meleeAttackSpeed ++;
		baseStats.da ++;
		
	}
	
}

minData = 32;
maxData = 64;

evolveLevel = 10;
evolveChanceMin = 10;
evolveChanceMax = 28;
evolutions = [obj_fourGunsPulse];