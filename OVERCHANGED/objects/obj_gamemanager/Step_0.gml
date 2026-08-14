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