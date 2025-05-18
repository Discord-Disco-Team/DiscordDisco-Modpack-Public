playVideo = true;

function onStartCountdown()
	if isStoryMode then
		if playVideo then
			startVideo('crashout');
			playVideo = false;
			return Function_Stop;
		end
	end
	return Function_Continue;
end