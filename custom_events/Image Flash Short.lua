function onEvent(name, value1, value2)
    if name == 'Image Flash Short' then
        makeLuaSprite('image', value1, 0, 0);
        addLuaSprite('image', true);
        scaleObject('image', 0.5, 0.52);
        setObjectCamera('image', 'other');
	    screenCenter('image')
        doTweenAlpha('byebye', 'image', 0, value2, 'linear');
    end
        
    function onTweenCompleted(tag)
        if tag == 'byebye' then
            removeLuaSprite('image', true);
        end
    end
end