# GameMakerStuio2_VideoGame
**Am realizat un joc video tip platformer cu scopul de a mă familiariza atât cu elemente de grafică cât și cu geometria 2D în spațiul virtual. Limbajul folosit în Game Maker Studio se numește GML (Game Maker Language) și e asemănator atât cu JavaScript cât și cu alte limbaje de tip C.**
<img width="1920" height="1080" alt="oGame" src="https://github.com/user-attachments/assets/6417e609-c7e0-40d1-a84d-f3184e684ca1" />
# Player object

* Principalul obiect care interacționează cel mai mult cu lumea creată este jucatorul în sine. În principal, variabilele declarate aici au rolul de a se ocupa de deplasarea cat mai fluidă a personajului, dar și de a oferi atribute specifice (arcul cu săgeti) la momentul potrivit.
```
hsp = 0;
vsp = 0;
grv = 0.3;
walksp = 5; 
hascontrol = true; 
canjump = 0;
global.hasbow = true;
audio_listener_orientation(0,1,0,0,0,1);

```
<img width="1920" height="1080" alt="oPlayer" src="https://github.com/user-attachments/assets/dda2ddda-f502-47a6-9c42-bebe8e39b1d9" />

* Codul de mai jos gestionează input-ul, aplică fizica simplă (gravitație + salt), rezolvă coliziunile cu peretele pas cu pas pentru a evita penetrările, comută sprite-urile în funcție de stare (în aer / la sol / mers / idle) și declanșează efecte audio și vizuale (sunet salt/aterizare, praf la aterizare).

* Dacă hascontrol e adevărat se citesc săgețile  A/D pentru stânga/dreapta și spațiu (doar apăsare) pentru salt (key_jump). Altfel toate tastele sunt 0.
```
// calculate movement
var move = key_right - key_left;
hsp = move * walksp;

vsp = vsp + grv;
```
* Canjump se decrementează constant; dacă canjump > 0 și s-a apăsat key_jump, se setează vsp = -9 (salt în sus), se resetează canjump = 0 și se pornește sunetul de salt.
```
//Jumping
canjump -=1;
if  (canjump > 0) && (key_jump)
{
  vsp = -9;
  canjump=0;
  audio_play_sound(snJumping,700,false)
}
```
* Dacă în pasul următor ar exista coliziune cu oWall, se rulează un while care mută obiectul pas cu pas (x += sign(hsp)) până când devine adiacente peretelui, apoi hsp = 0. După asta se aplică x += hsp.
```
//horizontal colision
if (place_meeting (x + hsp,y,oWall))
{
  
  while (!place_meeting (x+sign(hsp),y,oWall))
  {
	x = x + sign(hsp);  
  }
  hsp=0;
}


x = x + hsp;    
```
* Similar pentru y — dacă place_meeting(x, y+vsp, oWall) se mută pas cu pas pe verticală până se oprește imediat înainte de coliziune, apoi vsp = 0. După aceea y += vsp.
```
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
```
* Animație in aer
    * Dacă nu e în contact cu solul (!place_meeting(x,y+1,oWall)): folosește sprite-ul sPlayera, oprește image_speed și comută image_index în funcție de direcția verticală (urcare / cădere).

    * Altfel (la sol): canjump = 10 (perioadă în care poți să sari) și dacă sprite-ul era sPlayera se redă sunetul de aterizare cu pitch ales aleatoriu și se creează 5 instanțe oDust la baza jucătorului.

    * Dacă hsp == 0 folosește sPlayer (idle), altfel sPlayerw (walking). image_xscale = sign(hsp) inversează sprite-ul când te întorci.
```
animation

if (!place_meeting (x,y+1,oWall))

{
sprite_index=sPlayera;
image_speed = 0;
if (sign(vsp) > 0) image_index = 1; else image_index = 0;
}
else 
{canjump = 10; 
	if (sprite_index == sPlayera) 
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
```
<img width="1920" height="1080" alt="oJump" src="https://github.com/user-attachments/assets/a6a5b69a-3320-43f2-9866-c0d93a6cfd67" />

# Bow object
* Setează x şi y la poziţia jucătorului (oPlayer.x, oPlayer.y + 10) — asta reprezintă poziţia ţevii/armei.
```
x=oPlayer.x;
y=oPlayer.y+10;
```
* image_angle = point_direction(x,y,mouse_x,mouse_y) calculează unghiul dintre armă şi mouse (orientarea țevii).

* Decrementează firigdelay şi recoil la fiecare frame (cooldown-ul pentru tragere şi reculul se reduc în timp).
```
image_angle = point_direction(x,y,mouse_x,mouse_y)
firigdelay = firigdelay - 1;
recoil = max(0, recoil-1 );
```
* Dacă butonul stânga al mouse-ului este apăsat și firigdelay < 0:

* Setează recoil = 4 și firigdelay = 16 (deci 16 frame-uri până la următorul foc),

* Apelează ScreenShake(2,10) (efect de cutremur de ecran),

* Redă sunetul snShot,

* Creează o instanță oArrow la poziția armei: speed = 15, direction = image_angle + random_range(-3,3) (puţină dispersie la foc), și aliniază sprite-ul săgeţii (image_angle = direction).
```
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
```
* Scade poziţia armei pe direcţia image_angle folosind lengthdir_x pentru x și tot lengthdir_x pentru y (astfel arma este trasă puțin înapoi pe direcţia de tragere).
```
recoil = max(0,recoil - 1);

x=x-lengthdir_x(recoil, image_angle);
y=y-lengthdir_x(recoil, image_angle);
```
* Dacă unghiul e între 90° și 270° (image_angle > 90 && image_angle < 270) setează image_yscale = -1 (inversează pe verticală), altfel image_yscale = 1.
```
if(image_angle > 90) && (image_angle <270)
{
image_yscale = -1

}
else 
{
	image_yscale = 1;
}




```
<img width="1920" height="1080" alt="oBow" src="https://github.com/user-attachments/assets/1bb362f9-e8b9-4ebd-947a-43eeeb7a1611" />

# Enemy object
* Aplică gravitaţia fiecărui frame.

* Dacă inamicul e grounded, afraidofheights e true și nu există sol în faţa (!place_meeting(x+hsp,y+1,oWall)), atunci inversăm direcția hsp = -hsp (nu sare de pe margine).
```

vsp = vsp + grv;

	//don't walk of edges
	if (grounded) && (afraidofheights) && (!place_meeting(x+hsp,y+1,oWall))
	{
		hsp = -hsp;	
	}
```
* Dacă următorul pas orizontal lovește un perete, se mută pas-cu-pas până imediat lângă perete (while (!place_meeting(x+sign(hsp),y,oWall)) x += sign(hsp);) apoi se inversează viteza orizontală hsp = -hsp (niciun blocaj, se întoarce și merge înapoi).

* Aplicare mișcare orizontală
```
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
```
* Dacă mișcarea verticală ar intersecta un perete, se ajustează y pas-cu-pas până înainte de coliziune și se resetează vsp = 0.

* Aplicare mișcare verticală:
```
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
```
* Stare „în aer / la sol”:

  * Dacă nu e contact cu solul (!place_meeting(x,y+1,oWall)): grounded = false, sprite sEnemyA (animat în aer), image_speed = 0, image_index setat în funcție de urcare/cădere.

  * Altminteri: grounded = true, canjump = 10, se redă sunetul de aterizare dacă tocmai a fost în aer, se creează 5 instanțe oDust la bază, image_speed = 1.
```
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
```
* hsp == 0 → sEnemy (idle), altfel sEnemyR (alergare). image_xscale = sign(hsp) inversează orizontal sprite-ul în funcție de direcție.
```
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
```
<img width="1337" height="740" alt="oEnemy" src="https://github.com/user-attachments/assets/a34e0c61-cb8a-4075-8879-532ddbd8d6cc" />
