if (!instance_exists(owner)) exit;

if (setup) {

	setup = false;
	tick = duration * 60;
	
	prevHp = owner.hp;
	
	scr_char_addStatMod(owner, "kinRes", kinRes, tick, "kineticCaptureKinRes");
	
}