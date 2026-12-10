// Inherit the parent event
event_inherited();

owner = noone;

faction = undefined;

radius = 160;
ballRadius = 112;

points = [];

pulse = 0;

life = 324;

delay = 48;

scr_audio_playSoundAt(snd_zap, x, y);

//hash and damge

charHash = global.stageController.charHash;
charHashKeys = array_create(9);

var cell = scr_hash_getCellAt(x, y);
var hashCellX = cell.xx;
var hashCellY = cell.yy;
	
scr_hash_updateHashKeys(charHashKeys, hashCellX, hashCellY);
	
charCheck = (instance_number(obj_mine) - 1) mod 15;

damage = undefined;