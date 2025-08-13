function KillPlayer()
{
with (oBow) instance_destroy();
instance_change(oPDead,true)
audio_stop_sound(snMusic1)
audio_stop_sound(snRoom2)
audio_stop_sound(snRoom3)
audio_stop_sound(snRoom4)
audio_stop_sound(snText)

direction = point_direction(other.x,other.y,x,y);
hsp = lengthdir_x(6,direction);
vsp =	lengthdir_y(4,direction)-2;


}