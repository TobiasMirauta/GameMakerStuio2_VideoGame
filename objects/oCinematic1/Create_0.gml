bowsprite = layer_sprite_get_id("TitleAssets","gBow");
if (oPlayer)
{
endtext[0] = "Bine ati venit aventurieri"
endtext[1] = "Acest proeict a reprezentat o provocare semnificativa"
endtext[2] = "In mare parte din cauza faptului ca habar nu am \n cum sa imbin chimia cu un joc video"
endtext[3] = "Asa ca am cam ajuns la acest rezultat"
endtext[4] = "Astazi vom parcurge minunata civilizatie medievala"
endtext[5] = "O lume in care chimia inca nu exista \n mai ales in forma in care o stim noi astazi"
endtext[6] = "Introducere in Alchimie"
endtext[7] = "Sper sa va placa"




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



