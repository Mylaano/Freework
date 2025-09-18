CreateThread(function()
    while not NetworkIsPlayerActive(PlayerId()) do Wait(1000) end
    
    if Config.disableWantedLevel then
        ClearPlayerWantedLevel(PlayerId())
        SetMaxWantedLevel(0)
    end

    if Config.disableHealthRecharge then
        SetPlayerHealthRechargeLimit(PlayerId(), 0.0)
        SetPlayerHealthRechargeMultiplier(PlayerId(), 0.0)
    end

    SetAmbientPedsDropMoney(false)

    DoScreenFadeOut(0)
    ShutdownLoadingScreen()
    ShutdownLoadingScreenNui()
    TriggerServerEvent('freework:onPlayerConnect')
end)