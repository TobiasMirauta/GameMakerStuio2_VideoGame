
vsp = vsp + grv;

	//don't walk of edges
	if (grounded) && (afraidofheights) && (!place_meeting(x+hsp,y+1,oWall))
	{
		hsp = -hsp;	
	}

//horizontal colision
if (place_meeting (x + hsp,y,oWall))
{
  
  while (!place_meeting (x+sign(hsp),y,oWall))
  {
	x = x + sign(hsp);  
  }
  hsp=-hsp;
}


x = x + hsp;    

//vertical colision
if (place_meeting (x, y + (vsp) ,oWall))
{
  
  while (!place_meeting (x,y+sign(vsp),oWall))
  {
	y = y + sign(vsp);  
  }
  vsp=0;
}


y = y + vsp;

//animation

if (!place_meeting (x,y+1,oWall))

{grounded = false
sprite_index=sEnemyA;
image_speed = 0;
if (sign(vsp) > 0) image_index = 1; else image_index = 0;
}
else 
{	grounded = true;
	canjump = 10; 
	if (sprite_index == sEnemyA) 
	{audio_sound_pitch(snLanding, choose(0.8,1.0,1.2));
		audio_play_sound(snLanding,4,false);
		
		repeat(5)
		{
		with (instance_create_layer(x,bbox_bottom,"Arrows",oDust))
		{
		vsp = 0;
		}
		
		}
	
	}
image_speed = 1;
if (hsp == 0)
{
sprite_index=sEnemy;
}
else 
{
sprite_index= sEnemyR;
}
} 
if (hsp != 0) image_xscale = sign(hsp);
















