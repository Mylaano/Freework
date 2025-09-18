Config.weaponTints = {
    ['normal'] = {
        [0] = Translate('black_tint'),
        [1] = Translate('green_tint'),
        [2] = Translate('gold_tint'),
        [3] = Translate('pink_tint'),
        [4] = Translate('army_tint'),
        [5] = Translate('lspd_tint'),
        [6] = Translate('orange_tint'),
        [7] = Translate('platinum_tint'),
    },
    ['mk2'] = {
        [0] = Translate('classic_black_tint'),
        [1] = Translate('classic_gray_tint'),
        [2] = Translate('classic_black_and_white_tint'),
        [3] = Translate('classic_white_tint'),
        [4] = Translate('classic_beige_tint'),
        [5] = Translate('classic_green_tint'),
        [6] = Translate('classic_blue_tint'),
        [7] = Translate('classic_earth_tint'),
        [8] = Translate('classic_brown_and_black_tint'),
        [9] = Translate('red_contrast_tint'),
        [10] = Translate('blue_contrast_tint'),
        [11] = Translate('yellow_contrast_tint'),
        [12] = Translate('orange_contrast_tint'),
        [13] = Translate('bold_pink_tint'),
        [14] = Translate('bold_purple_and_yellow_tint'),
        [15] = Translate('bold_orange_tint'),
        [16] = Translate('bold_green_and_purple_tint'),
        [17] = Translate('bold_red_2_tint'),
        [18] = Translate('bold_green_2_tint'),
        [19] = Translate('bold_cyan_tint'),
        [20] = Translate('bold_yellow_tint'),
        [21] = Translate('bold_red_and_white_tint'),
        [22] = Translate('bold_blue_and_white_tint'),
        [23] = Translate('metallic_gold_tint'),
        [24] = Translate('metallic_platinum_tint'),
        [25] = Translate('metallic_gray_and_lilac_tint'),
        [26] = Translate('metallic_purple_and_lime_tint'),
        [27] = Translate('metallic_red_tint'),
        [28] = Translate('metallic_green_tint'),
        [29] = Translate('metallic_blue_tint'),
        [30] = Translate('metallic_white_and_aqua_tint'),
        [31] = Translate('metallic_orange_and_yellow_tint'),
        [32] = Translate('metallic_red_and_yellow_tint'),
    },
}

Config.weapons = {
    ['WEAPON_DAGGER'] = { 
        label = Translate('weapon_dagger'),                  
        object = `w_me_dagger`,                 
        hash = `weapon_dagger`,                 
        hasSerialNumber = false,    
        maxAmmo = 0 
    },
    ['WEAPON_BAT'] = { 
        label = Translate('weapon_bat'),                     
        object = `w_me_bat`,                    
        hash = `weapon_bat`,                    
        hasSerialNumber = false,    
        maxAmmo = 0 
    },
    ['WEAPON_BOTTLE'] = { 
        label = Translate('weapon_bottle'),                  
        object = `w_me_bottle`,                 
        hash = `weapon_bottle`,                
        hasSerialNumber = false,    
        maxAmmo = 0 
    },
    ['WEAPON_CROWBAR'] = { 
        label = Translate('weapon_crowbar'),                 
        object = `w_me_crowbar`,                
        hash = `weapon_crowbar`,                
        hasSerialNumber = false,    
        maxAmmo = 0 
    },
    ['WEAPON_FLASHLIGHT'] = { 
        label = Translate('weapon_flashlight'),              
        object = `w_me_flashlight`,             
        hash = `weapon_flashlight`,             
        hasSerialNumber = false,    
        maxAmmo = 0 
    },
    ['WEAPON_GOLFCLUB'] = { 
        label = Translate('weapon_golfclub'),                
        object = `w_me_gclub`,                  
        hash = `weapon_golfclub`,               
        hasSerialNumber = false,    
        maxAmmo = 0 
    },
    ['WEAPON_HAMMER'] = { 
        label = Translate('weapon_hammer'),                  
        object = `w_me_hammer`,                 
        hash = `weapon_hammer`,                 
        hasSerialNumber = false,   
        maxAmmo = 0 
    },
    ['WEAPON_HATCHET'] = { 
        label = Translate('weapon_hatchet'),                 
        object = `w_me_hatchet`,                
        hash = `weapon_hatchet`,                
        hasSerialNumber = false,    
        maxAmmo = 0 
    },
    ['WEAPON_KNUCKLE'] = { 
        label = Translate('weapon_knuckle'),
        object = `W_ME_Knuckle`,
        hash = `weapon_knuckle`,
        hasSerialNumber = false,
        maxAmmo = 0,
        components = {
            { name = 'base_model',     label = Translate('component_base_model'),     hash = `COMPONENT_KNUCKLE_VARMOD_BASE`     }, 
            { name = 'the_pimp',       label = Translate('component_the_pimp'),       hash = `COMPONENT_KNUCKLE_VARMOD_PIMP`     }, 
            { name = 'the_ballas',     label = Translate('component_the_ballas'),     hash = `COMPONENT_KNUCKLE_VARMOD_BALLAS`   }, 
            { name = 'the_hustler',    label = Translate('component_the_hustler'),    hash = `COMPONENT_KNUCKLE_VARMOD_DOLLAR`   }, 
            { name = 'the_rock',       label = Translate('component_the_rock'),       hash = `COMPONENT_KNUCKLE_VARMOD_DIAMOND`  },
            { name = 'the_hater',      label = Translate('component_the_hater'),      hash = `COMPONENT_KNUCKLE_VARMOD_HATE`     },
            { name = 'the_lover',      label = Translate('component_the_lover'),      hash = `COMPONENT_KNUCKLE_VARMOD_LOVE`     },
            { name = 'the_player',     label = Translate('component_the_player'),     hash = `COMPONENT_KNUCKLE_VARMOD_PLAYER`   },
            { name = 'the_king',       label = Translate('component_the_king'),       hash = `COMPONENT_KNUCKLE_VARMOD_KING`     },
            { name = 'the_vagos',      label = Translate('component_the_vagos'),      hash = `COMPONENT_KNUCKLE_VARMOD_VAGOS`    },
        }
    },
    ['WEAPON_KNIFE']               = { label = Translate('weapon_knife'),                   object = `w_me_knife_01`,               hash = `weapon_knife`,                  hasSerialNumber = false,    maxAmmo = 0 },
    ['WEAPON_MACHETE']             = { label = Translate('weapon_machete'),                 object = `w_me_machette_lr`,            hash = `weapon_machete`,                hasSerialNumber = false,    maxAmmo = 0 },
    ['WEAPON_SWITCHBLADE'] = { 
        label = Translate('weapon_switchblade'),
        object = `w_me_switchblade`,
        hash = `weapon_switchblade`,            
        hasSerialNumber = false,    
        maxAmmo = 0,
        components = {
            { name = 'default_handle',      label = Translate('component_default_handle'),      hash = `COMPONENT_SWITCHBLADE_VARMOD_BASE` }, 
            { name = 'vip_variant',         label = Translate('component_vip_variant'),         hash = `COMPONENT_SWITCHBLADE_VARMOD_VAR1` }, 
            { name = 'bodyguard_variant',   label = Translate('component_bodyguard_variant'),   hash = `COMPONENT_SWITCHBLADE_VARMOD_VAR2` },
        }
    },
    ['WEAPON_NIGHTSTICK']          = { label = Translate('weapon_nightstick'),              object = `w_me_nightstick`,             hash = `weapon_nightstick`,             hasSerialNumber = false,    maxAmmo = 0 },
    ['WEAPON_WRENCH']              = { label = Translate('weapon_wrench'),                  object = `w_me_wrench`,                 hash = `weapon_wrench`,                 hasSerialNumber = false,    maxAmmo = 0 },
    ['WEAPON_BATTLEAXE']           = { label = Translate('weapon_battleaxe'),               object = `w_me_battleaxe`,              hash = `weapon_battleaxe`,              hasSerialNumber = false,    maxAmmo = 0 },
    ['WEAPON_POOLCUE']             = { label = Translate('weapon_poolcue'),                 object = `w_me_poolcue`,                hash = `weapon_poolcue`,                hasSerialNumber = false,    maxAmmo = 0 },
    ['WEAPON_STONE_HATCHET']       = { label = Translate('weapon_stone_hatchet'),           object = `w_me_stonehatchet`,           hash = `weapon_stone_hatchet`,          hasSerialNumber = false,    maxAmmo = 0 },
    ['WEAPON_CANDYCANE']           = { label = Translate('weapon_candycane'),               object = `W_ME_Candy_XM3`,              hash = `weapon_candycane`,              hasSerialNumber = false,    maxAmmo = 0 },
    ['WEAPON_STUNROD']             = { label = Translate('weapon_stunrod'),                 object = `W_ME_Rod_M41`,                hash = `weapon_stunrod`,                hasSerialNumber = false,    maxAmmo = 0 },
    ['WEAPON_PISTOL'] = { 
        label = Translate('weapon_pistol'),
        object = `W_PI_PISTOL`,        
        hash = `weapon_pistol`,                 
        hasSerialNumber = true,     
        maxAmmo = 250,
        tintType = 'normal',
        components = {
            { name = 'default_clip',                label = Translate('component_default_clip'),                hash = `COMPONENT_PISTOL_CLIP_01`       }, 
            { name = 'extended_clip',               label = Translate('component_extended_clip'),               hash = `COMPONENT_PISTOL_CLIP_02`       }, 
            { name = 'yusuf_amir_luxury_finish',    label = Translate('component_yusuf_amir_luxury_finish'),    hash = `COMPONENT_PISTOL_VARMOD_LUXE`   }, 
            { name = 'flashlight',                  label = Translate('component_flashlight'),                  hash = `COMPONENT_AT_PI_FLSH`           }, 
            { name = 'suppressor',                  label = Translate('component_suppressor'),                  hash = `COMPONENT_AT_PI_SUPP_02`        },
        }
    },
    ['WEAPON_PISTOL_MK2']          = { label = Translate('weapon_pistol_mk2'),              object = `w_pi_pistolmk2`,              hash = `weapon_pistol_mk2`,             hasSerialNumber = true,     maxAmmo = 250 },
    ['WEAPON_COMBATPISTOL'] = { 
        label = Translate('weapon_combatpistol'),
        object = `W_PI_COMBATPISTOL`, 
        hash = `weapon_combatpistol`,           
        hasSerialNumber = true,     
        maxAmmo = 250,
        tintType = 'normal',
        components = {
            { name = 'default_clip',                label = Translate('component_default_clip'),                hash = `COMPONENT_COMBATPISTOL_CLIP_01`         }, 
            { name = 'extended_clip',               label = Translate('component_extended_clip'),               hash = `COMPONENT_COMBATPISTOL_CLIP_02`         }, 
            { name = 'flashlight',                  label = Translate('component_flashlight'),                  hash = `COMPONENT_AT_PI_FLSH`                   }, 
            { name = 'suppressor',                  label = Translate('component_suppressor'),                  hash = `COMPONENT_AT_PI_SUPP`                   },
            { name = 'yusuf_amir_luxury_finish',    label = Translate('component_yusuf_amir_luxury_finish'),    hash = `COMPONENT_COMBATPISTOL_VARMOD_LOWRIDER` }, 
        }
    },
    ['WEAPON_APPISTOL'] = { 
        label = Translate('weapon_appistol'),
        object = `W_PI_APPISTOL`,          
        hash = `weapon_appistol`,               
        hasSerialNumber = true,     
        maxAmmo = 250,
        tintType = 'normal',
        components = {
            { name = 'default_clip',                label = Translate('component_default_clip'),            hash = `COMPONENT_APPISTOL_CLIP_01`     }, 
            { name = 'extended_clip',               label = Translate('component_extended_clip'),           hash = `COMPONENT_APPISTOL_CLIP_02`     }, 
            { name = 'flashlight',                  label = Translate('component_flashlight'),              hash = `COMPONENT_AT_PI_FLSH`           }, 
            { name = 'suppressor',                  label = Translate('component_suppressor'),              hash = `COMPONENT_AT_PI_SUPP`           },
            { name = 'gilded_gun_metal_finish',     label = Translate('component_gilded_gun_metal_finish'), hash = `COMPONENT_APPISTOL_VARMOD_LUXE` }, 
        }
    },
    ['WEAPON_STUNGUN']             = { label = Translate('weapon_stungun'),                 object = `w_pi_stungun`,            hash = `weapon_stungun`,                hasSerialNumber = true,     maxAmmo = 250 },
    ['WEAPON_PISTOL50'] = { 
        label = Translate('weapon_pistol50'), 
        object = `W_PI_PISTOL50`,        
        hash = `weapon_pistol50`,               
        hasSerialNumber = true,     
        maxAmmo = 250,
        tintType = 'normal',
        components = {
            { name = 'default_clip',                    label = Translate('component_default_clip'),                    hash = `COMPONENT_PISTOL50_CLIP_01`     }, 
            { name = 'extended_clip',                   label = Translate('component_extended_clip'),                   hash = `COMPONENT_PISTOL50_CLIP_02`     }, 
            { name = 'flashlight',                      label = Translate('component_flashlight'),                      hash = `COMPONENT_AT_PI_FLSH`           }, 
            { name = 'suppressor',                      label = Translate('component_suppressor'),                      hash = `COMPONENT_AT_AR_SUPP_02`        },
            { name = 'platinum_pearl_deluxe_finish',    label = Translate('component_platinum_pearl_deluxe_finish'),    hash = `COMPONENT_PISTOL50_VARMOD_LUXE` }, 
        }
    },
    ['WEAPON_SNSPISTOL'] = { 
        label = Translate('weapon_snspistol'),
        object = `w_pi_sns_pistol`,               
        hash = `weapon_snspistol`,              
        hasSerialNumber = true,     
        maxAmmo = 250,
        tintType = 'normal',
        components = {
            { name = 'default_clip',                label = Translate('component_default_clip'),                hash = `COMPONENT_SNSPISTOL_CLIP_01`            }, 
            { name = 'extended_clip',               label = Translate('component_extended_clip'),               hash = `COMPONENT_SNSPISTOL_CLIP_02`            }, 
            { name = 'etched_wood_grip_finish',     label = Translate('component_etched_wood_grip_finish'),     hash = `COMPONENT_SNSPISTOL_VARMOD_LOWRIDER`    },
        }
    },
    ['WEAPON_SNSPISTOL_MK2']       = { label = Translate('weapon_snspistol_mk2'),           object = `w_pi_sns_pistolmk2`, hash = `weapon_snspistol_mk2`,          hasSerialNumber = true,     maxAmmo = 250 },
    ['WEAPON_HEAVYPISTOL'] = { 
        label = Translate('weapon_heavypistol'),      
        object = `w_pi_heavypistol`,       
        hash = `weapon_heavypistol`,            
        hasSerialNumber = true,     
        maxAmmo = 250,
        tintType = 'normal',
        components = {
            { name = 'default_clip',                label = Translate('component_default_clip'),                hash = `COMPONENT_HEAVYPISTOL_CLIP_01`      }, 
            { name = 'extended_clip',               label = Translate('component_extended_clip'),               hash = `COMPONENT_HEAVYPISTOL_CLIP_02`      }, 
            { name = 'flashlight',                  label = Translate('component_flashlight'),                  hash = `COMPONENT_AT_PI_FLSH`               }, 
            { name = 'suppressor',                  label = Translate('component_suppressor'),                  hash = `COMPONENT_AT_PI_SUPP`               },
            { name = 'etched_wood_grip_finish',     label = Translate('component_etched_wood_grip_finish'),     hash = `COMPONENT_HEAVYPISTOL_VARMOD_LUXE`  },
        }
    },
    ['WEAPON_VINTAGEPISTOL'] = { 
        label = Translate('weapon_vintagepistol'),   
        object = `w_pi_vintage_pistol`,        
        hash = `weapon_vintagepistol`,          
        hasSerialNumber = true,     
        maxAmmo = 250,
        tintType = 'normal',
        components = {
            { name = 'default_clip',                label = Translate('component_default_clip'),                hash = `COMPONENT_VINTAGEPISTOL_CLIP_01`      }, 
            { name = 'extended_clip',               label = Translate('component_extended_clip'),               hash = `COMPONENT_VINTAGEPISTOL_CLIP_02`      }, 
            { name = 'suppressor',                  label = Translate('component_suppressor'),                  hash = `COMPONENT_AT_PI_SUPP`                 },
        }
    },
    ['WEAPON_FLAREGUN']            = { label = Translate('weapon_flaregun'),                object = `w_pi_flaregun`,   hash = `weapon_flaregun`,               hasSerialNumber = true,     maxAmmo = 20 },
    ['WEAPON_MARKSMANPISTOL']      = { label = Translate('weapon_marksmanpistol'),          object = `W_PI_SingleShot`, hash = `weapon_marksmanpistol`,         hasSerialNumber = true,     maxAmmo = 250 },
    ['WEAPON_REVOLVER'] = { 
        label = Translate('weapon_revolver'),    
        object = `w_pi_revolver`,            
        hash = `weapon_revolver`,               
        hasSerialNumber = true,     
        maxAmmo = 250,
        tintType = 'normal',
        components = {
            { name = 'vip_variant',         label = Translate('component_vip_variant'),         hash = `COMPONENT_REVOLVER_VARMOD_BOSS` }, 
            { name = 'bodyguard_variant',   label = Translate('component_bodyguard_variant'),   hash = `COMPONENT_REVOLVER_VARMOD_GOON` },
        }
    },
    ['WEAPON_REVOLVER_MK2']        = { label = Translate('weapon_revolver_mk2'),            object = `w_pi_revolvermk2`,    hash = `weapon_revolver_mk2`,           hasSerialNumber = true,     maxAmmo = 250 },
    ['WEAPON_DOUBLEACTION']        = { label = Translate('weapon_doubleaction'),            object = `w_pi_wep1_gun`,       hash = `weapon_doubleaction`,           hasSerialNumber = true,     maxAmmo = 250 },
    ['WEAPON_RAYPISTOL'] = { 
        label = Translate('weapon_raypistol'),   
        object = `w_pi_raygun`,            
        hash = `weapon_raypistol`,              
        hasSerialNumber = true,     
        maxAmmo = 20,
        tintType = 'normal',
        components = {
            { name = 'festive_tint',         label = Translate('component_festive_tint'),         hash = `COMPONENT_RAYPISTOL_VARMOD_XMAS18` }, 
        }
    },
    ['WEAPON_CERAMICPISTOL']       = { label = Translate('weapon_ceramicpistol'),           object = `w_pi_ceramic_pistol`,         hash = `weapon_ceramicpistol`,          hasSerialNumber = true,     maxAmmo = 250 },
    ['WEAPON_NAVYREVOLVER']        = { label = Translate('weapon_navyrevolver'),            object = `w_pi_wep2_gun`,               hash = `weapon_navyrevolver`,           hasSerialNumber = true,     maxAmmo = 250 },
    ['WEAPON_GADGETPISTOL']        = { label = Translate('weapon_gadgetpistol'),            object = `w_pi_singleshoth4`,           hash = `weapon_gadgetpistol`,           hasSerialNumber = true,     maxAmmo = 250 },
    ['WEAPON_STUNGUN_MP']          = { label = Translate('weapon_stungun_mp'),              object = `w_pi_stungun`,                hash = `weapon_stungun_mp`,             hasSerialNumber = true,     maxAmmo = 250 },
    ['WEAPON_PISTOLXM3']           = { label = Translate('weapon_pistolxm3'),               object = `W_PI_Pistol_XM3`,             hash = `weapon_pistolxm3`,              hasSerialNumber = true,     maxAmmo = 250 },
    ['WEAPON_MICROSMG'] = { 
        label = Translate('weapon_microsmg'),        
        object = `w_sb_microsmg`,        
        hash = `weapon_microsmg`,               
        hasSerialNumber = true,     
        maxAmmo = 250,
        tintType = 'normal',
        components = { 
            { name = 'default_clip',                label = Translate('component_default_clip'),                hash = `COMPONENT_MICROSMG_CLIP_01`     }, 
            { name = 'extended_clip',               label = Translate('component_extended_clip'),               hash = `COMPONENT_MICROSMG_CLIP_02`     }, 
            { name = 'scope',                       label = Translate('component_scope'),                       hash = `COMPONENT_AT_SCOPE_MACRO`       }, 
            { name = 'flashlight',                  label = Translate('component_flashlight'),                  hash = `COMPONENT_AT_PI_FLSH`           }, 
            { name = 'suppressor',                  label = Translate('component_suppressor'),                  hash = `COMPONENT_AT_AR_SUPP_02`        }, 
            { name = 'yusuf_amir_luxury_finish',    label = Translate('component_yusuf_amir_luxury_finish'),    hash = `COMPONENT_MICROSMG_VARMOD_LUXE` }, 
        }
    },
    ['WEAPON_SMG'] = { 
        label = Translate('weapon_smg'),  
        object = `w_sb_smg`,                   
        hash = `weapon_smg`,                    
        hasSerialNumber = true,     
        maxAmmo = 250,
        tintType = 'normal',
        components = {
            { name = 'default_clip',                label = Translate('component_default_clip'),                hash = `COMPONENT_SMG_CLIP_01`       }, 
            { name = 'extended_clip',               label = Translate('component_extended_clip'),               hash = `COMPONENT_SMG_CLIP_02`       }, 
            { name = 'drum_clip',                   label = Translate('component_drum_clip'),                   hash = `COMPONENT_SMG_CLIP_03`       }, 
            { name = 'yusuf_amir_luxury_finish',    label = Translate('component_yusuf_amir_luxury_finish'),    hash = `COMPONENT_SMG_VARMOD_LUXE`   }, 
            { name = 'flashlight',                  label = Translate('component_flashlight'),                  hash = `COMPONENT_AT_AR_FLSH`        }, 
            { name = 'suppressor',                  label = Translate('component_suppressor'),                  hash = `COMPONENT_AT_PI_SUPP`        }, 
            { name = 'scope',                       label = Translate('component_scope'),                       hash = `COMPONENT_AT_SCOPE_MACRO_02` },
        }
    },
    ['WEAPON_SMG_MK2']             = { label = Translate('weapon_smg_mk2'),                 object = `w_sb_smgmk2`, hash = `weapon_smg_mk2`,                hasSerialNumber = true,     maxAmmo = 250 },
    ['WEAPON_ASSAULTSMG'] = { 
        label = Translate('weapon_assaultsmg'),   
        object = `w_sb_assaultsmg`,           
        hash = `weapon_assaultsmg`,             
        hasSerialNumber = true,     
        maxAmmo = 250,
        tintType = 'normal',
        components = {
            { name = 'default_clip',                label = Translate('component_default_clip'),                hash = `COMPONENT_ASSAULTSMG_CLIP_01`           }, 
            { name = 'extended_clip',               label = Translate('component_extended_clip'),               hash = `COMPONENT_ASSAULTSMG_CLIP_02`           }, 
            { name = 'flashlight',                  label = Translate('component_flashlight'),                  hash = `COMPONENT_AT_AR_FLSH`                   },
            { name = 'scope',                       label = Translate('component_scope'),                       hash = `COMPONENT_AT_SCOPE_MACRO`               },
            { name = 'yusuf_amir_luxury_finish',    label = Translate('component_yusuf_amir_luxury_finish'),    hash = `COMPONENT_ASSAULTSMG_VARMOD_LOWRIDER`   }, 
            { name = 'suppressor',                  label = Translate('component_suppressor'),                  hash = `COMPONENT_AT_AR_SUPP_02`                }
        }
    },
    ['WEAPON_COMBATPDW'] = { 
        label = Translate('weapon_combatpdw'),        
        object = `W_SB_PDW`,       
        hash = `weapon_combatpdw`,              
        hasSerialNumber = true,     
        maxAmmo = 250,
        tintType = 'normal',
        components = {
            { name = 'default_clip',                label = Translate('component_default_clip'),            hash = `COMPONENT_COMBATPDW_CLIP_01` }, 
            { name = 'extended_clip',               label = Translate('component_extended_clip'),           hash = `COMPONENT_COMBATPDW_CLIP_02` }, 
            { name = 'drum_clip',                   label = Translate('component_drum_clip'),               hash = `COMPONENT_COMBATPDW_CLIP_03` }, 
            { name = 'flashlight',                  label = Translate('component_flashlight'),              hash = `COMPONENT_AT_AR_FLSH`        },
            { name = 'scope',                       label = Translate('component_scope'),                   hash = `COMPONENT_AT_SCOPE_SMALL`    },
            { name = 'grip',                        label = Translate('component_grip'),                    hash = `COMPONENT_AT_AR_AFGRIP`      },
        }
    },
    ['WEAPON_MACHINEPISTOL'] = { 
        label = Translate('weapon_machinepistol'),  
        object = `w_sb_compactsmg`,         
        hash = `weapon_machinepistol`,          
        hasSerialNumber = true,     
        maxAmmo = 250,
        tintType = 'normal',
        components = {
            { name = 'default_clip',                label = Translate('component_default_clip'),            hash = `COMPONENT_MACHINEPISTOL_CLIP_01` }, 
            { name = 'extended_clip',               label = Translate('component_extended_clip'),           hash = `COMPONENT_MACHINEPISTOL_CLIP_02` },     
            { name = 'drum_clip',                   label = Translate('component_drum_clip'),               hash = `COMPONENT_MACHINEPISTOL_CLIP_03` },     
            { name = 'suppressor',                  label = Translate('component_suppressor'),              hash = `COMPONENT_AT_PI_SUPP`            }
        }
    },
    ['WEAPON_MINISMG'] = { 
        label = Translate('weapon_minismg'),
        object = `w_sb_minismg`,                 
        hash = `weapon_minismg`,                
        hasSerialNumber = true,     
        maxAmmo = 250,
        tintType = 'normal',
        components = { 
            { name = 'default_clip',                label = Translate('component_default_clip'),                hash = `COMPONENT_MINISMG_CLIP_01`     }, 
            { name = 'extended_clip',               label = Translate('component_extended_clip'),               hash = `COMPONENT_MINISMG_CLIP_02`     }, 
        }
    },
    ['WEAPON_RAYCARBINE']          = { label = Translate('weapon_raycarbine'),              object = `w_ar_srifle`,                 hash = `weapon_raycarbine`,             hasSerialNumber = true,     maxAmmo = 250 },
    ['WEAPON_TECPISTOL']           = { label = Translate('weapon_tecpistol'),               object = `W_PI_PistolSMG_M31`,          hash = `weapon_tecpistol`,              hasSerialNumber = true,     maxAmmo = 250 },
    ['WEAPON_PUMPSHOTGUN'] = { 
        label = Translate('weapon_pumpshotgun'),
        object = `w_sg_pumpshotgun`,          
        hash = `weapon_pumpshotgun`,            
        hasSerialNumber = true,     
        maxAmmo = 250,
        tintType = 'normal',
        components = {
            { name = 'flashlight',                      label = Translate('component_flashlight'),                      hash = `COMPONENT_AT_AR_FLSH`                   }, 
            { name = 'suppressor',                      label = Translate('component_suppressor'),                      hash = `COMPONENT_AT_SR_SUPP`                   },
            { name = 'yusuf_amir_luxury_finish',        label = Translate('component_yusuf_amir_luxury_finish'),        hash = `COMPONENT_PUMPSHOTGUN_VARMOD_LOWRIDER`  }, 
        }
    },
    ['WEAPON_PUMPSHOTGUN_MK2']     = { label = Translate('weapon_pumpshotgun_mk2'),         object = `w_sg_pumpshotgunmk2`, hash = `weapon_pumpshotgun_mk2`,        hasSerialNumber = true,     maxAmmo = 250 },
    ['WEAPON_SAWNOFFSHOTGUN'] = { 
        label = Translate('weapon_sawnoffshotgun'),      
        object = `w_sg_sawnoff`,    
        hash = `weapon_sawnoffshotgun`,         
        hasSerialNumber = true,     
        maxAmmo = 250,
        tintType = 'normal',
        components = {
            { name = 'gilded_gun_metal_finish',     label = Translate('component_gilded_gun_metal_finish'), hash = `COMPONENT_SAWNOFFSHOTGUN_VARMOD_LUXE`   }, 
        }
    },
    ['WEAPON_ASSAULTSHOTGUN'] = { 
        label = Translate('weapon_assaultshotgun'),  
        object = `w_sg_assaultshotgun`,        
        hash = `weapon_assaultshotgun`,         
        hasSerialNumber = true,     
        maxAmmo = 250,
        tintType = 'normal',
        components = {
            { name = 'default_clip',    label = Translate('component_default_clip'),    hash = `COMPONENT_ASSAULTSHOTGUN_CLIP_01`   }, 
            { name = 'extended_clip',   label = Translate('component_extended_clip'),   hash = `COMPONENT_ASSAULTSHOTGUN_CLIP_02`   }, 
            { name = 'grip',            label = Translate('component_grip'),            hash = `COMPONENT_AT_AR_AFGRIP`             }, 
            { name = 'flashlight',      label = Translate('component_flashlight'),      hash = `COMPONENT_AT_AR_FLSH`               }, 
            { name = 'suppressor',      label = Translate('component_suppressor'),      hash = `COMPONENT_AT_AR_SUPP`               }
        }
    },
    ['WEAPON_BULLPUPSHOTGUN'] = { 
        label = Translate('weapon_bullpupshotgun'),          
        object = `w_sg_bullpupshotgun`,
        hash = `weapon_bullpupshotgun`,         
        hasSerialNumber = true,     
        maxAmmo = 250,
        tintType = 'normal',
        components = {
            { name = 'grip',            label = Translate('component_grip'),            hash = `COMPONENT_AT_AR_AFGRIP`             }, 
            { name = 'flashlight',      label = Translate('component_flashlight'),      hash = `COMPONENT_AT_AR_FLSH`               }, 
            { name = 'suppressor',      label = Translate('component_suppressor'),      hash = `COMPONENT_AT_AR_SUPP_02`            }
        }
    },
    ['WEAPON_MUSKET']              = { label = Translate('weapon_musket'),                  object = `w_ar_musket`,     hash = `weapon_musket`,                 hasSerialNumber = true,     maxAmmo = 250 },
    ['WEAPON_HEAVYSHOTGUN'] = { 
        label = Translate('weapon_heavyshotgun'),    
        object = `w_sg_heavyshotgun`,        
        hash = `weapon_heavyshotgun`,           
        hasSerialNumber = true,     
        maxAmmo = 250,
        tintType = 'normal',
        components = {
            { name = 'default_clip',    label = Translate('component_default_clip'),    hash = `COMPONENT_HEAVYSHOTGUN_CLIP_01`   }, 
            { name = 'extended_clip',   label = Translate('component_extended_clip'),   hash = `COMPONENT_HEAVYSHOTGUN_CLIP_02`   }, 
            { name = 'drum_clip',       label = Translate('component_drum_clip'),       hash = `COMPONENT_HEAVYSHOTGUN_CLIP_03`   }, 
            { name = 'grip',            label = Translate('component_grip'),            hash = `COMPONENT_AT_AR_AFGRIP`           }, 
            { name = 'flashlight',      label = Translate('component_flashlight'),      hash = `COMPONENT_AT_AR_FLSH`             }, 
            { name = 'suppressor',      label = Translate('component_suppressor'),      hash = `COMPONENT_AT_AR_SUPP_02`          }
        }
    },
    ['WEAPON_DBSHOTGUN']           = { label = Translate('weapon_dbshotgun'),               object = `w_sg_doublebarrel`,           hash = `weapon_dbshotgun`,              hasSerialNumber = true,     maxAmmo = 250 },
    ['WEAPON_AUTOSHOTGUN']         = { label = Translate('weapon_autoshotgun'),             object = `w_sg_sweeper`,                hash = `weapon_autoshotgun`,            hasSerialNumber = true,     maxAmmo = 250 },
    ['WEAPON_COMBATSHOTGUN']       = { label = Translate('weapon_combatshotgun'),           object = `w_sg_pumpshotgunh4`,          hash = `weapon_combatshotgun`,          hasSerialNumber = true,     maxAmmo = 250 },
    ['WEAPON_ASSAULTRIFLE'] = { 
        label = Translate('weapon_assaultrifle'), 
        object = `W_AR_ASSAULTRIFLE`,           
        hash = `weapon_assaultrifle`,           
        hasSerialNumber = true,     
        maxAmmo = 250,
        tintType = 'normal',
        components = {
            { name = 'default_clip',                label = Translate('component_default_clip'),                hash = `COMPONENT_ASSAULTRIFLE_CLIP_01`     }, 
            { name = 'extended_clip',               label = Translate('component_extended_clip'),               hash = `COMPONENT_ASSAULTRIFLE_CLIP_02`     }, 
            { name = 'drum_clip',                   label = Translate('component_drum_clip'),                   hash = `COMPONENT_ASSAULTRIFLE_CLIP_03`     }, 
            { name = 'yusuf_amir_luxury_finish',    label = Translate('component_yusuf_amir_luxury_finish'),    hash = `COMPONENT_ASSAULTRIFLE_VARMOD_LUXE` }, 
            { name = 'grip',                        label = Translate('component_grip'),                        hash = `COMPONENT_AT_AR_AFGRIP`             }, 
            { name = 'flashlight',                  label = Translate('component_flashlight'),                  hash = `COMPONENT_AT_AR_FLSH`               }, 
            { name = 'suppressor',                  label = Translate('component_suppressor'),                  hash = `COMPONENT_AT_AR_SUPP_02`            }, 
            { name = 'scope',                       label = Translate('component_scope'),                       hash = `COMPONENT_AT_SCOPE_MACRO`           }
        }
    },
    ['WEAPON_ASSAULTRIFLE_MK2'] = { 
        label = Translate('weapon_assaultrifle_mk2'),   
        object = `w_ar_assaultriflemk2`,     
        hash = `weapon_assaultrifle_mk2`,       
        hasSerialNumber = true,     
        maxAmmo = 250,
        tintType = 'mk2',
        components = {
            { name = 'grip',                        label = Translate('component_grip'),                        hash = `COMPONENT_AT_AR_AFGRIP_02` },
            { name = 'flashlight',                  label = Translate('component_flashlight'),                  hash = `COMPONENT_AT_AR_FLSH`      },
            { name = 'suppressor',                  label = Translate('component_suppressor'),                  hash = `COMPONENT_AT_AR_SUPP_02`   },
            { name = 'suppressor',                  label = Translate('component_suppressor'),                  hash = `COMPONENT_AT_AR_SUPP_02`   },
        }
    },
    ['WEAPON_CARBINERIFLE'] = { 
        label = Translate('weapon_carbinerifle'),
        object = `W_AR_CARBINERIFLE`,
        hash = `weapon_carbinerifle`,           
        hasSerialNumber = true,     
        maxAmmo = 250,
        tintType = 'normal',
        components = {
            { name = 'default_clip',                label = Translate('component_default_clip'),                hash = `COMPONENT_CARBINERIFLE_CLIP_01`        }, 
            { name = 'extended_clip',               label = Translate('component_extended_clip'),               hash = `COMPONENT_CARBINERIFLE_CLIP_02`        }, 
            { name = 'drum_clip',                   label = Translate('component_drum_clip'),                   hash = `COMPONENT_CARBINERIFLE_CLIP_03`        }, 
            { name = 'yusuf_amir_luxury_finish',    label = Translate('component_yusuf_amir_luxury_finish'),    hash = `COMPONENT_CARBINERIFLE_VARMOD_LUXE`    }, 
            { name = 'flashlight',                  label = Translate('component_flashlight'),                  hash = `COMPONENT_AT_AR_FLSH`                  }, 
            { name = 'suppressor',                  label = Translate('component_suppressor'),                  hash = `COMPONENT_AT_AR_SUPP`                  },
            { name = 'scope',                       label = Translate('component_scope'),                       hash = `COMPONENT_AT_SCOPE_MEDIUM`             },
            { name = 'grip',                        label = Translate('component_grip'),                        hash = `COMPONENT_AT_AR_AFGRIP`                },
        }
    },
    ['WEAPON_CARBINERIFLE_MK2']    = { label = Translate('weapon_carbinerifle_mk2'),        object = `w_ar_carbineriflemk2`,        hash = `weapon_carbinerifle_mk2`,       hasSerialNumber = true,     maxAmmo = 250 },
    ['WEAPON_ADVANCEDRIFLE'] = { 
        label = Translate('weapon_advancedrifle'),        
        object = `W_AR_ADVANCEDRIFLE`,   
        hash = `weapon_advancedrifle`,          
        hasSerialNumber = true,     
        maxAmmo = 250,
        tintType = 'normal',
        components = {
            { name = 'default_clip',                label = Translate('component_default_clip'),                hash = `COMPONENT_ADVANCEDRIFLE_CLIP_01`        }, 
            { name = 'extended_clip',               label = Translate('component_extended_clip'),               hash = `COMPONENT_ADVANCEDRIFLE_CLIP_02`        }, 
            { name = 'gilded_gun_metal_finish',     label = Translate('component_gilded_gun_metal_finish'),     hash = `COMPONENT_ADVANCEDRIFLE_VARMOD_LUXE`    }, 
            { name = 'flashlight',                  label = Translate('component_flashlight'),                  hash = `COMPONENT_AT_AR_FLSH`                   }, 
            { name = 'suppressor',                  label = Translate('component_suppressor'),                  hash = `COMPONENT_AT_AR_SUPP`                   },
            { name = 'scope',                       label = Translate('component_scope'),                       hash = `COMPONENT_AT_SCOPE_SMALL`               }
        }
    },
    ['WEAPON_SPECIALCARBINE'] = { 
        label = Translate('weapon_specialcarbine'),  
        object = `w_ar_specialcarbine`,        
        hash = `weapon_specialcarbine`,         
        hasSerialNumber = true,     
        maxAmmo = 250,
        tintType = 'normal',
        components = {
            { name = 'default_clip',                label = Translate('component_default_clip'),                hash = `COMPONENT_SPECIALCARBINE_CLIP_01`           }, 
            { name = 'extended_clip',               label = Translate('component_extended_clip'),               hash = `COMPONENT_SPECIALCARBINE_CLIP_02`           }, 
            { name = 'drum_clip',                   label = Translate('component_drum_clip'),                   hash = `COMPONENT_SPECIALCARBINE_CLIP_03`           }, 
            { name = 'etched_gun_metal_finish',     label = Translate('component_etched_gun_metal_finish'),     hash = `COMPONENT_SPECIALCARBINE_VARMOD_LOWRIDER`   }, 
            { name = 'flashlight',                  label = Translate('component_flashlight'),                  hash = `COMPONENT_AT_AR_FLSH`                       }, 
            { name = 'suppressor',                  label = Translate('component_suppressor'),                  hash = `COMPONENT_AT_AR_SUPP_02`                    },
            { name = 'scope',                       label = Translate('component_scope'),                       hash = `COMPONENT_AT_SCOPE_MEDIUM`                  },
            { name = 'grip',                        label = Translate('component_grip'),                        hash = `COMPONENT_AT_AR_AFGRIP`                     },
        }
    },
    ['WEAPON_SPECIALCARBINE_MK2']  = { label = Translate('weapon_specialcarbine_mk2'),      object = `w_ar_specialcarbinemk2`,      hash = `weapon_specialcarbine_mk2`,     hasSerialNumber = true,     maxAmmo = 250 },
    ['WEAPON_BULLPUPRIFLE'] = { 
        label = Translate('weapon_bullpuprifle'),      
        object = `w_ar_bullpuprifle`,      
        hash = `weapon_bullpuprifle`,           
        hasSerialNumber = true,     
        maxAmmo = 250,
        tintType = 'normal',
        components = {
            { name = 'default_clip',                label = Translate('component_default_clip'),                hash = `COMPONENT_BULLPUPRIFLE_CLIP_01`       }, 
            { name = 'extended_clip',               label = Translate('component_extended_clip'),               hash = `COMPONENT_BULLPUPRIFLE_CLIP_02`       }, 
            { name = 'gilded_gun_metal_finish',     label = Translate('component_gilded_gun_metal_finish'),     hash = `COMPONENT_BULLPUPRIFLE_VARMOD_LOW`    }, 
            { name = 'flashlight',                  label = Translate('component_flashlight'),                  hash = `COMPONENT_AT_AR_FLSH`                 }, 
            { name = 'suppressor',                  label = Translate('component_suppressor'),                  hash = `COMPONENT_AT_AR_SUPP`                 },
            { name = 'scope',                       label = Translate('component_scope'),                       hash = `COMPONENT_AT_SCOPE_SMALL`             },
            { name = 'grip',                        label = Translate('component_grip'),                        hash = `COMPONENT_AT_AR_AFGRIP`               },
        }
    },
    ['WEAPON_BULLPUPRIFLE_MK2']    = { label = Translate('weapon_bullpuprifle_mk2'),        object = `w_ar_bullpupriflemk2`,        hash = `weapon_bullpuprifle_mk2`,       hasSerialNumber = true,     maxAmmo = 250 },
    ['WEAPON_COMPACTRIFLE'] = { 
        label = Translate('weapon_compactrifle'),  
        object = `w_ar_assaultrifle_smg`,          
        hash = `weapon_compactrifle`,           
        hasSerialNumber = true,     
        maxAmmo = 250,
        tintType = 'normal',
        components = {
            { name = 'default_clip',    label = Translate('component_default_clip'),    hash = `COMPONENT_COMPACTRIFLE_CLIP_01` }, 
            { name = 'extended_clip',   label = Translate('component_extended_clip'),   hash = `COMPONENT_COMPACTRIFLE_CLIP_02` }, 
            { name = 'drum_clip',       label = Translate('component_drum_clip'),       hash = `COMPONENT_COMPACTRIFLE_CLIP_03` }, 
        }
    },
    ['WEAPON_MILITARYRIFLE']       = { label = Translate('weapon_militaryrifle'),           object = `w_ar_bullpuprifleh4`,         hash = `weapon_militaryrifle`,          hasSerialNumber = true,     maxAmmo = 250 },
    ['WEAPON_HEAVYRIFLE']          = { label = Translate('weapon_heavyrifle'),              object = `w_ar_heavyrifleh`,            hash = `weapon_heavyrifle`,             hasSerialNumber = true,     maxAmmo = 250 },
    ['WEAPON_TACTICALRIFLE']       = { label = Translate('weapon_tacticalrifle'),           object = `W_AR_CARBINERIFLE_REH`,       hash = `weapon_tacticalrifle`,          hasSerialNumber = true,     maxAmmo = 250 },
    ['WEAPON_MG'] = { 
        label = Translate('weapon_mg'),
        object = `w_mg_mg`,                      
        hash = `weapon_mg`,                     
        hasSerialNumber = true,     
        maxAmmo = 250,
        tintType = 'normal',
        components = { 
            { name = 'default_clip',                label = Translate('component_default_clip'),                hash = `COMPONENT_MG_CLIP_01`           }, 
            { name = 'extended_clip',               label = Translate('component_extended_clip'),               hash = `COMPONENT_MG_CLIP_02`           }, 
            { name = 'scope',                       label = Translate('component_scope'),                       hash = `COMPONENT_AT_SCOPE_SMALL_02`    }, 
            { name = 'yusuf_amir_luxury_finish',    label = Translate('component_yusuf_amir_luxury_finish'),    hash = `COMPONENT_MG_VARMOD_LOWRIDER`   }, 
        }
    },
    ['WEAPON_COMBATMG'] = { 
        label = Translate('weapon_combatmg'), 
        object = `w_mg_combatmg`,               
        hash = `weapon_combatmg`,               
        hasSerialNumber = true,     
        maxAmmo = 250,
        tintType = 'normal',
        components = { 
            { name = 'default_clip',    label = Translate('component_default_clip'),    hash = `COMPONENT_COMBATMG_CLIP_01` }, 
            { name = 'extended_clip',   label = Translate('component_extended_clip'),   hash = `COMPONENT_COMBATMG_CLIP_02` }, 
            { name = 'scope',           label = Translate('component_scope'),           hash = `COMPONENT_AT_SCOPE_MEDIUM`  }, 
            { name = 'grip',            label = Translate('component_grip'),            hash = `COMPONENT_AT_AR_AFGRIP`     }, 
        }
    },
    ['WEAPON_COMBATMG_MK2']        = { label = Translate('weapon_combatmg_mk2'),            object = `w_mg_combatmgmk2`,        hash = `weapon_combatmg_mk2`,           hasSerialNumber = true,     maxAmmo = 250 },
    ['WEAPON_GUSENBERG'] = { 
        label = Translate('weapon_gusenberg'),   
        object = `w_sb_gusenberg`,            
        hash = `weapon_gusenberg`,              
        hasSerialNumber = true,     
        maxAmmo = 250,
        tintType = 'normal',
        components = { 
            { name = 'default_clip',    label = Translate('component_default_clip'),    hash = `COMPONENT_GUSENBERG_CLIP_01` }, 
            { name = 'extended_clip',   label = Translate('component_extended_clip'),   hash = `COMPONENT_GUSENBERG_CLIP_02` }, 
        }
    },
    ['WEAPON_SNIPERRIFLE'] = { 
        label = Translate('weapon_sniperrifle'), 
        object = `w_sr_sniperrifle`,            
        hash = `weapon_sniperrifle`,            
        hasSerialNumber = true,     
        maxAmmo = 250,
        tintType = 'normal',
        components = {
            { name = 'suppressor',                          label = Translate('component_suppressor'),                          hash = `COMPONENT_AT_AR_SUPP_02`            }, 
            { name = 'scope',                               label = Translate('component_scope'),                               hash = `COMPONENT_AT_SCOPE_LARGE`           },
            { name = 'advanced_scope',                      label = Translate('component_advanced_scope'),                      hash = `COMPONENT_AT_SCOPE_MAX`             },
            { name = 'etched_wood_grip_finish',             label = Translate('component_etched_wood_grip_finish'),             hash = `COMPONENT_SNIPERRIFLE_VARMOD_LUXE`  },
        }
    },
    ['WEAPON_HEAVYSNIPER'] = { 
        label = Translate('weapon_heavysniper'),  
        object = `w_sr_heavysniper`,           
        hash = `weapon_heavysniper`,            
        hasSerialNumber = true,     
        maxAmmo = 250,
        tintType = 'normal',
        components = {
            { name = 'scope',           label = Translate('component_scope'),           hash = `COMPONENT_AT_SCOPE_LARGE` }, 
            { name = 'advanced_scope',  label = Translate('component_advanced_scope'),  hash = `COMPONENT_AT_SCOPE_MAX`   }, 
        }
    },
    ['WEAPON_HEAVYSNIPER_MK2']     = { label = Translate('weapon_heavysniper_mk2'),         object = `w_sr_heavysnipermk2`,        hash = `weapon_heavysniper_mk2`,        hasSerialNumber = true,     maxAmmo = 250 },
    ['WEAPON_MARKSMANRIFLE'] = { 
        label = Translate('weapon_marksmanrifle'), 
        object = `w_sr_marksmanrifle`,          
        hash = `weapon_marksmanrifle`,          
        hasSerialNumber = true,     
        maxAmmo = 250,
        tintType = 'normal',
        components = {
            { name = 'grip',                        label = Translate('component_grip'),                        hash = `COMPONENT_AT_AR_AFGRIP`                 }, 
            { name = 'flashlight',                  label = Translate('component_flashlight'),                  hash = `COMPONENT_AT_AR_FLSH`                   }, 
            { name = 'suppressor',                  label = Translate('component_suppressor'),                  hash = `COMPONENT_AT_AR_SUPP`                   }, 
            { name = 'scope',                       label = Translate('component_scope'),                       hash = `COMPONENT_AT_SCOPE_LARGE_FIXED_ZOOM`    }, 
            { name = 'default_clip',                label = Translate('component_default_clip'),                hash = `COMPONENT_MARKSMANRIFLE_CLIP_01`        }, 
            { name = 'extended_clip',               label = Translate('component_extended_clip'),               hash = `COMPONENT_MARKSMANRIFLE_CLIP_02`        }, 
            { name = 'yusuf_amir_luxury_finish',    label = Translate('component_yusuf_amir_luxury_finish'),    hash = `COMPONENT_MARKSMANRIFLE_VARMOD_LUXE`    }, 
        }
    },
    ['WEAPON_MARKSMANRIFLE_MK2']   = { label = Translate('weapon_marksmanrifle_mk2'),       object = `w_sr_marksmanriflemk2`,       hash = `weapon_marksmanrifle_mk2`,      hasSerialNumber = true,     maxAmmo = 250 },
    ['WEAPON_PRECISIONRIFLE']      = { label = Translate('weapon_precisionrifle'),          object = `W_SR_PrecisionRifle_REH`,     hash = `weapon_precisionrifle`,         hasSerialNumber = true,     maxAmmo = 250 },
    ['WEAPON_RPG']                 = { label = Translate('weapon_rpg'),                     object = `w_lr_rpg`,                    hash = `weapon_rpg`,                    hasSerialNumber = true,     maxAmmo = 20 },
    ['WEAPON_GRENADELAUNCHER'] = { 
        label = Translate('weapon_grenadelauncher'), 
        object = `w_lr_grenadelauncher`,        
        hash = `weapon_grenadelauncher`,        
        hasSerialNumber = true,     
        maxAmmo = 20,
        tintType = 'normal',
        components = {
            { name = 'grip',           label = Translate('component_grip'),                 hash = `COMPONENT_AT_AR_AFGRIP`      }, 
            { name = 'flashlight',     label = Translate('component_flashlight'),           hash = `COMPONENT_AT_AR_FLSH`        }, 
            { name = 'scope',          label = Translate('component_scope'),                hash = `COMPONENT_AT_SCOPE_SMALL`    }, 
        }
    },
    ['WEAPON_MINIGUN']             = { label = Translate('weapon_minigun'),                 object = `w_mg_minigun`,                hash = `weapon_minigun`,                hasSerialNumber = true,     maxAmmo = 250 },
    ['WEAPON_FIREWORK']            = { label = Translate('weapon_firework'),                object = `w_lr_firework`,               hash = `weapon_firework`,               hasSerialNumber = true,     maxAmmo = 20 },
    ['WEAPON_RAILGUN']             = { label = Translate('weapon_railgun'),                 object = `W_AR_RailGun_XM3`,            hash = `weapon_railgun`,                hasSerialNumber = true,     maxAmmo = 20 },
    ['WEAPON_HOMINGLAUNCHER']      = { label = Translate('weapon_hominglauncher'),          object = `w_lr_homing`,                 hash = `weapon_hominglauncher`,         hasSerialNumber = true,     maxAmmo = 10 },
    ['WEAPON_COMPACTLAUNCHER']     = { label = Translate('weapon_compactlauncher'),         object = `w_lr_compactgl`,              hash = `weapon_compactlauncher`,        hasSerialNumber = true,     maxAmmo = 20 },
    ['WEAPON_RAYMINIGUN']          = { label = Translate('weapon_rayminigun'),              object = `w_mg_sminigun`,               hash = `weapon_rayminigun`,             hasSerialNumber = true,     maxAmmo = 250 },
    ['WEAPON_EMPLAUNCHER']         = { label = Translate('weapon_emplauncher'),             object = `w_lr_compactml`,              hash = `weapon_emplauncher`,            hasSerialNumber = true,     maxAmmo = 20 },
    ['WEAPON_RAILGUNXM3']          = { label = Translate('weapon_railgunxm3'),              object = `W_AR_RailGun_XM3`,            hash = `weapon_railgunxm3`,             hasSerialNumber = true,     maxAmmo = 20 },
    ['WEAPON_GRENADE']             = { label = Translate('weapon_grenade'),                 object = `w_ex_grenadefrag`,            hash = `weapon_grenade`,                hasSerialNumber = false,    maxAmmo = 25 },
    ['WEAPON_BZGAS']               = { label = Translate('weapon_bzgas'),                   object = `w_ex_grenadesmoke`,           hash = `weapon_bzgas`,                  hasSerialNumber = false,    maxAmmo = 25 },
    ['WEAPON_MOLOTOV']             = { label = Translate('weapon_molotov'),                 object = `w_ex_molotov`,                hash = `weapon_molotov`,                hasSerialNumber = false,    maxAmmo = 25 },
    ['WEAPON_STICKYBOMB']          = { label = Translate('weapon_stickybomb'),              object = `w_ex_pe`,                     hash = `weapon_stickybomb`,             hasSerialNumber = false,    maxAmmo = 25 },
    ['WEAPON_PROXMINE']            = { label = Translate('weapon_proxmine'),                object = `w_ex_apmine`,                 hash = `weapon_proxmine`,               hasSerialNumber = false,    maxAmmo = 5 },
    ['WEAPON_SNOWBALL']            = { label = Translate('weapon_snowball'),                object = `w_ex_snowball`,               hash = `weapon_snowball`,               hasSerialNumber = false,    maxAmmo = 10 },
    ['WEAPON_PIPEBOMB']            = { label = Translate('weapon_pipebomb'),                object = `w_ex_pipebomb`,               hash = `weapon_pipebomb`,               hasSerialNumber = false,    maxAmmo = 10 },
    ['WEAPON_BALL']                = { label = Translate('weapon_ball'),                    object = `w_am_baseball`,               hash = `weapon_ball`,                   hasSerialNumber = false,    maxAmmo = 1 },
    ['WEAPON_SMOKEGRENADE']        = { label = Translate('weapon_smokegrenade'),            object = `w_ex_grenadesmoke`,           hash = `weapon_smokegrenade`,           hasSerialNumber = false,    maxAmmo = 25 },
    ['WEAPON_FLARE']               = { label = Translate('weapon_flare'),                   object = `w_am_flare`,                  hash = `weapon_flare`,                  hasSerialNumber = false,    maxAmmo = 25 },
    ['WEAPON_ACIDPACKAGE']         = { label = Translate('weapon_acidpackage'),             object = `W_AM_Papers_XM3`,             hash = `weapon_acidpackage`,            hasSerialNumber = false,    maxAmmo = 25 },
    ['WEAPON_PETROLCAN']           = { label = Translate('weapon_petrolcan'),               object = `w_am_jerrycan`,               hash = `weapon_petrolcan`,              hasSerialNumber = false,    maxAmmo = 4500 },
    ['GADGET_PARACHUTE']           = { label = Translate('gadget_parachute'),               object = `p_parachute_s`,               hash = `gadget_parachute`,              hasSerialNumber = false,    maxAmmo = 0 },
    ['WEAPON_FIREEXTINGUISHER']    = { label = Translate('weapon_fireextinguisher'),        object = `w_am_fire_exting`,            hash = `weapon_fireextinguisher`,       hasSerialNumber = false,    maxAmmo = 2000 },
    ['WEAPON_HAZARDCAN']           = { label = Translate('weapon_hazardcan'),               object = `w_ch_jerrycan`,               hash = `weapon_hazardcan`,              hasSerialNumber = false,    maxAmmo = 4500 },
    ['WEAPON_FERTILIZERCAN']       = { label = Translate('weapon_fertilizercan'),           object = `W_AM_Jerrycan_SF`,            hash = `weapon_fertilizercan`,          hasSerialNumber = false,    maxAmmo = 4500 },
    
    -- Addons
    ['WEAPON_CROSSBOW']            = { label = Translate('weapon_crossbow'),                object = `dl_crossbow_01`,              hash = `weapon_crossbow`,               hasSerialNumber = true,     maxAmmo = 20 },
    ['WEAPON_COMDAGGER']           = { label = Translate('weapon_comdagger'),               hash = `weapon_comdagger`,              hasSerialNumber = false,    maxAmmo = 0 },
    ['WEAPON_KATANA']              = { label = Translate('weapon_katana'),                  hash = `weapon_katana`,                 hasSerialNumber = false,    maxAmmo = 0 },
    ['WEAPON_M4A1']                = { label = Translate('weapon_m4a1'),                    hash = `weapon_m4a1`,                   hasSerialNumber = true,     maxAmmo = 250 },
    ['WEAPON_PAINTBALL']           = { label = Translate('weapon_paintball'),               object = `w_pi_paintball`,              hash = `weapon_paintball`,              hasSerialNumber = false,    maxAmmo = 20 },
    ['WEAPON_COLBATON']            = { label = Translate('weapon_colbaton'),                object = `w_me_colbaton`,               hash = `weapon_colbaton`,               hasSerialNumber = false,    maxAmmo = 0 },
}