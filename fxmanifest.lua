fx_version 'cerulean'
game 'gta5'
lua54 'yes'

this_is_a_map 'yes'

version '1.0.1'
author 'R0ll0_3D'
description 'StreetPerformance - mechanic shop MLO'

client_scripts {
    'config.lua',
    'client.lua',      -- shows or hides the car lifts
    'occlusion_fix.lua',      -- off by default, see config.lua
}

files {
    'nospawn_zones.lua',
    'r3d_sp_timecycle.xml',

    'audiodata/r3dspdoors_game.dat151.rel',
    'audiodata/r3dsprooms_game.dat151.rel',

    'stream/r3d_sp_manifest.ymf',

    'stream/[r3d]/*.ybn',
    'stream/[r3d]/*.ydr',
    'stream/[r3d]/*.ymap',
    'stream/[r3d]/*.ytd',
    'stream/[r3d]/*.ytyp',
    'stream/[r3d]/*.ymt',

    'stream/[vanilla]/*.ydr',
    'stream/[vanilla]/*.ydd',
    'stream/[vanilla]/*.ybn',
    'stream/[vanilla]/*.ymap',
}

r3d_nospawn_zones 'nospawn_zones.lua'

data_file 'TIMECYCLEMOD_FILE' 'r3d_sp_timecycle.xml'

data_file 'AUDIO_GAMEDATA' 'audiodata/r3dspdoors_game.dat'
data_file 'AUDIO_GAMEDATA' 'audiodata/r3dsprooms_game.dat'

data_file 'DLC_ITYP_REQUEST' 'stream/[r3d]/r3d_sp.ytyp'
data_file 'DLC_ITYP_REQUEST' 'stream/[r3d]/r3d_sp_ext.ytyp'
