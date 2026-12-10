if (!ready) exit;

camX = camera_get_view_x(cam);
camY = camera_get_view_y(cam);
camXmid = camX + camW * 0.5;
camYmid = camY + camH * 0.5;

var barX = camX + xPad;
var barY = camY + yPad;

textX = barX + 32;
textY = barY + 16;

var barWidth = 16;
var barHeight = 200;

var oxPerc = clamp(ox / maxOx, 0, 1);
var fillHeight = barHeight * oxPerc;

// Background
draw_set_color(c_black);
draw_rectangle(barX, barY, barX + barWidth, barY + barHeight, false);

//ox
draw_set_color(make_color_rgb(120, 200, 255));

if (fillHeight > 0) {
    draw_rectangle(
        barX,
        barY + barHeight - fillHeight,
        barX + barWidth,
        barY + barHeight,
        false
    );
}

// Border
draw_set_color(c_white);
draw_rectangle(barX, barY, barX + barWidth, barY + barHeight, true);

//txt
draw_set_font(fnt_large);
draw_set_colour(c_white);

draw_text(textX, textY, "02");

//warning
warningX = camXmid;
warningY = camY + 120;

if (oxPerc <= 0.4) {

	var warningTxt = oxPerc > 0 ? "! 02 LOW !" : "!!! 02 DEPLETED !!!";
	warningTxt = change > 0 ? "^ 02 level rising ^" : warningTxt;

	if (warningFlash > 0) {
		
		warningFlash --;
		
	} else {
	
		warningFlash = 40;
	
	}
	
	var col = warningFlash > 20 ? c_red : c_white;
	col = change > 0 ? c_lime : col;

	draw_set_font(fnt_hugeBold);
	draw_set_halign(fa_middle);
	draw_set_valign(fa_middle);
	
	draw_set_colour(c_navy);
	draw_text(warningX - 2, warningY - 2, warningTxt);
	draw_set_colour(col);
	draw_text(warningX, warningY, warningTxt);
	
}