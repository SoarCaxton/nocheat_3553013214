local NoCheat = RegisterMod("NoCheat", 1)

NoCheat:AddCallback(ModCallbacks.MC_POST_RENDER, function()
    Options.PauseOnFocusLost = false
    for i=1, Game():GetNumPlayers() do
        local cid = Isaac.GetPlayer(i - 1).ControllerIndex
        if Input.IsActionPressed(ButtonAction.ACTION_MENUBACK, cid) then
            Game():Fadeout(1, 2)
        end
    end
end)

NoCheat:AddCallback(ModCallbacks.MC_INPUT_ACTION, function(self, entity, inputhook, buttonaction)
    if buttonaction == ButtonAction.ACTION_CONSOLE or buttonaction == ButtonAction.ACTION_PAUSE then
        return inputhook == InputHook.GET_ACTION_VALUE and 0 or false
    end
end)

NoCheat:AddCallback(ModCallbacks.MC_PRE_MOD_UNLOAD, function()
    Options.PauseOnFocusLost = true
end)