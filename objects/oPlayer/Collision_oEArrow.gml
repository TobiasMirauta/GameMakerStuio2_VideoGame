if (global.hasbow == true) KillPlayer();
with (other) instance_destroy();
with(oBow) instance_destroy();
instance_change(oPDead,true);
audio_stop_sound(snMusic1);

direction = point_direction(other.x,other.y,x,y);
hsp = lengthdir_x(6,direction);
vsp = lengthdir_y(4,direction)-2;
if(sign(hsp)!=0) image_xscale=sign(hsp);

