owner = noone;

sprite_index = choose(spr_slashDown, spr_slashUp);
image_xscale = choose(-1, 1);
image_yscale = choose(-1, 1);
image_speed = 0.5;

var snd = scr_audio_randomSoundFromProfile([snd_cleaverSwing1, snd_cleaverSwing2, snd_cleaverSwing3]);

scr_audio_playSoundAt(snd, x, y);