player = global.player;

ready = false;

cam = view_camera[0];
camX = camera_get_view_x(cam);
camY = camera_get_view_y(cam);
camH = camera_get_view_height(cam)
camW = camera_get_view_width(cam);
camXmid = camX + camW * 0.5;
camYmid = camY + camH * 0.5;

warningX = 0;
warningY = 0;
warningFlash = 40;

maxOx = 200;
ox = 200;

xPad = 40;
yPad = 200;

with (obj_hud) {

	other.xPad = mapX;
	other.yPad = 280;
	
}

textX = xPad + 32;
textY = yPad + 16;

depth = layers.ui;

baseChange = 1;
change = 0;

changeTick = 30;
changeTime = 30;