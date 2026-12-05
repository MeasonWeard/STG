source = noone;
damage = undefined;
killThreshold = 0;
lifeSteal = 0;
depth = layers.effects;
size = 1;
col = c_white;

hitX = x;
hitY = y;

collisionFuncs = [];
missedChars = [];

hits = 12;
hitDelay = 0;
attackFrames = 4;
tick = 0;

hitSounds = undefined;

shieldSounds = global.data.soundProfiles.bulletHitShield;

oa = 100;

damageDestructibles = false;
damageEnv = true;

stopOnHit = false;
range = 0;

damageInRadius = false;
damageInLine = false;
setRadius = true;
setLineLength = true;
lineLength = 0;
radius = 0;

scheduleHitSounds = false;
scheduleHitSoundsDelay = 16;
soundSchedule = noone;