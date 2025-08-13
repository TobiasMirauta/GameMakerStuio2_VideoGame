if(move == 0)
{
	var i = angletarget;
	if(i >= -225)
	{
		i-=45;
		angletarget = i;
		createSpikes(spikeDir,spikespd);
		if(spikeDir == 0) spikeDir = 1;
		else if(spikeDir == 1) spikeDir = 0;
	}else if(i>=-270)
	{
		image_angle = 90;
		angletarget = 90;
		
		
	
	}
	alarm[0] = spikeTimer
}