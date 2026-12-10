event_inherited();

depth = layers.effects;

var len = array_length(points);

var col = delay > 0 ? c_red: c_aqua;

draw_set_color(col);

for (var i = 0; i < len; i++) {

    var p1 = points[i];
    var p2 = points[(i + 1) mod len];

    draw_line(p1.xx, p1.yy, p2.xx, p2.yy);
    draw_circle(p1.xx, p1.yy, 2, false);

}

draw_circle(x, y, radius + pulse, true);