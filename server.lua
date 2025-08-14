local QBX = exports.qbx_core

-- Security: Check if player is allowed to use attachments
local function IsPlayerAllowed(source)
    -- If job restrictions are disabled, allow everyone
    if not Config.JobRestrictionsEnabled then
        return true
    end
    
    local Player = QBX:GetPlayer(source)
    if not Player then return false end
    
    for _, job in ipairs(Config.AllowedJobs) do
        if Player.PlayerData.job.name == job then
            return true
        end
    end
    return false
end

-- Security: Validate weapon and attachment combination
local function ValidateAttachment(weaponHash, componentHash, itemName)
    local weaponData = Config.WeaponAttachments[weaponHash]
    if not weaponData then return false end
    
    for _, attachment in ipairs(weaponData.attachments) do
        if attachment.component == componentHash and attachment.item == itemName then
            return true
        end
    end
    return false
end

-- Security: Check if player is near an attachment station
local function IsNearAttachmentStation(source)
    local ped = GetPlayerPed(source)
    local playerCoords = GetEntityCoords(ped)
    
    for _, station in ipairs(Config.AttachmentStations) do
        local distance = #(vector3(playerCoords.x, playerCoords.y, playerCoords.z) - station.coords)
        if distance <= station.radius then
            return true
        end
    end
    return false
end

-- Install attachment event
RegisterNetEvent('zab_attachments:server:installAttachment', function(weaponHash, componentHash, itemName)
    local src = source
    local Player = QBX:GetPlayer(src)
    
    -- Security checks
    if not Player then return end
    if not IsPlayerAllowed(src) then return end
    if not IsNearAttachmentStation(src) then return end
    if not ValidateAttachment(weaponHash, componentHash, itemName) then return end
    
    -- Check if player has the required item
    local hasItem = exports.ox_inventory:GetItem(src, itemName, nil, true)
    if not hasItem or hasItem < 1 then
        TriggerClientEvent('ox_lib:notify', src, {
            title = 'Missing Item',
            description = 'You don\'t have the required attachment item',
            type = 'error',
            duration = 3000
        })
        return
    end
    
    -- Check if player has the weapon in inventory
    local weaponData = Config.WeaponAttachments[weaponHash]
    local weaponItem = weaponData.item or weaponHash
    local hasWeapon = exports.ox_inventory:GetItem(src, weaponItem, nil, true)
    
    -- If not found, try lowercase version
    if not hasWeapon or hasWeapon < 1 then
        local weaponItemLower = string.lower(weaponItem)
        hasWeapon = exports.ox_inventory:GetItem(src, weaponItemLower, nil, true)
    end
    
    if not hasWeapon or hasWeapon < 1 then
        TriggerClientEvent('ox_lib:notify', src, {
            title = 'No Weapon',
            description = 'You don\'t have this weapon in your inventory',
            type = 'error',
            duration = 3000
        })
        return
    end
    
    -- Note: We'll let the client handle checking if attachments are already installed
    -- since the server can't directly check weapon components
    
    -- Remove the attachment item from inventory
    local success = exports.ox_inventory:RemoveItem(src, itemName, 1)
    if not success then
        TriggerClientEvent('ox_lib:notify', src, {
            title = 'Error',
            description = 'Failed to remove attachment item from inventory',
            type = 'error',
            duration = 3000
        })
        return
    end
    
    -- Install the attachment
    TriggerClientEvent('zab_attachments:client:attachmentInstalled', src, weaponHash, componentHash)
    
    -- Log the action
    print(('[zab_attachments] Player %s (%s) installed %s on %s'):format(
        GetPlayerName(src), Player.PlayerData.citizenid, componentHash, weaponHash
    ))
end)

-- Remove attachment event
RegisterNetEvent('zab_attachments:server:removeAttachment', function(weaponHash, componentHash, itemName)
    local src = source
    local Player = QBX:GetPlayer(src)
    
    -- Security checks
    if not Player then return end
    if not IsPlayerAllowed(src) then return end
    if not IsNearAttachmentStation(src) then return end
    if not ValidateAttachment(weaponHash, componentHash, itemName) then return end
    
    -- Check if player has the weapon in inventory
    local weaponData = Config.WeaponAttachments[weaponHash]
    local weaponItem = weaponData.item or weaponHash
    local hasWeapon = exports.ox_inventory:GetItem(src, weaponItem, nil, true)
    
    -- If not found, try lowercase version
    if not hasWeapon or hasWeapon < 1 then
        local weaponItemLower = string.lower(weaponItem)
        hasWeapon = exports.ox_inventory:GetItem(src, weaponItemLower, nil, true)
    end
    
    if not hasWeapon or hasWeapon < 1 then
        TriggerClientEvent('ox_lib:notify', src, {
            title = 'No Weapon',
            description = 'You don\'t have this weapon in your inventory',
            type = 'error',
            duration = 3000
        })
        return
    end
    
    -- Note: Attachment checking is handled on the client side
    -- Server only handles inventory operations for security
    
    -- Check if player has inventory space
    local canCarry = exports.ox_inventory:CanCarryItem(src, itemName, 1)
    if not canCarry then
        TriggerClientEvent('ox_lib:notify', src, {
            title = 'Inventory Full',
            description = 'You don\'t have space in your inventory',
            type = 'error',
            duration = 3000
        })
        return
    end
    
    -- Add the attachment item back to inventory
    local success = exports.ox_inventory:AddItem(src, itemName, 1)
    if not success then
        TriggerClientEvent('ox_lib:notify', src, {
            title = 'Error',
            description = 'Failed to add attachment item to inventory',
            type = 'error',
            duration = 3000
        })
        return
    end
    
    -- Remove the attachment
    TriggerClientEvent('zab_attachments:client:attachmentRemoved', src, weaponHash, componentHash)
    
    -- Log the action
    print(('[zab_attachments] Player %s (%s) removed %s from %s'):format(
        GetPlayerName(src), Player.PlayerData.citizenid, componentHash, weaponHash
    ))
end)



-- Print startup message
CreateThread(function()
    print('^2[zab_attachments]^7 Weapon Attachment System loaded successfully!')
    print('^2[zab_attachments]^7 Allowed jobs: ' .. table.concat(Config.AllowedJobs, ', '))
    print('^2[zab_attachments]^7 Attachment stations: ' .. #Config.AttachmentStations)
end)
