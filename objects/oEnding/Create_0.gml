bowsprite = layer_sprite_get_id("TitleAssets","gBow");
if (!oPlayer)
{
endtext[0] = "Totul merge"
endtext[1] = "Asa cum trebuie \nsi merge si endl"
endtext[2] = "felicitari"
endtext[3] = "esti bun"

}
else
{
layer_sprite_destroy(bowsprite);
endtext[0] = "Cam asta a fost"
endtext[1] = "Se pare ca piatra filozofala nu exista, un lucru prea frumos \n sa fie adevarata"
endtext[2] = "Dar unerori calatoria este mai importanta decat destinatia"
endtext[3] = "Prin dorinta de a cunoaste mai multe s-au realizat lucruri importante \n chiar daca cu un scop complet eronat"
endtext[4] = "Stiu ca pentru nota 10 mai trebuie sa fac si o urare"
endtext[5] = "Va doresc multa fericire si impliniri frumoase in viata voastra, sa aveti parte de sanatate,\n  iubire, noroc si multa inspiratie in tot ce faceti !\n Sa fiti inconjurati de oameni minunati si sa aveti parte de momente memorabile alaturi de cei dragi!"
endtext[6] = "Asa cum spunea Charles G.P.T \n Viata este o calatorie in continua schimbare\n  si, cu fiecare pas pe care il facem, avem puterea de a ne modela propriul destin. "
}

spd = 0.5;
letters = 0;
currentline = 0;
length = string_length(endtext[currentline]);
text = "";



