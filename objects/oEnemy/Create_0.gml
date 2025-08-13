hsp = 4;
vsp = 0;
grv = 0.3;
walksp = 2;
hasweapon = true;

hp = 4;
flash = 0;
hitfrom = 0;

if(hasweapon)
{
mybow = instance_create_layer(x,y,"Bow",oEBow)
with(mybow)
{
	owner = other.id;
}

}
else
mybow = noone;