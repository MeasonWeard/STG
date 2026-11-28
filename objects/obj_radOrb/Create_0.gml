event_inherited();

player = global.player;

depth = layers.effects;

sc = global.stageController;

owner = noone;
caster = noone;
faction = "enemy";
damage = undefined;
radius = 265;
freq = 0.9;

time = 0;
tick = 0;

pulse = 0;

setup = true;

delay = true;

irradiateChance = 8;
irradiateDamage = undefined;

chooseDestTimer = 0;
destX = 0;
destY = 0;
spd = 2.8;
moveSpd = 2.8;
avoidX = 0;
avoidY = 0;

hashCellX = undefined;
hashCellY = undefined;

blockedByEnv = false;
flying = true;

avoidIndex = scr_timeSlicing_assignTurnIndex("avoid");
avoidDist = 50;
movedThisStep = false;
prevX = x;
prevY = y;