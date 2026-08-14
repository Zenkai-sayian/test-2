if (keyboard_check_pressed(global.CONFIRM))
{
	room_goto_next()
}

if (blink_timer > 0)
{
	blink_timer--
}
else
{
	layer_set_visible(letters_layer, !layer_get_visible(letters_layer))
	blink_timer = 30
}