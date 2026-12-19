if (!sprite_exists(spr)) exit;

var alpha = 0.2 + 0.2 * sin(pulse * pi * 2);

draw_sprite_ext(
    spr, subimage, x, y,
    1, 1, 0, col1, alpha
);

var xx = x;
var yy = y - sprite_get_yoffset(spr) * 0.5;

if (regenFlash > 0) {

    var progress = 1 - (regenFlash / 12);
    var h = sprite_get_height(spr);
    var radius = lerp(h * 0.3, h * 0.8, progress);
    var gap = lerp(2, 18, progress);

    draw_set_alpha(1 - progress);
    draw_set_colour(c_aqua);

    for (var i = 0; i < 6; i++) {

        var dir = i * 60;

        var x1 = xx + lengthdir_x(radius, dir + gap);
        var y1 = yy + lengthdir_y(radius, dir + gap);

        var x2 = xx + lengthdir_x(radius, dir + 60 - gap);
        var y2 = yy + lengthdir_y(radius, dir + 60 - gap);

        draw_line_width(x1, y1, x2, y2, 3);

    }

    draw_set_alpha(1);
    draw_set_colour(c_white);

    regenFlash--;

}