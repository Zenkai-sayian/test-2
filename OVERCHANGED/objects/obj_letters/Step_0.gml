event_inherited()

image_alpha = dad.image_alpha
x = (dad.x + (xdista * dad.image_xscale)) + ((trueorder * dad.hspace * dad.image_xscale))
y = (dad.y + (ydista * dad.vspace * dad.image_yscale))
image_xscale = dad.image_xscale
image_yscale = dad.image_yscale
switch dad.typee
{
	case "ndialogue" :
		image_blend = dad.image_blend
		depth = dad.depth
		//print([dad.drawn, order])
		if dad.drawn - 1 >= order
		{
			image_alpha = dad.image_alpha
			pppp = true
		}
		else
		{
			image_alpha = 0
		}
		break
}

if pppp = true and lll = false
{
	if dad.speaker != noone and image_index != 0
	{
		audio_play_sound(dad.speaker,10,false)
	}
	lll = true
}
//show_debug_message(ydista)