Config = {}

-- Enable or disable job restrictions (set to false to allow everyone)
Config.JobRestrictionsEnabled = false

-- Weapon Categories and their attachments (using actual ox_inventory attachment system)
Config.WeaponAttachments = {
    -- Pistols
    ['WEAPON_PISTOL'] = {
        name = 'Pistol',
        item = 'WEAPON_PISTOL',
        image = 'nui://ox_inventory/web/images/weapon_pistol.png',
        attachments = {
            {
                name = 'Tactical Flashlight',
                component = 'COMPONENT_AT_PI_FLSH',
                item = 'at_flashlight',
                image = 'nui://ox_inventory/web/images/at_flashlight.png'
            },
            {
                name = 'Suppressor',
                component = 'COMPONENT_AT_PI_SUPP_02',
                item = 'at_suppressor_light',
                image = 'nui://ox_inventory/web/images/at_suppressor.png'
            },
            {
                name = 'Extended Clip',
                component = 'COMPONENT_PISTOL_CLIP_02',
                item = 'at_clip_extended_pistol',
                image = 'nui://ox_inventory/web/images/at_clip_extended.png'
            },
            {
                name = 'Compensator',
                component = 'COMPONENT_AT_PI_COMP',
                item = 'at_compensator',
                image = 'nui://ox_inventory/web/images/at_compensator.png'
            },
            {
                name = 'Holographic Sight',
                component = 'COMPONENT_AT_PI_RAIL',
                item = 'at_scope_holo',
                image = 'nui://ox_inventory/web/images/at_scope_holo.png'
            }
        }
    },
    ['WEAPON_COMBATPISTOL'] = {
        name = 'Combat Pistol',
        item = 'WEAPON_COMBATPISTOL',
        image = 'nui://ox_inventory/web/images/weapon_combatpistol.png',
        attachments = {
            {
                name = 'Tactical Flashlight',
                component = 'COMPONENT_AT_PI_FLSH',
                item = 'at_flashlight',
                image = 'nui://ox_inventory/web/images/at_flashlight.png'
            },
            {
                name = 'Suppressor',
                component = 'COMPONENT_AT_PI_SUPP',
                item = 'at_suppressor_light',
                image = 'nui://ox_inventory/web/images/at_suppressor.png'
            },
            {
                name = 'Extended Clip',
                component = 'COMPONENT_COMBATPISTOL_CLIP_02',
                item = 'at_clip_extended_pistol',
                image = 'nui://ox_inventory/web/images/at_clip_extended.png'
            },
            {
                name = 'Holographic Sight',
                component = 'COMPONENT_AT_PI_RAIL',
                item = 'at_scope_holo',
                image = 'nui://ox_inventory/web/images/at_scope_holo.png'
            }
        }
    },
    ['WEAPON_PISTOL50'] = {
        name = 'Pistol .50',
        item = 'WEAPON_PISTOL50',
        image = 'nui://ox_inventory/web/images/weapon_pistol50.png',
        attachments = {
            {
                name = 'Tactical Flashlight',
                component = 'COMPONENT_AT_PI_FLSH',
                item = 'at_flashlight',
                image = 'nui://ox_inventory/web/images/at_flashlight.png'
            },
            {
                name = 'Suppressor',
                component = 'COMPONENT_AT_AR_SUPP_02',
                item = 'at_suppressor_heavy',
                image = 'nui://ox_inventory/web/images/at_suppressor.png'
            },
            {
                name = 'Extended Clip',
                component = 'COMPONENT_PISTOL50_CLIP_02',
                item = 'at_clip_extended_pistol',
                image = 'nui://ox_inventory/web/images/at_clip_extended.png'
            },
            {
                name = 'Compensator',
                component = 'COMPONENT_AT_PI_COMP',
                item = 'at_compensator',
                image = 'nui://ox_inventory/web/images/at_compensator.png'
            }
        }
    },
    -- Assault Rifles
    ['WEAPON_ASSAULTRIFLE'] = {
        name = 'Assault Rifle',
        item = 'WEAPON_ASSAULTRIFLE',
        image = 'nui://ox_inventory/web/images/weapon_assaultrifle.png',
        attachments = {
            {
                name = 'Macro Scope',
                component = 'COMPONENT_AT_SCOPE_MACRO',
                item = 'at_scope_macro',
                image = 'nui://ox_inventory/web/images/at_scope_macro.png'
            },
            {
                name = 'Tactical Flashlight',
                component = 'COMPONENT_AT_AR_FLSH',
                item = 'at_flashlight',
                image = 'nui://ox_inventory/web/images/at_flashlight.png'
            },
            {
                name = 'Tactical Suppressor',
                component = 'COMPONENT_AT_AR_SUPP_02',
                item = 'at_suppressor_heavy',
                image = 'nui://ox_inventory/web/images/at_suppressor.png'
            },
            {
                name = 'Grip',
                component = 'COMPONENT_AT_AR_AFGRIP',
                item = 'at_grip',
                image = 'nui://ox_inventory/web/images/at_grip.png'
            },
            {
                name = 'Extended Clip',
                component = 'COMPONENT_ASSAULTRIFLE_CLIP_02',
                item = 'at_clip_extended_rifle',
                image = 'nui://ox_inventory/web/images/at_clip_extended2.png'
            },
            {
                name = 'Drum Magazine',
                component = 'COMPONENT_ASSAULTRIFLE_CLIP_03',
                item = 'at_clip_drum_rifle',
                image = 'nui://ox_inventory/web/images/at_clip_drum.png'
            }
        }
    },
    ['WEAPON_CARBINERIFLE'] = {
        name = 'Carbine Rifle',
        item = 'WEAPON_CARBINERIFLE',
        image = 'nui://ox_inventory/web/images/weapon_carbinerifle.png',
        attachments = {
            {
                name = 'Medium Scope',
                component = 'COMPONENT_AT_SCOPE_MEDIUM',
                item = 'at_scope_medium',
                image = 'nui://ox_inventory/web/images/at_scope_medium.png'
            },
            {
                name = 'Tactical Flashlight',
                component = 'COMPONENT_AT_AR_FLSH',
                item = 'at_flashlight',
                image = 'nui://ox_inventory/web/images/at_flashlight.png'
            },
            {
                name = 'Tactical Suppressor',
                component = 'COMPONENT_AT_AR_SUPP',
                item = 'at_suppressor_heavy',
                image = 'nui://ox_inventory/web/images/at_suppressor.png'
            },
            {
                name = 'Grip',
                component = 'COMPONENT_AT_AR_AFGRIP',
                item = 'at_grip',
                image = 'nui://ox_inventory/web/images/at_grip.png'
            },
            {
                name = 'Extended Clip',
                component = 'COMPONENT_CARBINERIFLE_CLIP_02',
                item = 'at_clip_extended_rifle',
                image = 'nui://ox_inventory/web/images/at_clip_extended2.png'
            },
            {
                name = 'Drum Magazine',
                component = 'COMPONENT_CARBINERIFLE_CLIP_03',
                item = 'at_clip_drum_rifle',
                image = 'nui://ox_inventory/web/images/at_clip_drum.png'
            }
        }
    },
    -- SMGs
    ['WEAPON_SMG'] = {
        name = 'SMG',
        item = 'WEAPON_SMG',
        image = 'nui://ox_inventory/web/images/weapon_smg.png',
        attachments = {
            {
                name = 'Macro Scope',
                component = 'COMPONENT_AT_SCOPE_MACRO_02',
                item = 'at_scope_macro',
                image = 'nui://ox_inventory/web/images/at_scope_macro.png'
            },
            {
                name = 'Tactical Flashlight',
                component = 'COMPONENT_AT_AR_FLSH',
                item = 'at_flashlight',
                image = 'nui://ox_inventory/web/images/at_flashlight.png'
            },
            {
                name = 'Suppressor',
                component = 'COMPONENT_AT_PI_SUPP',
                item = 'at_suppressor_light',
                image = 'nui://ox_inventory/web/images/at_suppressor.png'
            },
            {
                name = 'Extended Clip',
                component = 'COMPONENT_SMG_CLIP_02',
                item = 'at_clip_extended_smg',
                image = 'nui://ox_inventory/web/images/at_clip_extended.png'
            },
            {
                name = 'Drum Magazine',
                component = 'COMPONENT_SMG_CLIP_03',
                item = 'at_clip_drum_smg',
                image = 'nui://ox_inventory/web/images/at_clip_drum.png'
            }
        }
    },
    -- Additional popular weapons
    ['WEAPON_MICROSMG'] = {
        name = 'Micro SMG',
        item = 'WEAPON_MICROSMG',
        image = 'nui://ox_inventory/web/images/weapon_microsmg.png',
        attachments = {
            {
                name = 'Tactical Flashlight',
                component = 'COMPONENT_AT_AR_FLSH',
                item = 'at_flashlight',
                image = 'nui://ox_inventory/web/images/at_flashlight.png'
            },
            {
                name = 'Suppressor',
                component = 'COMPONENT_AT_AR_SUPP_02',
                item = 'at_suppressor_heavy',
                image = 'nui://ox_inventory/web/images/at_suppressor.png'
            },
            {
                name = 'Extended Clip',
                component = 'COMPONENT_MICROSMG_CLIP_02',
                item = 'at_clip_extended_smg',
                image = 'nui://ox_inventory/web/images/at_clip_extended.png'
            }
        }
    },
    ['WEAPON_HEAVYPISTOL'] = {
        name = 'Heavy Pistol',
        item = 'WEAPON_HEAVYPISTOL',
        image = 'nui://ox_inventory/web/images/weapon_heavypistol.png',
        attachments = {
            {
                name = 'Tactical Flashlight',
                component = 'COMPONENT_AT_PI_FLSH',
                item = 'at_flashlight',
                image = 'nui://ox_inventory/web/images/at_flashlight.png'
            },
            {
                name = 'Suppressor',
                component = 'COMPONENT_AT_PI_SUPP',
                item = 'at_suppressor_light',
                image = 'nui://ox_inventory/web/images/at_suppressor.png'
            },
            {
                name = 'Extended Clip',
                component = 'COMPONENT_HEAVYPISTOL_CLIP_02',
                item = 'at_clip_extended_pistol',
                image = 'nui://ox_inventory/web/images/at_clip_extended.png'
            }
        }
    }
}

-- Jobs that can use the attachment system
Config.AllowedJobs = {
    'police',
    'sheriff',
    'swat',
    'fbi',
    'army',
    'gunsmith'
}

-- Locations where attachment system can be used
Config.AttachmentStations = {
    {
        coords = vector3(18.572, -1109.865, 29.797), -- Ammunation Downtown
        radius = 2.0
    },
    {
        coords = vector3(252.696, -49.068, 69.941), -- Ammunation Hawick
        radius = 2.0
    },
    {
        coords = vector3(843.284, -1034.545, 28.194), -- Ammunation La Mesa
        radius = 2.0
    }
}
