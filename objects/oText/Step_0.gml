/// @description Progress text
letters +=spd;
text_current = string_copy(text,1,floor(letters));
draw_set_font(fSign);
if (h == 0) h = string_height(text);
w = string_width(text_current);
if (letters>length)
{
    audio_stop_sound(snText);
	audio_stop_sound(snCat);
	audio_stop_sound(snDog);
}

//Destroy when done
if (letters >= length) && (keyboard_check_pressed(vk_anykey))

{
instance_destroy();
with (oCamera) follow = oPlayer; 
}