// Inherit the parent event
event_inherited();

if (!instance_exists(owner)) {
	
	instance_destroy();
	
	exit;
	
}

points = [];

ballRadius = radius * 0.25;

pulse += 0.01;
if (pulse > 2) pulse = 0;

repeat(16) {

    var point = scr_randomPointInCircle(x, y, ballRadius);
    array_push(points, point);

}



if (delay <= 0) life --;

if (life <= 0) instance_destroy();

if (delay > 0 ) delay --;