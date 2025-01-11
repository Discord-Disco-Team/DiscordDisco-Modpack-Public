function onEvent(name, value1, value2)
     if name == 'playVideo' then
          setObjectCamera(value1, 'camGame')
          startVideo(value1)
          setProperty('inCutscene', false);
     end
     return Function_Continue
end