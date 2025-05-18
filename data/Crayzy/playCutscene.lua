playVideo = true;

function onStartCountdown()
	if isStoryMode then
		if playVideo then
			startVideo('CrayCray');
			playVideo = false;
			return Function_Stop;
		end
	end
	return Function_Continue;
end