if(state == 0)
{
	audio_play_sound_on(s_emit,snFan,true,1)
	if(s_emit>audio_max_distnace_to_be_heard)
	audio_play_sound(oMusicRoom3,1000,true)
	state = 1
}



