local Framework
if Config.Framework=='esx' then
    Framework=exports['es_extended']:getSharedObject()
else
    Framework=exports['qb-core']:GetCoreObject()
end

local Purchases={}

local function GetIds(src)
    local ids={}
    for _,v in pairs(GetPlayerIdentifiers(src)) do
        local k,val=v:match("([^:]+):(.+)")
        ids[k]=val
    end
    return ids
end

local function DiscordLog(title,msg,color)
    if not Config.Logging.discord then return end
    PerformHttpRequest(Config.Logging.webhook,function()end,'POST',json.encode({
        embeds={{title=title,description=msg,color=color,footer={text=os.date('%d-%m-%Y %H:%M:%S')}}}
    }),{['Content-Type']='application/json'})
end

local function GetRemaining(src)
    local left={}
    Purchases[src]=Purchases[src] or {}
    for _,v in pairs(Config.Items) do
        local bought=Purchases[src][v.item] or 0
        left[v.item]=math.max(v.limit-bought,0)
    end
    return left
end

AddEventHandler('playerJoining',function(src)
    Purchases[src]={}
    TriggerClientEvent('blackmarket:updateRemaining',src,GetRemaining(src))
end)

RegisterNetEvent('blackmarket:buyItem',function(item,amount)
    local src=source
    amount=tonumber(amount)
    if not amount or amount<1 then return end

    local cfg
    for _,v in pairs(Config.Items) do if v.item==item then cfg=v end end
    if not cfg then return end

    Purchases[src]=Purchases[src] or {}
    Purchases[src][item]=Purchases[src][item] or 0

    if Purchases[src][item]+amount>cfg.limit then
        local ids=GetIds(src)
        DiscordLog("EXPLOIT",
            "**ID:** "..src..
            "\n**Item:** "..item..
            "\n**Antal:** "..amount..
            "\n**License:** "..(ids.license or "N/A")..
            "\n**Steam:** "..(ids.steam or "N/A")..
            "\n**Discord:** "..(ids.discord or "N/A")..
            "\n**FiveM:** "..(ids.fivem or "N/A"),
        Config.Logging.exploitColor)
        TriggerClientEvent('ox_lib:notify',src,{title='Black Market',description='Max limit nået',type='error'})
        return
    end

    local price=cfg.price*amount
    if exports.ox_inventory:GetItemCount(src,Config.BlackMoneyItem)<price then
        TriggerClientEvent('ox_lib:notify',src,{title='Black Market',description='Ikke nok sorte penge',type='error'})
        return
    end

    exports.ox_inventory:RemoveItem(src,Config.BlackMoneyItem,price)
    exports.ox_inventory:AddItem(src,item,amount)

    Purchases[src][item]+=amount
    TriggerClientEvent('blackmarket:updateRemaining',src,GetRemaining(src))

    local ids=GetIds(src)
    DiscordLog("KØB",
        "**ID:** "..src..
        "\n**Item:** "..item..
        "\n**Antal:** "..amount..
        "\n**Pris:** "..price..
        "\n**License:** "..(ids.license or "N/A")..
        "\n**Steam:** "..(ids.steam or "N/A")..
        "\n**Discord:** "..(ids.discord or "N/A")..
        "\n**FiveM:** "..(ids.fivem or "N/A"),
    Config.Logging.buyColor)
end)
