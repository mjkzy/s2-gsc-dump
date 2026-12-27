// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    maps\mp\mp_raid_dlc3_precache::main();
    maps\createart\mp_raid_dlc3_art::main();
    maps\createart\mp_raid_dlc3_fog_hdr::main();
    maps\mp\mp_raid_dlc3_fx::main();
    _id_02F2::_id_524C();
    _id_0483::main();
    maps\mp\mp_raid_dlc3_lighting::main();
    maps\mp\mp_raid_dlc3_aud::main();
    _id_0472::_id_8A2F( "compass_map_mp_raid_dlc3" );
    _id_0490::init();
    game["attackers"] = "allies";
    game["defenders"] = "axis";
    level._id_6C5F = "mp_raid_dlc3_osp";
    level._id_6C5E = "mp_raid_dlc3_osp";
    level._id_3445 = "mp_raid_dlc3_drone";
    level._id_343A = "mp_raid_dlc3_drone";
    level._id_A853 = "mp_raid_dlc3_warbird";
    level._id_A852 = "mp_raid_dlc3_warbird";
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
    level._id_75EE = 7.0;

    if ( !isdefined( level._id_A3FB ) )
        level._id_A3FB = [];

    _id_04FA::_id_52FD( 4 );
    level._id_696E = [ "secure_supplies", "bomb_plant", "bomb_01", "bomb_02", "bomb_03", "bomb_04", "capture_flags", "end" ];
    level._id_696F = [ "secure_supplies", "bomb_plant", "capture_flags", "end" ];
    var_0 = _id_0501::_id_4647( "bomb_timer" );
    _id_04FF::_id_86DA( "bomb_01", "onMultiBombExplodeFunc", ::onbombexplode );
    _id_04FF::_id_86DA( "bomb_02", "onMultiBombExplodeFunc", ::onbombexplode );
    _id_04FF::_id_86DA( "bomb_03", "onMultiBombExplodeFunc", ::onbombexplode );
    _id_04FF::_id_86DA( "bomb_04", "onMultiBombExplodeFunc", ::onbombexplode );
    _id_04FF::_id_86DA( "capture_flags", "flagsCapFunc", ::onflagcap );
    _id_04FF::_id_86DA( "bomb_01", "bomb_timer", 35 );
    _id_04FF::_id_86DA( "bomb_02", "bomb_timer", 35 );
    _id_04FF::_id_86DA( "bomb_03", "bomb_timer", 35 );
    _id_04FF::_id_86DA( "bomb_04", "bomb_timer", 35 );
    level.custom_earthquake_scale = 0.25;
    level.custom_earthquake_duration = 1;
    level.custom_earthquake_delay = 1;
    runvignettes();
    thread maps\mp\mp_raid_dlc3_vo::_id_5366();
    thread maps\mp\mp_raid_dlc3_vo::_id_7FDF();
    thread _id_7FC4();
    thread armoredtrainsetup();
    thread _id_7FC0();
    thread _id_7F89();
    thread _id_7FCF();
    thread _id_7F7D();
    thread _id_7FB5();
    thread _id_7FDB();
    thread initbunkerturrets();
    thread onplayerconnecttunisia();
    thread run_sandstorm();
    thread run_palmtree_anims();
    thread performance_stuff();
    thread replacebadturrets();
}

replacebadturrets()
{
    var_0 = ( 5569, 6054.5, 424.3 );
    var_1 = ( 5754, 6593.5, 423.3 );
    var_2 = 4096;
    var_3 = "turret_mg42_raid_stand_mp";
    var_4 = _func_024();

    foreach ( var_6 in var_4 )
    {
        if ( var_6._id_01D1 == var_3 )
        {
            var_7 = distancesquared( var_0, var_6.origin );
            var_8 = distancesquared( var_1, var_6.origin );

            if ( var_7 <= var_2 || var_8 <= var_2 )
                var_6 delete();
        }
    }
}

onplayerconnecttunisia()
{
    level endon( "game_ended" );

    for (;;)
    {
        level waittill( "connected", var_0 );
        var_0 thread sandstormwatchplayerspawn();
    }
}

_id_7FC4()
{

}

runvignettes()
{
    thread introvignette_spawn_setup();
    _id_54D6();
    _id_54DE();
    _id_6C8C();
    _id_6C93();
    thread _id_7FB4();
}

introvignette_spawn_setup()
{
    level endon( "game_ended" );

    for (;;)
    {
        level waittill( "connected", var_0 );
        var_0 thread introvignette_onplayerspawned();
    }
}

introvignette_onplayerspawned()
{
    self endon( "disconnect" );
    level endon( "game_ended" );
    level endon( "runBomberObjective" );
    level endon( "finished_intro_vignette_allies" );

    for (;;)
    {
        self waittill( "spawned_player" );

        if ( isdefined( level._id_54D0["allies"] ) && isdefined( level._id_54D0["allies"].plane_array ) )
        {
            var_0 = _id_0502::_id_4627( game["attackers"] );
            var_1 = common_scripts\utility::_id_0F79( var_0, self );

            if ( level._id_54D0["allies"].plane_array.size > 0 )
            {
                foreach ( var_3 in level._id_54D0["allies"].plane_array )
                {
                    if ( isdefined( var_3 ) )
                    {
                        if ( var_1 )
                        {
                            var_3 _meth_8005( self );
                            continue;
                        }

                        var_3 _meth_8006( self );
                    }
                }
            }
        }
    }
}

_id_54D6()
{
    _id_0505::_id_5310();
    var_0 = [ "mp_raids_tunisia_allies_intro_player_01", "mp_raids_tunisia_allies_intro_player_02", "mp_raids_tunisia_allies_intro_player_03", "mp_raids_tunisia_allies_intro_player_04", "mp_raids_tunisia_allies_intro_player_05", "mp_raids_tunisia_allies_intro_player_06" ];
    var_1 = [ "mp_raids_tunisia_allies_intro_camera_01", "mp_raids_tunisia_allies_intro_camera_02", "mp_raids_tunisia_allies_intro_camera_03", "mp_raids_tunisia_allies_intro_camera_04", "mp_raids_tunisia_allies_intro_camera_06" ];
    var_2 = [ ::_id_0BF8, ::_id_0BF9, ::_id_0BFA, ::_id_0BFB, ::_id_0BFD ];
    level._id_54D0["allies"]._id_08F2 = "attackers";
    level._id_54D0["allies"]._id_8F53 = common_scripts\utility::_id_46B5( "anim_allies_start", "targetname" );
    level._id_54D0["allies"]._id_73B4 = var_0;
    level._id_54D0["allies"]._id_8097 = 25.0;
    level._id_54D0["allies"]._id_1F03 = var_1;
    level._id_54D0["allies"]._id_1F05 = var_2;
    level._id_54D0["allies"]._id_92D5 = ::_id_54D7;
    level._id_54D0["allies"]._id_2381 = ::_id_54D3;
    level._id_54D0["allies"].forceavatarsweaponless = 1;
    level._id_54D0["allies"].bot_costume = [ 3, 3, 3, 3, 3, 3 ];
    level._id_54D0["allies"].showfullteam = 1;
    level._id_54D0["allies"]._id_73E6 = ::_id_54D4;
    level._id_54D0["allies"]._id_6F27 = 1;
    level._id_54D0["allies"]._id_1F06 = "genericprop_x3";
    level._id_54D0["allies"]._id_1F08 = "j_prop_1";
    level._id_54D0["allies"].forceavatarsweaponless = 1;
    setdvar( "5800", "6" );
    setdvar( "1512", "1" );
}

#using_animtree("raids");

_id_0BF8( var_0 )
{
    var_1 = _id_0502::_id_4627( game["attackers"] );

    if ( isdefined( var_1 ) )
    {
        foreach ( var_3 in var_1 )
        {
            if ( isalive( var_3 ) )
                var_3 _meth_866F( 2, 1, 1 );
        }
    }

    level._id_A4B5["intensity"] = 0.7;
    level._id_A4B5["falloff"] = 1.2;
    level._id_A4B5["scaleX"] = 1;
    level._id_A4B5["scaleY"] = 1;
    level._id_A4B5["squareAspectRatio"] = 0;

    if ( isdefined( var_1 ) && isdefined( level._id_A4B5 ) )
    {
        foreach ( var_3 in var_1 )
        {
            if ( isalive( var_3 ) )
            {
                var_3 _meth_806B( level._id_A4B5["intensity"], level._id_A4B5["falloff"], level._id_A4B5["scaleX"], level._id_A4B5["scaleY"], level._id_A4B5["squareAspectRatio"] );
                var_3 set_no_sand_visionset_lightset();
            }
        }
    }

    var_7 = [];
    var_7 = _id_0505::_id_3187( var_7, 0.5, 1000, 8.0, 16.0, 0.0 );
    var_7 = _id_0505::_id_3187( var_7, 0.5, 2000, 8.0, 16.0, 3.0 );
    thread _id_0505::_id_3188( var_0, var_7 );
    var_8 = %mp_raids_tunisia_allies_intro_camera_01;
    thread _id_0505::fovnotetracksaddtolistall( var_8, var_0 );
    self _meth_8483( "mp_raid_dlc3_allies_air" );
    thread groundlights_off();
}

groundlights_off()
{
    var_0 = _func_21F( "ground_lights_switch", "targetname" );

    foreach ( var_2 in var_0 )
        var_2 _meth_83FA( "lightpart", "off" );

    var_4 = _func_21F( "ground_lights_switch2", "targetname" );

    foreach ( var_2 in var_4 )
        var_2 _meth_83FA( "lightpart", "off" );

    var_7 = _func_21F( "ground_lights_switch3", "targetname" );

    foreach ( var_2 in var_7 )
        var_2 _meth_83FA( "lightpart", "off" );
}

_id_0BF9( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 0.5, 1000, 8.0, 16.0, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    var_2 = _func_21F( "plane_lights", "targetname" );

    foreach ( var_4 in var_2 )
        var_4 _meth_83FA( "lightpart", "on" );

    var_6 = %mp_raids_tunisia_allies_intro_camera_02;
    thread _id_0505::fovnotetracksaddtolistall( var_6, var_0 );
}

_id_0BFA( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 3, 180, 8.0, 16.0, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    self _meth_83C6( "mp_raid_dlc3_plane" );
    var_2 = %mp_raids_tunisia_allies_intro_camera_03;
    thread _id_0505::fovnotetracksaddtolistall( var_2, var_0 );
    self _meth_8483( "mp_raid_dlc3_allies_air_int" );
}

_id_0BFB( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 1, 80, 8.0, 16.0, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    var_2 = %mp_raids_tunisia_allies_intro_camera_04;
    thread _id_0505::fovnotetracksaddtolistall( var_2, var_0 );
}

_id_0BFC( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 5, 5000, 8.0, 16.0, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    self _meth_83C6( "mp_raid_dlc3" );
    self _meth_8483( "mp_raid_dlc3_allies_air" );
}

_id_0BFD( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 5, 5000, 8.0, 16.0, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    self _meth_83C6( "mp_raid_dlc3" );
    self _meth_8483( "mp_raid_dlc3_allies_air" );
    var_2 = _func_21F( "plane_lights", "targetname" );

    foreach ( var_4 in var_2 )
        var_4 _meth_83FA( "lightpart", "off" );

    var_6 = %mp_raids_tunisia_allies_intro_camera_06;
    thread _id_0505::fovnotetracksaddtolistall( var_6, var_0 );
}

vignetteparatroopers( var_0, var_1, var_2, var_3, var_4 )
{
    if ( 1 && var_0 == var_1 )
        delete_vignette_weapons( var_0 );

    var_5 = var_0;
    var_6 = level._id_54D0[var_5]._id_8F53.origin;
    var_7 = level._id_54D0[var_5]._id_8F53.angles;
    var_8 = spawn( "script_model", var_6 );
    var_8.angles = var_7;
    var_8 setmodel( "genericattacher32" );
    var_8 animscripts\notetracks_common::_id_831D( var_2, var_6, var_7 );
    var_8 _meth_84CA( 1 );

    if ( isdefined( var_4 ) )
        level waittill( var_4 );
    else
        waitframe();

    var_9 = var_8.origin;
    var_10 = [];

    for ( var_11 = 1; var_11 <= 32; var_11++ )
    {
        var_12 = "TAG_ATTACH" + var_11;
        var_10[var_11] = var_8 gettagorigin( var_12 );
    }

    var_8 delete();
    var_13 = [];
    var_14 = [];

    for ( var_11 = 0; var_11 < 32; var_11++ )
    {
        var_15 = var_10[var_11 + 1];

        if ( var_9 == var_15 )
            continue;

        var_16 = undefined;
        var_17 = 1;

        if ( var_11 < 6 )
        {
            if ( var_5 == var_1 )
            {
                if ( isdefined( level._id_54D0[var_5]._id_8CA7 ) && isdefined( level._id_54D0[var_5]._id_8CA7[var_11] ) && isdefined( level._id_54D0[var_5]._id_8CA7[var_11]._id_13B3 ) )
                {
                    var_16 = level._id_54D0[var_5]._id_8CA7[var_11]._id_13B3;
                    var_16 _meth_8277();

                    if ( isdefined( level._id_54D0[var_1]._id_8CA7[var_11].player ) )
                        var_16 _meth_8384( level._id_54D0[var_1]._id_8CA7[var_11].player );

                    var_17 = 0;
                }
            }
            else if ( isdefined( level._id_54D0[var_1]._id_8CA7 ) && isdefined( level._id_54D0[var_1]._id_8CA7[var_11] ) && isdefined( level._id_54D0[var_1]._id_8CA7[var_11].player ) )
            {
                var_18 = level._id_54D0[var_1]._id_8CA7[var_11].player;
                var_16 = spawn( "script_model", var_15 );
                var_19 = var_18.team;

                if ( common_scripts\utility::_id_562E( level._id_9565 ) && game["switchedsides"] )
                    var_19 = maps\mp\_utility::getotherteam( var_18.team );

                var_16 _meth_84C7( var_18._id_267E, var_19 );
                var_17 = 0;
                var_16 _meth_8384( var_18 );
                var_13[var_13.size] = var_16;
            }
        }

        if ( var_17 )
        {
            var_16 = spawn( "script_model", var_15 );
            var_20 = level._id_54D0[var_1].basecostume;

            if ( !isdefined( var_20 ) )
                var_20 = [ 1, 1, 1, 1, 1, 1 ];

            var_16 _meth_84C7( var_20, var_1 );
            var_13[var_13.size] = var_16;
        }

        if ( isdefined( var_16 ) )
        {
            var_21 = 1;
            var_16.team = var_1;
            var_16.origin = var_15;
            var_16.angles = ( 0, _func_0A5( -45, 45 ), 0 );
            var_16.no_fx = 1;
            var_22 = bullettrace( var_16.origin, var_16.origin - ( 0, 0, 3000 ), 0, undefined, 0 );
            var_23 = var_22["position"];
            var_16.parachute_idle_starttime = _func_0A3( level.paratrooper_chute_loop_anim_duration[var_21] * 0.8 );
            var_16 thread _id_0523::do_paratrooper_drop( var_21, var_23[2], var_3, 1 );
            var_14[var_14.size] = var_16._id_6E4F;
            var_24 = var_5;

            if ( game["switchedsides"] )
                var_24 = maps\mp\_utility::getotherteam( var_5 );

            var_16 _id_0502::_id_8C21( var_24 );
            var_16._id_6E4F thread _id_0502::_id_8C21( var_24 );
        }
    }

    level._id_54D0[var_0].nonavatar_paratroopers_array = var_13;
    level._id_54D0[var_0].parachute_models = var_14;
}

vignetteparatrooperscleanup( var_0 )
{
    if ( isdefined( level._id_54D0[var_0].nonavatar_paratroopers_array ) )
    {
        foreach ( var_2 in level._id_54D0[var_0].nonavatar_paratroopers_array )
        {
            if ( isdefined( var_2 ) )
                var_2 delete();
        }

        foreach ( var_5 in level._id_54D0[var_0].parachute_models )
        {
            if ( isdefined( var_5 ) )
                var_5 delete();
        }
    }
}

play_animations_back_to_back( var_0, var_1, var_2, var_3 )
{
    animscripts\notetracks_common::_id_831D( var_0, var_2, var_3, "plane_part_a" );
    self waittillmatch( "plane_part_a", "end" );
    animscripts\notetracks_common::_id_831D( var_1, var_2, var_3 );
}

_id_54D7()
{
    _func_213( 27 );
    var_0 = common_scripts\utility::_id_46B5( "anim_allies_start", "targetname" );
    var_1 = var_0.origin;
    var_2 = var_0.angles;
    _id_0378::_id_8D74( "aud_intro_start_sfx" );
    var_3 = [ "mp_raids_tunisia_allies_intro_plane_01_2", "mp_raids_tunisia_allies_intro_plane_02_2", "mp_raids_tunisia_allies_intro_plane_03_2", "mp_raids_tunisia_allies_intro_plane_04", "mp_raids_tunisia_allies_intro_plane_05" ];
    var_4 = [ "mp_raids_tunisia_allies_intro_plane_01", "mp_raids_tunisia_allies_intro_plane_02", "mp_raids_tunisia_allies_intro_plane_03", undefined, undefined ];
    var_5 = [];
    var_6 = "usa_bomber_skytrain_01";

    foreach ( var_15, var_8 in var_3 )
    {
        var_9 = spawn( "script_model", var_1 );
        var_9 setmodel( var_6 );
        var_10 = _id_0502::_id_4627( game["defenders"], 1 );

        foreach ( var_12 in var_10 )
            var_9 _meth_8006( var_12 );

        var_5[var_5.size] = var_9;
        var_14 = var_4[var_15];

        if ( isdefined( var_14 ) )
        {
            var_9 thread play_animations_back_to_back( var_8, var_14, var_1, var_2 );
            continue;
        }

        var_9 animscripts\notetracks_common::_id_831D( var_8, var_1, var_2 );
    }

    var_16 = spawn( "script_model", var_1 );
    var_16 _meth_84C7( [ 1, 1, 1, 1, 1, 1 ], "allies" );
    var_16 animscripts\notetracks_common::_id_831D( "mp_raids_tunisia_allies_intro_npc", var_1, var_2 );
    level._id_54D0["allies"].soldier = var_16;
    level._id_54D0["allies"].plane_array = var_5;
    var_17 = [ "mp_raids_tunisia_allies_intro_static_line_01", "mp_raids_tunisia_allies_intro_static_line_02", "mp_raids_tunisia_allies_intro_static_line_03", "mp_raids_tunisia_allies_intro_static_line_04", "mp_raids_tunisia_allies_intro_static_line_05", "mp_raids_tunisia_allies_intro_static_line_06" ];
    var_18 = "gen_human_parachute_static_line_01";
    var_19 = [];

    foreach ( var_21 in var_17 )
    {
        var_22 = spawn( "script_model", var_1 );
        var_22 setmodel( var_18 );
        var_19[var_19.size] = var_22;
        var_22 animscripts\notetracks_common::_id_831D( var_21, var_1, var_2 );
    }

    for (;;)
    {
        if ( !isdefined( level._id_54D0["allies"]._id_1F02 ) || level._id_54D0["allies"]._id_1F02.camriganim == "mp_raids_tunisia_allies_intro_camera_04" )
            break;

        waitframe();
    }

    thread vignetteparatroopers( "allies", "allies", "mp_raids_tunisia_allies_intro_paratroopers", -7.5, "allies_vignette_paratroopers" );
    level._id_54D0["allies"]._id_1F02 waittillmatch( "camRig", "end" );
    level notify( "allies_vignette_paratroopers" );
    level._id_54D0["allies"].soldier delete();
    level._id_54D0["allies"].plane_array = common_scripts\utility::_id_0FA0( level._id_54D0["allies"].plane_array );
    common_scripts\utility::_id_0F71( level._id_54D0["allies"].plane_array, ::delete );
    level._id_54D0["allies"].soldier = undefined;
    level._id_54D0["allies"].plane_array = undefined;
    level._id_54D0["allies"].static_line_array = var_19;
}

_id_54D4( var_0 )
{
    _id_0378::_id_8D74( "aud_intro_allies_mixing" );
}

_id_54D3()
{
    if ( isdefined( level._id_54D0["allies"].soldier ) )
        level._id_54D0["allies"].soldier delete();

    if ( isdefined( level._id_54D0["allies"].plane_array ) )
        common_scripts\utility::_id_0F71( level._id_54D0["allies"].plane_array, ::delete );

    if ( isdefined( level._id_54D0["allies"].static_line_array ) )
        common_scripts\utility::_id_0F71( level._id_54D0["allies"].static_line_array, ::delete );

    vignetteparatrooperscleanup( "allies" );
    var_0 = _id_0502::_id_4627( game["attackers"] );
    level._id_A4B5["intensity"] = 0.2;
    level._id_A4B5["falloff"] = 1.2;
    level._id_A4B5["scaleX"] = 1;
    level._id_A4B5["scaleY"] = 1;
    level._id_A4B5["squareAspectRatio"] = 0;
    level._id_A4B5["lerpDuration"] = 0.1;

    if ( isdefined( var_0 ) )
    {
        foreach ( var_2 in var_0 )
        {
            if ( isalive( var_2 ) )
            {
                var_2 _meth_806B( level._id_A4B5["intensity"], level._id_A4B5["falloff"], level._id_A4B5["scaleX"], level._id_A4B5["scaleY"], level._id_A4B5["squareAspectRatio"] );
                var_2 _meth_866F( 0.35, 0, 0 );
                var_2 set_no_sand_visionset_lightset();
                var_2 _meth_83C6( "mp_raid_dlc3" );
                var_2 _meth_8483( "mp_raid_dlc3" );
            }
        }
    }

    var_4 = _func_21F( "ground_lights_switch", "targetname" );

    foreach ( var_6 in var_4 )
        var_6 _meth_83FA( "lightpart", "on" );

    var_8 = _func_21F( "ground_lights_switch2", "targetname" );

    foreach ( var_6 in var_8 )
        var_6 _meth_83FA( "lightpart", "on" );

    var_11 = _func_21F( "ground_lights_switch3", "targetname" );

    foreach ( var_6 in var_11 )
        var_6 _meth_83FA( "lightpart", "on" );

    setdvar( "5800", "0" );
    setdvar( "1512", "0" );
}

_id_54DE()
{
    _id_0505::_id_5310();
    var_0 = [ "mp_tunisia_axis_intro_player_01", "mp_tunisia_axis_intro_player_02", "mp_tunisia_axis_intro_player_03", "mp_tunisia_axis_intro_player_04", "mp_tunisia_axis_intro_player_05", "mp_tunisia_axis_intro_player_06" ];
    var_1 = [ "mp_tunisia_axis_intro_cam_01", "mp_tunisia_axis_intro_cam_02", "mp_tunisia_axis_intro_cam_03", "mp_tunisia_axis_intro_cam_04", "mp_tunisia_axis_intro_cam_05" ];
    var_2 = [ ::_id_147F, ::_id_1480, ::_id_1481, ::_id_1482, ::_id_1483, ::axisintrocam06func ];
    level._id_54D0["axis"]._id_08F2 = "defenders";
    level._id_54D0["axis"]._id_8F53 = common_scripts\utility::_id_46B5( "anim_loc_axis_intro", "targetname" );
    level._id_54D0["axis"]._id_73B4 = var_0;
    level._id_54D0["axis"]._id_8097 = 14.0;
    level._id_54D0["axis"]._id_1F03 = var_1;
    level._id_54D0["axis"]._id_1F05 = var_2;
    level._id_54D0["axis"].showfullteam = 1;
    level._id_54D0["axis"].bot_costume = [ 34, 34, 34, 34, 34, 34 ];
    level._id_54D0["axis"]._id_92D5 = ::_id_54E1;
    level._id_54D0["axis"]._id_73E6 = ::_id_54DC;
    level._id_54D0["axis"]._id_2381 = ::_id_54D9;
    level._id_54D0["axis"]._id_13B7 = ::_id_54D8;
    setdvar( "5800", "6" );
    setdvar( "1512", "1" );
}

_id_54E1()
{
    thread axisintropropsanimate();

    for (;;)
    {
        if ( !isdefined( level._id_54D0["axis"]._id_1F02 ) || level._id_54D0["axis"]._id_1F02.camriganim == "mp_tunisia_axis_intro_cam_03" )
            break;

        waitframe();
    }

    thread vignetteparatroopers( "axis", "allies", "mp_tunisia_axis_intro_parachutes", -7.5, "axis_vignette_paratroopers" );
    level._id_54D0["axis"]._id_1F02 waittillmatch( "camRig", "end" );
    level notify( "axis_vignette_paratroopers" );
}

_id_54DC( var_0 )
{
    _id_0378::_id_8D74( "aud_intro_axis_mixing" );
}

_id_147F( var_0 )
{
    var_1 = _id_0502::_id_4627( game["defenders"] );

    if ( isdefined( var_1 ) )
    {
        foreach ( var_3 in level.players )
        {
            if ( isalive( var_3 ) )
                var_3 _meth_866F( 2, 1, 1 );
        }
    }

    level._id_A4B5["intensity"] = 0.7;
    level._id_A4B5["falloff"] = 1.2;
    level._id_A4B5["scaleX"] = 1;
    level._id_A4B5["scaleY"] = 1;
    level._id_A4B5["squareAspectRatio"] = 0;

    if ( isdefined( var_1 ) )
    {
        foreach ( var_3 in var_1 )
        {
            if ( isalive( var_3 ) )
                var_3 set_no_sand_visionset_lightset();
        }
    }

    var_7 = [];
    var_7 = _id_0505::_id_3187( var_7, 0.25, 1000, 8.0, 16.0, 0.0 );
    thread _id_0505::_id_3188( var_0, var_7 );
    var_8 = %mp_tunisia_axis_intro_cam_01;
    thread _id_0505::fovnotetracksaddtolistall( var_8, var_0 );
}

_id_1480( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 3, 200, 8.0, 16.0, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    var_2 = %mp_tunisia_axis_intro_cam_02;
    thread _id_0505::fovnotetracksaddtolistall( var_2, var_0 );
}

_id_1481( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 3, 40, 16.0, 32.0, 0.0 );
    var_1 = _id_0505::_id_3187( var_1, 5, 35, 16.0, 32.0, 2.5 );
    thread _id_0505::_id_3188( var_0, var_1 );
    var_2 = %mp_tunisia_axis_intro_cam_03;
    thread _id_0505::fovnotetracksaddtolistall( var_2, var_0 );
}

_id_1482( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 2, 4200, 16.0, 32.0, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    var_2 = %mp_tunisia_axis_intro_cam_04;
    thread _id_0505::fovnotetracksaddtolistall( var_2, var_0 );
}

_id_1483( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 5, 250, 16.0, 32.0, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    var_2 = %mp_tunisia_axis_intro_cam_05;
    thread _id_0505::fovnotetracksaddtolistall( var_2, var_0 );
}

axisintrocam06func( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 5, 250, 16.0, 32.0, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    var_2 = %mp_tunisia_axis_intro_cam_05;
    thread _id_0505::fovnotetracksaddtolistall( var_2, var_0 );
}

_id_54D8( var_0, var_1 )
{
    if ( var_0 == 5 )
        level.notebook_dudebro = self;
}

axisintropropsanimate()
{
    var_0 = _id_0502::_id_4627( game["defenders"] );
    var_1 = spawn( "script_origin", level._id_54D0["axis"]._id_8F53.origin );
    var_1.angles = level._id_54D0["axis"]._id_8F53.angles;
    var_2 = [];
    var_3 = spawn( "script_model", ( 0, 0, 0 ) );
    var_3 setmodel( "tun_soccer_ball_01" );
    var_3 _meth_8495( "mp_tunisia_axis_intro_soccer_ball", var_1.origin, var_1.angles );
    var_2[var_2.size] = var_3;
    var_4 = spawn( "script_model", ( 0, 0, 0 ) );
    var_4 setmodel( "tun_card_deck_01" );
    var_4 _meth_8495( "mp_tunisia_axis_intro_cards_deck", var_1.origin, var_1.angles );
    var_2[var_2.size] = var_4;
    var_5 = spawn( "script_model", ( 0, 0, 0 ) );
    var_5 setmodel( "tun_card_hand_01" );
    var_5 _meth_8495( "mp_tunisia_axis_intro_cards_hand_01", var_1.origin, var_1.angles );
    var_2[var_2.size] = var_5;
    var_6 = spawn( "script_model", ( 0, 0, 0 ) );
    var_6 setmodel( "tun_card_hand_01" );
    var_6 _meth_8495( "mp_tunisia_axis_intro_cards_hand_02", var_1.origin, var_1.angles );
    var_2[var_2.size] = var_6;
    var_7 = spawn( "script_model", ( 0, 0, 0 ) );
    var_7 setmodel( "tun_card_hand_01" );
    var_7 _meth_8495( "mp_tunisia_axis_intro_cards_hand_03", var_1.origin, var_1.angles );
    var_2[var_2.size] = var_7;
    var_8 = spawn( "script_model", ( 0, 0, 0 ) );
    var_8 setmodel( "tun_ammo_crate_01" );
    var_8 _meth_8495( "mp_tunisia_axis_intro_seat_03", var_1.origin, var_1.angles );
    var_2[var_2.size] = var_8;
    var_9 = spawn( "script_model", ( 0, 0, 0 ) );
    var_9 setmodel( "tun_crate_wooden_01" );
    var_9 _meth_8495( "mp_tunisia_axis_intro_seat_01", var_1.origin, var_1.angles );
    var_2[var_2.size] = var_9;
    var_10 = spawn( "script_model", ( 0, 0, 0 ) );
    var_10 setmodel( "tun_crate_wooden_01" );
    var_10 _meth_8495( "mp_tunisia_axis_intro_seat_02", var_1.origin, var_1.angles );
    var_2[var_2.size] = var_10;
    var_11 = spawn( "script_model", ( 0, 0, 0 ) );
    var_11 setmodel( "tun_crate_wooden_01" );
    var_11 _meth_8495( "mp_tunisia_axis_intro_seat_04", var_1.origin, var_1.angles );
    var_2[var_2.size] = var_11;
    var_12 = spawn( "script_model", ( 0, 0, 0 ) );
    var_12 setmodel( "tun_crate_wooden_01" );
    var_12 _meth_8495( "mp_tunisia_axis_intro_table", var_1.origin, var_1.angles );
    var_2[var_2.size] = var_12;
    var_13 = spawn( "script_model", level.notebook_dudebro gettagorigin( "TAG_WEAPON_LEFT" ) );
    var_13 setmodel( "tun_book_01" );
    var_13.angles = level.notebook_dudebro _meth_8181( "TAG_WEAPON_LEFT" );
    var_13 linktosynchronizedparent( level.notebook_dudebro, "TAG_WEAPON_LEFT" );
    var_2[var_2.size] = var_13;
    var_14 = spawn( "script_model", level.notebook_dudebro gettagorigin( "TAG_INHAND" ) );
    var_14 setmodel( "tun_pencil_01" );
    var_14.angles = level.notebook_dudebro _meth_8181( "TAG_INHAND" );
    var_14 linktosynchronizedparent( level.notebook_dudebro, "TAG_INHAND" );
    var_2[var_2.size] = var_14;
    level.axis_intro_props = var_2;
}

_id_54D9()
{
    vignetteparatrooperscleanup( "axis" );
    var_0 = _id_0502::_id_4627( game["defenders"] );
    level._id_A4B5["intensity"] = 0.2;
    level._id_A4B5["falloff"] = 1.2;
    level._id_A4B5["scaleX"] = 1;
    level._id_A4B5["scaleY"] = 1;
    level._id_A4B5["squareAspectRatio"] = 0;
    level._id_A4B5["lerpDuration"] = 0.1;

    if ( isdefined( var_0 ) )
    {
        foreach ( var_2 in level.players )
        {
            if ( isalive( var_2 ) )
            {
                var_2 _meth_806B( level._id_A4B5["intensity"], level._id_A4B5["falloff"], level._id_A4B5["scaleX"], level._id_A4B5["scaleY"], level._id_A4B5["squareAspectRatio"] );
                var_2 _meth_866F( 0.35, 0, 0 );
                var_2 set_no_sand_visionset_lightset();
            }
        }
    }

    foreach ( var_5 in level.axis_intro_props )
        var_5 delete();

    setdvar( "5800", "0" );
    setdvar( "1512", "0" );
}

_id_7FB4()
{
    thread vistatankvignettes();
}

vistatankvignettes()
{
    _func_1DF( "usa_tank_sherman_mp" );
    wait 5;
    maps\mp\_utility::gameflagwait( "finished_intro_vignette_allies" );
    var_0 = _func_18E( "sherman_tank_vista01", "targetname" );
    var_1 = _func_1E0( var_0.model, var_0.targetname, var_0._id_01C8, var_0.origin, var_0.angles );
    var_1 _meth_82C3( 0 );
    var_1 _id_0378::_id_8D74( "aud_npc_tank_enter" );
    var_2 = spawn( "script_model", var_1.origin );
    var_2 setmodel( "usa_tank_sherman_m1919_bucket_turret_mp" );
    var_2 linktosynchronizedparent( var_1, "TAG_TURRET_ATTACH2", ( 0, 0, 0 ), ( 0, 0, 0 ) );
    var_0 = _func_18E( "sherman_tank_vista02", "targetname" );
    var_3 = _func_1E0( var_0.model, var_0.targetname, var_0._id_01C8, var_0.origin, var_0.angles );
    var_3 _meth_82C3( 0 );
    var_3 _id_0378::_id_8D74( "aud_npc_tank_enter" );
    var_2 = spawn( "script_model", var_3.origin );
    var_2 setmodel( "usa_tank_sherman_m1919_bucket_turret_mp" );
    var_2 linktosynchronizedparent( var_3, "TAG_TURRET_ATTACH2", ( 0, 0, 0 ), ( 0, 0, 0 ) );
    var_0 = _func_18E( "sherman_tank_vista03", "targetname" );
    var_4 = _func_1E0( var_0.model, var_0.targetname, var_0._id_01C8, var_0.origin, var_0.angles );
    var_4 _meth_82C3( 0 );
    var_4 _id_0378::_id_8D74( "aud_npc_tank_enter" );
    var_2 = spawn( "script_model", var_4.origin );
    var_2 setmodel( "usa_tank_sherman_m1919_bucket_turret_mp" );
    var_2 linktosynchronizedparent( var_4, "TAG_TURRET_ATTACH2", ( 0, 0, 0 ), ( 0, 0, 0 ) );
    var_0 = _func_18E( "sherman_tank_vista04", "targetname" );
    var_5 = _func_1E0( var_0.model, var_0.targetname, var_0._id_01C8, var_0.origin, var_0.angles );
    var_5 _meth_82C3( 0 );
    var_5 _id_0378::_id_8D74( "aud_npc_tank_enter" );
    var_2 = spawn( "script_model", var_5.origin );
    var_2 setmodel( "usa_tank_sherman_m1919_bucket_turret_mp" );
    var_2 linktosynchronizedparent( var_5, "TAG_TURRET_ATTACH2", ( 0, 0, 0 ), ( 0, 0, 0 ) );
    var_1 thread vistatankvignettestankmove( "path01_start", 0, 27, "sherman01_target00", "objective_A_complete" );
    var_3 thread vistatankvignettestankmove( "path01b_start", 0, 31, "sherman01_target00", "objective_A_complete" );
    var_4 thread vistatankvignettestankmove( "path01c_start", 0, 42, "sherman01_target00", "objective_A_complete" );
    var_5 vistatankvignettestankmove( "path01d_start", 0, 42, "sherman01_target00", "objective_A_complete" );
    var_1 thread vistatankvignettestankmove( "path02_start", 0, 45, "sherman01_target01", "objective_B_complete" );
    var_3 thread vistatankvignettestankmove( "path02b_start", 18, 41, "sherman01_target01", "objective_B_complete" );
    var_4 thread vistatankvignettestankmove( "path02c_start", 10, 41, "sherman01_target01", "objective_B_complete" );
    var_5 vistatankvignettestankmove( "path02d_start", 26, 37, "sherman01_target01", "objective_B_complete" );
    thread vistatankvignettesfinalobjective();
    var_1 thread vistatankvignettestankmove( "path03_start", 0, 27, "sherman01_target02", "objective_C_complete" );
    var_3 thread vistatankvignettestankmove( "path03b_start", 16, 26, "sherman01_target02", "objective_C_complete" );
    var_4 thread vistatankvignettestankmove( "path03c_start", 7, 35, "sherman01_target03", "objective_C_complete" );
    var_5 vistatankvignettestankmove( "path03d_start", 13, 40, "sherman01_target03", "objective_C_complete" );
}

vistatankvignettestankmove( var_0, var_1, var_2, var_3, var_4 )
{
    level endon( var_4 );
    self _meth_825D();
    wait( var_1 );
    var_5 = _func_1DB( var_0, "targetname" );
    self _meth_827A( var_5 );
    self _meth_827C( var_5 );
    wait( var_2 );
    var_6 = _func_18E( var_3, "targetname" );
    self _meth_825B( var_6.origin );
    wait 3;

    for (;;)
    {
        self _meth_8263();
        wait( _func_0A5( 10, 15 ) );
    }
}

vistatankvignettesfinalobjective()
{
    level waittill( "momentum_point_0_attackers" );
    var_0 = _func_18E( "flag01_tank01", "targetname" );
    var_1 = _func_1E0( var_0.model, var_0.targetname, var_0._id_01C8, var_0.origin, var_0.angles );
    var_1 _meth_82C3( 0 );
    var_1 thread vistatankvignettestankmove( var_0.target, 0, 2, "sherman01_target03", "game_over" );
    var_1 _id_0378::_id_8D74( "aud_npc_tank_enter" );
    var_0 = _func_18E( "flag01_tank02", "targetname" );
    var_2 = _func_1E0( var_0.model, var_0.targetname, var_0._id_01C8, var_0.origin, var_0.angles );
    var_2 _meth_82C3( 0 );
    var_2 thread vistatankvignettestankmove( var_0.target, 3, 2, "sherman01_target03", "game_over" );
    var_2 _id_0378::_id_8D74( "aud_npc_tank_enter" );
    level waittill( "momentum_point_1_attackers" );
    var_0 = _func_18E( "flag02_tank01", "targetname" );
    var_3 = _func_1E0( var_0.model, var_0.targetname, var_0._id_01C8, var_0.origin, var_0.angles );
    var_3 _meth_82C3( 0 );
    var_3 thread vistatankvignettestankmove( var_0.target, 0, 2, "sherman01_target03", "game_over" );
    var_3 _id_0378::_id_8D74( "aud_npc_tank_enter" );
    level waittill( "momentum_point_2_attackers" );
    var_0 = _func_18E( "flag03_tank01", "targetname" );
    var_4 = _func_1E0( var_0.model, var_0.targetname, var_0._id_01C8, var_0.origin, var_0.angles );
    var_4 _meth_82C3( 0 );
    var_4 thread vistatankvignettestankmove( var_0.target, 0, 2, "sherman01_target04", "game_over" );
    var_4 _id_0378::_id_8D74( "aud_npc_tank_enter" );
    var_0 = _func_18E( "flag03_tank02", "targetname" );
    var_5 = _func_1E0( var_0.model, var_0.targetname, var_0._id_01C8, var_0.origin, var_0.angles );
    var_5 _meth_82C3( 0 );
    var_5 thread vistatankvignettestankmove( var_0.target, 8, 2, "sherman01_target05", "game_over" );
    var_5 _id_0378::_id_8D74( "aud_npc_tank_enter" );
    var_0 = _func_18E( "flag03_tank03", "targetname" );
    var_6 = _func_1E0( var_0.model, var_0.targetname, var_0._id_01C8, var_0.origin, var_0.angles );
    var_6 _meth_82C3( 0 );
    var_6 thread vistatankvignettestankmove( var_0.target, 4, 2, "sherman01_target05", "game_over" );
    var_6 _id_0378::_id_8D74( "aud_npc_tank_enter" );
}

_id_6C8C()
{
    _id_0505::_id_5325();
    var_0 = [ "mp_raids_tunisia_allies_win_outro_camera_01" ];
    var_1 = [ ::_id_6C87 ];
    level._id_6C86["allies"]._id_08F2 = "attackers";
    level._id_6C86["allies"]._id_8F53 = common_scripts\utility::_id_46B5( "allies_win_outro", "targetname" );
    level._id_6C86["allies"]._id_8097 = 12.0;
    level._id_6C86["allies"]._id_1F03 = var_0;
    level._id_6C86["allies"]._id_1F05 = var_1;
    level._id_6C86["allies"]._id_92D5 = ::_id_6C8D;
    level._id_6C86["allies"]._id_2381 = ::_id_6C8B;
    level._id_6C86["allies"]._id_1F06 = "genericprop_x3";
    level._id_6C86["allies"]._id_1F08 = "j_prop_1";
}

_id_6C87( var_0 )
{
    if ( isdefined( level.players ) )
    {
        foreach ( var_2 in level.players )
        {
            if ( isalive( var_2 ) )
                var_2 _meth_866F( 0.5, 1, 1 );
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
            {
                var_2 _meth_806B( level._id_A4B5["intensity"], level._id_A4B5["falloff"], level._id_A4B5["scaleX"], level._id_A4B5["scaleY"], level._id_A4B5["squareAspectRatio"] );
                var_2 set_no_sand_visionset_lightset();
            }
        }
    }

    var_6 = [];
    var_6 = _id_0505::_id_3187( var_6, 6, 80, 2.0, 4.0, 0.0 );
    var_6 = _id_0505::_id_3187( var_6, 5, 250, 2.0, 4.0, 1.5 );
    var_6 = _id_0505::_id_3187( var_6, 2, 153, 2.0, 4.0, 5.0 );
    thread _id_0505::_id_3188( var_0, var_6 );
    self _meth_8483( "mp_raid_dlc3_allies_end" );
    setdvar( "5800", "6" );
    setdvar( "1512", "1" );
}

_id_6C88( var_0 )
{
    var_1 = [];
    thread _id_0505::_id_3188( var_0, var_1 );
}

_id_6C89( var_0 )
{
    var_1 = [];
    thread _id_0505::_id_3188( var_0, var_1 );
}

_id_6C8A( var_0 )
{
    var_1 = [];
    thread _id_0505::_id_3188( var_0, var_1 );
}

_id_6C8D()
{
    _id_0378::_id_8D74( "aud_allies_victory_sfx" );
    level.outrovignette_allies = spawnstruct();
    var_0 = common_scripts\utility::_id_46B5( "allies_win_outro", "targetname" );
    var_1 = var_0.origin;
    var_2 = var_0.angles;
    var_3 = [];
    var_4 = [ "mp_raids_tunisia_allies_win_outro_allies_02", "mp_raids_tunisia_allies_win_outro_allies_03" ];
    var_5 = [];

    foreach ( var_11, var_7 in var_4 )
    {
        var_8 = "m1a1_mp";
        var_9 = spawn( "script_model", var_1 );
        var_9._id_267E = _func_283();
        var_9.team = "allies";
        var_9 _meth_84C7( var_9._id_267E, "allies" );
        var_10 = spawn( "weapon_" + var_8, ( 0, 0, 0 ), 1 );
        var_10 _meth_8055( var_9, "tag_weapon_right", ( 0, 0, 0 ), ( 0, 0, 0 ) );
        var_3[var_3.size] = var_10;
        var_9 animscripts\notetracks_common::_id_831D( var_7, var_1, var_2 );
        var_5[var_5.size] = var_9;
    }

    var_4 = [ "mp_raids_tunisia_allies_win_outro_allies_01" ];

    foreach ( var_11, var_7 in var_4 )
    {
        var_13 = "+bayonet_allies";
        var_8 = "m1a1_mp";
        var_9 = spawn( "script_model", var_1 );
        var_9._id_267E = _func_283();
        var_9.team = "allies";
        var_9 _meth_84C7( var_9._id_267E, "allies" );
        var_10 = spawn( "weapon_" + var_8 + var_13, ( 0, 0, 0 ), 1 );
        var_10 _meth_8055( var_9, "tag_weapon_right", ( 0, 0, 0 ), ( 0, 0, 0 ) );
        var_3[var_3.size] = var_10;
        var_9 animscripts\notetracks_common::_id_831D( var_7, var_1, var_2 );
        var_5[var_5.size] = var_9;
    }

    var_14 = [ "mp_raids_tunisia_allies_win_outro_axis_01", "mp_raids_tunisia_allies_win_outro_axis_02", "mp_raids_tunisia_allies_win_outro_axis_03" ];
    var_15 = [];

    foreach ( var_11, var_17 in var_14 )
    {
        var_8 = "stg44_mp";
        var_9 = spawn( "script_model", var_1 );
        var_9._id_267E = _func_283();
        var_9.team = "axis";
        var_9 _meth_84C7( var_9._id_267E, "axis" );
        var_10 = spawn( "weapon_" + var_8, ( 0, 0, 0 ), 1 );
        var_10 _meth_8055( var_9, "tag_weapon_right", ( 0, 0, 0 ), ( 0, 0, 0 ) );
        var_3[var_3.size] = var_10;
        var_9 animscripts\notetracks_common::_id_831D( var_17, var_1, var_2 );
        var_15[var_15.size] = var_9;
    }

    var_14 = [ "mp_raids_tunisia_allies_win_outro_axis_04" ];

    foreach ( var_11, var_17 in var_14 )
    {
        var_9 = spawn( "script_model", var_1 );
        var_9._id_267E = _func_283();
        var_9.team = "axis";
        var_9 _meth_84C7( var_9._id_267E, "axis" );
        var_9 animscripts\notetracks_common::_id_831D( var_17, var_1, var_2 );
        var_15[var_15.size] = var_9;
    }

    level.outrovignette_allies.ally_soldiers = var_5;
    level.outrovignette_allies._id_A9E7 = var_3;
    level.outrovignette_allies.axis_soldiers = var_15;
}

_id_6C8B()
{
    var_0 = level.outrovignette_allies.ally_soldiers;
    var_1 = level.outrovignette_allies._id_A9E7;
    var_2 = level.outrovignette_allies.axis_soldiers;
    common_scripts\utility::_id_0F71( var_0, ::delete );
    common_scripts\utility::_id_0F71( var_1, ::delete );
    common_scripts\utility::_id_0F71( var_2, ::delete );
    level._id_A4B5["intensity"] = 0.2;
    level._id_A4B5["falloff"] = 1.2;
    level._id_A4B5["scaleX"] = 1;
    level._id_A4B5["scaleY"] = 1;
    level._id_A4B5["squareAspectRatio"] = 0;
    level._id_A4B5["lerpDuration"] = 0.1;

    if ( isdefined( level.players ) )
    {
        foreach ( var_4 in level.players )
        {
            if ( isalive( var_4 ) )
            {
                var_4 _meth_806B( level._id_A4B5["intensity"], level._id_A4B5["falloff"], level._id_A4B5["scaleX"], level._id_A4B5["scaleY"], level._id_A4B5["squareAspectRatio"] );
                var_4 _meth_866F( 0.35, 0, 0 );
                var_4 set_no_sand_visionset_lightset();
            }
        }
    }

    setdvar( "5800", "0" );
    setdvar( "1512", "0" );
}

_id_6C93()
{
    _id_0505::_id_5325();
    var_0 = [ "mp_raids_tunisia_axis_win_outro_camera_01" ];
    var_1 = [ ::_id_6C8E, ::_id_6C8F, ::_id_6C90, ::_id_6C91 ];
    level._id_6C86["axis"]._id_08F2 = "defenders";
    level._id_6C86["axis"]._id_8F53 = common_scripts\utility::_id_46B5( "axis_win_outro", "targetname" );
    level._id_6C86["axis"]._id_8097 = 12.0;
    level._id_6C86["axis"]._id_1F03 = var_0;
    level._id_6C86["axis"]._id_1F05 = var_1;
    level._id_6C86["axis"]._id_92D5 = ::_id_6C94;
    level._id_6C86["axis"]._id_2381 = ::_id_6C92;
    level._id_6C86["axis"]._id_1F06 = "genericprop_x3";
    level._id_6C86["axis"]._id_1F08 = "j_prop_1";
    setdvar( "5800", "6" );
    setdvar( "1512", "1" );
}

_id_6C8E( var_0 )
{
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
            {
                var_2 _meth_806B( level._id_A4B5["intensity"], level._id_A4B5["falloff"], level._id_A4B5["scaleX"], level._id_A4B5["scaleY"], level._id_A4B5["squareAspectRatio"] );
                var_2 set_no_sand_visionset_lightset();
            }
        }
    }

    var_6 = [];
    var_6 = _id_0505::_id_3187( var_6, 5.25, 340, 8.0, 16.0, 0.0 );
    thread _id_0505::_id_3188( var_0, var_6 );
    waitframe();
    self _meth_8483( "mp_raid_dlc3_allies_end" );
}

_id_6C8F( var_0 )
{
    var_1 = [];
    thread _id_0505::_id_3188( var_0, var_1 );
}

_id_6C90( var_0 )
{
    var_1 = [];
    thread _id_0505::_id_3188( var_0, var_1 );
}

_id_6C91( var_0 )
{
    var_1 = [];
    thread _id_0505::_id_3188( var_0, var_1 );
}

_id_6C94()
{
    preoutrovignettecleanup();
    _id_0378::_id_8D74( "aud_axis_victory_sfx" );
    var_0 = common_scripts\utility::_id_46B5( "axis_win_outro", "targetname" );
    var_1 = var_0.origin;
    var_2 = var_0.angles;

    if ( !isdefined( var_2 ) )
        var_2 = ( 0, 0, 0 );

    level.outrovignette_axis_ground = spawnstruct();
    var_3 = [];
    var_4 = [];
    var_5 = [ "mp_raids_tunisia_axis_win_outro_allies_01", "mp_raids_tunisia_axis_win_outro_allies_02", "mp_raids_tunisia_axis_win_outro_allies_03", "mp_raids_tunisia_axis_win_outro_allies_04", "mp_raids_tunisia_axis_win_outro_allies_05", "mp_raids_tunisia_axis_win_outro_allies_06", "mp_raids_tunisia_axis_win_outro_allies_07", "mp_raids_tunisia_axis_win_outro_allies_08", "mp_raids_tunisia_axis_win_outro_allies_09", "mp_raids_tunisia_axis_win_outro_allies_10", "mp_raids_tunisia_axis_win_outro_allies_11", "mp_raids_tunisia_axis_win_outro_allies_12" ];
    var_6 = _id_0502::_id_4627( game["attackers"] );

    if ( var_6.size > 0 )
    {
        foreach ( var_10, var_8 in var_6 )
        {
            var_9 = spawn( "script_model", var_1 );
            var_9._id_267E = var_8._id_267E;
            var_9.team = "allies";
            var_9 _meth_84C7( var_9._id_267E, "allies" );
            var_9 animscripts\notetracks_common::_id_831D( var_5[var_10], var_1, var_2 );
            var_4[var_4.size] = var_9;
        }
    }
    else
    {
        var_9 = spawn( "script_model", var_1 );
        var_9._id_267E = [ 1, 1, 1, 1, 1, 1 ];
        var_9.team = "allies";
        var_9 _meth_84C7( var_9._id_267E, "allies" );
        var_9 animscripts\notetracks_common::_id_831D( "mp_raids_tunisia_axis_win_outro_allies_01", var_1, var_2 );
        var_4[var_4.size] = var_9;
    }

    foreach ( var_10, var_12 in var_5 )
    {
        var_9 = spawn( "script_model", var_1 );
        var_9._id_267E = [ 1, 1, 1, 1, 1, 1 ];
        var_9.team = "allies";
        var_9 _meth_84C7( var_9._id_267E, "allies" );
        var_9 animscripts\notetracks_common::_id_831D( var_12, var_1, var_2 );
        var_4[var_4.size] = var_9;
    }

    var_13 = [];
    var_14 = [ "mp_raids_tunisia_axis_win_outro_axis_02", "mp_raids_tunisia_axis_win_outro_axis_03", "mp_raids_tunisia_axis_win_outro_axis_04" ];

    foreach ( var_10, var_16 in var_14 )
    {
        var_17 = "stg44_mp";
        var_9 = spawn( "script_model", var_1 );
        var_9._id_267E = [ 2, 1, 2, 2, 2, 0 ];
        var_9.team = "axis";
        var_9 _meth_84C7( var_9._id_267E, "axis" );
        var_9 animscripts\notetracks_common::_id_831D( var_16, var_1, var_2 );
        var_13[var_13.size] = var_9;
    }

    var_14 = [ "mp_raids_tunisia_axis_win_outro_axis_01" ];

    foreach ( var_10, var_16 in var_14 )
    {
        var_17 = "stg44_mp";
        var_9 = spawn( "script_model", var_1 );
        var_9._id_267E = [ 4, 3, 3, 3, 0, 0 ];
        var_9.team = "axis";
        var_9 _meth_84C7( var_9._id_267E, "axis" );

        if ( var_16 == "mp_raids_tunisia_axis_win_outro_axis_01" )
        {

        }

        var_9 animscripts\notetracks_common::_id_831D( var_16, var_1, var_2 );
        var_13[var_13.size] = var_9;
    }

    var_19 = [ "mp_raids_tunisia_axis_win_outro_axis_01_strap" ];
    var_20 = "gen_human_parachute_static_line_thinner_01";
    var_21 = [];

    foreach ( var_23 in var_19 )
    {
        var_24 = spawn( "script_model", var_1 );
        var_24 setmodel( var_20 );
        var_21[var_21.size] = var_24;
        var_24 animscripts\notetracks_common::_id_831D( var_23, var_1, var_2 );
    }

    level.outrovignette_axis_ground.axis_soldiers = var_13;
    level.outrovignette_axis_ground._id_A9E7 = var_3;
    level.outrovignette_axis_ground.ally_soldiers = var_4;
    level.outrovignette_axis_ground.staic_line_array = var_21;
}

_id_6C92()
{
    var_0 = level.outrovignette_axis_ground.axis_soldiers;
    var_1 = level.outrovignette_axis_ground._id_A9E7;
    var_2 = level.outrovignette_axis_ground.ally_soldiers;
    var_3 = level.outrovignette_axis_ground.staic_line_array;
    common_scripts\utility::_id_0F71( var_0, ::delete );
    common_scripts\utility::_id_0F71( var_1, ::delete );
    common_scripts\utility::_id_0F71( var_2, ::delete );
    common_scripts\utility::_id_0F71( var_3, ::delete );
    level._id_A4B5["intensity"] = 0.2;
    level._id_A4B5["falloff"] = 1.2;
    level._id_A4B5["scaleX"] = 1;
    level._id_A4B5["scaleY"] = 1;
    level._id_A4B5["squareAspectRatio"] = 0;

    if ( isdefined( level.players ) )
    {
        foreach ( var_5 in level.players )
        {
            if ( isalive( var_5 ) )
            {
                var_5 _meth_866F( 0.35, 0, 0 );
                var_5 _meth_806B( level._id_A4B5["intensity"], level._id_A4B5["falloff"], level._id_A4B5["scaleX"], level._id_A4B5["scaleY"], level._id_A4B5["squareAspectRatio"] );
                var_5 set_no_sand_visionset_lightset();
            }
        }
    }

    setdvar( "5800", "0" );
    setdvar( "1512", "0" );
}

_id_7F7D()
{

}

_id_7FCF()
{
    level endon( "game_ended" );
    _func_2E9( "A", "A", "A" );
    level waittill( "objective_A_complete" );
    _id_0502::_id_90A4( "X", "X" );
    thread _id_8B04();
    level waittill( "objective_B_complete" );
    _id_0502::_id_90A4( "Z", "Z" );
    thread shiftdefenderspawnsobj3();
    level waittill( "momentum_point_0_attackers" );
    _id_0502::_id_90A4( "D", "D" );
    level waittill( "momentum_point_1_attackers" );
    _id_0502::_id_90A4( "E", "E" );
    level waittill( "momentum_point_2_attackers" );
    _id_0502::_id_90A4( "F", "F" );
}

_id_8B04()
{
    wait 0.1;
    level endon( "objectiveComplete" );
    maps\mp\gametypes\_hostmigration::_id_A6F5( 20 );
    level thread _id_0502::_id_90A4( "Y", "Y" );
}

shiftdefenderspawnsobj3()
{
    wait 0.1;
    level endon( "objectiveComplete" );
    maps\mp\gametypes\_hostmigration::_id_A6F5( 30 );
    level thread _id_0502::_id_90A4( "C", "C" );
}

_id_7F89()
{
    waittillframeend;
    maps\mp\_utility::gameflagwait( "prematch_done" );
    _id_04F4::_id_863D( "allies_A", "active", 5 );
    _id_04F4::_id_863D( "axis_A", "active", 5 );
    _id_04F4::_id_863D( "axis_B", "active", 5 );
    _id_04F4::_id_863D( "axis_C", "active", 5 );
    _id_04F4::_id_863D( "axis_D", "active", 5 );
    _id_04F4::_id_863D( "axis_E", "active", 5 );
    _id_04F4::_id_863D( "axis_F", "active", 5 );
    _id_04F4::_id_8BEF( [ "allies_A", "axis_A" ] );
    level waittill( "objective_A_complete" );
    _id_04F4::_id_863D( "axis_A", "inactive" );
    _id_04F4::_id_7D4E();
    _id_04F4::_id_8BEF( [ "allies_B", "axis_B" ] );
    level thread _id_04F4::_id_9C77( "allies_B", 20 );
    level waittill( "objective_B_complete" );
    _id_04F4::_id_863D( "axis_B", "inactive" );
    _id_04F4::_id_7D4E();
    _id_04F4::_id_8BEF( [ "allies_C", "axis_C" ] );
    level thread _id_04F4::_id_9C77( "allies_C", 30 );
    level waittill( "momentum_point_0_attackers" );
    _id_04F4::_id_863D( "axis_C", "inactive" );
    _id_04F4::_id_7D4E();
    _id_04F4::_id_8BEF( [ "allies_D", "axis_D" ] );
    level thread _id_04F4::_id_9C77( "allies_D", 20 );
    level waittill( "momentum_point_1_attackers" );
    _id_04F4::_id_863D( "axis_D", "inactive" );
    _id_04F4::_id_7D4E();
    _id_04F4::_id_8BEF( [ "allies_E", "axis_E" ] );
    level thread _id_04F4::_id_9C77( "allies_E", 20 );
    level waittill( "momentum_point_2_attackers" );
    _id_04F4::_id_863D( "axis_E", "inactive" );
    _id_04F4::_id_7D4E();
    _id_04F4::_id_8BEF( [ "allies_F", "axis_F" ] );
    level thread _id_04F4::_id_9C77( "allies_F", 20 );
}

_id_7FB5()
{

}

_id_7FDB()
{

}

_id_7FC0()
{
    level endon( "game_ended" );
    _id_0523::init();
    thread removebridgedebris();
    waittillframeend;
    runsecuresupplies();
    _id_0502::_id_7B35();
    runbombplant();
    _id_0502::_id_7B35();
    runflagsraise();
    _id_0502::_id_7B35();
    _id_0502::_id_7F9A();
}

removebridgedebris()
{
    var_0 = getentarray( "bomb_model", "script_noteworthy" );

    foreach ( var_2 in var_0 )
    {
        var_2.storeddata = spawnstruct();

        if ( isdefined( var_2.script_exploder ) )
        {
            var_3 = getentarray( var_2.script_exploder, "script_linkname" );

            foreach ( var_5 in var_3 )
            {
                if ( isdefined( var_5._id_0165 ) )
                {
                    if ( var_5._id_0165 == "bridge_destroyed_clip" )
                    {
                        if ( !isdefined( var_2.storeddata.clipdestruction ) )
                            var_2.storeddata.clipdestruction = [];

                        var_6 = var_5;
                        var_6._id_8066 = var_6.origin + ( 0, 0, 2000 );
                        var_6.hurttrigger = _func_18E( var_6.target, "targetname" );
                        var_2.storeddata.clipdestruction[var_2.storeddata.clipdestruction.size] = var_6;
                    }
                    else
                    {
                        if ( var_5._id_0165 == "bomb_mesh" )
                        {
                            var_2.storeddata.mesh = var_5;
                            continue;
                        }

                        if ( var_5._id_0165 == "animated_model" )
                        {
                            var_2.storeddata.animatedmodel = var_5;
                            continue;
                        }

                        if ( var_5._id_0165 == "bomb_clip" )
                        {
                            var_2.storeddata._id_241F = var_5;
                            var_2.storeddata.debrisarray = getentarray( var_2.storeddata._id_241F.target, "targetname" );

                            foreach ( var_8 in var_2.storeddata.debrisarray )
                            {
                                var_8._id_8066 = var_8.origin;
                                var_8 _meth_808C();
                                var_8.origin = var_8.origin + ( 0, 0, -80 );
                                var_8 _meth_805C();
                            }
                        }
                    }
                }
            }
        }
    }

    level notify( "connect_bridge_debris_paths" );
}

handlebridgedebrispaths()
{
    level waittill( "connect_bridge_debris_paths" );
    wait 0.25;
    var_0 = _func_18E( "bridge_nodes_connect_clip", "targetname" );
    var_0.origin = var_0.origin + ( 0, 0, 1024 );
    wait 0.25;
    var_0 _meth_8060();
    wait 0.25;
    var_0 delete();
}

runsecuresupplies()
{
    thread _id_0523::player_paratroopers_spawn_after_raidvignette( "allies" );
    var_0 = "secure_supplies";
    _id_04FF::_id_6972( var_0 );
    _func_032( "ui_raid_objective_index_allies", 0 );
    _func_032( "ui_raid_objective_index_axis", 3 );
    maps\mp\_utility::gameflagwait( "prematch_done" );
    _id_0502::_id_86DE( _id_0501::_id_4647( "capture_objectiveTime" ), 1 );
    _id_04FF::_id_6982( var_0 );
    level thread _id_0500::_id_1E85( game["defenders"], 15, "bomb_plant" );
    level notify( "objective_A_complete" );
}

runbombplant()
{
    if ( isdefined( level.droppedcratearray ) )
    {
        waitframe();

        foreach ( var_1 in level.droppedcratearray )
            var_1 maps\mp\gametypes\_raid_objective_securedrops::_id_2D30( 0, 0, 0 );
    }

    waitframe();
    _func_032( "ui_raid_objective_index_allies", 1 );
    _func_032( "ui_raid_objective_index_axis", 4 );
    level.bomb_entries = [];
    _id_04FF::_id_6972( "bomb_plant" );
    _id_0502::_id_86DE( _id_0501::_id_4647( "multibomb_objectiveTime" ), 2 );
    _id_04FF::_id_6982( "bomb_plant" );

    foreach ( var_4 in level.bomb_entries )
        var_4 _id_04FF::_id_7CCA();

    level.bomb_entries = undefined;
    level thread _id_0500::_id_1E85( game["defenders"], 15, "capture_flags" );
    _id_0502::_id_697A( "bomb_plant" );
    level notify( "objective_B_complete" );
}

onbombexplode( var_0 )
{
    thread delayedextratime();
    thread addbridgedebris( var_0 );
}

delayedextratime()
{
    waittillframeend;

    if ( !( level._id_3C77["raid_obj_complete_bomb_01"] && level._id_3C77["raid_obj_complete_bomb_02"] && level._id_3C77["raid_obj_complete_bomb_03"] && level._id_3C77["raid_obj_complete_bomb_04"] ) )
    {
        level thread _id_0502::addtoobjectivetimelimit( _id_0501::_id_4647( "multibomb_objectiveAddTime" ), 2 );

        foreach ( var_1 in level.players )
            var_1 thread maps\mp\gametypes\_hud_message::_id_9102( "raids_extratime" );
    }
}

killbombdwalls( var_0, var_1, var_2, var_3 )
{
    wait( var_3 );
    var_4 = var_1 * var_1;
    var_5 = _id_04F7::_id_440F();

    foreach ( var_7 in var_5 )
    {
        var_8 = distancesquared( var_0, var_7.origin );

        if ( var_8 < var_4 )
        {
            var_9 = var_7 _id_0502::_id_207E( "explosive_trigger" );

            if ( isdefined( var_9 ) )
            {
                var_10 = var_9 _id_0502::_id_207E( "explosive_model" );

                if ( ( var_7._id_2599 || var_7._id_5708 ) && isdefined( var_10 ) )
                    var_10 thread _id_04F7::_id_7A01( var_2, "bomb_site_mp", "MOD_EXPLOSIVE", 10000, 1 );
            }
        }
    }
}

addbridgedebris( var_0 )
{
    var_1 = 1.1;

    if ( isdefined( var_0._id_982D["trigger"][0]._id_982D["bomb_model"][0] ) )
    {
        var_2 = var_0._id_982D["trigger"][0]._id_982D["bomb_model"][0];
        var_3 = var_2.storeddata;
        var_3.bomborigin = var_2.origin;
        var_3._id_241F delete();
        var_3.mesh delete();

        if ( var_0._id_695A == "bomb_01" )
        {
            level thread common_scripts\_exploder::activate_clientside_exploder( 9 );
            _id_0378::_id_8D74( "aud_bridge_bomb_B_exp", var_1 );
        }
        else if ( var_0._id_695A == "bomb_02" )
        {
            level thread common_scripts\_exploder::activate_clientside_exploder( 11 );
            thread killbombdwalls( var_2.origin, 100, undefined, var_1 );
            _id_0378::_id_8D74( "aud_bridge_bomb_D_exp", var_1 );
        }
        else if ( var_0._id_695A == "bomb_03" )
        {
            level thread common_scripts\_exploder::activate_clientside_exploder( 8 );
            _id_0378::_id_8D74( "aud_bridge_bomb_A_exp", var_1 );
        }
        else if ( var_0._id_695A == "bomb_04" )
        {
            level thread common_scripts\_exploder::activate_clientside_exploder( 10 );
            _id_0378::_id_8D74( "aud_bridge_bomb_C_exp", var_1 );
        }

        wait( var_1 );
        _func_17F( 0.7, 1, var_0.origin, 2000 );
        var_3.animatedmodel _meth_8278( var_3.animatedmodel.animation, "bridge_debris" );
        var_3.animatedmodel thread animscripts\notetracks_common::_id_3222( undefined, "bridge_debris", ::waitforbridgenote, undefined, undefined, var_3 );
    }
}

waitforbridgenote( var_0, var_1 )
{
    level endon( "game_ended" );
    var_2 = var_1;
    var_3 = self;
    var_4 = undefined;

    if ( var_0 == "impact_1_b_1" || var_0 == "impact_2_b_3" )
    {
        foreach ( var_6 in var_2.debrisarray )
        {
            var_6 _meth_805B();
            var_6._id_A046 = 1;
            var_6 _meth_82B1( var_6._id_8066, 0.25, 0, 0.1 );

            if ( !isdefined( var_4 ) && isdefined( var_6.target ) )
                var_4 = _func_18E( var_6.target, "targetname" );
        }
    }

    if ( isdefined( var_4 ) )
        var_4 thread triggerkillplayers( 1, 3, 0.75 );

    if ( var_0 == "impact_1_a_5" || var_0 == "impact_2_b_5" )
        thread stopdebriskill( var_2 );

    foreach ( var_9 in var_2.clipdestruction )
    {
        if ( var_9._id_8260 == var_0 )
        {
            var_9._id_A046 = 1;
            var_9 _meth_808C();
            var_9.origin = var_9._id_8066;
            var_9 common_scripts\utility::_id_2CBE( 0.05, ::_meth_805F, 1 );
            var_9.hurttrigger _meth_808C();
            var_9.hurttrigger.origin = var_9.hurttrigger.origin + ( 0, 0, 2000 );
            var_9.hurttrigger thread triggerkillplayers( 1.5, 3, 0 );
            thread removeclipkill( var_9 );
        }
    }
}

triggerkillplayers( var_0, var_1, var_2 )
{
    var_3 = self;
    var_4 = 0.05;
    var_5 = int( _func_0D6( var_0 / ( var_1 * var_4 ) ) );
    wait( var_2 );

    for ( var_6 = 0; var_6 < var_5; var_6++ )
    {
        foreach ( var_8 in level.players )
        {
            if ( isdefined( var_8 ) && !_func_279( var_8 ) && isalive( var_8 ) && var_8 istouching( var_3 ) )
                var_8 _meth_8059( var_8.health + 1000, var_8.origin, undefined, var_3, "MOD_CRUSH", undefined, undefined );
        }

        wait( var_1 * var_4 );
    }
}

removeclipkill( var_0 )
{
    wait 1;
    var_0._id_A046 = 0;
}

stopdebriskill( var_0 )
{
    wait 1;

    foreach ( var_2 in var_0.debrisarray )
        var_2._id_A046 = 0;
}

turret_build_armored_train( var_0, var_1, var_2, var_3 )
{
    var_4 = _func_016( "misc_turret", self.origin, var_0 );
    var_4.angles = self.angles;
    var_4 setmodel( var_1 );
    var_4 _meth_85A9( 0.0 );
    var_4 _meth_806C( "sentry_manual" );
    var_4 _meth_82C3( 0 );
    var_4 _meth_80F9( undefined );
    var_4 _meth_80FB( 0 );
    var_4 _meth_8131();
    var_4 _meth_80B3();
    var_4 _meth_8130( game["defenders"] );
    var_4 _meth_8387( var_4 );
    var_4 _meth_85A6( 1 );

    if ( isdefined( var_2 ) )
        var_4._id_62AD = var_2;

    if ( isdefined( var_3 ) )
        var_4._id_6B73 = var_3;

    return var_4;
}

armoredtrainsetup()
{
    waittillframeend;
    maps\mp\_utility::gameflagwait( "prematch_done" );
    var_0 = _func_18E( "armored_train", "targetname" );
    var_1 = _func_18E( "train_engine_01", "targetname" );
    var_1.animation = "mp_raids_tun_train_01";
    var_0.train_engine = var_1;
    var_2 = getentarray( "armored_train_turret", "targetname" );
    var_3 = getentarray( "armored_train_turret_towers", "targetname" );
    level.train_turret_target = [];
    var_0._id_9F96 = [];
    var_0.towers = [];

    for ( var_4 = 0; var_4 < var_2.size; var_4++ )
    {
        var_5 = [ "turretweapon_tank_panzer_cannon_mp_right", "turretweapon_tank_panzer_cannon_mp_left" ];
        var_6 = var_2[var_4];
        var_7 = var_6 turret_build_armored_train( var_5[var_4], "ger_tra_panzerzug_61_bp42_base_01_turret_desert_camo", undefined, undefined );
        var_7 thread turretthink( var_0, var_4 );
        var_7 linktosynchronizedparent( var_0 );
        var_0._id_9F96[var_0._id_9F96.size] = var_7;
        var_6 delete();
    }

    foreach ( var_9 in var_3 )
    {
        var_9 _meth_8055( var_0 );
        var_0.towers[var_0.towers.size] = var_9;
    }

    var_1 _meth_8055( var_0 );
    var_0 thread traincleanup();
    var_0 armoredtrainthink();
}

traincleanup()
{
    level endon( "game_ended" );
    self waittill( "Armored_Train_Cleanup" );
    self.train_engine delete();

    foreach ( var_1 in self._id_9F96 )
        var_1 delete();

    foreach ( var_4 in self.towers )
        var_4 delete();

    self delete();
}

turretdiscovertarget( var_0, var_1 )
{
    level endon( "game_ended" );
    var_0 endon( "Armored_Train_Inactive" );
    var_2 = ( -335, 3775, 500 );
    var_3 = _func_18E( "tank_targets", "targetname" );
    var_4 = 0;

    if ( var_1 == 0 )
        var_4 = 1;

    for (;;)
    {
        var_5 = undefined;
        var_6 = 9999999;

        foreach ( var_8 in level.players )
        {
            if ( !isdefined( level.train_turret_target[var_4] ) || level.train_turret_target[var_4] != var_8 )
            {
                if ( var_8.team == game["attackers"] )
                {
                    var_9 = _func_211( var_2, var_8.origin );

                    if ( var_9 < var_6 )
                    {
                        var_10 = self gettagorigin( "tag_flash" );

                        if ( turretcanseetarget( var_8, var_10, var_3, var_0 ) )
                        {
                            var_5 = var_8;
                            var_6 = var_9;
                        }
                    }
                }
            }
        }

        if ( !isdefined( var_5 ) && isdefined( level.train_turret_target[var_4] ) )
        {
            var_8 = level.train_turret_target[var_4];
            var_10 = self gettagorigin( "tag_flash" );

            if ( turretcanseetarget( var_8, var_10, var_3, var_0 ) )
                var_5 = var_8;
        }

        if ( isdefined( var_5 ) )
        {
            self _meth_80FD( var_5, ( 0, 0, 0 ), 1, 0 );
            level.train_turret_target[var_1] = var_5;
            wait 2.5;
            continue;
        }

        self _meth_80FE();
        wait 0.25;
    }
}

turretfoldintotunnel( var_0 )
{
    level endon( "game_ended" );
    var_0 endon( "Armored_Train_Cleanup" );
    var_0 waittill( "Armored_Train_Inactive" );
    self _meth_80FE();
    self _meth_8150( 115 );

    for (;;)
    {
        var_1 = self gettagorigin( "tag_turret" );
        var_2 = var_1 + ( -1000, 1700, 100 );
        self _meth_8684( var_2 );
        waitframe();
    }
}

turretcanseetarget( var_0, var_1, var_2, var_3 )
{
    if ( var_0 istouching( var_2 ) )
    {
        var_4 = bullettrace( var_1, var_0.origin + ( 0, 0, 48 ), 0, var_3 );

        if ( var_4["fraction"] == 1.0 )
            return 1;
    }

    return 0;
}

turretshoottarget( var_0 )
{
    level endon( "game_ended" );
    var_0 endon( "Armored_Train_Inactive" );

    for (;;)
    {
        while ( !turretaimedatenemy() )
            waitframe();

        self _meth_80E1();
        wait( _func_0A5( 1.3, 2.3 ) );
    }
}

turretaimedatenemy()
{
    return isdefined( self _meth_80FC() ) && targetwithinturretangles();
}

targetwithinturretangles()
{
    var_0 = self gettagorigin( "tag_aim" );
    var_1 = self _meth_8181( "tag_aim" );
    var_2 = self _meth_80FC();
    var_3 = var_2.origin;
    var_4 = vectornormalize( var_3 - var_0 );
    var_5 = anglestoforward( var_1 );
    var_6 = vectordot( var_5, var_4 );
    return var_6 >= 0.995;
}

setupkillcam( var_0 )
{
    level endon( "game_ended" );
    var_0 endon( "Armored_Train_Inactive" );
    var_1 = spawn( "script_model", ( 0, 0, 0 ) );
    var_1 setmodel( "tag_origin" );
    var_1 _meth_8055( self, "tag_flash", ( -225, 0, 40 ), ( 5, 0, 0 ) );
    var_1 _meth_834D( "script_entity" );
    self._id_5A2C = var_1;
    var_1 thread cleanupkillcam( var_0 );

    for (;;)
    {
        self waittill( "turret_fire", var_2 );
        var_2[0]._id_5A2C = self._id_5A2C;
        self._id_5A2C._id_5A32 = gettime() - 5000;
    }
}

cleanupkillcam( var_0 )
{
    level endon( "game_ended" );
    var_0 waittill( "Armored_Train_Inactive" );
    self delete();
}

turretthink( var_0, var_1 )
{
    level waittill( "objective_A_complete" );
    thread setupkillcam( var_0 );
    thread turretdiscovertarget( var_0, var_1 );
    thread turretshoottarget( var_0 );
    thread turretfoldintotunnel( var_0 );
}

armoredtrainthink()
{
    var_0 = -5500;
    level waittill( "objective_A_complete" );
    _id_0378::_id_8D74( "aud_train_start_moving" );
    wait 5;
    self _meth_82B1( self.origin + anglestoforward( self.angles ) * var_0, 25, 4 );
    self.train_engine _meth_8276( self.train_engine.animation );
    wait 13;
    self notify( "Armored_Train_Inactive" );
    wait 12;
    self notify( "Armored_Train_Cleanup" );
}

runflagsraise()
{
    _id_04FF::_id_6972( "capture_flags" );
    _func_032( "ui_raid_objective_index_allies", 2 );
    _func_032( "ui_raid_objective_index_axis", 5 );
    _id_0502::_id_86DE( _id_0501::_id_4647( "flags_objectiveTime" ), 3 );
    level notify( "runBunkerCapture" );
    level.bunkersobjectiveactive = 1;
    level.bots_build_walls_radius = 2000;
    var_0 = _id_0502::_id_6514();
    _id_04FF::_id_6982( "capture_flags" );
    level.bots_build_walls_radius = undefined;
    _id_0502::_id_697A( "capture_flags" );
    level notify( "bunkers_done" );
}

onflagcap()
{
    thread delayedaddflagtime();
}

delayedaddflagtime()
{
    waittillframeend;

    if ( self._id_62C7._id_292D != 4 )
    {
        level thread _id_0502::addtoobjectivetimelimit( _id_0501::_id_4647( "flags_addTime" ), 3 );

        foreach ( var_1 in level.players )
            var_1 thread maps\mp\gametypes\_hud_message::_id_9102( "raids_extratime" );
    }
}

initbunkerturrets()
{
    waittillframeend;
    maps\mp\_utility::gameflagwait( "prematch_done" );
    var_0 = getentarray( "raid_tank_bunker", "targetname" );

    foreach ( var_2 in var_0 )
    {
        var_2 _meth_80CE( "Press and hold X to use turret" );
        var_2.ownedturret = _func_18E( var_2.target, "targetname" );
        var_2 thread watchbunkerturretuse();

        if ( isdefined( var_2.ownedturret ) )
        {
            var_2.ownedturret _meth_849F( 1 );
            var_2.ownedturret.damagecallback = ::turret_damage_callback;
            var_2.ownedturret _meth_82C3( 1 );
            var_2.ownedturret _meth_8131();
            var_2.ownedturret.health = 4000;
            var_2.ownedturret.maxhealth = 4000;

            if ( isdefined( var_2.ownedturret._id_9D65 ) )
                var_2.ownedturret._id_9D65.ownedturret = undefined;

            var_2.ownedturret._id_9D65 = var_2;

            if ( game["switchedsides"] )
                var_2.ownedturret.team = "allies";
            else
                var_2.ownedturret.team = "axis";

            var_2.ownedturret _meth_8156( 0 );
            thread _id_0504::_id_7954( var_2.ownedturret );
        }
    }
}

watchbunkerturretuse()
{
    level endon( "game_ended" );

    for (;;)
    {
        self waittill( "trigger", var_0 );
        common_scripts\utility::_id_9D9F();

        if ( !isdefined( self.ownedturret ) )
            continue;

        var_0 _meth_80DF( self.ownedturret );
        self._id_0117 = var_0;
        self.ownedturret.team = self._id_0117.team;
        var_0 turret_mount_callback( self.ownedturret );
        var_0 watchdismountbunkerturret( self.ownedturret );
        var_0 turret_dismount_callback( self.ownedturret );
        self.ownedturret.team = "axis";

        if ( self.ownedturret.health < 0 )
            waittillturretrepaired( self.ownedturret );

        common_scripts\utility::_id_9DA3();
    }
}

waittillturretrepaired( var_0 )
{
    level endon( "game_ended" );

    for (;;)
    {
        if ( var_0.health > 0 )
            break;
        else
            waitframe();
    }
}

watchdismountbunkerturret( var_0 )
{
    level endon( "game_ended" );
    self endon( "disconnect" );

    while ( self _meth_8341() )
    {
        if ( var_0.health <= 0 )
            return;

        if ( self.health <= 0 )
            return;

        waitframe();
    }

    for (;;)
    {
        if ( var_0.health <= 0 )
            return;

        if ( self.health <= 0 )
            return;

        if ( self _meth_8341() )
        {
            self _meth_80E0( var_0 );
            var_0._id_0117 = undefined;
            return;
        }

        waitframe();
    }
}

turret_damage_callback( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11 )
{
    var_12 = undefined;
    var_13 = self;
    var_14 = var_13 _meth_80E2();

    if ( _id_0502::_id_5845( var_1 ) )
        var_12 = var_1 _meth_8251();
    else if ( _id_0504::_id_5812( var_1 ) )
        var_12 = var_1 _meth_80E2();

    if ( isdefined( var_12 ) )
        var_1 = var_12;

    if ( issubstr( var_4, "BULLET" ) )
        return;

    if ( issubstr( var_5, "bazooka" ) || issubstr( var_5, "panzerschreck" ) )
        var_2 = var_2 * 0.3;
    else if ( issubstr( var_5, "launcher" ) )
        var_2 = var_2 * 3.5;

    if ( !isdefined( var_14 ) || var_1 != var_14 )
    {
        var_15 = "standard";
        var_1 _id_04C7::_id_A102( var_15 );
    }

    var_13.health = var_13.health - int( var_2 );

    if ( isdefined( var_14 ) )
    {
        var_16 = var_13.health / var_13.maxhealth;
        var_14 _meth_82FF( "ui_raid_vehicle_health_percent", var_16 );
    }

    _id_0503::bomber_healthbar_update( var_1, var_13 );

    if ( var_13.health <= 0 )
        var_13 thread _id_9EFF( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11 );
}

_id_9EFF( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11 )
{
    self notify( "turret_destroyed" );
    self _meth_85A9( 0, 0 );
    self _meth_80B3();
    self _meth_805C();
    self._id_9D65 common_scripts\utility::_id_9D9F();
    self _meth_82C3( 0 );
    self _meth_849F( 0 );
    self.damagecallback = undefined;
    self._id_566B = 0;
    var_12 = self _meth_80E2();

    if ( isdefined( var_12 ) )
    {
        var_12 _meth_80E0( self );
        var_12 _meth_85E9();

        if ( 1 )
        {
            var_12 turret_dismount_callback( self );
            var_12 _meth_8059( 99999, var_6, var_1, var_0, var_4, var_5, var_8 );
        }
    }

    _id_04F3::_id_79CF( "mp_war_bomb_explo", self, "tag_origin" );
    _func_147( common_scripts\utility::_id_44F5( "turret_destruction" ), self, "tag_origin" );
}

turret_mount_callback( var_0 )
{
    self setclientdvar( "ui_raid_hide_fighter", 0 );
    var_0 _meth_8384( self );
}

turret_dismount_callback( var_0 )
{
    if ( isdefined( self ) )
        self setclientdvar( "ui_raid_hide_fighter", 1 );

    var_0 _meth_8384( undefined );
}

run_sandstorm()
{
    level waittill( "momentum_point_1_attackers" );
    wait( _func_0A4( 15, 30 ) );
    level.sandstorm = 1;
    _id_0378::_id_8D74( "aud_sandstorm_start" );

    foreach ( var_1 in level.players )
    {
        var_1 set_exterior_sand_visionset_lightset( 2.0 );
        var_1.sand_int_on = 0;
    }

    thread sandstorm_palmtree_anims();
}

watch_sandstorm_trigger( var_0 )
{
    level endon( "game_ended" );

    while ( self istouching( var_0 ) )
        wait 0.1;

    var_0 set_exterior_sand_visionset_lightset( 2.0 );
    var_0.sand_int_on = 0;
}

sandstormwatchplayerspawn()
{
    level endon( "game_ended" );
    level endon( "bunkers_done" );
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "spawned_player" );

        if ( isdefined( level.bunkersobjectiveactive ) && isdefined( level.sandstorm ) && level.sandstorm == 1 )
        {
            set_exterior_sand_visionset_lightset( 0 );
            self.sand_int_on = 0;
        }

        waitframe();
    }
}

preoutrovignettecleanup()
{
    level._id_A4B5["intensity"] = 0.2;
    level._id_A4B5["falloff"] = 1.2;
    level._id_A4B5["scaleX"] = 1;
    level._id_A4B5["scaleY"] = 1;
    level._id_A4B5["squareAspectRatio"] = 0;

    if ( isdefined( level.players ) )
    {
        foreach ( var_1 in level.players )
        {
            if ( isalive( var_1 ) )
            {
                var_1 _meth_866F( 0.35, 0, 0 );
                var_1 _meth_806B( level._id_A4B5["intensity"], level._id_A4B5["falloff"], level._id_A4B5["scaleX"], level._id_A4B5["scaleY"], level._id_A4B5["squareAspectRatio"] );
                var_1 set_no_sand_visionset_lightset();
            }
        }
    }
}

set_no_sand_visionset_lightset( var_0 )
{

}

set_exterior_sand_visionset_lightset( var_0 )
{

}

run_palmtree_anims()
{
    level.palmtrees_array = getentarray( "palm_tree_animated", "targetname" );
    level.palmtree_anims_resting["default"] = "raiddlc3_palm_sandstorm_loop_weak";
    level.palmtree_anims_resting_mayaframes["default"] = 120;
    level.palmtree_anims_sandstorm_start["default"] = "raiddlc3_palm_sandstorm_loop";
    level.palmtree_anims_sandstorm_start_mayaframes["default"] = 35;
    level.palmtree_anims_sandstorm_loop["default"] = "raiddlc3_palm_sandstorm_loop";
    level.palmtree_anims_sandstorm_loop_mayaframes["default"] = 120;
    level.palmtree_anims_resting["wall"] = "raiddlc3_palm_sandstorm_loop_weak";
    level.palmtree_anims_resting_mayaframes["wall"] = 120;
    level.palmtree_anims_sandstorm_start["wall"] = "raiddlc3_palm_sandstorm_loop";
    level.palmtree_anims_sandstorm_start_mayaframes["wall"] = 35;
    level.palmtree_anims_sandstorm_loop["wall"] = "raiddlc3_palm_sandstorm_loop";
    level.palmtree_anims_sandstorm_loop_mayaframes["wall"] = 120;
    level.palmtrees_state = "init";
    thread resting_palmtree_anims();
}

get_palmtree_anim_and_duration( var_0 )
{
    var_1 = "default";

    if ( isdefined( self._id_8260 ) )
        var_1 = self._id_8260;

    if ( var_0 == "resting" )
        return [ level.palmtree_anims_resting[var_1], level.palmtree_anims_resting_mayaframes[var_1] / 30.0 ];
    else if ( var_0 == "sandstorm_start" )
        return [ level.palmtree_anims_sandstorm_start[var_1], level.palmtree_anims_sandstorm_start_mayaframes[var_1] / 30.0 ];
    else if ( var_0 == "sandstorm_loop" )
        return [ level.palmtree_anims_sandstorm_loop[var_1], level.palmtree_anims_sandstorm_loop_mayaframes[var_1] / 30.0 ];
}

resting_palmtree_anims()
{
    if ( level.palmtrees_state == "resting" )
        return;

    level notify( "kill_sandstorm_palmtree_anim_single" );
    level.palmtrees_state = "resting";

    foreach ( var_1 in level.palmtrees_array )
    {
        [var_3, var_4] = var_1 get_palmtree_anim_and_duration( "resting" );
        var_5 = var_4 * _func_0A5( 0, 0.75 );
        var_1 thread animscripts\notetracks_common::_id_3222( undefined, "resting" );
        var_1 _meth_8276( var_3, "resting", var_5 );
    }
}

sandstorm_palmtree_anims()
{
    if ( level.palmtrees_state == "sandstorm" )
        return;

    level notify( "kill_sandstorm_palmtree_anim_single" );
    level.palmtrees_state = "sandstorm";

    foreach ( var_1 in level.palmtrees_array )
        var_1 thread sandstorm_palmtree_anim_single( var_1 );
}

sandstorm_palmtree_anim_single( var_0 )
{
    level endon( "kill_sandstorm_palmtree_anim_single" );
    [var_2, var_3] = var_0 get_palmtree_anim_and_duration( "sandstorm_start" );
    var_4 = var_3 * _func_0A5( 0, 0.75 );
    var_0 _meth_8276( var_2, "sandstorm_start", var_4 );
    var_0 animscripts\notetracks_common::_id_3222( undefined, "sandstorm_start" );
    [var_2, var_3] = var_0 get_palmtree_anim_and_duration( "sandstorm_loop" );
    var_4 = var_3 * _func_0A5( 0, 0.75 );
    var_0 thread animscripts\notetracks_common::_id_3222( undefined, "sandstorm_loop" );
    var_0 _meth_8276( var_2, "sandstorm_loop", var_4 );
}

delete_vignette_weapons( var_0 )
{
    for ( var_1 = 0; var_1 < 6; var_1++ )
    {
        if ( isdefined( level._id_54D0[var_0]._id_8CA7 ) && isdefined( level._id_54D0[var_0]._id_8CA7[var_1] ) && isdefined( level._id_54D0[var_0]._id_8CA7[var_1]._id_13B3 ) && isdefined( level._id_54D0[var_0]._id_8CA7[var_1]._id_7490 ) )
            level._id_54D0[var_0]._id_8CA7[var_1]._id_7490 delete();
    }
}

compass_handler()
{
    level endon( "game_ended" );

    if ( getdvar( "compass_continue" ) != "" )
    {
        level waittill( "player_spawned", var_0 );
        wait 27;

        for (;;)
        {
            waitframe();

            if ( var_0 _meth_8346() )
            {
                _func_18C( getdvar( "compass_continue" ) );
                wait 1;
                setdvar( "compass_continue", 1 );
                wait 1;
                _func_18C( getdvar( "compass_continue" ) );
                break;
            }
        }
    }
}

performance_stuff()
{
    setdvar( "634", 0 );
}
