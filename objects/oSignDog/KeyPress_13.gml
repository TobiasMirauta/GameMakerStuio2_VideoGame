/// @description Insert description here
// You can write your code in this editor
if (point_in_circle(oPlayer.x,oPlayer.y,x,y,64)) && (!instance_exists(oText))
{
	with (instance_create_layer(x,y-64,layer,oText))
{
	text = other.text;
	length = string_length(text);
	
}
	with(oCamera)
{
	 follow = other.id;
}
audio_play_sound(snDog,10000,true)
audio_sound_gain(snDog,1000, 5000);
if (audio_is_playing(snDog))
{
    audio_sound_gain(snMusic1, .5, 0);
    audio_sound_gain(snDog, 1, 1000);
}






}
