function onCreate()
  
  if songName == "Gaylord" or "Stainless" or "Stainless-nitro" or "tweakin" then
    removeLuaScript('scripts/ghostNoteTrail')
  end
  if hudType ~= "Discord Disco" or songName == "To-Be-Honest" then 
    removeLuaScript('scripts/PAUSE')
  end
  
end
