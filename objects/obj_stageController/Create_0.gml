global.stageController = self;
rc = scr_data_getRunController();
data = global.data;

backgroundSprite = undefined;
backgroundSkybox = false;
backgroundParallax = 0.75;

hub = false;
hubSeed = 10001;
scripted = false;
scriptFunc = undefined;
setupHub = true;
pictureMode = false;
restartOnDeath = instance_exists(rc) ? rc.restartOnDeath : false;
restart = false;

checkProgressDelay = 8;
deathCountdown = 90;
alertDelay = 30;
checkPlayerMoveToSide = true;
alertEnemies = 0;
alertEnemiesNext = 0;

global.roomLeft = 2;
global.roomRight = room_width - 2;
global.roomTop = 2;
global.roomBottom = room_height - 2;
global.projectileTop = global.roomTop - 64;

var playerX = room_width * 0.5;
var playerY =  room_height * 0.5;

if (instance_exists(rc) and rc.firstStage) {
	
	rc.firstStage = false;

	var w = rc.zoneInst.mapW;
	var h = rc.zoneInst.mapH;

	var leftDist   = rc.posX;
	var rightDist  = w - rc.posX;
	var topDist    = rc.posY;
	var bottomDist = h - rc.posY;

	var nearestEdge = min(leftDist, rightDist, topDist, bottomDist);

	// Left
	if (nearestEdge == leftDist) {
		playerX = global.roomLeft;
		playerY = room_height * 0.5;
	}

	// Right
	else if (nearestEdge == rightDist) {
		playerX = global.roomRight;
		playerY = room_height * 0.5;
	}

	// Top
	else if (nearestEdge == topDist) {
		playerX = room_width * 0.5;
		playerY = global.roomTop;
	}

	// Bottom
	else {
		playerX = room_width * 0.5;
		playerY = global.roomBottom;
	}
	
}

if (!instance_exists(global.player)) global.player = scr_obj_createExclusive(obj_player, playerX, playerY);

global.camera = scr_obj_createExclusive(obj_camera, global.player.x, global.player.y);
global.env = scr_obj_createExclusive(obj_envDraw, 0, 0);
global.hud = scr_obj_createExclusive(obj_hud, 0, 0);

var layerId = layer_get_id("Tiles");
layer_depth(layerId, layers.ground);

player = global.player;

portalX = room_width * 0.5;
portalY = room_height * 0.5;

createdArrows = false;
stageInProgress = true;
checkIfCleared = true;

//projectile pool
projectilePool = [];
projectilePoolLen = 300;
for (var i = 0; i < projectilePoolLen; i++) {

	var newProj = instance_create_layer(0, 0, "Instances", obj_projectile);
	array_push(projectilePool, newProj);
	
}

//time slicing
timeSlicing = {

	ghostDistanceCheck: {
		nextIndex: 0,
		turn: 0,
		steps: 64
	},
	
	ghostOverlapCheck: {
		nextIndex: 0,
		turn: 0,
		steps: 32
	},
	
	activation: {
		nextIndex: 0,
		turn: 0,
		steps: 8
	},
	
	aim: {
		nextIndex: 0,
		turn: 0,
		steps: 8
	},
	
	detection: {
		nextIndex: 0,
		turn: 0,
		steps: 16
	},
	
	avoid: {
		nextIndex: 0,
		turn: 0,
		steps: 12
	},
	
	findTarget: {
		nextIndex: 0,
		turn: 0,
		steps: 12
	},
	
	offScreen: {
		nextIndex: 0,
		turn: 0,
		steps: 30
	},
	
	skillCheck: {
		nextIndex: 0,
		turn: 0,
		steps: 4
	}
	
}

//spatial hashing
charHash = {};
ghostHash = {};
envHash = {};
destHash = {};
itemHash = {};

//time
time = date_datetime_string(date_current_datetime());

//pause
paused = false;

pause = function() {
	
	if (!paused) {
		
		paused = true;
		
		var keepActive = [global.data, global.cursor, global.audioController];
		var len = array_length(keepActive);
		
		instance_deactivate_all(true);
	
		for (var i = 0; i < len; i++) {
		
			var inst = keepActive[i];
			
			//if (!instance_exists(inst)) continue;
			
			instance_activate_object(inst);
		
		}
		
		if (layer_exists("Tiles")) {
			layer_set_visible("Tiles", false);
		}
		
		scr_obj_createExclusive(obj_pauseMenu, x, y);
		
	
	} else {
	
		paused = false;
		
		with (obj_pauseMenu) {
			instance_destroy();	
		}
		
		instance_activate_all();
		
		if (instance_exists(global.player)) global.player.attackDelay = 12;
		
		if (layer_exists("Tiles")) {
				layer_set_visible("Tiles", true);
		}
		
	
	}
	
}