playVideo = true;
playDialogue = false;

local videoCache = {'moderator'}
--put your videoname here to cache it
--example: {'videoname','videoname2'}
--or leave it like that if you do not want to cache it.

function onCreate()
  if #videoCache == 0 then

  else
      for i = 1,#videoCache do
          local tag = videoCache[i]..'c'
          runHaxeCode([[
          ]]..tag..[[ = new MP4Handler();
          ]]..tag..[[.playVideo(Paths.video("]]..videoCache[i]..[["));
          ]]..tag..[[.finishVideo();
          ]])
      end
      --debugPrint('bro the video has been cached!')
  end
end

function onStartCountdown()
	if isStoryMode and not seenCutscene then
		if playVideo then
			startVideo('moderator');
			playVideo = false;
			return Function_Stop;
		end
	end
	return Function_Continue;
end