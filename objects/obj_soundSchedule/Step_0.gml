if (soundIndex >= array_length(sounds)) {
	instance_destroy();
	exit;
}

if (tick > delay) {
	
	tick --;
	
} else {

	tick = delay;
	
    var group = sounds[soundIndex];

    if (!is_array(group)) group = [group];

    for (var i = 0; i < array_length(group); i++) {

        var snd = group[i];

        if (asset_get_type(snd) != asset_sound) continue;

        audio_play_sound_at(snd, x, y, 0, MIN_FALLOFF, MAX_FALLOFF, FALLOFF_FACTOR, false, 0);

    }

    soundIndex++;

    if (soundIndex >= array_length(sounds)) instance_destroy();
	
}