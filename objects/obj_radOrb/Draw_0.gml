event_inherited();

draw_self();

var alpha = pulse * 0.2;

draw_set_alpha(alpha);
draw_circle_colour(x, y, radius, c_blue, c_purple, false);
draw_set_alpha(1);

delay = false;