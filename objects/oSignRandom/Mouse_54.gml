/// @description Insert description here
// You can write your code in this editor
if (point_in_circle(oPlayer.x,oPlayer.y,x,y,64)) && (!instance_exists(oTextRandom))
{
	with (instance_create_layer(x,y-64,layer,oTextRandom))
{
	var current_line
	text = current_line;
	text_lines = other.text;
	length = string_length(text_lines);
	
}
	with(oCamera)
{
	 follow = other.id;
}
audio_play_sound(snText,10000,true)
audio_sound_gain(snText,1000, 5000);
if (audio_is_playing(snText))
{
    audio_sound_gain(snMusic1, .5, 0);
    audio_sound_gain(snText, 1, 1000);
}










}
