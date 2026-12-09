depth = layers.physical -y;

active = true;

movedThisStep = false;
canMove = true;
confineToBounds = true;
blockedByEnv = true;
flying = false;

hashByMaskCentre = false;

hashCellX = undefined;
hashCellY = undefined;

nearbyEnv = [];

xspd = 0;
yspd = 0;

forceX = 0;
forceY = 0;

resistForce = false;

colLeft = 0;
colRight = 0;
colTop = 0;
colBottom = 0;
colMiddle = 0;

movLeft = 0;
movRight = 0;
movBottom = 0;
movTop = 0;

setupHitBoxes = true;

scr_movement_updateCollisionHitBox(self);
scr_movement_updateMovementHitBox(self);
	