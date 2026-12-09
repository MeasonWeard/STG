// Inherit the parent event
event_inherited();

scr_char_animateLRMirror(false);

if (statWait > 0) {

	statWait --;
	
} else {

	draw_text(x, y + 130, finalStats.oa);
	draw_text(x, y + 154, finalStats.da);

}