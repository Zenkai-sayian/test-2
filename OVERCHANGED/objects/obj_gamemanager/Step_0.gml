if keyboard_check_pressed(vk_f11)
{
	if window_get_fullscreen() = false
	{
		window_set_fullscreen(true)	
	}
	else
	{
		window_set_fullscreen(false)	
	}
}

if keyboard_check_pressed(global.LANCER)
{
	audio_play_sound(snd_splat,10,false)
}

global.play_frames++;

if (variable_global_exists("resume_music_after_fade") && global.resume_music_after_fade) {
    if (!instance_exists(obj_fade)) {
        if (variable_global_exists("song")) {
            audio_resume_sound(global.song);
        }
        global.resume_music_after_fade = false;
    }
}