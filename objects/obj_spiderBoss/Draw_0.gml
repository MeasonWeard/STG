// Inherit the parent event
event_inherited();

if (phase == "farming") {

	var dots = irandom_range(12, 24);
	var rad = 152 + irandom_range(-4, 4);
	
	draw_set_colour(c_navy);
	draw_set_alpha(0.4 + choose(-0.12, 0, 0.12));
		
	draw_circle(x, y - 88, rad, false);
		
	draw_set_colour(#99FFED);
	draw_set_alpha(1);
	
	repeat(dots) {
	
		var point = scr_randomPointInCircle(x, y - 88, rad - 2);
		
		draw_circle(point.xx, point.yy, 2, false);
	
	}
	
}