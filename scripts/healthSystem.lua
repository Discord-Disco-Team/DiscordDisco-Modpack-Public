function _switchHealthStyle(name, time)

    if name == "energy"

    elseif name == "bar"

end

for _, func in pairs({"max"}) do _G[func] = math[func] end

function onCreatePost()
    makeLuaSprite('barUseThing', 'bar-default', -877, 237);
    scaleObject('barUseThing', 0.9, 0.9);
    addLuaSprite("barUseThing", false)
    setObjectCamera("barUseThing", "camHUD")
    screenCenter("barUseThing", "x")

	runHaxeCode([[
		createGlobalCallback("switchHealthStyle", function(name:String, time:Float) {parentLua.call("_switchHealthStyle", [name, time]);});
	]])
end