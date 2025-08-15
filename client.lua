local QBX = exports.qbx_core
local playerData = QBX:GetPlayerData()
local weaponAttachments = {} -- Store weapon attachments

-- Update player data when it changes
RegisterNetEvent('QBCore:Client:OnPlayerLoaded', function()
    playerData = QBX:GetPlayerData()
end)

RegisterNetEvent('QBCore:Client:OnJobUpdate', function(JobInfo)
    playerData.job = JobInfo
end)

-- Check if player is allowed to use the attachment system
local function IsPlayerAllowed()
    -- If job restrictions are disabled, allow everyone
    if not Config.JobRestrictionsEnabled then
        return true
    end
    
    if not playerData or not playerData.job then return false end
    
    for _, job in ipairs(Config.AllowedJobs) do
        if playerData.job.name == job then
            return true
        end
    end
    return false
end

-- Check if player is near an attachment station
local function IsNearAttachmentStation()
    local playerCoords = GetEntityCoords(PlayerPedId())
    
    for _, station in ipairs(Config.AttachmentStations) do
        local distance = #(playerCoords - station.coords)
        if distance <= station.radius then
            return true
        end
    end
    return false
end

-- Get player's weapons from inventory
local function GetPlayerWeapons()
    local weapons = {}
    
    for weaponHash, weaponData in pairs(Config.WeaponAttachments) do
        -- Use explicit item name from config or fallback to weapon hash
        local weaponItem = weaponData.item or weaponHash
        
        -- Check if player has this weapon in inventory (try both cases)
        local hasWeapon = exports.ox_inventory:GetItemCount(weaponItem) > 0
        
        -- If not found, try lowercase version
        if not hasWeapon then
            local weaponItemLower = string.lower(weaponItem)
            hasWeapon = exports.ox_inventory:GetItemCount(weaponItemLower) > 0
            if hasWeapon then
                weaponItem = weaponItemLower
            end
        end
        
        if hasWeapon then
            table.insert(weapons, {
                hash = weaponHash,
                name = weaponData.name,
                image = weaponData.image,
                attachments = weaponData.attachments,
                item = weaponItem
            })
        end
    end
    
    return weapons
end

-- Check if player has the required attachment item
local function HasAttachmentItem(itemName)
    return exports.ox_inventory:GetItemCount(itemName) > 0
end

-- Save weapon attachments when weapon is equipped
local function SaveWeaponAttachments(weaponHash)
    local ped = PlayerPedId()
    if not HasPedGotWeapon(ped, GetHashKey(weaponHash), false) then return end
    
    weaponAttachments[weaponHash] = {}
    local weaponData = Config.WeaponAttachments[weaponHash]
    
    if weaponData then
        for _, attachment in ipairs(weaponData.attachments) do
            if HasPedGotWeaponComponent(ped, GetHashKey(weaponHash), GetHashKey(attachment.component)) then
                table.insert(weaponAttachments[weaponHash], attachment.component)
            end
        end
    end
end

-- Restore weapon attachments when weapon is equipped
local function RestoreWeaponAttachments(weaponHash)
    local ped = PlayerPedId()
    if not HasPedGotWeapon(ped, GetHashKey(weaponHash), false) then return end
    
    if weaponAttachments[weaponHash] then
        for _, componentHash in ipairs(weaponAttachments[weaponHash]) do
            if not HasPedGotWeaponComponent(ped, GetHashKey(weaponHash), GetHashKey(componentHash)) then
                GiveWeaponComponentToPed(ped, GetHashKey(weaponHash), GetHashKey(componentHash))
            end
        end
    end
end

-- Check if weapon already has the attachment (check equipped weapon only if player has it equipped)
local function WeaponHasAttachment(weaponHash, componentHash)
    local ped = PlayerPedId()
    
    -- Check if player currently has this weapon equipped
    if HasPedGotWeapon(ped, GetHashKey(weaponHash), false) then
        return HasPedGotWeaponComponent(ped, GetHashKey(weaponHash), GetHashKey(componentHash))
    end
    
    -- If weapon is not equipped, check saved attachments
    if weaponAttachments[weaponHash] then
        for _, savedComponent in ipairs(weaponAttachments[weaponHash]) do
            if savedComponent == componentHash then
                return true
            end
        end
    end
    
    return false
end

-- Open weapon selection menu
local function OpenWeaponSelectionMenu()
    local weapons = GetPlayerWeapons()
    
    if #weapons == 0 then
        lib.notify({
            title = 'Weapon Attachments',
            description = 'You don\'t have any compatible weapons',
            type = 'error',
            duration = 3000
        })
        return
    end
    
    local options = {}
    
    for _, weapon in ipairs(weapons) do
        table.insert(options, {
            title = weapon.name,
            description = 'Modify attachments for this weapon',
            image = weapon.image,
            arrow = true,
            onSelect = function()
                OpenAttachmentMenu(weapon)
            end
        })
    end
    
    lib.registerContext({
        id = 'weapon_selection_menu',
        title = 'Select Weapon',
        options = options
    })
    
    lib.showContext('weapon_selection_menu')
end

-- Open attachment menu for selected weapon
function OpenAttachmentMenu(weapon)
    local options = {}
    local ped = PlayerPedId()
    
    for _, attachment in ipairs(weapon.attachments) do
        local hasItem = HasAttachmentItem(attachment.item)
        local hasAttachment = WeaponHasAttachment(weapon.hash, attachment.component)
        local canInstall = hasItem and not hasAttachment
        local canRemove = hasAttachment
        
        local title = attachment.name
        local description = ''
        local disabled = false
        
        if hasAttachment then
            title = title .. ' ✓'
            description = 'Click to remove (weapon must be equipped)'
        elseif hasItem then
            description = 'Click to install (weapon must be equipped)'
        else
            description = 'Required item: ' .. attachment.item
            disabled = true
        end
        
        table.insert(options, {
            title = title,
            description = description,
            image = attachment.image,
            disabled = disabled,
            colorScheme = disabled and 'red' or (hasAttachment and 'green' or nil),
            onSelect = function()
                if hasAttachment then
                    -- Remove attachment - need weapon equipped to remove
                    local ped = PlayerPedId()
                    if not HasPedGotWeapon(ped, GetHashKey(weapon.hash), false) then
                        lib.notify({
                            title = 'Weapon Not Equipped',
                            description = 'You need to equip this weapon to remove attachments',
                            type = 'error',
                            duration = 3000
                        })
                        return
                    end
                    TriggerServerEvent('zab_attachments:server:removeAttachment', weapon.hash, attachment.component, attachment.item)
                elseif canInstall then
                    -- Install attachment - weapon must be equipped to apply attachment
                    local ped = PlayerPedId()
                    if not HasPedGotWeapon(ped, GetHashKey(weapon.hash), false) then
                        lib.notify({
                            title = 'Weapon Not Equipped',
                            description = 'You need to equip this weapon to install attachments',
                            type = 'error',
                            duration = 3000
                        })
                        return
                    end
                    TriggerServerEvent('zab_attachments:server:installAttachment', weapon.hash, attachment.component, attachment.item)
                end
            end
        })
    end
    
    -- Add back button
    table.insert(options, {
        title = '← Back to Weapon Selection',
        description = 'Return to weapon selection menu',
        onSelect = function()
            OpenWeaponSelectionMenu()
        end
    })
    
    lib.registerContext({
        id = 'attachment_menu',
        title = weapon.name .. ' - Attachments',
        options = options
    })
    
    lib.showContext('attachment_menu')
end

-- Event handlers
RegisterNetEvent('zab_attachments:client:openMenu', function()
    if not IsPlayerAllowed() then
        lib.notify({
            title = 'Access Denied',
            description = 'You don\'t have permission to use this',
            type = 'error',
            duration = 3000
        })
        return
    end
    
    if not IsNearAttachmentStation() then
        lib.notify({
            title = 'Too Far Away',
            description = 'You need to be near an attachment station',
            type = 'error',
            duration = 3000
        })
        return
    end
    
    OpenWeaponSelectionMenu()
end)

RegisterNetEvent('zab_attachments:client:attachmentInstalled', function(weaponHash, componentHash)
    local ped = PlayerPedId()
    
    -- Add to saved attachments
    if not weaponAttachments[weaponHash] then
        weaponAttachments[weaponHash] = {}
    end
    
    -- Check if attachment is already saved
    local alreadySaved = false
    for _, savedComponent in ipairs(weaponAttachments[weaponHash]) do
        if savedComponent == componentHash then
            alreadySaved = true
            break
        end
    end
    
    if not alreadySaved then
        table.insert(weaponAttachments[weaponHash], componentHash)
    end
    
    -- Apply if weapon is equipped
    if HasPedGotWeapon(ped, GetHashKey(weaponHash), false) then
        GiveWeaponComponentToPed(ped, GetHashKey(weaponHash), GetHashKey(componentHash))
        
        lib.notify({
            title = 'Attachment Installed',
            description = 'Attachment has been successfully installed and applied',
            type = 'success',
            duration = 3000
        })
    else
        lib.notify({
            title = 'Attachment Installed',
            description = 'Attachment will be applied when you equip the weapon',
            type = 'success',
            duration = 3000
        })
    end
    
    -- Refresh the menu if it's open
    if lib.getOpenContextMenu() == 'attachment_menu' then
        lib.hideContext()
        Wait(100)
        -- Find the weapon data to refresh the menu
        for weaponHash2, weaponData in pairs(Config.WeaponAttachments) do
            if weaponHash2 == weaponHash then
                OpenAttachmentMenu({
                    hash = weaponHash,
                    name = weaponData.name,
                    image = weaponData.image,
                    attachments = weaponData.attachments
                })
                break
            end
        end
    end
end)

RegisterNetEvent('zab_attachments:client:attachmentRemoved', function(weaponHash, componentHash)
    local ped = PlayerPedId()
    
    -- Remove from saved attachments
    if weaponAttachments[weaponHash] then
        for i, savedComponent in ipairs(weaponAttachments[weaponHash]) do
            if savedComponent == componentHash then
                table.remove(weaponAttachments[weaponHash], i)
                break
            end
        end
    end
    
    -- Remove from weapon if equipped
    RemoveWeaponComponentFromPed(ped, GetHashKey(weaponHash), GetHashKey(componentHash))
    
    lib.notify({
        title = 'Attachment Removed',
        description = 'Attachment has been successfully removed',
        type = 'success',
        duration = 3000
    })
    
    -- Refresh the menu if it's open
    if lib.getOpenContextMenu() == 'attachment_menu' then
        lib.hideContext()
        Wait(100)
        -- Find the weapon data to refresh the menu
        for weaponHash2, weaponData in pairs(Config.WeaponAttachments) do
            if weaponHash2 == weaponHash then
                OpenAttachmentMenu({
                    hash = weaponHash,
                    name = weaponData.name,
                    image = weaponData.image,
                    attachments = weaponData.attachments
                })
                break
            end
        end
    end
end)

-- Weapon attachment persistence system
local currentWeapon = nil
CreateThread(function()
    while true do
        local ped = PlayerPedId()
        local weapon = GetSelectedPedWeapon(ped)
        
        -- Check if weapon changed
        if weapon ~= currentWeapon then
            -- Save attachments for previous weapon
            if currentWeapon and currentWeapon ~= GetHashKey('WEAPON_UNARMED') then
                for weaponHash, _ in pairs(Config.WeaponAttachments) do
                    if GetHashKey(weaponHash) == currentWeapon then
                        SaveWeaponAttachments(weaponHash)
                        break
                    end
                end
            end
            
            -- Restore attachments for new weapon
            if weapon and weapon ~= GetHashKey('WEAPON_UNARMED') then
                Wait(100) -- Small delay to ensure weapon is fully equipped
                for weaponHash, _ in pairs(Config.WeaponAttachments) do
                    if GetHashKey(weaponHash) == weapon then
                        RestoreWeaponAttachments(weaponHash)
                        break
                    end
                end
            end
            
            currentWeapon = weapon
        end
        
        Wait(500) -- Check every 500ms
    end
end)

-- Create attachment station blips
CreateThread(function()
    for i, station in ipairs(Config.AttachmentStations) do
        local blip = AddBlipForCoord(station.coords.x, station.coords.y, station.coords.z)
        SetBlipSprite(blip, 110)
        SetBlipDisplay(blip, 4)
        SetBlipScale(blip, 0.8)
        SetBlipColour(blip, 2)
        SetBlipAsShortRange(blip, true)
        BeginTextCommandSetBlipName('STRING')
        AddTextComponentString('Weapon Attachments')
        EndTextCommandSetBlipName(blip)
    end
end)

-- Target zones for attachment stations using ox_target
CreateThread(function()
    Wait(1000) -- Wait for ox_target to load
    
    for i, station in ipairs(Config.AttachmentStations) do
        exports.ox_target:addSphereZone({
            coords = station.coords,
            radius = station.radius,
            options = {
                {
                    name = 'weapon_attachments_' .. i,
                    icon = 'fas fa-tools',
                    label = 'Weapon Attachments',
                    onSelect = function()
                        TriggerEvent('zab_attachments:client:openMenu')
                    end,
                    canInteract = function()
                        return IsPlayerAllowed()
                    end
                }
            }
        })
    end
end)


