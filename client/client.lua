local Framework
local remaining = {}

CreateThread(function()
    if Config.Framework=='esx' then
        Framework = exports['es_extended']:getSharedObject()
    else
        Framework = exports['qb-core']:GetCoreObject()
    end
end)

local function Notify(msg,type)
    if Config.Notify=='ox' then
        lib.notify({title='Black Market',description=msg,type=type})
    elseif Config.Notify=='esx' then
        Framework.ShowNotification(msg)
    else
        Framework.Functions.Notify(msg,type)
    end
end

RegisterNetEvent('blackmarket:updateRemaining',function(data)
    remaining = data
end)

CreateThread(function()
    lib.requestModel(Config.Ped.model)
    local ped=CreatePed(0,Config.Ped.model,Config.Ped.coords.xyz,Config.Ped.coords.w,false,false)
    FreezeEntityPosition(ped,true)
    SetEntityInvincible(ped,true)
    SetBlockingOfNonTemporaryEvents(ped,true)

    if Config.Target=='ox' then
        exports.ox_target:addLocalEntity(ped,{{
            label='Åbn Black Market',
            icon='skull',
            onSelect=OpenMarket
        }})
    else
        exports['qb-target']:AddTargetEntity(ped,{
            options={{label='Åbn Black Market',icon='fas fa-skull',action=OpenMarket}},
            distance=2.0
        })
    end
end)

function OpenMarket()
    local options={}
    for _,v in pairs(Config.Items) do
        local left=remaining[v.item] or v.limit
        options[#options+1]={
            title=v.label.." | "..v.price.." DKK",
            description=left>0 and ("Tilbage: "..left) or "UDSOLGT",
            disabled=left<=0,
            onSelect=function()
                local input=lib.inputDialog("Køb "..v.label,{
                    {type='number',label='Antal',min=1,max=left,default=1}
                })
                if not input then return end
                TriggerServerEvent('blackmarket:buyItem',v.item,input[1])
            end
        }
    end
    lib.registerContext({id='blackmarket',title='Black Market',options=options})
    lib.showContext('blackmarket')
end
