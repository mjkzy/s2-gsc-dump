// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    maps\mp\mp_raid_dlc2_precache::main();
    maps\createart\mp_raid_dlc2_art::main();
    maps\mp\mp_raid_dlc2_fx::main();
    _id_0483::main();
    maps\mp\mp_raid_dlc2_lighting::main();
    maps\mp\mp_raid_dlc2_aud::main();
    _id_02F2::_id_524C();
    _id_0472::_id_8A2F( "compass_map_mp_raid_dlc2" );
    _id_0490::init();
    game["attackers"] = "allies";
    game["defenders"] = "axis";
    _id_04FA::_id_52FD( 2 );
    level._id_6C5F = "mp_raid_dlc2_osp";
    level._id_6C5E = "mp_raid_dlc2_osp";
    level._id_3445 = "mp_raid_dlc2_drone";
    level._id_343A = "mp_raid_dlc2_drone";
    level._id_A853 = "mp_raid_dlc2_warbird";
    level._id_A852 = "mp_raid_dlc2_warbird";
    level.raidclearloadoutcacheonspawn = 1;
    level._id_0BC2 = [];
    level._id_75EE = 7.0;
    level.numfighterkillsrequired = 30;

    if ( !isdefined( level._id_A3FB ) )
        level._id_A3FB = [];

    level._id_0A16 = 0;
    level._id_696E = [ "intel_collect", "radio_hardpoint", "fighter_deathmatch", "fighter_deathmatch_attackers", "fighter_deathmatch_defenders", "end" ];
    level._id_7919 = maps\mp\mp_raid_dlc2_vo::_id_A617;
    _id_04FF::_id_86DA( "intel_collect", "flagPickupWeapon", "noWeapSwitch" );
    _id_04FF::_id_86DA( "intel_collect", "flagGrenadeThrowEnabled", 0 );
    _id_04FF::_id_86DA( "intel_collect", "flagAttachModel", "hus_intel_case_01" );
    _id_04FF::_id_86DA( "intel_collect", "objectiveScoreGoal", 3 );
    _id_04FF::_id_86DA( "intel_collect", "objModelDissappearsOnPickup", 1 );
    _id_04FF::_id_86DA( "intel_collect", "useSourceTextIndex", 19 );
    _id_04FF::_id_86DA( "intel_collect", "useDestTextIndex", 19 );
    _id_04FF::_id_86DA( "intel_collect", "highlightDeliverZoneModel", 1 );
    var_0 = _id_0501::_id_4647( "ctf_flagPickupTime" );
    _id_04FF::_id_86DA( "intel_collect", "flagPickupTime", var_0 );
    var_1 = _id_0501::_id_4647( "ctf_droppedFlagPickupTime" );
    _id_04FF::_id_86DA( "intel_collect", "droppedFlagPickupTime", var_1 );
    var_2 = _id_0501::_id_4647( "ctf_flagReturnTime" );
    _id_04FF::_id_86DA( "intel_collect", "flagReturnTime", var_2 );
    var_3 = _id_0501::_id_4647( "ctf_flagCaptureTime" );
    _id_04FF::_id_86DA( "intel_collect", "flagCaptureTime", var_3 );
    var_4 = _id_0501::_id_4647( "ctf_autoReturnTime" );
    _id_04FF::_id_86DA( "intel_collect", "autoReturnTime", var_4 );
    var_5 = _id_0501::_id_4647( "capture_time" );
    _id_04FF::_id_86DA( "radio_hardpoint", "captureTimeSec", var_5 );
    maps\mp\_utility::gameflaginit( "started_vignettes", 1 );
    maps\mp\_utility::gameflaginit( "finished_intro_vignette_allies", 0 );
    maps\mp\_utility::gameflaginit( "finished_intro_vignette_axis", 0 );
    runvignettes();
    thread maps\mp\mp_raid_dlc2_vo::_id_5366();
    thread maps\mp\mp_raid_dlc2_vo::_id_7FDF();
    thread _id_7FC4();
    thread _id_7FC0();
    thread _id_7F89();
    thread _id_7FCF();
    thread _id_7F7D();
    thread _id_7FB5();
    thread _id_7FDB();
    thread maps\mp\gametypes\_raid_bomber::runbomberfirstframesetup();
    thread setup_window_open_close( "window_church", "mp_raids_husky_churchwindow_open", "mp_raids_husky_churchwindow_close" );
    thread setup_window_open_close( "window_house", "mp_raids_husky_window_open", "mp_raids_husky_window_close" );
    level._id_A4B5["intensity"] = 0.2;
    level._id_A4B5["falloff"] = 1.2;
    level._id_A4B5["scaleX"] = 1;
    level._id_A4B5["scaleY"] = 1;
    level._id_A4B5["squareAspectRatio"] = 0;
    level._id_A4B5["lerpDuration"] = 0.1;
    level._id_A4BE["intensity"] = 0.5;
    level._id_A4BE["falloff"] = 1.2;
    level._id_A4BE["scaleX"] = 1;
    level._id_A4BE["scaleY"] = 1;
    level._id_A4BE["squareAspectRatio"] = 0;
    level._id_A4BE["lerpDuration"] = 0.4;
    level._id_6465["velocityscaler"] = 0.35;
    level._id_6465["cameraRotationInfluence"] = 0;
    level._id_6465["cameraTranslationInfluence"] = 0;
}

_id_7FC4()
{

}

runvignettes()
{
    _id_54D6();
    _id_54DE();
    _id_6C8C();
    _id_6C93();
    thread _id_7FB4();
}

_id_54D6()
{
    _id_0505::_id_5310();
    var_0 = [ "mp_raids_husky_ally_intro_ally_player_01", "mp_raids_husky_ally_intro_ally_player_02", "mp_raids_husky_ally_intro_ally_player_03", "mp_raids_husky_ally_intro_ally_player_04", "mp_raids_husky_ally_intro_ally_player_05", "mp_raids_husky_ally_intro_ally_player_06" ];
    var_1 = [ "mp_raids_husky_ally_intro_camera_01", "mp_raids_husky_ally_intro_camera_02" ];
    var_2 = [ ::_id_0BF8, ::_id_0BF9 ];
    level._id_54D0["allies"]._id_08F2 = "attackers";
    level._id_54D0["allies"]._id_8F53 = common_scripts\utility::_id_46B5( "anim_allies_intro", "targetname" );
    level._id_54D0["allies"]._id_73B4 = var_0;
    level._id_54D0["allies"]._id_8097 = 25.0;
    level._id_54D0["allies"]._id_1F03 = var_1;
    level._id_54D0["allies"]._id_1F05 = var_2;
    level._id_54D0["allies"]._id_92D5 = ::_id_54D7;
    level._id_54D0["allies"]._id_2381 = ::_id_54D3;
    level._id_54D0["allies"]._id_73E6 = ::_id_54D4;
    level._id_54D0["allies"]._id_6F27 = 1;
}

#using_animtree("raids");

_id_0BF8( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 1, 1400, 2.0, 4.0, 0.0 );
    var_1 = _id_0505::_id_3187( var_1, 3, 150, 2.0, 4.0, 4.0 );
    var_1 = _id_0505::_id_3187( var_1, 3, 250, 2.0, 4.0, 6.0 );
    var_1 = _id_0505::_id_3187( var_1, 3, 150, 2.0, 4.0, 8.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    var_2 = %mp_raids_husky_ally_intro_camera_01;
    thread _id_0505::fovnotetracksaddtolistall( var_2, var_0 );
    var_3 = _func_21F( "axis_outro_light", "targetname" );

    foreach ( var_5 in var_3 )
        var_5 _meth_83FA( "lightpart", "off" );

    var_7 = _func_21F( "axis_outro_light2", "targetname" );

    foreach ( var_5 in var_7 )
        var_5 _meth_83FA( "lightpart", "off" );

    var_10 = _func_21F( "allies_intro_light", "targetname" );

    foreach ( var_5 in var_10 )
        var_5 _meth_83FA( "lightpart", "on" );

    self _meth_8483( "mp_raid_dlc2_allies_intro" );
    level._id_A4B5["intensity"] = 0.5;
    level._id_A4B5["falloff"] = 1.2;
    level._id_A4B5["scaleX"] = 1;
    level._id_A4B5["scaleY"] = 1;
    level._id_A4B5["squareAspectRatio"] = 0;

    if ( isdefined( level.players ) )
    {
        foreach ( var_14 in level.players )
        {
            if ( isalive( var_14 ) )
                self _meth_806B( level._id_A4B5["intensity"], level._id_A4B5["falloff"], level._id_A4B5["scaleX"], level._id_A4B5["scaleY"], level._id_A4B5["squareAspectRatio"] );
        }
    }
}

_id_0BF9( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 4, 50, 8.0, 16.0, 0.0 );
    var_1 = _id_0505::_id_3187( var_1, 4, 70, 8.0, 16.0, 6.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    var_2 = %mp_raids_husky_ally_intro_camera_02;
    thread _id_0505::fovnotetracksaddtolistall( var_2, var_0 );
    self _meth_8483( "mp_raid_dlc2" );
}

_id_54D7()
{
    var_0 = common_scripts\utility::_id_46B5( "anim_allies_intro", "targetname" );
    var_1 = var_0.origin;
    var_2 = var_0.angles;
    var_3 = [];
    var_4 = [ "mp_raids_husky_ally_intro_axis_player_01" ];
    var_5 = undefined;
    _id_0378::_id_8D74( "aud_intro_start_sfx" );

    foreach ( var_7 in var_4 )
    {
        var_8 = "kar98_mp";
        var_9 = spawn( "script_model", var_1 );
        var_9 _meth_84C7( [ 2, 1, 2, 2, 2, 1 ], "axis" );
        var_5 = spawn( "weapon_" + var_8, ( 0, 0, 0 ), 1 );
        var_5 _meth_8055( var_9, "tag_weapon_right", ( 0, 0, 0 ), ( 0, 0, 0 ) );
        var_9 _meth_8495( var_7, var_1, var_2 );
        var_3[var_3.size] = var_9;
    }

    var_11 = _id_0502::_id_4627( game["attackers"] );
    var_12 = spawn( "script_model", level._id_54D0["allies"]._id_8CA7[0]._id_13B3 gettagorigin( "TAG_INHAND" ) );
    var_12 setmodel( "npc_gen_trench_knife_01_excellent" );
    var_12.angles = level._id_54D0["allies"]._id_8CA7[0]._id_13B3 _meth_8181( "TAG_INHAND" );
    var_12 _meth_8055( level._id_54D0["allies"]._id_8CA7[0]._id_13B3, "TAG_INHAND" );
    level.introvignette_allies = spawnstruct();
    level.introvignette_allies._id_8F0A = var_3;
    level.introvignette_allies._id_5A9F = var_12;
    level.introvignette_allies._id_01D0 = var_5;
}

_id_54D4( var_0 )
{
    _id_0378::_id_8D74( "aud_intro_allies_mixing" );
}

_id_54D3()
{
    var_0 = _func_21F( "cinematics_off", "targetname" );

    foreach ( var_2 in var_0 )
        var_2 _meth_83FA( "lightpart", "on" );

    var_4 = _func_21F( "allies_intro_light", "targetname" );

    foreach ( var_2 in var_4 )
        var_2 _meth_83FA( "lightpart", "off" );

    var_7 = level.introvignette_allies._id_5A9F;
    var_8 = level.introvignette_allies._id_8F0A;
    var_9 = level.introvignette_allies._id_01D0;
    common_scripts\utility::_id_0F71( var_8, ::delete );
    var_9 delete();
    var_7 delete();
    var_10 = _id_0502::_id_4627( game["attackers"] );

    foreach ( var_12 in var_10 )
        var_12 _meth_8036( 1, 0.1 );

    level._id_A4B5["intensity"] = 0.2;
    level._id_A4B5["falloff"] = 1.2;
    level._id_A4B5["scaleX"] = 1;
    level._id_A4B5["scaleY"] = 1;
    level._id_A4B5["squareAspectRatio"] = 0;
    level._id_6465["velocityscaler"] = 0.35;
    level._id_6465["cameraRotationInfluence"] = 0;
    level._id_6465["cameraTranslationInfluence"] = 0;

    foreach ( var_12 in var_10 )
    {
        var_12 _meth_806B( level._id_A4B5["intensity"], level._id_A4B5["falloff"], level._id_A4B5["scaleX"], level._id_A4B5["scaleY"], level._id_A4B5["squareAspectRatio"] );
        var_12 _meth_866F( 0.35, 0, 0 );
        var_12 _meth_83C6( "mp_raid_dlc2" );
        var_12 _meth_8483( "mp_raid_dlc2" );
    }
}

_id_54DE()
{
    _id_0505::_id_5310();
    var_0 = [ "mp_raids_husky_axis_intro_npc_03", "mp_raids_husky_axis_intro_npc_02", "mp_raids_husky_axis_intro_npc_07", "mp_raids_husky_axis_intro_npc_04", "mp_raids_husky_axis_intro_npc_05", "mp_raids_husky_axis_intro_npc_01" ];
    var_1 = [ "mp_raids_husky_axis_intro_camera_01", "mp_raids_husky_axis_intro_camera_02", "mp_raids_husky_axis_intro_camera_03", "mp_raids_husky_axis_intro_camera_04" ];
    var_2 = [ ::_id_147F, ::_id_1480, ::_id_1481, ::_id_1482 ];
    level._id_54D0["axis"]._id_08F2 = "defenders";
    level._id_54D0["axis"]._id_8F53 = common_scripts\utility::_id_46B5( "anim_axis_intro", "targetname" );
    level._id_54D0["axis"]._id_73B4 = var_0;
    level._id_54D0["axis"]._id_8097 = 14.0;
    level._id_54D0["axis"]._id_1F03 = var_1;
    level._id_54D0["axis"]._id_1F05 = var_2;
    level._id_54D0["axis"]._id_92D5 = ::_id_54E1;
    level._id_54D0["axis"]._id_2381 = ::_id_54D9;
    level._id_54D0["axis"]._id_73E6 = ::_id_54DC;
}

_id_147F( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 0.5, 400, 2.0, 4.0, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    var_2 = %mp_raids_husky_axis_intro_camera_01;
    thread _id_0505::fovnotetracksaddtolistall( var_2, var_0 );
    var_3 = _func_21F( "axis_intro_light", "targetname" );

    foreach ( var_5 in var_3 )
        var_5 _meth_83FA( "lightpart", "on" );

    level._id_A4B5["intensity"] = 0.6;
    level._id_A4B5["falloff"] = 1.2;
    level._id_A4B5["scaleX"] = 1;
    level._id_A4B5["scaleY"] = 1;
    level._id_A4B5["squareAspectRatio"] = 0;

    if ( isdefined( level.players ) )
    {
        foreach ( var_8 in level.players )
        {
            if ( isalive( var_8 ) )
                self _meth_806B( level._id_A4B5["intensity"], level._id_A4B5["falloff"], level._id_A4B5["scaleX"], level._id_A4B5["scaleY"], level._id_A4B5["squareAspectRatio"] );
        }
    }
}

_id_1480( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 0.5, 30, 8.0, 16.0, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    var_2 = %mp_raids_husky_axis_intro_camera_02;
    thread _id_0505::fovnotetracksaddtolistall( var_2, var_0 );
    self _meth_83C6( "mp_raid_dlc2_case" );
}

_id_1481( var_0 )
{
    level.introvignette_axis_data.briefcase _meth_805B();
    level.introvignette_axis_data.briefcase_big _meth_805C();
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 1.5, 53, 8.0, 16.0, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    var_2 = %mp_raids_husky_axis_intro_camera_03;
    thread _id_0505::fovnotetracksaddtolistall( var_2, var_0 );
    self _meth_83C6( "mp_raid_dlc2" );
}

_id_1482( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 0.25, 400, 8.0, 16.0, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    var_2 = %mp_raids_husky_axis_intro_camera_04;
    thread _id_0505::fovnotetracksaddtolistall( var_2, var_0 );
    self _meth_83C6( "mp_raid_dlc2" );
}

_id_54E1()
{
    var_0 = common_scripts\utility::_id_46B5( "anim_axis_intro", "targetname" );
    var_1 = var_0.origin;
    var_2 = var_0.angles;
    var_3 = [];
    var_4 = [ "mp_raids_husky_axis_intro_npc" ];

    foreach ( var_6 in var_4 )
    {
        var_7 = "stg44_mp";
        var_8 = spawn( "script_model", var_1 );
        var_8 _meth_84C7( [ 2, 3, 3, 3, 0, 0 ], "axis" );
        var_8 animscripts\notetracks_common::_id_831D( var_6, var_1, var_2 );
        var_3[var_3.size] = var_8;
    }

    var_10 = getentarray( "objective_model", "script_noteworthy" );
    common_scripts\utility::_id_0F71( var_10, ::_meth_805C );
    var_11 = "mp_raids_husky_axis_intro_folder";
    var_12 = spawn( "script_model", var_1 );
    var_12 setmodel( "hus_german_folder_01" );
    var_12 _meth_8495( var_11, var_1, var_2 );
    var_13 = "mp_raids_husky_axis_intro_briefcase";
    var_14 = spawn( "script_model", var_1 );
    var_14 setmodel( "par_briefcase_german_01_big" );
    var_14 _meth_8495( var_13, var_1, var_2 );
    var_15 = "mp_raids_husky_axis_intro_briefcase";
    var_16 = spawn( "script_model", var_1 );
    var_16 setmodel( "par_briefcase_german_01_anim_dlc" );
    var_16 _meth_8495( var_15, var_1, var_2 );
    var_16 _meth_805C();
    var_17 = "mp_raids_husky_axis_intro_lamp";
    var_18 = spawn( "script_model", var_1 );
    var_18 setmodel( "ger_oil_lamp_01_b_rig" );
    var_18 _meth_8495( var_17, var_1, var_2 );
    level.introvignette_axis_data = spawnstruct();
    level.introvignette_axis_data._id_8F0A = var_3;
    level.introvignette_axis_data.briefcase = var_16;
    level.introvignette_axis_data.briefcase_big = var_14;
    level.introvignette_axis_data.lamp = var_18;
    level.introvignette_axis_data.folder = var_12;
    level.introvignette_axis_data.objective_array = var_10;
}

_id_54DC( var_0 )
{
    _id_0378::_id_8D74( "aud_intro_axis_mixing" );
}

_id_54D9()
{
    var_0 = level.introvignette_axis_data._id_8F0A;
    var_1 = level.introvignette_axis_data.briefcase;
    var_2 = level.introvignette_axis_data.briefcase_big;
    var_3 = level.introvignette_axis_data.lamp;
    var_4 = level.introvignette_axis_data.folder;
    var_5 = level.introvignette_axis_data.objective_array;
    var_1 delete();
    var_2 delete();
    var_3 delete();
    var_4 delete();
    common_scripts\utility::_id_0F71( var_0, ::delete );
    var_6 = _id_0502::_id_4627( game["defenders"] );

    foreach ( var_8 in var_6 )
        var_8 _meth_8036( 1, 0.1 );

    var_10 = _func_21F( "axis_intro_light", "targetname" );

    foreach ( var_12 in var_10 )
        var_12 _meth_83FA( "lightpart", "off" );

    level._id_A4B5["intensity"] = 0.2;
    level._id_A4B5["falloff"] = 1.2;
    level._id_A4B5["scaleX"] = 1;
    level._id_A4B5["scaleY"] = 1;
    level._id_A4B5["squareAspectRatio"] = 0;
    level._id_6465["velocityscaler"] = 0.35;
    level._id_6465["cameraRotationInfluence"] = 0;
    level._id_6465["cameraTranslationInfluence"] = 0;

    foreach ( var_8 in var_6 )
    {
        var_8 _meth_866F( 0.35, 0, 0 );
        var_8 _meth_806B( level._id_A4B5["intensity"], level._id_A4B5["falloff"], level._id_A4B5["scaleX"], level._id_A4B5["scaleY"], level._id_A4B5["squareAspectRatio"] );
        var_8 _meth_83C6( "mp_raid_dlc2" );
        var_8 _meth_8483( "mp_raid_dlc2" );
    }

    common_scripts\utility::_id_0F71( var_5, ::_meth_805B );
}

_id_7FB4()
{

}

_id_6C8C()
{
    _id_0505::_id_5325();
    var_0 = [];
    var_1 = [ "mp_raids_husky_ally_win_air_outro_Camera_01", "mp_raids_husky_ally_win_air_outro_Camera_02" ];
    var_2 = [ ::_id_6C87, ::_id_6C88 ];
    level._id_6C86["allies"]._id_08F2 = "attackers";
    level._id_6C86["allies"]._id_8F53 = common_scripts\utility::_id_46B5( "anim_allies_air_outro", "targetname" );
    level._id_6C86["allies"]._id_73B4 = var_0;
    level._id_6C86["allies"]._id_8097 = 12.0;
    level._id_6C86["allies"]._id_1F03 = var_1;
    level._id_6C86["allies"]._id_1F05 = var_2;
    level._id_6C86["allies"]._id_92D5 = ::_id_6C8D;
    level._id_6C86["allies"]._id_2381 = ::_id_6C8B;
    level._id_6C86["allies"]._id_1F06 = "genericprop_x3";
    level._id_6C86["allies"]._id_1F08 = "j_prop_1";
}

_id_6C87( var_0 )
{
    waitframe();
    level._id_6465["velocityscaler"] = 2;
    level._id_6465["cameraRotationInfluence"] = 1;
    level._id_6465["cameraTranslationInfluence"] = 1;

    if ( isdefined( level.players ) )
    {
        foreach ( var_2 in level.players )
        {
            if ( isalive( var_2 ) )
                var_2 _meth_866F( 2, 1, 1 );
        }
    }

    level._id_A4B5["intensity"] = 0.6;
    level._id_A4B5["falloff"] = 1.3;
    level._id_A4B5["scaleX"] = 1;
    level._id_A4B5["scaleY"] = 1;
    level._id_A4B5["squareAspectRatio"] = 0;

    if ( isdefined( level.players ) )
    {
        foreach ( var_2 in level.players )
        {
            if ( isalive( var_2 ) )
                self _meth_806B( level._id_A4B5["intensity"], level._id_A4B5["falloff"], level._id_A4B5["scaleX"], level._id_A4B5["scaleY"], level._id_A4B5["squareAspectRatio"] );
        }
    }

    self _meth_83C6( "mp_raid_dlc2_air_dark" );
    self _meth_8483( "mp_raid_dlc2_air_cine" );
    var_6 = [];
    var_6 = _id_0505::_id_3187( var_6, 1.5, 150, 2.0, 4.0, 0.0 );
    thread _id_0505::_id_3188( var_0, var_6 );
    wait 1.25;
    self _meth_83C6( "mp_raid_dlc2_air_dark_open" );
}

_id_6C88( var_0 )
{
    level.outrovignette_allies.hero_bomer _meth_805B();
    level.outrovignette_allies.hero_bomer_doors _meth_805C();
    self _meth_83C6( "mp_raid_dlc2_air_dark2" );
    self _meth_8483( "mp_raid_dlc2_air_cine" );
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 0.5, 40, 4.0, 8.0, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
}

_id_6C8D()
{
    preoutrovignettecleanup();
    _id_0378::_id_8D74( "aud_allies_victory_sfx" );
    level.outrovignette_allies = spawnstruct();
    var_0 = common_scripts\utility::_id_46B5( "anim_allies_air_outro", "targetname" );
    var_1 = var_0.origin;
    var_2 = var_0.angles;
    var_3 = [];
    var_4 = [ "mp_raids_husky_ally_win_air_outro_ally_b17_03", "mp_raids_husky_ally_win_air_outro_ally_b17_05", "mp_raids_husky_ally_win_air_outro_ally_b17_06", "mp_raids_husky_ally_win_air_outro_ally_b17_07", "mp_raids_husky_ally_win_air_outro_ally_b17_08", "mp_raids_husky_ally_win_air_outro_ally_b17_09", "mp_raids_husky_ally_win_air_outro_ally_b17_10", "mp_raids_husky_ally_win_air_outro_ally_b17_11", "mp_raids_husky_ally_win_air_outro_ally_b17_12", "mp_raids_husky_ally_win_air_outro_ally_b17_14", "mp_raids_husky_ally_win_air_outro_ally_b17_15", "mp_raids_husky_ally_win_air_outro_ally_b17_17", "mp_raids_husky_ally_win_air_outro_ally_b17_18", "mp_raids_husky_ally_win_air_outro_ally_b17_19", "mp_raids_husky_ally_win_air_outro_ally_b17_20" ];

    foreach ( var_6 in var_4 )
    {
        var_7 = spawn( "script_model", var_1 );
        var_7 setmodel( "usa_bomber_b17_raid" );
        var_7 animscripts\notetracks_common::_id_831D( var_6, var_1, var_2 );
        var_3[var_3.size] = var_7;
    }

    var_9 = "mp_raids_husky_ally_win_air_outro_ally_husky_hangardoors";
    var_10 = spawn( "script_model", var_1 );
    var_10 setmodel( "vm_hus_usa_glidebomb_hatchdoors" );
    var_10 animscripts\notetracks_common::_id_831D( var_9, var_1, var_2 );
    var_11 = "mp_raids_husky_ally_win_air_outro_ally_b17_hero";
    var_12 = spawn( "script_model", var_1 );
    var_12 setmodel( "usa_bomber_b17_raid" );
    var_12 _meth_805C();
    var_12 animscripts\notetracks_common::_id_831D( var_11, var_1, var_2 );
    var_13 = [];
    var_14 = [ "mp_raids_husky_ally_win_air_outro_ally_carpetbomb_hero_01", "mp_raids_husky_ally_win_air_outro_ally_carpetbomb_hero_02", "mp_raids_husky_ally_win_air_outro_ally_carpetbomb_hero_03", "mp_raids_husky_ally_win_air_outro_ally_carpetbomb_hero_04", "mp_raids_husky_ally_win_air_outro_ally_carpetbomb_hero_05", "mp_raids_husky_ally_win_air_outro_ally_carpetbomb_hero_06", "mp_raids_husky_ally_win_air_outro_ally_carpetbomb_hero_07", "mp_raids_husky_ally_win_air_outro_ally_carpetbomb_hero_08", "mp_raids_husky_ally_win_air_outro_ally_carpetbomb_hero_09", "mp_raids_husky_ally_win_air_outro_ally_carpetbomb_hero_11", "mp_raids_husky_ally_win_air_outro_ally_carpetbomb_hero_12", "mp_raids_husky_ally_win_air_outro_ally_carpetbomb_hero_13", "mp_raids_husky_ally_win_air_outro_ally_carpetbomb_hero_14", "mp_raids_husky_ally_win_air_outro_ally_carpetbomb_hero_15", "mp_raids_husky_ally_win_air_outro_ally_carpetbomb_hero_16", "mp_raids_husky_ally_win_air_outro_ally_carpetbomb_hero_17", "mp_raids_husky_ally_win_air_outro_ally_carpetbomb_hero_18" ];

    foreach ( var_16 in var_14 )
    {
        var_17 = spawn( "script_model", var_1 );
        var_17 setmodel( "vm_usa_carpetbomb_m57" );
        var_17 animscripts\notetracks_common::_id_831D( var_16, var_1, var_2 );
        var_13[var_13.size] = var_17;
    }

    level.outrovignette_allies.hero_bomer = var_12;
    level.outrovignette_allies.hero_bomer_doors = var_10;
    level.outrovignette_allies.ally_planes = var_3;
    level.outrovignette_allies.ally_bombs = var_13;
}

_id_6C8B()
{
    var_0 = level.outrovignette_allies.ally_planes;
    var_1 = level.outrovignette_allies.hero_bomer_doors;
    var_2 = level.outrovignette_allies.hero_bomer;
    var_3 = level.outrovignette_allies.ally_bombs;
    var_1 delete();
    var_2 delete();
    common_scripts\utility::_id_0F71( var_0, ::delete );
    common_scripts\utility::_id_0F71( var_3, ::delete );
    maps\mp\gametypes\_raid_bomber::stop_bomber_clouds();
    level._id_A4B5["intensity"] = 0.2;
    level._id_A4B5["falloff"] = 1.2;
    level._id_A4B5["scaleX"] = 1;
    level._id_A4B5["scaleY"] = 1;
    level._id_A4B5["squareAspectRatio"] = 0;
    level._id_6465["velocityscaler"] = 0.35;
    level._id_6465["cameraRotationInfluence"] = 0;
    level._id_6465["cameraTranslationInfluence"] = 0;

    if ( isdefined( level.players ) )
    {
        foreach ( var_5 in level.players )
        {
            if ( isalive( var_5 ) )
                var_5 _meth_866F( 0.35, 0, 0 );

            var_5 _meth_806B( level._id_A4B5["intensity"], level._id_A4B5["falloff"], level._id_A4B5["scaleX"], level._id_A4B5["scaleY"], level._id_A4B5["squareAspectRatio"] );
            var_5 _meth_83C6( "mp_raid_dlc2" );
            var_5 _meth_8483( "mp_raid_dlc2" );
        }
    }
}

_id_6C93()
{
    _id_0505::_id_5325();
    var_0 = [ "mp_raids_husky_axis_win_ground_outro_Camera_01", "mp_raids_husky_axis_win_ground_outro_Camera_02", "mp_raids_husky_axis_win_ground_outro_Camera_03", "mp_raids_husky_axis_win_ground_outro_Camera_04" ];
    var_1 = [ ::_id_6C8E, ::_id_6C8F, ::_id_6C90, ::_id_6C91 ];
    level._id_6C86["axis"]._id_08F2 = "defenders";
    level._id_6C86["axis"]._id_8F53 = common_scripts\utility::_id_46B5( "anim_allies_intro", "targetname" );
    level._id_6C86["axis"]._id_8097 = 12.0;
    level._id_6C86["axis"]._id_1F03 = var_0;
    level._id_6C86["axis"]._id_1F05 = var_1;
    level._id_6C86["axis"]._id_92D5 = ::_id_6C94;
    level._id_6C86["axis"]._id_2381 = ::_id_6C92;
    level._id_6C86["axis"]._id_1F06 = "genericprop_x3";
    level._id_6C86["axis"]._id_1F08 = "j_prop_1";
}

_id_6C8E( var_0 )
{
    level._id_6465["velocityscaler"] = 0.35;
    level._id_6465["cameraRotationInfluence"] = 0;
    level._id_6465["cameraTranslationInfluence"] = 0;

    if ( isdefined( level.players ) )
    {
        foreach ( var_2 in level.players )
        {
            if ( isalive( var_2 ) )
                var_2 _meth_866F( 0.35, 0, 0 );
        }
    }

    level._id_A4B5["intensity"] = 0.5;
    level._id_A4B5["falloff"] = 1.2;
    level._id_A4B5["scaleX"] = 1;
    level._id_A4B5["scaleY"] = 1;
    level._id_A4B5["squareAspectRatio"] = 0;

    if ( isdefined( level.players ) )
    {
        foreach ( var_2 in level.players )
        {
            if ( isalive( var_2 ) )
                self _meth_806B( level._id_A4B5["intensity"], level._id_A4B5["falloff"], level._id_A4B5["scaleX"], level._id_A4B5["scaleY"], level._id_A4B5["squareAspectRatio"] );
        }
    }

    var_6 = [];
    self _meth_8483( "mp_raid_dlc2_axisoutro" );
    var_6 = _id_0505::_id_3187( var_6, 8, 250, 2.0, 4.0, 0.0 );
    thread _id_0505::_id_3188( var_0, var_6 );
    var_7 = _func_21F( "axis_outro_light", "targetname" );

    foreach ( var_9 in var_7 )
        var_9 _meth_83FA( "lightpart", "on" );

    var_11 = _func_21F( "allies_intro_light", "targetname" );

    foreach ( var_9 in var_11 )
        var_9 _meth_83FA( "lightpart", "off" );

    var_14 = _func_21F( "cinematics_off", "targetname" );

    foreach ( var_9 in var_14 )
        var_9 _meth_83FA( "lightpart", "off" );
}

_id_6C8F( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 1.5, 220, 2.0, 4.0, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    var_2 = _func_21F( "axis_outro_light2", "targetname" );

    foreach ( var_4 in var_2 )
        var_4 _meth_83FA( "lightpart", "on" );
}

_id_6C90( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 1, 250, 4.0, 8.0, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
}

_id_6C91( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 4, 150, 16.0, 32.0, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
}

_id_6C94()
{
    preoutrovignettecleanup();
    _id_0378::_id_8D74( "aud_axis_ground_victory_sfx" );
    var_0 = common_scripts\utility::_id_46B5( "anim_allies_intro", "targetname" );
    var_1 = var_0.origin;
    var_2 = var_0.angles;
    level.outrovignette_axis_ground = spawnstruct();
    var_3 = [];
    var_4 = [];
    var_5 = [ "mp_raids_husky_axis_win_ground_outro_ally_player_01", "mp_raids_husky_axis_win_ground_outro_ally_player_02", "mp_raids_husky_axis_win_ground_outro_ally_player_03", "mp_raids_husky_axis_win_ground_outro_ally_player_04", "mp_raids_husky_axis_win_ground_outro_ally_player_05", "mp_raids_husky_axis_win_ground_outro_ally_player_06" ];
    var_6 = _id_0502::_id_4627( game["attackers"] );

    if ( var_6.size > 0 )
    {
        foreach ( var_11, var_8 in var_6 )
        {
            var_9 = "stg44_mp";
            var_10 = spawn( "script_model", var_1 );
            var_10 _meth_84C7( var_8._id_267E, "allies" );
            var_10 animscripts\notetracks_common::_id_831D( var_5[var_11], var_1, var_2 );
            var_4[var_4.size] = var_10;
        }
    }
    else
    {
        var_10 = spawn( "script_model", var_1 );
        var_10 _meth_84C7( [ 1, 1, 1, 1, 1, 1 ], "allies" );
        var_10 animscripts\notetracks_common::_id_831D( "mp_raids_husky_axis_win_ground_outro_ally_player_01", var_1, var_2 );
        var_4[var_4.size] = var_10;
    }

    var_12 = [];
    var_13 = [ "mp_raids_husky_axis_win_ground_outro_axis_player_01", "mp_raids_husky_axis_win_ground_outro_axis_player_02", "mp_raids_husky_axis_win_ground_outro_axis_player_03", "mp_raids_husky_axis_win_ground_outro_axis_player_04", "mp_raids_husky_axis_win_ground_outro_axis_player_05", "mp_raids_husky_axis_win_ground_outro_axis_player_06", "mp_raids_husky_axis_win_ground_outro_axis_player_07", "mp_raids_husky_axis_win_ground_outro_axis_player_08", "mp_raids_husky_axis_win_ground_outro_axis_player_09", "mp_raids_husky_axis_win_ground_outro_axis_player_10", "mp_raids_husky_axis_win_ground_outro_axis_player_11" ];

    foreach ( var_11, var_15 in var_13 )
    {
        var_9 = "mp40_mp";
        var_10 = spawn( "script_model", var_1 );
        var_10 _meth_84C7( [ 2, 1, 2, 2, 2, 0 ], "axis" );
        var_16 = spawn( "weapon_" + var_9, ( 0, 0, 0 ), 1 );
        var_16 _meth_8055( var_10, "tag_weapon_right", ( 0, 0, 0 ), ( 0, 0, 0 ) );
        var_3[var_3.size] = var_16;
        var_10 animscripts\notetracks_common::_id_831D( var_15, var_1, var_2 );
        var_12[var_12.size] = var_10;
    }

    var_13 = [ "mp_raids_husky_axis_win_ground_outro_german_commander_01", "mp_raids_husky_axis_win_ground_outro_german_commander_02" ];

    foreach ( var_11, var_15 in var_13 )
    {
        var_9 = "p38_mp";
        var_10 = spawn( "script_model", var_1 );
        var_10 _meth_84C7( [ 4, 3, 3, 3, 0, 0 ], "axis" );

        if ( var_15 == "mp_raids_husky_axis_win_ground_outro_german_commander_02" )
        {
            var_16 = spawn( "weapon_" + var_9, ( 0, 0, 0 ), 1 );
            var_16 _meth_8055( var_10, "tag_weapon_right", ( 0, 0, 0 ), ( 0, 0, 0 ) );
            var_3[var_3.size] = var_16;
        }

        var_10 animscripts\notetracks_common::_id_831D( var_15, var_1, var_2 );
        var_12[var_12.size] = var_10;
    }

    level.outrovignette_axis_ground.axis_soldiers = var_12;
    level.outrovignette_axis_ground._id_A9E7 = var_3;
    level.outrovignette_axis_ground.ally_soldiers = var_4;
}

_id_6C92()
{
    var_0 = level.outrovignette_axis_ground.axis_soldiers;
    var_1 = level.outrovignette_axis_ground._id_A9E7;
    var_2 = level.outrovignette_axis_ground.ally_soldiers;
    common_scripts\utility::_id_0F71( var_0, ::delete );
    common_scripts\utility::_id_0F71( var_1, ::delete );
    common_scripts\utility::_id_0F71( var_2, ::delete );
    level._id_A4B5["intensity"] = 0.2;
    level._id_A4B5["falloff"] = 1.2;
    level._id_A4B5["scaleX"] = 1;
    level._id_A4B5["scaleY"] = 1;
    level._id_A4B5["squareAspectRatio"] = 0;
    level._id_6465["velocityscaler"] = 0.35;
    level._id_6465["cameraRotationInfluence"] = 0;
    level._id_6465["cameraTranslationInfluence"] = 0;

    if ( isdefined( level.players ) )
    {
        foreach ( var_4 in level.players )
        {
            if ( isalive( var_4 ) )
                var_4 _meth_866F( 0.35, 0, 0 );

            var_4 _meth_806B( level._id_A4B5["intensity"], level._id_A4B5["falloff"], level._id_A4B5["scaleX"], level._id_A4B5["scaleY"], level._id_A4B5["squareAspectRatio"] );
            var_4 _meth_83C6( "mp_raid_dlc2" );
            var_4 _meth_8483( "mp_raid_dlc2" );
        }
    }
}

outrovignette_axis_air_setup()
{
    _id_0505::_id_5325();
    var_0 = [];
    var_1 = [ "mp_raids_husky_axis_win_air_outro_camera01", "mp_raids_husky_axis_win_air_outro_camera02" ];
    var_2 = [ ::outrovignette_axis_air_cam01_func, ::outrovignette_axis_air_cam02_func ];
    level._id_6C86["axis"]._id_08F2 = "defenders";
    level._id_6C86["axis"]._id_8F53 = common_scripts\utility::_id_46B5( "anim_axis_air_outro", "targetname" );
    level._id_6C86["axis"]._id_73B4 = var_0;
    level._id_6C86["axis"]._id_8097 = 12.0;
    level._id_6C86["axis"]._id_1F03 = var_1;
    level._id_6C86["axis"]._id_1F05 = var_2;
    level._id_6C86["axis"]._id_92D5 = ::outrovignette_axis_air_start;
    level._id_6C86["axis"]._id_2381 = ::outrovignette_axis_air_cleanup;
    level._id_6C86["axis"]._id_1F06 = "genericprop_x3";
    level._id_6C86["axis"]._id_1F08 = "j_prop_1";
}

outrovignette_axis_air_cam01_func( var_0 )
{
    level._id_6465["velocityscaler"] = 2;
    level._id_6465["cameraRotationInfluence"] = 1;
    level._id_6465["cameraTranslationInfluence"] = 1;

    if ( isdefined( level.players ) )
    {
        foreach ( var_2 in level.players )
        {
            if ( isalive( var_2 ) )
                var_2 _meth_866F( 2, 1, 1 );
        }
    }

    level._id_A4B5["intensity"] = 0.7;
    level._id_A4B5["falloff"] = 1.2;
    level._id_A4B5["scaleX"] = 1;
    level._id_A4B5["scaleY"] = 1;
    level._id_A4B5["squareAspectRatio"] = 0;

    if ( isdefined( level.players ) )
    {
        foreach ( var_2 in level.players )
        {
            if ( isalive( var_2 ) )
                self _meth_806B( level._id_A4B5["intensity"], level._id_A4B5["falloff"], level._id_A4B5["scaleX"], level._id_A4B5["scaleY"], level._id_A4B5["squareAspectRatio"] );
        }
    }

    var_6 = [];
    var_6 = _id_0505::_id_3187( var_6, 0.5, 5000, 8.0, 16.0, 0.0 );
    thread _id_0505::_id_3188( var_0, var_6 );
    waitframe();
    self _meth_83C6( "mp_raid_dlc2_air_dark2" );
    self _meth_8483( "mp_raid_dlc2_air_cine" );
}

outrovignette_axis_air_cam02_func( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 0.5, 600, 4.0, 8.0, 0 );
    thread _id_0505::_id_3188( var_0, var_1 );
}

outrovignette_axis_air_start()
{
    preoutrovignettecleanup();
    _id_0378::_id_8D74( "aud_axis_air_victory_sfx" );
    level.outrovignette_axis_air = spawnstruct();
    var_0 = common_scripts\utility::_id_46B5( "anim_axis_air_outro", "targetname" );
    var_1 = var_0.origin;
    var_2 = var_0.angles;
    var_3 = [];
    var_4 = [ "mp_raids_husky_axis_win_air_outro_ally_plane01", "mp_raids_husky_axis_win_air_outro_ally_plane02" ];

    foreach ( var_6 in var_4 )
    {
        var_7 = spawn( "script_model", var_1 );
        var_7 setmodel( "usa_bomber_b17_hero_dest_dlc2" );
        var_7 animscripts\notetracks_common::_id_831D( var_6, var_1, var_2 );
        var_3[var_3.size] = var_7;
    }

    var_9 = [];
    var_10 = [ "mp_raids_husky_axis_win_air_outro_axis_plane01", "mp_raids_husky_axis_win_air_outro_axis_plane02" ];

    foreach ( var_12 in var_10 )
    {
        var_7 = spawn( "script_model", var_1 );
        var_7 setmodel( "ger_fighter_bf109_base_clean" );
        var_7 animscripts\notetracks_common::_id_831D( var_12, var_1, var_2 );
        var_9[var_9.size] = var_7;
    }

    level.outrovignette_axis_air.ally_planes = var_3;
    level.outrovignette_axis_air.axis_planes = var_9;
}

outrovignette_axis_air_cleanup()
{
    var_0 = level.outrovignette_axis_air.ally_planes;
    var_1 = level.outrovignette_axis_air.axis_planes;
    common_scripts\utility::_id_0F71( var_0, ::delete );
    common_scripts\utility::_id_0F71( var_1, ::delete );
    maps\mp\gametypes\_raid_bomber::stop_bomber_clouds();
    self _meth_83C6( "mp_raid_dlc2 " );
    self _meth_8483( "mp_raid_dlc2 " );
    level._id_A4B5["intensity"] = 0.2;
    level._id_A4B5["falloff"] = 1.2;
    level._id_A4B5["scaleX"] = 1;
    level._id_A4B5["scaleY"] = 1;
    level._id_A4B5["squareAspectRatio"] = 0;
    level._id_6465["velocityscaler"] = 0.35;
    level._id_6465["cameraRotationInfluence"] = 0;
    level._id_6465["cameraTranslationInfluence"] = 0;

    if ( isdefined( level.players ) )
    {
        foreach ( var_3 in level.players )
        {
            if ( isalive( var_3 ) )
                var_3 _meth_866F( 0.35, 0, 0 );

            var_3 _meth_806B( level._id_A4B5["intensity"], level._id_A4B5["falloff"], level._id_A4B5["scaleX"], level._id_A4B5["scaleY"], level._id_A4B5["squareAspectRatio"] );
            var_3 _meth_83C6( "mp_raid_dlc2" );
            var_3 _meth_8483( "mp_raid_dlc2" );
        }
    }
}

_id_7F7D()
{

}

_id_7FCF()
{
    _func_2E9( "A", "A", "A" );
    level waittill( "intelComplete" );
    level thread shiftspawnsobj2();
}

shiftspawnsobj2()
{
    wait 0.1;
    level endon( "objectiveComplete" );
    level thread _id_0502::_id_90A4( "B", "B" );
    maps\mp\gametypes\_hostmigration::_id_A6F5( 14.9 );
    level thread _id_0502::_id_90A4( "C", "C" );
}

_id_7F89()
{
    waittillframeend;
    maps\mp\_utility::gameflagwait( "prematch_done" );
    _id_04F4::_id_863D( "allies_A", "active", 5 );
    _id_04F4::_id_863D( "axis_A", "active", 5 );
    _id_04F4::_id_863D( "axis_B", "active", 5 );
    _id_04F4::_id_8BEF( [ "allies_A", "axis_A" ] );
    level waittill( "intelComplete" );
    _id_04F4::_id_863D( "axis_A", "inactive" );
    _id_04F4::_id_7D4E();
    _id_04F4::_id_8BEF( [ "allies_B", "axis_B" ] );
    level thread _id_04F4::_id_9C77( "allies_B", 20 );
}

_id_7FB5()
{

}

_id_7FDB()
{

}

_id_7FC0()
{
    waittillframeend;
    maps\mp\gametypes\_raid_bomber::bomber_reset_dvars();
    var_0 = runintelobjective();
    _id_0502::_id_7B35();
    var_0 = runradioobjective();
    _id_0502::_id_7B35();
    var_0 = runbomberobjective();
    _id_0502::_id_7B35();
    _id_0502::_id_7F9A();
}

runintelobjective()
{
    if ( !_func_371() )
        level.defendersrespawndelay = 4;

    level notify( "runObjectiveTankRefuel" );
    _func_032( "ui_raid_objective_index_allies", 0 );
    _func_032( "ui_raid_objective_index_axis", 3 );
    _id_04FF::_id_6972( "intel_collect" );
    maps\mp\_utility::gameflagwait( "prematch_done" );
    _id_0502::_id_86DE( _id_0501::_id_4647( "ctf_objectiveTime" ), 1 );
    _id_04FF::_id_6982( "intel_collect" );
    var_0 = 1;
    level notify( "intelComplete" );
    return var_0;
}

runradioobjective()
{
    if ( !_func_371() )
        level.defendersrespawndelay = 3;

    level notify( "runRadioObjective" );
    waitframe();
    _id_04FF::_id_6972( "radio_hardpoint" );
    _id_0502::_id_86DE( _id_0501::_id_4647( "capture_objectiveTime" ), 2 );
    _func_032( "ui_raid_objective_index_allies", 1 );
    _func_032( "ui_raid_objective_index_axis", 4 );
    level thread _id_0500::_id_1E85( game["defenders"], 15, "radio_hardpoint" );
    var_0 = _id_0502::_id_6514();
    var_0 thread _id_0502::_id_6517( "radio_hardpoint", _id_04FF::_id_6982, "radio_hardpoint" );
    var_1 = var_0 _id_0502::_id_6516();
    level notify( "runradioObjectiveComplete", var_1 );
    return var_1;
}

monitorbomberraidobjective( var_0 )
{
    level endon( "bomberObjectiveComplete" );

    for (;;)
    {
        level waittill( "fighter_downed", var_1 );
        var_2 = "invalid";

        if ( var_1 == game["attackers"] )
            var_2 = "defenders";
        else if ( var_1 == game["defenders"] )
            var_2 = "attackers";

        var_0 maps\mp\gametypes\_raid_objective_deathmatch::deathmatchobjectupdatescore( var_2, -1 );
    }
}

cleanupgroundentities()
{
    var_0 = common_scripts\utility::_id_44BE( "ground_light", "script_noteworthy" );

    foreach ( var_2 in var_0 )
        var_2 delete();

    for ( var_4 = 0; var_4 < 32; var_4++ )
        objective_delete( var_4 );
}

runbomberobjective()
{
    level.forcenokillcam = 1;
    setdvar( "fd_enable_fbw", 1 );
    level notify( "runBomberObjective" );
    bomberobjectivetransition();
    bomberobjectivetakeallweapons();
    _id_04FF::_id_79B3( "radio_hardpoint" );
    outrovignette_axis_air_setup();
    level.dlc2wardogfightactive = 1;
    level.fighters_downed = 0;
    level.alliedfightersdowned = 0;
    level.axisfightersdowned = 0;
    maps\mp\_utility::_id_2CED( 2, ::enable_scorestreaks );

    if ( getdvarint( "fighter_vs_fighter_mode" ) != 1 )
        thread fake_bomber_raid_ui();

    if ( getdvarint( "fighter_vs_fighter_mode" ) == 1 )
    {

    }

    foreach ( var_1 in level.players )
    {
        if ( var_1 maps\mp\_utility::_id_5727() )
            var_1 notify( "abort_killcam" );
    }

    _func_3BB();
    cleanupgroundentities();
    _func_3BF();
    waitframe();
    maps\mp\mp_raid_dlc2_fx::sunflare_flying();
    level thread onplayerconnectbomberobjective();
    var_3 = common_scripts\utility::_id_46B5( "fighter_deathmatch", "targetname" );
    var_4 = _func_18E( "mp_global_intermission", "classname" );
    var_4.angles = ( 0, 0, 0 );
    var_4.origin = ( -5000, 0, var_3.origin[2] );
    maps\mp\gametypes\_raid_bomber::run_bomber_objective( var_3.origin, "compass_map_mp_raid_dlc2_objective3" );

    if ( getdvarint( "fighter_vs_fighter_mode" ) != 1 )
    {
        _func_032( "ui_war_attacker_flipped", 1 );
        setdvar( "ui_war_last_obj_flipped", 1 );
    }

    _func_032( "ui_raid_objective_index_allies", 2 );
    _func_032( "ui_raid_objective_index_axis", 5 );
    thread monitorbomberraidobjective( var_3 );
    _id_04FF::_id_6972( "fighter_deathmatch" );
    _id_0502::_id_86DE( _id_0501::_id_4647( "deathmatch_objectiveTime" ), 3 );
    level.forcenokillcam = undefined;

    if ( !_func_371() )
    {
        level.defendersrespawndelay = 4;
        level.attackersrespawndelay = 4;
    }
    else
    {
        level.defendersrespawndelay = _id_0501::_id_4647( "deathmatch_respawnDelay" );
        level.attackersrespawndelay = _id_0501::_id_4647( "deathmatch_respawnDelay" );
    }

    _id_04FF::_id_6982( "fighter_deathmatch" );
    level notify( "bomberObjectiveComplete" );
    maps\mp\gametypes\_raid_bomber::end_bomber_objective();
    disable_scorestreaks();
    return var_3.objectivesuccess;
}

onplayerconnectbomberobjective()
{
    level endon( "game_ended" );
    level endon( "bomberObjectiveComplete" );

    for (;;)
    {
        level waittill( "connected", var_0 );
        maps\mp\mp_raid_dlc2_fx::start_sunflare_flying_exploder_for_player( var_0 );
    }
}

enable_scorestreaks()
{
    setdvar( "raid_allow_scorestreaks", 1 );
    level._id_5A6F = 1;
}

disable_scorestreaks()
{
    setdvar( "raid_allow_scorestreaks", 0 );
    level._id_5A6F = 0;
}

fake_bomber_raid_ui()
{
    level endon( "game_ended" );
    var_0 = level.num_bombers;
    level.tempbomberui = newhudelem();
    level.tempbomberui.x = -20;
    level.tempbomberui.y = 120;
    level.tempbomberui.fontscale = 1.5;
    level.tempbomberui.alignx = "left";
    level.tempbomberui.aligny = "top";
    level.tempbomberui._id_00C6 = "left";
    level.tempbomberui._id_01CA = "top";
    level.tempbomberui.sort = 1;
    level.tempbomberui settext( common_scripts\utility::_id_9AAD( level.num_bombers ) + " of 6" );

    for (;;)
    {
        if ( level.num_bombers != var_0 )
            level.tempbomberui settext( common_scripts\utility::_id_9AAD( level.num_bombers ) + " of 6" );

        level waittill( "bomber_destroyed" );
    }
}

fake_dogfight_raid_ui( var_0 )
{
    level endon( "game_ended" );
    var_1 = 30;
    level.tempbomberui = newhudelem();
    level.tempbomberui.x = -20;
    level.tempbomberui.y = 140;
    level.tempbomberui.fontscale = 1.5;
    level.tempbomberui.alignx = "left";
    level.tempbomberui.aligny = "top";
    level.tempbomberui._id_00C6 = "left";
    level.tempbomberui._id_01CA = "top";
    level.tempbomberui.sort = 1;
    level.tempbomberui settext( common_scripts\utility::_id_9AAD( 20 - level.fighters_downed ) + " of 20 Axis fighters left" );

    for (;;)
    {
        level waittill( "fighter_downed" );
        level.tempbomberui settext( common_scripts\utility::_id_9AAD( 20 - level.fighters_downed ) + " of 20 Axis fighters left" );
    }
}

bomberobjectivetransition()
{
    _id_04FF::_id_79B2( "radio_hardpoint" );
    level notify( "stop_overtime" );
    _func_032( "ui_war_overtime_starttime", 0 );
    _func_032( "ui_war_overtime_endtime", 0 );
    _func_032( "ui_war_overtime_maxed", 0 );
    maps\mp\gametypes\_hostmigration::_id_A6F5( 6 );
    var_0 = newhudelem();
    var_0.x = 0;
    var_0.y = 0;
    var_0._id_00C6 = "fullscreen";
    var_0._id_01CA = "fullscreen";
    var_0 setshader( "black", 640, 480 );
    var_0.alpha = 0;

    if ( isdefined( level._id_75CC ) )
        level._id_75CC.alpha = 0;

    waitframe();
    var_0 fadeovertime( 2 );
    var_0.alpha = 1;
    thread bomberhidehud();
    maps\mp\gametypes\_hostmigration::_id_A6F5( 3 );
    thread bomberfadeup( var_0 );
}

bomberfadeup( var_0 )
{
    maps\mp\gametypes\_hostmigration::_id_A6F5( 2 );
    var_0 fadeovertime( 3 );
    var_0.alpha = 0;
}

bomberhidehud()
{
    maps\mp\gametypes\_hostmigration::_id_A6F5( 1 );

    foreach ( var_1 in level.players )
    {
        var_1 _meth_82FF( "ui_hide_hud", 1 );
        var_1 _meth_8322();
        var_1 maps\mp\_utility::freezecontrolswrapper( 1 );
        var_1 setclientdvar( "ui_force_dont_draw_fighter_names", 1 );
        var_1 setclientdvar( "cg_drawVehicleCrosshair", 0 );
    }
}

bomberobjectivetakeallweapons()
{
    var_0 = 0;
    var_1 = level.players;

    foreach ( var_3 in var_1 )
    {
        if ( isdefined( var_3.team ) && var_3.team == "allies" )
        {
            if ( game["switchedsides"] )
                var_4 = maps\mp\_utility::_id_452A( "raid_flak" );
            else
                var_4 = maps\mp\_utility::_id_452A( "raid_fighters" );
        }
        else if ( game["switchedsides"] )
            var_4 = maps\mp\_utility::_id_452A( "raid_fighters" );
        else
            var_4 = maps\mp\_utility::_id_452A( "raid_flak" );

        var_3 maps\mp\gametypes\_class::_id_86B9( var_4, 0, 0, 0 );
        var_3 _id_051E::_id_A129();
        var_3 _id_051E::_id_2400( 1 );
    }
}

preoutrovignettecleanup()
{
    if ( isdefined( level.old_mapcenter_bomber ) )
    {
        foreach ( var_1 in level.players )
        {
            var_2 = var_1 _meth_85E2();

            if ( isdefined( var_2 ) )
            {
                var_1 _meth_80F4();
                maps\mp\gametypes\_raid_bomber::delete_plane( var_2 );
            }
        }

        maps\mp\gametypes\_raid_bomber::cleanup_all_turrets();
        maps\mp\gametypes\_raid_bomber::update_map_center( level.old_mapcenter_bomber );
    }
}

setup_window_open_close( var_0, var_1, var_2 )
{
    var_3 = _func_18E( var_0, "script_noteworthy" );
    var_4 = _func_18E( var_3.target, "targetname" );
    var_5 = _func_18E( var_0 + "_clip_left", "script_noteworthy" );
    var_6 = _func_18E( var_0 + "_clip_right", "script_noteworthy" );
    var_7 = _func_18E( var_0 + "_mantle", "script_noteworthy" );
    var_8 = var_5.origin - var_4 gettagorigin( "window_L" );
    var_9 = var_5.angles - var_4 _meth_8181( "window_L" );
    var_10 = var_6.origin - var_4 gettagorigin( "window_R" );
    var_11 = var_6.angles - var_4 _meth_8181( "window_R" );
    var_5 _meth_8055( var_4, "window_L", var_8, var_9 );
    var_6 _meth_8055( var_4, "window_R", var_10, var_11 );
    _id_0502::_id_1D39( var_4 );
    var_4 _id_0502::_id_1D3A( var_4.origin, 1 );
    level thread window_open_logic( var_3, var_4, var_1, var_2, var_7 );
}

window_open_logic( var_0, var_1, var_2, var_3, var_4 )
{
    level endon( "game_ended" );
    level endon( "runBomberObjective" );
    var_4 _meth_805C();
    var_0 _meth_80CE( &"RAIDS_HUSKY_OPEN_WINDOW" );
    var_0 waittill( "trigger" );
    var_1 _id_0502::_id_1D3B( 0 );
    var_0 _meth_805C();
    var_1 _meth_8278( var_2 );
    wait 1;
    var_0 _meth_805B();
    window_close_logic( var_0, var_1, var_2, var_3, var_4 );
}

window_close_logic( var_0, var_1, var_2, var_3, var_4 )
{
    level endon( "game_ended" );
    level endon( "runBomberObjective" );
    var_4 _meth_805B();
    var_0 _meth_80CE( &"RAIDS_HUSKY_CLOSE_WINDOW" );
    var_0 waittill( "trigger" );
    var_1 _id_0502::_id_1D3B( 1 );
    var_0 _meth_805C();
    var_1 _meth_8278( var_3 );
    wait 1;
    var_0 _meth_805B();
    window_open_logic( var_0, var_1, var_2, var_3, var_4 );
}
