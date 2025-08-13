x=oPlayer.x;
y=oPlayer.y+10;

image_angle = point_direction(x,y,mouse_x,mouse_y)
firigdelay = firigdelay - 1;
recoil = max(0, recoil-1 );
if(mouse_check_button(mb_left)) && (firigdelay < 0)
{
	recoil = 4;
	firigdelay = 16;
	ScreenShake(2,10);
	audio_play_sound(snShot,1,false)
	with (instance_create_layer(x,y,"Arrows",oArrow))
	
	{
		speed = 15;
		direction = other.image_angle + random_range(-3,3);
		image_angle = direction;
	}
	
}
recoil = max(0,recoil - 1);

x=x-lengthdir_x(recoil, image_angle);
y=y-lengthdir_x(recoil, image_angle);

if(image_angle > 90) && (image_angle <270)
{
image_yscale = -1

}
else 
{
	image_yscale = 1;
}


