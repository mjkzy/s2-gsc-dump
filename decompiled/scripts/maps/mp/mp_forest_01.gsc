// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    setdvarifuninitialized( "loadscreen_poses", 0 );
    _id_04A6::main();
    _id_040E::main();
    maps\mp\mp_forest_01_fx::main();
    _id_0483::main();
    maps\mp\mp_forest_01_lighting::main();
    maps\mp\mp_forest_01_aud::main();
    _id_0472::_id_8A2F( "compass_map_mp_forest_01" );
    game["attackers"] = "allies";
    game["defenders"] = "axis";
    level._effect["intro_explosion"] = loadfx( "vfx/scorestreaks/mortar_scorestreak_exp_01" );
    level._id_7C62 = 5500;
    level._id_5A7C = "mp_forest_01_killstreak";
    level._id_5A6B = "mp_forest_01_killstreak";
    level._id_47CD = "mp_forest_01_glide1";
    level._id_47CE = "mp_forest_01_glide2";
    level._id_A4B5["intensity"] = 0.2;
    level._id_A4B5["falloff"] = 1.4;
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
    thread _id_542C();
    setdvar( "5637", 1 );
    setup_ctf_flag_offsets();
}

setup_ctf_flag_offsets()
{
    level.axis_ctf_flag_offset = ( 0, -6, 23 );
}

_id_0EA3()
{
    var_0 = _func_18E( "wheel", "targetname" );
    var_0.time = 60;
    var_0._id_018A = -15;
    level._id_AA10 = var_0;

    for (;;)
    {
        var_0 _meth_82C0( ( level._id_AA10._id_018A, 0, 0 ), level._id_AA10.time );
        wait( level._id_AA10.time );
    }
}

_id_542C()
{
    level endon( "game_ended" );

    if ( isdefined( game["roundsPlayed"] ) && game["roundsPlayed"] )
        return;

    if ( isdefined( game["status"] ) && game["status"] != "normal" )
        return;

    if ( !isdefined( level.teambased ) || !level.teambased )
        return;

    level waittill( "matchStartTimer" );
    var_0 = _id_1E43( "allies" );
    var_1 = _id_1E43( "axis" );
    var_2 = common_scripts\utility::_id_46B7( "intro_axis_zone", "targetname" );
    var_3 = common_scripts\utility::_id_46B7( "intro_allies_zone", "targetname" );
    _func_213( 10 );

    if ( !isdefined( var_2 ) || !isdefined( var_3 ) || var_2.size < 2 || var_3.size < 2 )
        return;

    var_4 = 9.0;

    while ( var_4 > 0 )
    {
        var_5 = [];
        var_6 = _func_0A5( _func_0AF( var_3[0].origin[0], var_3[1].origin[0] ), max( var_3[0].origin[0], var_3[1].origin[1] ) );
        var_7 = _func_0A5( _func_0AF( var_3[0].origin[1], var_3[1].origin[1] ), max( var_3[0].origin[1], var_3[1].origin[1] ) );
        var_8 = ( var_6, var_7, 0 );
        var_5[var_5.size] = var_8;
        var_9 = _func_0A5( _func_0AF( var_2[0].origin[0], var_2[1].origin[0] ), max( var_2[0].origin[0], var_2[1].origin[1] ) );
        var_10 = _func_0A5( _func_0AF( var_2[0].origin[1], var_2[1].origin[1] ), max( var_2[0].origin[1], var_2[1].origin[1] ) );
        var_11 = ( var_9, var_10, 0 );
        var_5[var_5.size] = var_11;

        foreach ( var_13 in var_5 )
        {
            var_13 = var_13 + ( 0, 0, 1000 );
            var_14 = bullettrace( var_13, var_13 - ( 0, 0, 1500 ), 0, 1 );
            playfx( common_scripts\utility::_id_44F5( "intro_explosion" ), var_14["position"] );
            _id_046C::_id_8DA0( "ks_mstrike_exp", var_13 );
            thread _id_3E30( var_0, var_1 );
        }

        var_16 = _func_0A5( 0.25, 1.0 );
        var_4 = var_4 - var_16;
        wait( var_16 );
    }
}

_id_1E43( var_0 )
{
    var_1 = _id_050D::_id_46A0( var_0 );
    var_2 = ( 0, 0, 0 );

    foreach ( var_4 in var_1 )
        var_2 = var_2 + var_4.origin;

    var_6 = var_2 / var_1.size;
    return var_6;
}

_id_3E30( var_0, var_1 )
{
    _id_3E31( var_0 );
    _id_3E31( var_1 );
}

_id_3E31( var_0 )
{
    var_1 = ( randomint( 500 ), randomint( 500 ), 0 );
    var_2 = 0.05 + _func_0A3( 0.1 );
    _func_1BB( "artillery_rumble", var_0 + var_1 );
    _func_17F( var_2, 1.0, var_0 + var_1, 2000 );
}
