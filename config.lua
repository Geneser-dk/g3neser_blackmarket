Config = {}

Config.Framework = 'esx'        -- esx / qb
Config.Notify    = 'ox'         -- ox / esx / qb
Config.Target    = 'ox'         -- ox / qb

Config.BlackMoneyItem = 'black_money'

Config.Ped = {
    model  = 'g_m_y_mexgoon_02',
    coords = vec4(62.3897, -2685.9475, 6.0091, 10.6315)
}

Config.Items = {
    { label = 'Pistol',   item = 'weapon_pistol', price = 1500000, limit = 5  },
    { label = 'SNS Pistol',   item = 'weapon_snspistol', price = 1200000, limit = 5  },
    { label = '9mm Skud', item = 'ammo-9',        price = 40000, limit = 2000 },
    { label = '45 ACP Skud', item = 'ammo-45',        price = 40000, limit = 2000 },
    { label = 'Lockpick', item = 'lockpick',      price = 1200,  limit = 5 }
}

Config.Logging = {
    enabled = true,
    discord = true,
    webhook = "https://discord.com/api/webhooks/1412947996240515102/RQ-xGd7OXVNMwR2UPrPOFyJ2orciD0XBAFEIhGXoKh2HlAHFKFv5tGjRrscB5V0sMiUJ",
    exploitColor = 16711680,
    buyColor     = 65280,
    systemColor  = 255
}
