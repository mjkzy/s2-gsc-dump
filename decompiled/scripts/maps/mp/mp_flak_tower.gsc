// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    _id_04A4::main();
    _id_040C::main();
    maps\mp\mp_flak_tower_fx::main();
    _id_0483::main();
    maps\mp\mp_flak_tower_lighting::main();
    maps\mp\mp_flak_tower_aud::main();
    _id_0472::_id_8A2F( "compass_map_mp_flak_tower" );
    game["attackers"] = "allies";
    game["defenders"] = "axis";
    level._id_7C62 = 8500;
    level._id_5A7C = "mp_flak_tower_killstreak";
    level._id_5A6B = "mp_flak_tower_killstreak";
    level._id_47CF = "glidebomb_hatchdoors_light_low";
    level._id_47CD = "mp_flak_tower_glide1";
    level._id_47CE = "mp_flak_tower_glide2";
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
    thread _id_542C();
    setdvar( "5800", 3 );
    setdvar( "4230", 400 );
    level thread flaktowerdisconnectnodes();
}

_id_7EE3()
{
    var_0 = _func_18E( "dish_02", "targetname" );
    var_1 = _func_18E( "dish_03", "targetname" );
    var_0 _meth_82BA( 12600, 1800 );
    var_1 _meth_82BA( 12600, 1800 );
}

_id_542C()
{
    var_0 = common_scripts\utility::_id_46B5( "org_fly_start", "targetname" );
    var_1 = common_scripts\utility::_id_46B5( "org_fly_end", "targetname" );

    if ( !isdefined( var_0 ) || !isdefined( var_1 ) )
        return;

    if ( isdefined( game["roundsPlayed"] ) && game["roundsPlayed"] )
        return;

    if ( isdefined( game["status"] ) && game["status"] != "normal" )
        return;

    if ( !isdefined( level.teambased ) || !level.teambased )
        return;

    level waittill( "matchStartTimer" );
    var_2 = var_0.origin;
    var_3 = var_1.origin;
    var_4 = 9.0;
    var_5 = 1.0;
    var_6 = 5;
    var_7 = 700;
    var_8 = "vehicle_usa_fighter_thunderbolt_vista";
    var_9 = 1;
    var_10 = [];
    wait( var_5 );

    while ( var_9 <= var_6 )
    {
        var_11 = _func_0A4( 3000, 3200 );
        var_2 = var_0.origin + ( 0, 0, var_11 );
        var_3 = var_1.origin + ( 0, 0, var_11 );
        var_12 = spawn( "script_model", var_2 );
        var_12.angles = ( 0, 90, 0 );
        var_12 setmodel( var_8 );
        var_13 = anglestoforward( var_12.angles );
        var_14 = anglestoright( var_12.angles );
        var_15 = "flk_intro_thunderbolt_flyby";

        switch ( var_9 )
        {
            case 1:
                var_12.origin = var_2;
                var_12 thread _id_3CD3();
                var_12 thread _id_7017();
                var_12._id_7021 = 1;
                break;
            case 2:
                var_12.origin = var_2 + var_14 * var_7 * -1 + var_13 * var_7 * -1;
                var_15 = "flk_intro_thunderbolt_crash";
                var_12._id_7021 = 2;
                break;
            case 3:
                var_12.origin = var_2 + var_14 * var_7 + var_13 * var_7 * -1;
                var_12 thread _id_7017();
                var_12._id_7021 = 3;
                break;
            case 4:
                var_12.origin = var_2 + var_14 * var_7 * -2 + var_13 * var_7 * -2;
                var_12 thread _id_7017();
                var_12._id_7021 = 4;
                break;
            case 5:
                var_12.origin = var_2 + var_14 * var_7 * 2 + var_13 * var_7 * -2;
                var_12 thread _id_7017();
                var_12._id_7021 = 5;
                break;
        }

        if ( isdefined( var_15 ) )
        {
            var_12 _meth_8278( var_15 );
            var_12 _id_0378::_id_8D74( "mp_intro_flak_plane_flyover", var_12._id_7021 );
        }

        var_10[var_10.size] = var_12;
        var_9++;
        wait( _func_0A5( 0.1, 0.5 ) );
    }

    var_10[1] thread _id_2721( 2.0 );
    wait( var_4 );
    level notify( "flak_intro_finished" );
    level._id_3CD0 = 1;
}

flaktowerdisconnectnodes()
{
    var_0 = _func_0B9( ( 360, 980, 1557.95 ), 256, 0 )[0];
    var_1 = _func_0B9( ( 236, 980, 1666.87 ), 256, 0 )[0];
    _func_205( var_0, var_1 );
    var_0 = _func_0B9( ( -364, 948, 1560.61 ), 256, 0 )[0];
    var_1 = _func_0B9( ( -240, 948, 1664.13 ), 256, 0 )[0];
    _func_205( var_0, var_1 );
}

_id_7025()
{
    self endon( "death" );
    level endon( "game_ended" );
    var_0 = 0;
    var_1 = 5;
    var_2 = -8;
    var_3 = _func_0A5( 1.0, 2.0 );
    var_4 = 1;

    for (;;)
    {
        if ( var_4 % 2 == 0 )
            self _meth_82B8( self.angles + ( 0, 0, var_1 ), var_3 );
        else if ( var_4 % 3 == 0 )
            self _meth_82B8( self.angles + ( 0, 0, var_0 ), var_3 );
        else
            self _meth_82B8( self.angles + ( 0, 0, var_2 ), var_3 );

        wait( var_3 );
        var_4++;
    }
}

_id_7017()
{
    self endon( "death" );
    level endon( "game_ended" );
    var_0 = 1.0;
    var_1 = "vehicle_usa_fighter_thunderbolt_vista_fade";
    level waittill( "flak_intro_finished" );
    self setmodel( var_1 );
    self _meth_8450( 1, 0, var_0 );
    wait( var_0 );

    if ( isdefined( self ) )
        self delete();
}

_id_3CD3()
{
    level endon( "game_ended" );
    var_0 = getentarray( "flak_cannon_base", "targetname" );
    var_1 = getentarray( "flak_cannon_gun", "targetname" );

    if ( !isdefined( var_0 ) || !isdefined( var_1 ) )
        return;

    var_2 = _func_0A5( 0.5, 0.6 );

    foreach ( var_4 in var_0 )
    {
        var_4._id_6C48 = var_4.angles;
        var_5 = var_4.origin - self.origin;
        var_5 = ( var_5[0], var_5[1], 0 );
        var_5 = vectornormalize( var_5 );
        var_4 _meth_82B8( vectortoangles( var_5 ), var_2 );
    }

    foreach ( var_8 in var_1 )
    {
        var_8._id_6C48 = var_8.angles;
        var_9 = getentarray( var_8.target, "targetname" );

        foreach ( var_11 in var_9 )
            var_11 _meth_8055( var_8 );

        var_5 = var_8.origin - self.origin;
        var_5 = vectornormalize( var_5 );
        var_8 _meth_82B8( vectortoangles( var_5 ), var_2 );
    }

    wait( var_2 );

    while ( !isdefined( level._id_3CD0 ) || !level._id_3CD0 )
    {
        foreach ( var_4 in var_0 )
        {
            var_5 = var_4.origin - self.origin;
            var_5 = ( var_5[0], var_5[1], 0 );
            var_5 = vectornormalize( var_5 );
            var_4.angles = vectortoangles( var_5 );
        }

        foreach ( var_8 in var_1 )
        {
            var_5 = var_8.origin - self.origin;
            var_5 = vectornormalize( var_5 );
            var_8.angles = vectortoangles( var_5 );

            if ( var_8.angles[0] > 50 )
                var_8.angles = ( 50, var_8.angles[1], var_8.angles[2] );

            if ( randomint( 100 ) > 75 )
                var_8 thread _id_3BBA( self );
        }

        waitframe();
    }

    foreach ( var_8 in var_1 )
        var_8 _meth_82B8( var_8._id_6C48, _func_0A5( 1.0, 2.5 ) );

    foreach ( var_4 in var_0 )
        var_4 _meth_82B8( var_4._id_6C48, _func_0A5( 1.0, 2.5 ) );
}

_id_3BBA( var_0 )
{
    var_0 endon( "death" );
    var_1 = getentarray( self.target, "targetname" );

    foreach ( var_3 in var_1 )
    {
        _func_284( var_3.origin, var_0.origin, "mg42_mp", 1 );
        var_0 maps\mp\_utility::_id_2CED( _func_0A5( 0.05, 0.45 ), ::_id_3CCC );
        wait( _func_0A5( 0.05, 0.15 ) );
    }
}

_id_3CCC()
{
    if ( !isdefined( self ) )
        return;

    if ( randomint( 100 ) < 75 )
        return;

    var_0 = anglestoforward( self.angles );
    var_1 = anglestoright( self.angles );
    var_2 = _func_0A4( -1200, 1200 );
    var_3 = _func_0A4( -600, 600 );
    playfx( common_scripts\utility::_id_44F5( "flak_gun_explosion" ), self.origin + var_0 * var_2 + var_1 * var_3 );
}

_id_2721( var_0 )
{
    level endon( "game_ended" );
    self endon( "death" );
    wait( var_0 );
    _func_147( common_scripts\utility::_id_44F5( "flak_intro_vehicle_flame_trail" ), self, "tag_origin" );
    _id_0378::_id_8D74( "mp_intro_flak_plane_deathspin" );
    wait 3.25;
    playfx( common_scripts\utility::_id_44F5( "flak_intro_vehicle_explosion_midair" ), self.origin );
    _id_0378::_id_8D74( "mp_intro_flak_plane_explode" );
    self _meth_805C();
}

_id_7EEA()
{
    self endon( "death" );

    for (;;)
    {
        self _meth_82B8( self.angles + ( _func_0A4( 10, 20 ), 0, _func_0A4( 10, 20 ) ), 0.1 );
        wait 0.1;
    }
}
