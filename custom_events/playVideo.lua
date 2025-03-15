function onEvent(name, value1, value2)
     if name == 'playVideo' then
          startVideo(value1, false, true)
          setProperty('inCutscene', false)
          setObjectCamera('videoCutscene', 'camHUD')
          setObjectOrder('videoCutscene', 0)
     end
     return Function_Continue
end