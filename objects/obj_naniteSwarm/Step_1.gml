var dist = point_distance(x, y, destX, destY);

if (dist <= spd) {

    var point = scr_randomPointInCircle(startX, startY, orbitRadius);

    destX = point.xx;
    destY = point.yy;

    dist = point_distance(x, y, destX, destY);

}

var dir = point_direction(x, y, destX, destY);
var move = min(spd, dist);

x += lengthdir_x(move, dir);
y += lengthdir_y(move, dir);

if (radius < finalRadius) {

	radius = min(finalRadius, radius + expandSpeed);
	
} else if (fade == -1) {

	fade = 120;
	
}

if (fade > 0) {

	fade --;
	
} else if (fade == 0) {

	instance_destroy();
	
}