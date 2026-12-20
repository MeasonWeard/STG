function melee_cleaver(level, rarity) : meleeInst(level, rarity) constructor {

	damage.kin = 25;
	baseDamage = 25;
	
	attackRate = 2.4;
	rechargeTime = 1.4;
	
	maxHits = 5;
	
	////appearance
	//name = "Cleaver";
	//swingSounds = global.data.soundProfiles.cleaverSwing;
	//hitSounds = global.data.soundProfiles.cleaverHit;
	//attackSprites = [spr_slashUp, spr_slashDown];
	//spr = spr_cleaver;
	//description = undefined;
	//col = c_white;
		
	////combat
	//attackRate = 2.8;
	//maxCharges = 6;
	//rechargeTime = 1.75;
	//hitDelay = 0;
	//stopOnHit = false;
	//range = 0;
	//size = 1;
		
	//damage.kin = 35;
	//baseDamage = 35;
		
	//killThreshold = 10;
	//damageInRadius = false;
	//damageInLine = false;

}

function melee_chain(level, rarity) : meleeInst(level, rarity) constructor {

	name = "Chain";
	spr = spr_chain;
	
	attackSprites = [spr_spinRight, spr_spinLeft];
	
	swingSounds = global.data.soundProfiles.swish;
	hitSounds = global.data.soundProfiles.chainHit;
	
	damageInRadius = true;
	
	scheduleHitSounds = true;
	scheduleHitSoundsDelay = 2;

	damage.kin = 32;
	baseDamage = 32;
	
	maxCharges = 4;
	
	attackRate = 1.8;
	rechargeTime = 1.5;
	
	range = -16;
	
	maxHits = 6;
	
	killThreshold = 9;

}

function melee_hammer(level, rarity) : meleeInst(level, rarity) constructor {
	
	name = "Hammer";
	
	damage.kin = 50;
	baseDamage = 50;
	
	spr = spr_hammer;
	attackSprites = [spr_slam];
	swingSounds = global.data.soundProfiles.swish;
	hitSounds = global.data.soundProfiles.hammerHit;
	
	range = 64;
	hitDelay = 12;
	stopOnHit = true;
	
	attackRate = 1.2;
	maxCharges = 3;
	rechargeTime = 2;
	killThreshold = 20;
	damageInRadius = true;
	maxHits = 8;
	
}

function melee_prod(level, rarity) : meleeInst(level, rarity) constructor {
	
	name = "Prod";
	
	damage.kin = 0;
	damage.elec = 15;
	baseDamage = 15;
	damageInLine = true;
	
	maxHits = 6;
	
	spr = spr_prod;
	attackSprites = [spr_prodAttack];
	swingSounds = global.data.soundProfiles.prod;
	hitSounds = undefined;
	
	stopOnHit = true;
	range = 12;
	
	attackRate = 2.8;
	maxCharges = 8;
	rechargeTime = 1.6;
	killThreshold = 8;
	
}

function melee_shieldAndBaton(level, rarity) : meleeInst(level, rarity) constructor {
	
	name = "Shield and Baton";
	
	damage.kin = 20;
	baseDamage = 20;
	
	hitDelay = 6;
	
	maxHits = 5;
	
	spr = spr_shieldAndBaton;
	attackSprites = [spr_slashUp, spr_slashDown];
	swingSounds = global.data.soundProfiles.swish;
	hitSounds = global.data.soundProfiles.batonHit;

	attackRate = 2.2;
	maxCharges = 5;
	rechargeTime = 1.6;
	killThreshold = 8;
	
	bonusStats.da = 10;
	
	scheduleHitSounds = true;
	scheduleHitSoundsDelay = 3;
	
}


//enemy and pet weapons
function melee_berthaSlash(level, rarity) : meleeInst(level, rarity) constructor {

	maxCharges = 3;
	damage.kin = 8;
	attackRate = 2.2;
	swingSounds = global.data.soundProfiles.swish;
	hitSounds = global.data.soundProfiles.bulletHitFlesh;

}

function melee_tree(level, rarity) : meleeInst(level, rarity) constructor {

	maxCharges = 2;
	
	attackSprites = [spr_slam];
	
	damage.kin = 14;
	
	attackRate = 1.2;
	
	range = 82;
	hitDelay = 12;
	damageInRadius = true;
	stopOnHit = true;
	
	rechargeTime = 2;
	
	swingSounds = global.data.soundProfiles.swish;
	hitSounds = global.data.soundProfiles.hammerHit;
	
}

function melee_mutantBoss(level, rarity) : meleeInst(level, rarity) constructor {

	maxCharges = 2;
	
	attackSprites = [spr_slam];
	
	damage.kin = 18;
	
	attackRate = 1.3;
	
	size = 1.6;
	range = 148;
	hitDelay = 14;
	damageInRadius = true;
	stopOnHit = true;
	
	rechargeTime = 1.9;
	
	swingSounds = global.data.soundProfiles.swish;
	hitSounds = global.data.soundProfiles.hammerHit;
	
}

function melee_plantBoss(level, rarity) : melee_prod(level, rarity) constructor {

	damage.elec = 0;
	damage.kin = 12;
	damage.chem = 6;
	
	swingSounds = [snd_whipSwing];
	hitSounds = [snd_whipCrack];
	
	attackRate = 1.8;
	maxCharges = 4;
	rechargeTime = 1.4;
	
	size = 2;

}

function melee_alienSlap(level, rarity) : melee_prod(level, rarity) constructor {

	damage.elec = 0;
	damage.kin = 5;
	damage.chem = 3;
	swingSounds = [snd_whipSwing];
	hitSounds = [snd_whipCrack];
	maxCharges = 6;
	rechargeTime = 2;
	
}

function melee_symbiontSlash(level, rarity) : meleeInst(level, rarity) constructor {

	maxCharges = 6;
	damage.kin = 10;
	attackRate = 1.8;
	swingSounds = global.data.soundProfiles.swish;
	hitSounds = global.data.soundProfiles.bulletHitFlesh;

}

function melee_fourGunsChain(level, rarity) : melee_chain(level, rarity) constructor {

	name = "Flamy Chain";
	
	damage.kin = 5;
	damage.fire = 8;
	baseDamage = 13;
	
	killThreshold = 5;
	
	size = 1.6;
	
}