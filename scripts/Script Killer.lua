function onCreate()
  
  if songName == "Gaylord" or "Stainless" or "Stainless-nitro" or "tweakin" then
    removeLuaScript('scripts/ghostNoteTrail')
  end
  if hideHud == true or songName == "To-Be-Honest" then 
    removeLuaScript('scripts/PAUSE')
  end
  
end
