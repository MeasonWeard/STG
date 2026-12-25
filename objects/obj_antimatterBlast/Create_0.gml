projectiles = 10;
damage = new damageProfile();
expDamage = new damageProfile();

depth = layers.effects;
image_alpha = 0.85;

irradiateChance = 0;
irradiateDamage = undefined;

setup = true;

delay = 28;
shootDelay = 4;
shootTick = 0;

spinSpeed = 10;

scale = 1;

owner = noone;

equippedWeapon = new gunInst(1, 1);

dir = 0;
spd = 18;
range = 1600;

explosionRadius = 60;

scr_audio_playSoundAt(snd_antimatterCharge, x, y);