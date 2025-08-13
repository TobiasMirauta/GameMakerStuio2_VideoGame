with (oPlayer)
{
if (hascontrol)
{
	hascontrol = false;
	SlideTransition(TRANS_MODE.GOTO,other.target);
	audio_stop_all()
}
	
}

