bowsprite = layer_sprite_get_id("TitleAssets","gBow");
if (oPlayer)
{
endtext[0] = "Castelul final"
endtext[1] = "Eroul se apropie de sfarsitul acestei aventuri"
endtext[2] = "Cu ocazia schimbarii scenice introducem arcul cu sageti"
endtext[3] = "Mult succes"
}
else
{
layer_sprite_destroy(bowsprite);
endtext[0] = "Castelul final"
endtext[1] = "Calatoria mea ajunge la un sfarsit"

}

spd = 0.5;
letters = 0;
currentline = 0;
length = string_length(endtext[currentline]);
text = "";



