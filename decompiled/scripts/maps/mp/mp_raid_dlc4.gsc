// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    maps\mp\mp_raid_dlc4_precache::main();
    maps\createart\mp_raid_dlc4_art::main();
    maps\mp\mp_raid_dlc4_fx::main();
    _id_0483::main();
    maps\mp\mp_raid_dlc4_lighting::main();
    maps\mp\mp_raid_dlc4_aud::main();
    _id_02F2::_id_524C();
    _func_0A0( 90 );
    level._id_1BB7 = ::_id_1BB7;
    level thread _id_1BB8();
    _id_0472::_id_8A2F( "compass_map_mp_raid_dlc4" );
    _id_0490::init();
    game["attackers"] = "allies";
    game["defenders"] = "axis";
    level._id_6C5F = "mp_raid_dlc4_osp";
    level._id_6C5E = "mp_raid_dlc4_osp";
    level._id_3445 = "mp_raid_dlc4_drone";
    level._id_343A = "mp_raid_dlc4_drone";
    level._id_A853 = "mp_raid_dlc4_warbird";
    level._id_A852 = "mp_raid_dlc4_warbird";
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

    level._id_A3FB["aimAtTarget"] = ::_id_97DC;
    level._id_A3FB["canFireAtTarget"] = ::_id_9786;
    _id_04FA::_id_52FD( 3 );
    level._id_696E = [ "breach", "breach_01", "breach_02", "acquire_tech", "tank_escort", "end" ];
    level._id_696F = [ "breach", "acquire_tech", "tank_escort", "end" ];
    level._id_7919 = maps\mp\mp_raid_dlc4_vo::_id_A617;
    _id_04FF::_id_86DA( "breach_01", "onMultiBombExplodeFunc", ::onbombexplode );
    _id_04FF::_id_86DA( "breach_02", "onMultiBombExplodeFunc", ::onbombexplode );
    _id_04FF::_id_86DA( "breach_01", "disableMultipleScoreEvents", 1 );
    _id_04FF::_id_86DA( "breach_02", "disableMultipleScoreEvents", 1 );
    _id_04FF::_id_86DA( "acquire_tech", "objModelDissappearsOnPickup", 1 );
    runvignettes();
    thread maps\mp\mp_raid_dlc4_vo::_id_5366();
    thread maps\mp\mp_raid_dlc4_vo::_id_7FDF();
    thread _id_7FC4();
    thread _id_7FC0();
    thread _id_7F89();
    thread _id_7FCF();
    thread _id_7F7D();
    thread _id_7FB5();
    thread _id_7FDB();
    var_0 = _func_21F( "axis_outro_light", "targetname" );

    foreach ( var_2 in var_0 )
        var_2 _meth_83FA( "lightpart", "off" );

    var_4 = _func_21F( "allies_outro_light", "targetname" );

    foreach ( var_2 in var_4 )
        var_2 _meth_83FA( "lightpart", "off" );

    var_7 = _func_21F( "axis_intro_light", "targetname" );

    foreach ( var_2 in var_7 )
        var_2 _meth_83FA( "lightpart", "off" );

    thread removeextravisuals();
}

removeextravisuals()
{
    var_0 = ( 4228, -2484, 1002 );
    var_1 = 64;
    var_2 = getentarray( "script_brushmodel", "classname" );

    foreach ( var_4 in var_2 )
    {
        if ( isdefined( var_4._id_0165 ) && var_4._id_0165 == "visuals" )
        {
            var_5 = _func_211( var_0, var_4.origin );

            if ( var_5 <= var_1 )
                var_4 delete();
        }
    }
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
    thread runfanrotate();
}

_id_54D6()
{
    _id_0505::_id_5310();
    var_0 = [ "mp_raids_dlc4_ally_intro_guy1_shot_01", "mp_raids_dlc4_ally_intro_guy2_shot_01", "mp_raids_dlc4_ally_intro_guy3_shot_01", "mp_raids_dlc4_ally_intro_guy4_shot_01", "mp_raids_dlc4_ally_intro_guy5_shot_01", "mp_raids_dlc4_ally_intro_guy6_shot_01" ];
    var_1 = [ "mp_raids_dlc4_ally_intro_cam_shot_01", "mp_raids_dlc4_ally_intro_cam_shot_02", "mp_raids_dlc4_ally_intro_cam_shot_03", "mp_raids_dlc4_ally_intro_cam_shot_04", "mp_raids_dlc4_ally_intro_cam_shot_05", "mp_raids_dlc4_ally_intro_cam_shot_06" ];
    var_2 = [ ::_id_0BF8, ::_id_0BF9, ::_id_0BFA, ::_id_0BFB, ::_id_0BFC, ::_id_0BFD ];
    level._id_54D0["allies"]._id_08F2 = "attackers";
    level._id_54D0["allies"]._id_8F53 = common_scripts\utility::_id_46B5( "anim_allies_intro", "targetname" );
    level._id_54D0["allies"]._id_73B4 = var_0;
    level._id_54D0["allies"]._id_8097 = 25.0;
    level._id_54D0["allies"]._id_1F03 = var_1;
    level._id_54D0["allies"]._id_1F05 = var_2;
    level._id_54D0["allies"]._id_92D5 = ::_id_54D7;
    level._id_54D0["allies"]._id_73E6 = ::_id_54D4;
    level._id_54D0["allies"]._id_2381 = ::_id_54D3;
    level._id_54D0["allies"].basecostume = [ 1, 1, 1, 1, 1, 1 ];
    level._id_54D0["allies"].forceavatars[0] = 1;
    level._id_54D0["allies"].forceavatars[1] = 1;
    level._id_54D0["allies"].forceavatars[2] = 1;
    level._id_54D0["allies"].forceavatars[3] = 1;
    level._id_54D0["allies"].forceavatars[4] = 1;
    level._id_54D0["allies"].forceavatars[5] = 1;
    level._id_54D0["allies"].bot_costume = [ 3, 3, 3, 3, 3, 3 ];
    level._id_54D0["allies"].showfullteam = 1;
    level._id_54D0["allies"]._id_6F27 = 1;
    level._id_54D0["allies"]._id_1F06 = "genericprop_x3";
    level._id_54D0["allies"]._id_1F08 = "j_prop_1";
}

set_allies_ents_dont_interpolate()
{
    var_0 = _id_0502::_id_4627( game["attackers"] );

    if ( isdefined( var_0 ) )
    {
        foreach ( var_2 in var_0 )
            var_2 dontinterpolatesafe();
    }

    foreach ( var_5 in level._id_54D0["allies"]._id_8CA7 )
    {
        if ( isdefined( var_5 ) && isdefined( var_5._id_13B3 ) )
            var_5._id_13B3 dontinterpolatesafe();
    }

    if ( isdefined( level.introvignette_allies_struct._id_9600 ) )
        level.introvignette_allies_struct._id_9600 dontinterpolatesafe();

    foreach ( var_8 in level.introvignette_allies_struct.ally_soldiers )
    {
        if ( isdefined( var_8 ) )
            var_8 dontinterpolatesafe();
    }

    foreach ( var_11 in level.introvignette_allies_struct._id_A9E7 )
    {
        if ( isdefined( var_11 ) )
            var_11 dontinterpolatesafe();
    }
}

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

    set_allies_ents_dont_interpolate();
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
                var_3 _meth_806B( level._id_A4B5["intensity"], level._id_A4B5["falloff"], level._id_A4B5["scaleX"], level._id_A4B5["scaleY"], level._id_A4B5["squareAspectRatio"] );
        }
    }

    var_7 = [];
    var_7 = _id_0505::_id_3187( var_7, 2, 70, 8.0, 16.0, 0.0 );
    thread _id_0505::_id_3188( var_0, var_7 );
    self _meth_83C6( "mp_raid_dlc4" );
    self _meth_8483( "mp_raid_dlc4_intro" );
}

_id_0BF9( var_0 )
{
    set_allies_ents_dont_interpolate();
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 5, 200, 8.0, 16.0, 0.0 );
    var_1 = _id_0505::_id_3187( var_1, 3, 2500, 8.0, 16.0, 2.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    self _meth_83C6( "mp_raid_dlc4" );
}

_id_0BFA( var_0 )
{
    set_allies_ents_dont_interpolate();
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 5, 200, 8.0, 16.0, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    self _meth_83C6( "mp_raid_dlc4" );
}

_id_0BFB( var_0 )
{
    set_allies_ents_dont_interpolate();
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 2, 2000, 8.0, 16.0, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    self _meth_83C6( "mp_raid_dlc4" );
}

_id_0BFC( var_0 )
{
    set_allies_ents_dont_interpolate();
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 4, 500, 8.0, 16.0, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    self _meth_83C6( "mp_raid_dlc4" );
}

_id_0BFD( var_0 )
{
    set_allies_ents_dont_interpolate();
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 4, 100, 8.0, 16.0, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    self _meth_83C6( "mp_raid_dlc4" );
}

_id_54D7( var_0 )
{
    level.introvignette_allies_struct = spawnstruct();
    var_1 = common_scripts\utility::_id_46B5( "anim_allies_intro", "targetname" );
    var_2 = var_1.origin;
    var_3 = var_1.angles;
    _id_0378::_id_8D74( "aud_intro_start_sfx" );
    var_4 = [];
    var_5 = [ "mp_raids_dlc4_ally_intro_guy1", "mp_raids_dlc4_ally_intro_guy2", "mp_raids_dlc4_ally_intro_guy3", "mp_raids_dlc4_ally_intro_guy4", "mp_raids_dlc4_ally_intro_guy5", "mp_raids_dlc4_ally_intro_guy6" ];
    var_6 = _id_0502::_id_4627( game["attackers"] );

    foreach ( var_8 in var_6 )
        var_8 _meth_8512( "stg44_mp" );

    foreach ( var_11 in level._id_54D0["allies"]._id_8CA7 )
        var_4[var_4.size] = var_11._id_13B3;

    var_1 thread continue_multi_shot_anims( var_5, var_4, 6, "_shot_0", "allies" );
    var_13 = [ "mp_raids_dlc4_ally_intro_guy7", "mp_raids_dlc4_ally_intro_guy8" ];
    var_14 = [];
    var_15 = [];
    var_16 = "stg44_mp";

    foreach ( var_21, var_18 in var_13 )
    {
        var_19 = spawn( "script_model", var_2 );
        var_19.team = "allies";
        var_19._id_267E = [ 2, 1, 2, 2, 2, 0 ];
        var_19 _meth_84C7( var_19._id_267E, "axis" );
        var_20 = spawn( "weapon_" + var_16, ( 0, 0, 0 ), 1 );
        var_20 _meth_8055( var_19, "tag_weapon_right", ( 0, 0, 0 ), ( 0, 0, 0 ) );
        var_15[var_15.size] = var_20;
        var_19 _meth_8495( var_18 + "_shot_01", var_2, var_3 );
        var_14[var_14.size] = var_19;
    }

    var_1 thread continue_multi_shot_anims( var_13, var_14, 6, "_shot_0", "allies" );
    var_22 = spawn( "script_model", var_2 );
    var_22 setmodel( "vehicle_usa_tank_sherman_75mm_hatch" );
    var_23 = "mp_raids_dlc4_ally_intro_tank";

    foreach ( var_25 in level._id_97C5 )
    {
        var_25 _meth_805C();
        var_25._id_9EDD _meth_805C();
    }

    var_22 animscripts\notetracks_common::_id_831D( "mp_raids_dlc4_ally_intro_tank_shot_01", var_2, var_3 );
    var_1 thread continue_multi_shot_anim( var_23, var_22, 6, "_shot_0", "allies" );
    var_27 = getentarray( "ally_intro_gate_whole", "script_noteworthy" );
    var_28 = getentarray( "ally_intro_gate_broken", "script_noteworthy" );
    common_scripts\utility::_id_0F71( var_28, ::_meth_805C );
    var_22 thread introvignette_allies_show_broken_gate( var_27, var_28 );
    level.introvignette_allies_struct.ally_soldiers = var_14;
    level.introvignette_allies_struct._id_A9E7 = var_15;
    level.introvignette_allies_struct._id_9600 = var_22;
}

_id_54D4( var_0 )
{
    _id_0378::_id_8D74( "aud_intro_allies_mixing" );
}

introvignette_allies_show_broken_gate( var_0, var_1 )
{
    self waittillmatch( "default_notifynamemp_raids_dlc4_ally_intro_tank_shot_05", "model_swap" );
    common_scripts\utility::_id_0F71( var_0, ::delete );
    common_scripts\utility::_id_0F71( var_1, ::_meth_805B );
}

_id_54D3()
{
    var_0 = level.introvignette_allies_struct.ally_soldiers;
    var_1 = level.introvignette_allies_struct._id_A9E7;
    var_2 = level.introvignette_allies_struct._id_9600;
    common_scripts\utility::_id_0F71( var_0, ::delete );
    common_scripts\utility::_id_0F71( var_1, ::delete );
    var_2 delete();

    foreach ( var_4 in level._id_97C5 )
    {
        var_4 _meth_805B();
        var_4._id_9EDD _meth_805B();
    }

    var_6 = _id_0502::_id_4627( game["attackers"] );
    level._id_A4B5["intensity"] = 0.2;
    level._id_A4B5["falloff"] = 1.2;
    level._id_A4B5["scaleX"] = 1;
    level._id_A4B5["scaleY"] = 1;
    level._id_A4B5["squareAspectRatio"] = 0;
    level._id_A4B5["lerpDuration"] = 0.1;

    if ( isdefined( var_6 ) )
    {
        foreach ( var_8 in var_6 )
        {
            var_8 _meth_806B( level._id_A4B5["intensity"], level._id_A4B5["falloff"], level._id_A4B5["scaleX"], level._id_A4B5["scaleY"], level._id_A4B5["squareAspectRatio"] );
            var_8 _meth_866F( 0.35, 0, 0 );
            var_8 _meth_83C6( "mp_raid_dlc4" );
            var_8 _meth_8483( "" );
        }
    }
}

_id_54DE()
{
    _id_0505::_id_5310();
    var_0 = [ "mp_raids_dlc4_axis_intro_guy01", "mp_raids_dlc4_axis_intro_guy02", "mp_raids_dlc4_axis_intro_guy03", "mp_raids_dlc4_axis_intro_guy04", "mp_raids_dlc4_axis_intro_guy05", "mp_raids_dlc4_axis_intro_guy06" ];
    var_1 = [ "mp_raids_dlc4_axis_intro_cam", "mp_raids_dlc4_axis_intro_cam_shot02", "mp_raids_dlc4_axis_intro_cam_shot03", "mp_raids_dlc4_axis_intro_cam_shot04", "mp_raids_dlc4_axis_intro_cam_shot05" ];
    var_2 = [ ::_id_147F, ::_id_1480, ::_id_1481, ::_id_1482, ::_id_1483 ];
    level._id_54D0["axis"]._id_08F2 = "defenders";
    level._id_54D0["axis"]._id_8F53 = common_scripts\utility::_id_46B5( "anim_axis_intro", "targetname" );
    level._id_54D0["axis"]._id_73B4 = var_0;
    level._id_54D0["axis"]._id_8097 = 14;
    level._id_54D0["axis"]._id_1F03 = var_1;
    level._id_54D0["axis"]._id_1F05 = var_2;
    level._id_54D0["axis"].showfullteam = 1;
    level._id_54D0["axis"].basecostume = [ 1, 1, 1, 1, 1, 1 ];
    level._id_54D0["axis"].forceavatars[0] = 1;
    level._id_54D0["axis"].forceavatars[1] = 1;
    level._id_54D0["axis"].forceavatars[2] = 1;
    level._id_54D0["axis"].forceavatars[3] = 1;
    level._id_54D0["axis"].forceavatars[4] = 1;
    level._id_54D0["axis"].forceavatars[5] = 1;
    level._id_54D0["axis"].bot_costume = [ 1, 1, 1, 1, 1, 1 ];
    level._id_54D0["axis"]._id_92D5 = ::_id_54E1;
    level._id_54D0["axis"]._id_73E6 = ::_id_54DC;
    level._id_54D0["axis"]._id_2381 = ::_id_54D9;
}

set_axis_ents_dont_interpolate()
{
    var_0 = _id_0502::_id_4627( game["defenders"] );

    if ( isdefined( var_0 ) )
    {
        foreach ( var_2 in var_0 )
            var_2 dontinterpolatesafe();
    }

    if ( isdefined( level.introvignette_axis_struct._id_272F ) )
        level.introvignette_axis_struct._id_272F dontinterpolatesafe();

    foreach ( var_5 in level._id_54D0["axis"]._id_8CA7 )
    {
        if ( isdefined( var_5 ) && isdefined( var_5._id_13B3 ) )
            var_5._id_13B3 dontinterpolatesafe();
    }

    if ( isdefined( level.introvignette_axis_struct._id_702B ) )
        level.introvignette_axis_struct._id_702B dontinterpolatesafe();

    if ( isdefined( level.introvignette_axis_struct._id_702C ) )
        level.introvignette_axis_struct._id_702C dontinterpolatesafe();

    if ( isdefined( level.introvignette_axis_struct.switch01 ) )
        level.introvignette_axis_struct.switch01 dontinterpolatesafe();

    if ( isdefined( level.introvignette_axis_struct.cart01 ) )
        level.introvignette_axis_struct.cart01 dontinterpolatesafe();

    foreach ( var_8 in level.introvignette_axis_struct.axis_soldiers )
    {
        if ( isdefined( var_8 ) )
            var_8 dontinterpolatesafe();
    }

    foreach ( var_11 in level.introvignette_axis_struct._id_A9E7 )
    {
        if ( isdefined( var_11 ) )
            var_11 dontinterpolatesafe();
    }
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
        foreach ( var_3 in var_1 )
        {
            if ( isalive( var_3 ) )
                var_3 _meth_866F( 2, 1, 1 );
        }
    }

    set_axis_ents_dont_interpolate();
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
                var_3 _meth_806B( level._id_A4B5["intensity"], level._id_A4B5["falloff"], level._id_A4B5["scaleX"], level._id_A4B5["scaleY"], level._id_A4B5["squareAspectRatio"] );
        }
    }

    var_7 = [];
    var_7 = _id_0505::_id_3187( var_7, 8, 40, 8.0, 16.0, 0.0 );
    var_7 = _id_0505::_id_3187( var_7, 8, 500, 8.0, 16.0, 1.0 );
    thread _id_0505::_id_3188( var_0, var_7 );
    self _meth_83C6( "mp_raid_dlc4" );
    self _meth_8483( "mp_raid_dlc4_intro" );
    var_8 = _func_21F( "axis_intro_light", "targetname" );

    foreach ( var_10 in var_8 )
        var_10 _meth_83FA( "lightpart", "on" );
}

_id_1480( var_0 )
{
    set_axis_ents_dont_interpolate();
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 10, 60, 8.0, 16.0, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    self _meth_83C6( "mp_raid_dlc4" );
}

_id_1481( var_0 )
{
    set_axis_ents_dont_interpolate();
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 8, 500, 8.0, 16.0, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    self _meth_83C6( "mp_raid_dlc4" );
}

_id_1482( var_0 )
{
    set_axis_ents_dont_interpolate();
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 5, 100, 8.0, 16.0, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    self _meth_83C6( "mp_raid_dlc4" );
}

_id_1483( var_0 )
{
    set_axis_ents_dont_interpolate();
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 10, 750, 8.0, 16.0, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    self _meth_83C6( "mp_raid_dlc4" );
}

_id_54E1()
{
    level.introvignette_axis_struct = spawnstruct();
    var_0 = common_scripts\utility::_id_46B5( "anim_axis_intro", "targetname" );
    var_1 = var_0.origin;
    var_2 = var_0.angles;
    var_3 = level._id_54D0["axis"]._id_8CA7;
    var_4 = [];
    var_5 = [ "mp_raids_dlc4_axis_intro_guy01", "mp_raids_dlc4_axis_intro_guy02", "mp_raids_dlc4_axis_intro_guy03", "mp_raids_dlc4_axis_intro_guy04", "mp_raids_dlc4_axis_intro_guy05", "mp_raids_dlc4_axis_intro_guy06" ];

    foreach ( var_7 in var_3 )
        var_4[var_4.size] = var_7._id_13B3;

    var_0 thread continue_multi_shot_anims( var_5, var_4, 5, "_shot0", "axis" );
    var_3[1].forceweaponless = 1;
    var_9 = spawn( "weapon_teslagunmtx_mp", ( 0, 0, 0 ), 1 );
    var_9 _meth_8055( var_4[1], "tag_weapon_right", ( 0, 0, 0 ), ( 0, 0, 0 ) );
    var_10 = [ "mp_raids_dlc4_axis_intro_guy07", "mp_raids_dlc4_axis_intro_guy08" ];
    var_11 = [];
    var_12 = [];
    var_12[var_12.size] = var_9;
    var_13 = "stg44_mp";

    foreach ( var_17, var_15 in var_10 )
    {
        var_16 = spawn( "script_model", var_1 );
        var_16.team = "allies";
        var_16._id_267E = _func_283();
        var_16 _meth_84C7( var_16._id_267E, "axis" );
        var_9 = spawn( "weapon_" + var_13, ( 0, 0, 0 ), 1 );
        var_9 _meth_8055( var_16, "tag_weapon_right", ( 0, 0, 0 ), ( 0, 0, 0 ) );
        var_12[var_12.size] = var_9;
        var_16 _meth_8495( var_15, var_1, var_2 );
        var_11[var_11.size] = var_16;
    }

    var_0 thread continue_multi_shot_anims( var_10, var_11, 5, "_shot0", "axis" );
    var_11[1] attach( "npc_zom_elek_01", "TAG_WEAPON_LEFT" );
    var_18 = spawn( "script_model", var_1 );
    var_18 setmodel( "hub_lootcrate_a" );
    var_19 = "mp_raids_dlc4_axis_intro_crate01";
    var_18 _meth_8495( var_19, var_1, var_2 );
    var_0 thread continue_multi_shot_anim( var_19, var_18, 5, "_shot0", "axis" );
    var_20 = spawn( "script_model", var_1 );
    var_20 setmodel( "usa_fighter_thunderbolt_mp" );
    var_21 = "mp_raids_dlc4_axis_intro_plane01";
    var_20 _meth_8495( var_21, var_1, var_2 );
    var_0 thread continue_multi_shot_anim( var_21, var_20, 5, "_shot0", "axis" );
    var_22 = spawn( "script_model", var_1 );
    var_22 setmodel( "usa_fighter_thunderbolt_mp" );
    var_23 = "mp_raids_dlc4_axis_intro_plane02";
    var_22 _meth_8495( var_23, var_1, var_2 );
    var_0 thread continue_multi_shot_anim( var_23, var_22, 5, "_shot0", "axis" );
    var_24 = spawn( "script_model", var_1 );
    var_24 setmodel( "zmi_artillery_switch" );
    var_25 = "mp_raids_dlc4_axis_intro_switch01";
    var_24 _meth_8495( var_25, var_1, var_2 );
    var_0 thread continue_multi_shot_anim( var_25, var_24, 5, "_shot0", "axis" );
    var_26 = spawn( "script_model", var_1 );
    var_26 setmodel( "swf_transport_cart_01" );
    var_27 = "mp_raids_dlc4_axis_intro_cart01";
    var_26 _meth_8495( var_27, var_1, var_2 );
    var_0 thread continue_multi_shot_anim( var_27, var_26, 5, "_shot0", "axis" );
    level.introvignette_axis_struct._id_272F = var_18;
    level.introvignette_axis_struct._id_702B = var_20;
    level.introvignette_axis_struct._id_702C = var_22;
    level.introvignette_axis_struct.switch01 = var_24;
    level.introvignette_axis_struct.cart01 = var_26;
    level.introvignette_axis_struct.axis_soldiers = var_11;
    level.introvignette_axis_struct._id_A9E7 = var_12;
}

continue_multi_shot_anim( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = self.origin;
    var_6 = self.angles;

    for ( var_7 = 1; var_7 < var_2; var_7++ )
    {
        level waittill( "next_shot_anim_" + var_4 );
        var_1 animscripts\notetracks_common::_id_831D( var_0 + var_3 + ( var_7 + 1 ), var_5, var_6 );
    }
}

continue_multi_shot_anims( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = self.origin;
    var_6 = self.angles;

    for ( var_7 = 1; var_7 < var_2; var_7++ )
    {
        level waittill( "next_shot_anim_" + var_4 );

        foreach ( var_10, var_9 in var_1 )
            var_9 _meth_8495( var_0[var_10] + var_3 + ( var_7 + 1 ), var_5, var_6 );
    }
}

_id_54D9()
{
    var_0 = level.introvignette_axis_struct._id_272F;
    var_1 = level.introvignette_axis_struct._id_702B;
    var_2 = level.introvignette_axis_struct._id_702C;
    var_3 = level.introvignette_axis_struct.switch01;
    var_4 = level.introvignette_axis_struct.cart01;
    var_5 = level.introvignette_axis_struct.axis_soldiers;
    var_6 = level.introvignette_axis_struct._id_A9E7;
    var_0 delete();
    var_1 delete();
    var_2 delete();
    var_3 delete();
    var_4 delete();
    common_scripts\utility::_id_0F71( var_5, ::delete );
    common_scripts\utility::_id_0F71( var_6, ::delete );
    var_7 = _id_0502::_id_4627( game["defenders"] );
    level._id_A4B5["intensity"] = 0.2;
    level._id_A4B5["falloff"] = 1.2;
    level._id_A4B5["scaleX"] = 1;
    level._id_A4B5["scaleY"] = 1;
    level._id_A4B5["squareAspectRatio"] = 0;
    level._id_A4B5["lerpDuration"] = 0.1;

    if ( isdefined( var_7 ) )
    {
        foreach ( var_9 in var_7 )
        {
            if ( isalive( var_9 ) )
            {
                var_9 _meth_806B( level._id_A4B5["intensity"], level._id_A4B5["falloff"], level._id_A4B5["scaleX"], level._id_A4B5["scaleY"], level._id_A4B5["squareAspectRatio"] );
                var_9 _meth_866F( 0.35, 0, 0 );
                var_9 _meth_83C6( "mp_raid_dlc4" );
                var_9 _meth_82D8( "", 0.0 );
                var_9 _meth_8470( "", 0.0 );
                var_9 _meth_8483( "" );
            }
        }
    }

    var_11 = _func_21F( "axis_intro_light", "targetname" );

    foreach ( var_13 in var_11 )
        var_13 _meth_83FA( "lightpart", "off" );
}

_id_7FB4()
{
    thread bellanimationthink();
    var_0 = common_scripts\utility::_id_46B5( "truck_push_node", "targetname" );
    var_1 = _func_18E( "truck_push", "script_noteworthy" );
    var_2 = _func_18E( var_1.target, "targetname" );
    var_2 _meth_8055( var_1, "truck" );
    var_3 = _func_18E( "tank_push_trigger", "script_noteworthy" );
    var_4 = _func_18E( "obj1_tankpush_kill", "targetname" );
    level waittill( "tank_push" );

    foreach ( var_6 in level.players )
    {
        if ( isalive( var_6 ) && var_6 istouching( var_4 ) )
            var_6 _meth_8059( 999999, var_6.origin );

        if ( isdefined( var_6._id_872A ) )
        {
            if ( var_6._id_872A istouching( var_2 ) || var_6._id_872A istouching( var_4 ) )
                level _id_052C::_id_2D54( var_6._id_872A );
        }
    }

    var_1 _meth_8495( "mp_raids_dlc4_halftrack_push", var_1.origin, var_1.angles );
    _id_0378::_id_8D74( "aud_tank_push_truck", var_1 );
}

runfanrotate()
{
    var_0 = getentarray( "fan_vault_rotate", "script_noteworthy" );

    foreach ( var_2 in var_0 )
        var_2 thread fanrotate();
}

fanrotate()
{
    level endon( "game_ended" );
    var_0 = 20;

    for (;;)
    {
        self _meth_83E5( ( 360, 0, 0 ), var_0 );
        wait( var_0 );
    }
}

_id_6C8C()
{
    _id_0505::_id_5325();
    var_0 = [ "mp_raids_dlc4_ally_outro_cam_shot1", "mp_raids_dlc4_ally_outro_cam_shot2" ];
    var_1 = [ ::_id_6C87, ::_id_6C88 ];
    level._id_6C86["allies"]._id_08F2 = "attackers";
    level._id_6C86["allies"]._id_8F53 = common_scripts\utility::_id_46B5( "anim_allies_win_outro", "targetname" );
    level._id_6C86["allies"]._id_8097 = 12.0;
    level._id_6C86["allies"]._id_1F03 = var_0;
    level._id_6C86["allies"]._id_1F05 = var_1;
    level._id_6C86["allies"]._id_92D5 = ::_id_6C8D;
    level._id_6C86["allies"]._id_2381 = ::_id_6C8B;
    level._id_6C86["allies"]._id_1F06 = "genericprop_x3";
    level._id_6C86["allies"]._id_1F08 = "j_prop_1";
    level.outro_weapons = [];
    level.outro_weapons[level.outro_weapons.size] = outrovignette_allies_spawn_weapon( "thompson_mp" );
    level.outro_weapons[level.outro_weapons.size] = outrovignette_allies_spawn_weapon( "bar_mp" );
    level.outro_weapons[level.outro_weapons.size] = outrovignette_allies_spawn_weapon( "m1911_mp" );
    level.outro_weapons[level.outro_weapons.size] = outrovignette_allies_spawn_weapon( "m1919_mp" );
    level.outro_weapons[level.outro_weapons.size] = outrovignette_allies_spawn_weapon( "teslagunmtx_mp" );
    thread outro_vignette_allies_late_setup();
}

outro_vignette_allies_late_setup()
{
    wait 10;

    foreach ( var_1 in level.players )
        var_1 _meth_8512( "thompson_mp", "bar_mp", "m1911_mp", "m1919_mp", "teslagunmtx_mp" );

    _id_04FF::_id_6982( "tank_escort" );

    foreach ( var_1 in level.players )
        var_1 _meth_8512( "thompson_mp", "bar_mp", "m1911_mp", "m1919_mp", "teslagunmtx_mp" );
}

_id_6C87( var_0 )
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
                var_2 _meth_806B( level._id_A4B5["intensity"], level._id_A4B5["falloff"], level._id_A4B5["scaleX"], level._id_A4B5["scaleY"], level._id_A4B5["squareAspectRatio"] );
        }
    }

    var_6 = [];
    var_6 = _id_0505::_id_3187( var_6, 3, 300, 8.0, 16.0, 0.0 );
    thread _id_0505::_id_3188( var_0, var_6 );
    self _meth_83C6( "mp_raid_dlc4" );
    self _meth_8483( "mp_raid_dlc4" );
    var_7 = _func_21F( "allies_outro_light", "targetname" );

    foreach ( var_9 in var_7 )
        var_9 _meth_83FA( "lightpart", "on" );
}

_id_6C88( var_0 )
{
    level notify( "next_camera" );
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 10, 700, 8.0, 16.0, 0.0 );
    var_1 = _id_0505::_id_3187( var_1, 1, 700, 8.0, 16.0, 2.0 );
    var_1 = _id_0505::_id_3187( var_1, 3, 100, 8.0, 16.0, 4.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
}

_id_6C8D()
{
    level notify( "allied_win_outro_start" );
    _id_0378::_id_8D74( "aud_allies_victory_sfx" );
    level.outrovignette_ally_struct = spawnstruct();
    var_0 = common_scripts\utility::_id_46B5( "anim_allies_win_outro", "targetname" );
    var_1 = var_0.origin;
    var_2 = var_0.angles;
    var_3 = [ "mp_raids_dlc4_ally_outro_guy1", "mp_raids_dlc4_ally_outro_guy2", "mp_raids_dlc4_ally_outro_guy3", "mp_raids_dlc4_ally_outro_guy4", "mp_raids_dlc4_ally_outro_guy5", "mp_raids_dlc4_ally_outro_guy6" ];
    var_4 = [];
    var_5 = _id_0502::_id_4627( game["attackers"] );

    foreach ( var_9, var_7 in var_3 )
    {
        var_8 = spawn( "script_model", var_1 );
        var_8.team = "allies";

        if ( var_9 >= var_5.size )
        {
            var_8._id_267E = [ 1, 1, 1, 1, 1, 1 ];
            var_8 _meth_84C7( var_8._id_267E, "allies" );
        }
        else
            var_8 _meth_84C7( var_5[var_9]._id_267E, "allies" );

        switch ( var_9 )
        {
            case 0:
                outrovignette_allies_assign_weapon( level.outro_weapons[0], var_8 );
                break;
            case 1:
                outrovignette_allies_assign_weapon( level.outro_weapons[1], var_8 );
                break;
            case 3:
                outrovignette_allies_assign_weapon( level.outro_weapons[2], var_8 );
                break;
            case 4:
                outrovignette_allies_assign_weapon( level.outro_weapons[3], var_8 );
                break;
            case 5:
                outrovignette_allies_assign_weapon( level.outro_weapons[4], var_8 );
                break;
        }

        var_8 animscripts\notetracks_common::_id_831D( var_7, var_1, var_2 );
        var_4[var_4.size] = var_8;
    }

    var_10 = spawn( "script_model", var_1 );
    var_10 setmodel( "vehicle_usa_tank_sherman_75mm_hatch" );
    var_10 animscripts\notetracks_common::_id_831D( "mp_raids_dlc4_ally_outro_tank", var_1, var_2 );

    foreach ( var_12 in level._id_97C5 )
    {
        var_12 _meth_805C();
        var_12._id_9EDD _meth_805C();
    }

    var_14 = _func_18E( "axis_outro_bell", "targetname" );
    var_14 animscripts\notetracks_common::_id_831D( "mp_raids_dlc4_ally_outro_bell", var_1, var_2 );
    var_14 thread outrovignette_allies_switch_model();
    var_15 = [ "mp_raids_dlc4_ally_outro_cable_front", "mp_raids_dlc4_ally_outro_cable_rear", "mp_raids_dlc4_ally_outro_cable_right", "mp_raids_dlc4_ally_outro_cable_left" ];
    var_16 = [];

    foreach ( var_18 in var_15 )
    {
        var_19 = spawn( "script_model", var_1 );
        var_19 setmodel( "nazi_bell_01_cable" );
        var_19 animscripts\notetracks_common::_id_831D( var_18, var_1, var_2 );
        var_16[var_16.size] = var_19;
    }

    level.outrovignette_ally_struct.ally_soldiers = var_4;
    level.outrovignette_ally_struct._id_9600 = var_10;
    level.outrovignette_ally_struct.bell = var_14;
    level.outrovignette_ally_struct.cable_models = var_16;
}

outrovignette_allies_spawn_weapon( var_0 )
{
    var_1 = spawn( "weapon_" + var_0, ( 0, 0, 0 ), 1 );
    return var_1;
}

outrovignette_allies_assign_weapon( var_0, var_1 )
{
    var_0 _meth_8055( var_1, "tag_weapon_right", ( 0, 0, 0 ), ( 0, 0, 0 ) );
}

outrovignette_allies_switch_model()
{
    level waittill( "next_camera" );
    wait 2.2;
    self setmodel( "swf_german_bell_01_destroyed" );
}

_id_6C8B()
{
    var_0 = level.outrovignette_ally_struct._id_9600;
    var_1 = level.outrovignette_ally_struct.ally_soldiers;
    var_2 = level.outrovignette_ally_struct.bell;
    var_3 = level.outrovignette_ally_struct.cable_models;
    var_2 setmodel( "swf_german_bell_01" );
    common_scripts\utility::_id_0F71( var_1, ::delete );
    common_scripts\utility::_id_0F71( var_3, ::delete );
    var_0 delete();

    foreach ( var_5 in level._id_97C5 )
    {
        var_5 _meth_805B();
        var_5._id_9EDD _meth_805B();
    }

    if ( isdefined( level.players ) )
    {
        foreach ( var_8 in level.players )
        {
            if ( isalive( var_8 ) )
            {
                var_8 _meth_806B( level._id_A4B5["intensity"], level._id_A4B5["falloff"], level._id_A4B5["scaleX"], level._id_A4B5["scaleY"], level._id_A4B5["squareAspectRatio"] );
                var_8 _meth_866F( 0.35, 0, 0 );
                var_8 _meth_83C6( "mp_raid_dlc4" );
                var_8 _meth_82D8( "", 0.0 );
                var_8 _meth_8470( "", 0.0 );
            }
        }
    }

    var_10 = _func_21F( "allies_outro_light", "targetname" );

    foreach ( var_12 in var_10 )
        var_12 _meth_83FA( "lightpart", "off" );
}

_id_6C93()
{
    _id_0505::_id_5325();
    var_0 = [ "mp_raids_dlc4_axis_outro_shot_01_camera_01", "mp_raids_dlc4_axis_outro_shot_01_camera_02" ];
    var_1 = [ ::_id_6C8E, ::_id_6C8F ];
    level._id_6C86["axis"]._id_08F2 = "attackers";
    level._id_6C86["axis"]._id_8F53 = common_scripts\utility::_id_46B5( "anim_axis_win_outro", "targetname" );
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
                var_2 _meth_806B( level._id_A4B5["intensity"], level._id_A4B5["falloff"], level._id_A4B5["scaleX"], level._id_A4B5["scaleY"], level._id_A4B5["squareAspectRatio"] );
        }
    }

    var_6 = [];
    var_6 = _id_0505::_id_3187( var_6, 2, 47, 8.0, 16.0, 0.0 );
    thread _id_0505::_id_3188( var_0, var_6 );
    self _meth_8483( "mp_raid_dlc4_axis_outro" );
    self _meth_83C6( "mp_raid_dlc4_axis_outro" );
    var_7 = _func_21F( "axis_outro_light", "targetname" );

    foreach ( var_9 in var_7 )
        var_9 _meth_83FA( "lightpart", "on" );
}

_id_6C8F( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 1, 150, 8.0, 8.0, 0 );
    thread _id_0505::_id_3188( var_0, var_1 );
}

_id_6C94()
{
    level.outrovignette_axis_struct = spawnstruct();
    _id_0378::_id_8D74( "aud_axis_victory_sfx" );
    var_0 = common_scripts\utility::_id_46B5( "anim_axis_win_outro", "targetname" );
    var_1 = var_0.origin;
    var_2 = var_0.angles;
    var_3 = [ "mp_raids_dlc4_axis_outro_shot_01_ally_01", "mp_raids_dlc4_axis_outro_shot_01_ally_02", "mp_raids_dlc4_axis_outro_shot_01_ally_03", "mp_raids_dlc4_axis_outro_shot_01_ally_04", "mp_raids_dlc4_axis_outro_shot_01_ally_05", "mp_raids_dlc4_axis_outro_shot_01_ally_06" ];
    var_4 = [];
    var_5 = _id_0502::_id_4627( game["attackers"] );

    foreach ( var_10, var_7 in var_3 )
    {
        var_8 = spawn( "script_model", var_1 );
        var_8.team = "allies";
        var_9 = var_10 >= var_5.size || var_10 == 0;

        if ( var_9 )
        {
            var_8._id_267E = [ 1, 1, 1, 1, 1, 1 ];
            var_8 _meth_84C7( var_8._id_267E, "allies" );
        }
        else
            var_8 _meth_84C7( var_5[var_10]._id_267E, "allies" );

        var_8 animscripts\notetracks_common::_id_831D( var_7, var_1, var_2 );
        var_4[var_4.size] = var_8;
    }

    var_11 = [];
    var_12 = [ "mp_raids_dlc4_axis_outro_shot_01_axis_01", "mp_raids_dlc4_axis_outro_shot_01_axis_02", "mp_raids_dlc4_axis_outro_shot_01_axis_04", "mp_raids_dlc4_axis_outro_shot_01_axis_05" ];
    var_13 = _id_0502::_id_4627( game["defenders"] );

    foreach ( var_10, var_15 in var_12 )
    {
        var_16 = "stg44_mp";
        var_8 = spawn( "script_model", var_1 );
        var_8.team = "axis";

        if ( var_10 >= var_13.size )
        {
            var_8._id_267E = [ 2, 1, 2, 2, 2, 0 ];
            var_8 _meth_84C7( var_8._id_267E, "axis" );
        }
        else
            var_8 _meth_84C7( var_13[var_10]._id_267E, "axis" );

        var_8 animscripts\notetracks_common::_id_831D( var_15, var_1, var_2 );
        var_11[var_11.size] = var_8;
    }

    var_17 = spawn( "script_model", var_1 );
    var_17 setmodel( "zom_hero_straub_wholebody" );
    var_17._id_00B9 = spawn( "script_model", var_1 );
    var_17._id_00B9 setmodel( "mp_head_joyce_hub" );
    var_17._id_00B9 _meth_8055( var_17, "J_Neck", ( -13.2, 0, 0 ), ( 0, 0, 0 ) );
    var_17.goggles = spawn( "script_model", var_1 );
    var_17.goggles setmodel( "zom_auergog_org1" );
    var_17.goggles _meth_8055( var_17._id_00B9, "J_Head", ( 0, 0, 0 ), ( 0, 0, 0 ) );
    var_18 = "mp_raids_dlc4_axis_outro_shot_01_axis_03";
    var_17 animscripts\notetracks_common::_id_831D( var_18, var_1, var_2 );
    var_11[var_11.size] = var_17;
    var_11[var_11.size] = var_17._id_00B9;
    var_11[var_11.size] = var_17.goggles;
    var_19 = [ "mp_raids_dlc4_axis_outro_shot_01_rope_01", "mp_raids_dlc4_axis_outro_shot_01_rope_02", "mp_raids_dlc4_axis_outro_shot_01_rope_03" ];
    var_20 = [];

    foreach ( var_22 in var_19 )
    {
        var_23 = spawn( "script_model", var_1 );
        var_23 setmodel( "zbr_drop_pod_02_cable" );
        var_23 animscripts\notetracks_common::_id_831D( var_22, var_1, var_2 );
        var_20[var_20.size] = var_23;
    }

    var_25 = _func_18E( "axis_outro_door", "targetname" );
    var_25 _meth_805C();
    level.outrovignette_axis_struct.ally_soldiers = var_4;
    level.outrovignette_axis_struct.axis_soldiers = var_11;
    level.outrovignette_axis_struct.rope_models = var_20;
}

_id_6C92()
{
    var_0 = level.outrovignette_axis_struct.ally_soldiers;
    var_1 = level.outrovignette_axis_struct.axis_soldiers;
    var_2 = level.outrovignette_axis_struct.rope_models;
    common_scripts\utility::_id_0F71( var_0, ::delete );
    common_scripts\utility::_id_0F71( var_1, ::delete );
    common_scripts\utility::_id_0F71( var_2, ::delete );
    var_3 = _func_18E( "axis_outro_door", "targetname" );
    var_3 _meth_805B();
    level._id_A4B5["intensity"] = 0.2;
    level._id_A4B5["falloff"] = 1.2;
    level._id_A4B5["scaleX"] = 1;
    level._id_A4B5["scaleY"] = 1;
    level._id_A4B5["squareAspectRatio"] = 0;
    level._id_A4B5["lerpDuration"] = 0.1;

    if ( isdefined( level.players ) )
    {
        foreach ( var_5 in level.players )
        {
            if ( isalive( var_5 ) )
            {
                var_5 _meth_806B( level._id_A4B5["intensity"], level._id_A4B5["falloff"], level._id_A4B5["scaleX"], level._id_A4B5["scaleY"], level._id_A4B5["squareAspectRatio"] );
                var_5 _meth_866F( 0.35, 0, 0 );
                var_5 _meth_83C6( "mp_raid_dlc4" );
                var_5 _meth_8483( "mp_raid_dlc4" );
            }
        }
    }

    var_7 = _func_21F( "axis_outro_light", "targetname" );

    foreach ( var_9 in var_7 )
        var_9 _meth_83FA( "lightpart", "off" );
}

_id_7F7D()
{

}

_id_7FCF()
{
    _func_2E9( "A", "A", "A" );
    level waittill( "breach_done" );
    level thread _id_0502::_id_90A7( "B", "A", 20, "B", "B" );
    level waittill( "tank_checkpoint_1" );
    thread deactivatepickupbox( "defender_pickups_a" );
    thread deactivatepickupbox( "attacker_pickups_a" );
    thread activatepickupbox( "defender_pickups_b" );
    thread activatepickupbox( "attacker_pickups_b" );
    _id_0502::_id_90A4( "C", "C" );
    level waittill( "tank_checkpoint_2" );
    thread deactivatepickupbox( "defender_pickups_b" );
    thread deactivatepickupbox( "attacker_pickups_b" );
    thread activatepickupbox( "defender_pickups_c" );
    thread activatepickupbox( "attacker_pickups_c" );
    _id_0502::_id_90A4( "D", "D" );
    level waittill( "tank_checkpoint_3" );
    _id_0502::_id_90A4( "E", "E" );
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
    _id_04F4::_id_8BEF( [ "allies_A", "axis_A" ] );
    level waittill( "breach_done" );
    level thread _id_04F4::_id_9C77( "allies_B", 20 );
    _id_04F4::_id_863D( "axis_A", "inactive" );
    _id_04F4::_id_7D4E();
    _id_04F4::_id_8BEF( [ "allies_B", "axis_B" ] );
    level waittill( "tank_checkpoint_1" );
    level thread _id_04F4::_id_9C77( "allies_C", 20 );
    _id_04F4::_id_863D( "axis_B", "inactive" );
    _id_04F4::_id_7D4E();
    _id_04F4::_id_8BEF( [ "allies_C", "axis_C" ] );
    level waittill( "tank_checkpoint_2" );
    level thread _id_04F4::_id_9C77( "allies_D", 20 );
    _id_04F4::_id_863D( "axis_C", "inactive" );
    _id_04F4::_id_7D4E();
    _id_04F4::_id_8BEF( [ "allies_D", "axis_D" ] );
    level waittill( "tank_checkpoint_3" );
    level thread _id_04F4::_id_9C77( "allies_E", 20 );
    _id_04F4::_id_863D( "axis_D", "inactive" );
    _id_04F4::_id_7D4E();
    _id_04F4::_id_8BEF( [ "allies_E", "axis_E" ] );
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
    waittillframeend;
    runbreachobjective();
    _id_0502::_id_7B35();
    runacquireobjective();
    _id_0502::_id_7B35();
    runescortobjective();
    _id_0502::_id_7B35();
    _id_0502::_id_7F9A();
}

runpreobjective()
{
    level notify( "tank_move_to_bridge" );

    if ( !isdefined( level._id_79C2._id_97C0 ) )
        level._id_79C2._id_97C0 = [];

    level._id_79C2._id_97C0["tank_move_to_bridge"] = 1;
    wait 10;
    level notify( "tank_move_to_ammo_dump" );

    if ( !isdefined( level._id_79C2._id_97C0 ) )
        level._id_79C2._id_97C0 = [];

    level._id_79C2._id_97C0["tank_move_to_ammo_dump"] = 1;
}

runbreachobjective()
{
    _id_0502::_id_697F( "breach" );
    _func_032( "ui_raid_objective_index_allies", 0 );
    _func_032( "ui_raid_objective_index_axis", 3 );
    _id_04FF::_id_6972( "breach" );
    maps\mp\_utility::gameflagwait( "prematch_done" );
    _id_0502::_id_86DE( _id_0501::_id_4647( "bomb_objectiveTime" ), 1 );
    _id_04FF::_id_6982( "breach" );
    level notify( "tank_move_to_tunnell" );
    level notify( "breach_done" );
}

onbombexplode( var_0 )
{
    _id_04FF::_id_6981( "breach", undefined, 0 );
    _id_04FF::_id_6981( "breach_01", undefined, 0 );
    _id_04FF::_id_6981( "breach_02", undefined, 0 );
    _id_04FF::_id_6935( "breach_01" );
    _id_04FF::_id_6935( "breach_02" );
    level _id_04FF::_id_79B3( "breach_01" );
    level _id_04FF::_id_79B3( "breach_02" );
    removebreakables( "breach_delete" );
}

runacquireobjective()
{
    waitframe();
    _id_0502::_id_697F( "acquire_tech" );
    thread tankbreakables();
    _func_032( "ui_raid_objective_index_allies", 1 );
    _func_032( "ui_raid_objective_index_axis", 4 );
    thread activatepickupbox( "defender_pickups_a" );
    thread monitorsecretweaponunlock();
    var_0 = getentarray( "relayPickupZone", "script_noteworthy" );

    foreach ( var_2 in var_0 )
        thread randomizepickuplocation( var_2 );

    _id_04FF::_id_6972( "acquire_tech" );
    _id_0502::_id_86DE( _id_0501::_id_4647( "ctf_objectiveTime" ), 2 );
    level _id_04FF::_id_79B3( "breach_01" );
    level _id_04FF::_id_79B3( "breach_02" );
    _func_226( &"add_image_timer_hack", 0 );
    _id_04FF::_id_6982( "acquire_tech" );
    level notify( "acquire_done" );
}

randomizepickuplocation( var_0 )
{
    if ( common_scripts\utility::_id_24A6() )
        return;

    if ( var_0._id_81E1 == 1 )
        var_1 = "weapon_location_b";
    else
        var_1 = "plans_location_b";

    var_2 = getentarray( var_0.target, "targetname" );
    var_3 = common_scripts\utility::_id_46B7( var_0.target, "targetname" );
    var_4 = common_scripts\utility::_id_0F73( var_2, var_3 );
    var_4 = common_scripts\utility::_id_0F6F( var_4, var_0 );
    var_5 = common_scripts\utility::_id_46B5( var_1, "targetname" );
    var_6 = var_5.origin - var_0.origin;

    foreach ( var_8 in var_4 )
        var_8.origin = var_8.origin + var_6;
}

runescortobjective()
{
    _id_0502::_id_697F( "tank_escort" );
    _func_032( "ui_raid_objective_index_allies", 2 );
    _func_032( "ui_raid_objective_index_axis", 5 );
    _id_04FF::_id_6972( "tank_escort" );
    _id_0502::_id_86DE( _id_0501::_id_4647( "escort_objectiveTime" ), 3 );
    _id_04FF::_id_6982( "tank_escort" );
}

monitorsecretweaponunlock()
{
    level waittill( "unlockSecretWeapon" );
    thread activatepickupbox( "attacker_pickups_a" );
}

activatepickupbox( var_0 )
{
    var_1 = _func_18E( var_0, "targetname" );
    var_2 = common_scripts\utility::_id_46B7( "special_weapon", "targetname" );

    foreach ( var_4 in level.players )
        var_4 _meth_8512( "teslagun_war_regular_mp" );

    foreach ( var_7 in var_2 )
    {
        if ( var_7._id_272F istouching( var_1 ) )
            var_7 _id_0490::enablespecialweaponpickup();
    }
}

deactivatepickupbox( var_0 )
{
    var_1 = _func_18E( var_0, "targetname" );
    var_2 = common_scripts\utility::_id_46B7( "special_weapon", "targetname" );

    foreach ( var_4 in var_2 )
    {
        if ( var_4._id_272F istouching( var_1 ) )
            var_4 _id_0490::disablespecialweaponpickup();
    }
}

tankbreakables()
{
    level waittill( "break_boxes_01" );
    removebreakables( "tank_boxes_01" );
    level waittill( "break_boxes_02" );
    removebreakables( "tank_boxes_02" );
    level waittill( "break_boxes_03" );
    removebreakables( "tank_boxes_03" );
}

removebreakables( var_0 )
{
    var_1 = getentarray( var_0, "targetname" );

    foreach ( var_3 in var_1 )
    {
        var_3 _meth_805C();
        var_3 _meth_82C2();
    }
}

_id_1BB7( var_0 )
{
    var_1 = getentarray( var_0, "targetname" );
    var_2 = [];

    foreach ( var_4 in var_1 )
    {
        if ( !isdefined( var_4._id_0165 ) )
            continue;

        switch ( var_4._id_0165 )
        {
            case "delete":
                var_4 delete();
                break;
            case "animate":
                _id_1BB3( var_4, level._id_1BB5[var_0][var_4._id_81E1] );
                break;
            case "animate_hide":
                _id_1BB3( var_4, level._id_1BB5[var_0][var_4._id_81E1] );
                var_4 common_scripts\utility::_id_2CBE( 1, ::_meth_805C );
                break;
            default:
                break;
        }
    }
}

_id_1BB3( var_0, var_1 )
{
    var_2 = undefined;
    var_3 = 0;

    switch ( var_1 )
    {
        default:
            break;
        case "mp_raids_cobra_tank_crates_group_a_01b_start":
            var_2 = [ 0.05 ];
            break;
        case "mp_raids_cobra_tank_crates_group_a_01a_start":
            var_2 = [ 0.05 ];
            break;
        case "mp_raids_cobra_tank_crates_group_a_02b_start":
            var_2 = [ 1.05 ];
            var_3 = 0.9;
            break;
        case "mp_raids_cobra_tank_crates_group_a_02a_start":
            var_2 = [ 0.9 ];
            var_3 = 0.9;
            break;
        case "mp_raids_cobra_tank_crates_group_a_03b_start":
            var_2 = [ 1.45 ];
            var_3 = 1.5;
            break;
        case "mp_raids_cobra_tank_crates_group_a_03a_start":
            var_2 = [ 1.45 ];
            var_3 = 1.5;
            break;
        case "mp_raids_cobra_tank_crates_group_b_05a_start":
            var_2 = [ 0.05 ];
            break;
        case "mp_raids_cobra_tank_crates_group_b_04a_start":
            var_2 = [ 0.05 ];
            break;
        case "mp_raids_cobra_tank_crates_group_b_04b_start":
            var_3 = 0.1;
            var_2 = [ 0.2 ];
            break;
        case "mp_raids_cobra_tank_crates_group_b_05b_start":
            var_2 = [ 0.2 ];
            var_3 = 0.1;
            break;
        case "mp_raids_cobra_tank_crates_group_b_06a_start":
            var_2 = [ 0.05 ];
            var_3 = 0.1;
            break;
        case "mp_raids_cobra_tank_crates_group_b_01b_start":
            var_2 = [ 0.85 ];
            var_3 = 0.8;
            break;
        case "mp_raids_cobra_tank_crates_group_b_01a_start":
            var_2 = [ 0.95 ];
            var_3 = 0.8;
            break;
        case "mp_raids_cobra_tank_crates_group_b_02b_start":
            var_2 = [ 1.85 ];
            var_3 = 1.7;
            break;
        case "mp_raids_cobra_tank_crates_group_b_02a_start":
            var_2 = [ 1.8 ];
            var_3 = 1.7;
            break;
        case "mp_raids_cobra_tank_crates_group_b_03a_start":
            var_2 = [ 3.8 ];
            var_3 = 1.3;
            break;
        case "mp_raids_cobra_tank_crates_group_c_02a_start":
            var_2 = [ 1 ];
            var_3 = 1.0;
            break;
        case "mp_raids_cobra_tank_crates_group_c_02b_start":
            var_2 = [ 0.8 ];
            var_3 = 0.7;
            break;
        case "mp_raids_cobra_tank_crates_group_c_01b_start":
            var_2 = [ 0.05 ];
            var_3 = 0.0;
            break;
        case "mp_raids_cobra_tank_crates_group_c_01a_start":
            var_2 = [ 0.05 ];
            var_3 = 0.0;
            break;
    }

    var_0 thread breakobjectdisconnectpathnodes( var_0 );
    var_0 thread _id_1BBA( var_0, var_2 );
    var_0 thread _id_1BB6( var_0, var_1, var_3 );
}

breakobjectdisconnectpathnodes( var_0 )
{
    if ( !isdefined( var_0 ) || !isdefined( var_0.targetname ) )
        return;

    if ( var_0.targetname != "break_objects_C" || !isdefined( var_0.origin ) )
        return;

    var_1 = _func_0B8( var_0.origin, 512, 0, 128, "Begin" );

    foreach ( var_3 in var_1 )
    {
        if ( isdefined( var_3.target ) )
        {
            var_4 = _func_0B5( var_3.target, "targetname" );

            if ( isdefined( var_4 ) && isdefined( var_3 ) )
                _func_205( var_3, var_4 );
        }
    }
}

_id_1BB4()
{
    self notify( "objectiveAnimNotetracks" );
    self endon( "objectiveAnimNotetracks" );
    self endon( "death" );

    for (;;)
    {
        self waittill( "breakObject", var_0 );

        if ( var_0 == "end" )
            self delete();
    }
}

_id_1BB6( var_0, var_1, var_2 )
{
    if ( var_2 > 0 )
        wait( var_2 );

    var_0 setmodel( level._id_1BB9[var_0.model] );
    var_0 _meth_8278( var_1, "breakObject" );
    var_0 thread _id_1BB4();
}

_id_1BBA( var_0, var_1 )
{
    var_2 = 0;
    var_3 = _func_0A5( 0.05, 0.35 );

    if ( isdefined( var_1 ) && _func_0C0( var_1 ) )
    {
        foreach ( var_5 in var_1 )
        {
            wait( var_5 );
            var_0 _id_0378::_id_8D74( "aud_tank_break_crate" );
        }
    }
}

_id_1BB8()
{
    level._id_1BB9["dun_wood_crate_01"] = "dun_wood_single_crate_war_chunks";
    level._id_1BB9["rkt_wood_crate_01_b"] = "dun_wood_single_crate_war_chunks";
    level._id_1BB9["dun_wood_crate_01_blank"] = "dun_wood_single_crate_war_chunks";
    level._id_1BB9["dun_wood_crate_01_ammo"] = "dun_wood_single_crate_war_chunks";
    level._id_1BB9["swf_wood_crate_01"] = "swf_wood_single_crate_war_chunks_01";
    level._id_1BB9["swf_wood_crate_02"] = "swf_wood_single_crate_war_chunks_02";
    level._id_1BB5 = [];
    level._id_1BB5["break_objects_A"] = [ "mp_raids_cobra_tank_crates_group_c_01b_start", "mp_raids_cobra_tank_crates_group_c_01a_start" ];
    level._id_1BB5["break_objects_B"] = [ "mp_raids_cobra_tank_crates_group_c_02a_start", "mp_raids_cobra_tank_crates_group_c_02b_start", "mp_raids_cobra_tank_crates_group_c_01b_start", "mp_raids_cobra_tank_crates_group_c_01a_start" ];
    level._id_1BB5["break_objects_C"] = [ "mp_raids_cobra_tank_crates_group_c_02a_start", "mp_raids_cobra_tank_crates_group_c_02b_start", "mp_raids_cobra_tank_crates_group_c_01b_start", "mp_raids_cobra_tank_crates_group_c_01a_start" ];
    level._id_1BB5["break_objects_D"] = [ "mp_raids_cobra_tank_crates_group_c_02a_start", "mp_raids_cobra_tank_crates_group_c_02b_start", "mp_raids_cobra_tank_crates_group_c_01b_start", "mp_raids_cobra_tank_crates_group_c_01a_start" ];
}

_id_97DC( var_0, var_1 )
{
    level endon( "game_ended" );

    if ( isdefined( self._id_9716 ) && common_scripts\utility::_id_0F79( self._id_9716, var_0 ) )
        return;

    if ( isdefined( self._id_9696 ) && self._id_9696.targetname == var_0 )
    {
        self._id_9696._id_01A4._id_9827 = undefined;
        _id_97B3();
        return;
    }

    self notify( "stopRandomTankTargeting" );
    var_2 = getentarray( var_0, "targetname" );
    var_3 = [];

    foreach ( var_5 in var_2 )
    {
        if ( var_5.classname == "script_brushmodel" )
        {
            var_5 delete();
            continue;
        }

        var_3[var_3.size] = var_5;
    }

    self._id_9734 = 1;
    self._id_9696 = spawnstruct();
    self._id_9696.targetname = var_0;
    self._id_9696._id_01A4 = var_3[0];
    self._id_9696._id_9832 = var_3[0].origin + ( 0, 0, 75 );
    self _meth_825B( self._id_9696._id_9832 );
    self._id_9696._id_01A4 notify( "tank_targeting_ent" );
    self._id_9696._id_01A4._id_9827 = 1;
}

_id_9786( var_0, var_1 )
{
    level endon( "game_ended" );

    if ( !isdefined( self._id_9696 ) )
        return;

    while ( isdefined( self._id_9696 ) && !_id_0503::_id_57FA( self._id_9696._id_9832 ) )
        waitframe();

    if ( !isdefined( self._id_9696 ) )
        return;

    firevehicleturret_dlc4( self );
    self._id_9696._id_01A4 thread _id_4AFA();
    level notify( "escort_tank_fired_at_target" );

    if ( !isdefined( self._id_9716 ) )
        self._id_9716 = [];

    self._id_9716[self._id_9716.size] = var_0;
    wait 0.5;
    _id_97B3();
}

_id_4AFA()
{

}

_id_97B3()
{
    self._id_9696 = undefined;
    self._id_9734 = 0;
    self _meth_825D();
}

dontinterpolatesafe()
{
    if ( !isdefined( self.dontinterpolate_timestamp ) || gettime() > self.dontinterpolate_timestamp )
    {
        self.dontinterpolate_timestamp = gettime();
        self _meth_808C();
    }
}

bellanimationthink()
{
    thread finalebellthink();
    var_0 = common_scripts\utility::_id_46B5( "bell_arena_animorg", "targetname" );
    var_1 = var_0.origin;
    var_2 = var_0.angles;
    var_3 = _func_18E( "bell01", "targetname" );
    var_3 animscripts\notetracks_common::_id_831D( "mp_raids_dlc4_bell_idle", var_1, var_2 );
    var_4 = _func_18E( "bell_cable_front", "targetname" );
    var_5 = _func_18E( "bell_cable_left", "targetname" );
    var_6 = _func_18E( "bell_cable_right", "targetname" );
    var_7 = _func_18E( "bell_cable_rear", "targetname" );
    var_4 animscripts\notetracks_common::_id_831D( "mp_raids_dlc4_bell_cable_front_idle", var_1, var_2 );
    var_5 animscripts\notetracks_common::_id_831D( "mp_raids_dlc4_bell_cable_left_idle", var_1, var_2 );
    var_6 animscripts\notetracks_common::_id_831D( "mp_raids_dlc4_bell_cable_right_idle", var_1, var_2 );
    var_7 animscripts\notetracks_common::_id_831D( "mp_raids_dlc4_bell_cable_rear_idle", var_1, var_2 );

    while ( !isdefined( level._id_97C5 ) || level._id_97C5.size <= 0 )
        waitframe();

    var_8 = level._id_97C5[0];
    var_9 = _func_18E( "flakTarget3", "targetname" );

    while ( !isdefined( var_8._id_9696 ) || !isdefined( var_8._id_9696._id_01A4 ) || var_8._id_9696._id_01A4 != var_9 )
        wait 0.25;

    level waittill( "escort_tank_fired_at_target" );
    _id_0378::_id_8D74( "aud_tank_fires_at_bell", var_8 );
    wait 0.25;
    var_3 setmodel( "swf_german_bell_01_destroyed" );
    _id_0378::_id_8D74( "aud_bell_impact", var_3 );
    var_3 animscripts\notetracks_common::_id_831D( "mp_raids_dlc4_bell_destroy", var_1, var_2 );
    var_4 animscripts\notetracks_common::_id_831D( "mp_raids_dlc4_bell_cable_front_destroy", var_1, var_2 );
    var_5 animscripts\notetracks_common::_id_831D( "mp_raids_dlc4_bell_cable_left_destroy", var_1, var_2 );
    var_6 animscripts\notetracks_common::_id_831D( "mp_raids_dlc4_bell_cable_right_destroy", var_1, var_2 );
    var_7 animscripts\notetracks_common::_id_831D( "mp_raids_dlc4_bell_cable_rear_destroy", var_1, var_2 );
    wait 9;
    var_3 animscripts\notetracks_common::_id_831D( "mp_raids_dlc4_bell_destroyed_idle", var_1, var_2 );
    var_4 animscripts\notetracks_common::_id_831D( "mp_raids_dlc4_bell_cable_front_destroyed_idle", var_1, var_2 );
    var_5 animscripts\notetracks_common::_id_831D( "mp_raids_dlc4_bell_cable_left_destroyed_idle", var_1, var_2 );
    var_6 animscripts\notetracks_common::_id_831D( "mp_raids_dlc4_bell_cable_right_destroyed_idle", var_1, var_2 );
    var_7 animscripts\notetracks_common::_id_831D( "mp_raids_dlc4_bell_cable_rear_destroyed_idle", var_1, var_2 );
}

finalebellthink()
{
    var_0 = common_scripts\utility::_id_46B5( "anim_allies_win_outro", "targetname" );
    var_1 = var_0.origin;
    var_2 = var_0.angles;
    var_3 = _func_18E( "axis_outro_bell", "targetname" );
    var_3 animscripts\notetracks_common::_id_831D( "mp_raids_dlc4_bell_idle_2", var_1, var_2 );
    var_4 = [ "mp_raids_dlc4_bell_cable_front_idle_2", "mp_raids_dlc4_bell_cable_left_idle_2", "mp_raids_dlc4_bell_cable_right_idle_2", "mp_raids_dlc4_bell_cable_rear_idle_2" ];
    var_5 = [];

    foreach ( var_7 in var_4 )
    {
        var_8 = spawn( "script_model", var_1 );
        var_8 setmodel( "nazi_bell_01_cable" );
        var_8 animscripts\notetracks_common::_id_831D( var_7, var_1, var_2 );
        var_5[var_5.size] = var_8;
    }

    level waittill( "allied_win_outro_start" );

    foreach ( var_8 in var_5 )
    {
        var_8 _meth_8277();
        var_8 delete();
    }
}

firevehicleturret_dlc4( var_0 )
{
    _func_147( common_scripts\utility::_id_44F5( "mp_dlc4_tank_muzzle" ), var_0, "tag_flash" );
    var_0 _meth_8263();
}
