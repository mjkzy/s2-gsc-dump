// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_7A25( var_0 )
{
    _func_18C( "RAIN" );
    level notify( "rain_change", "hard", var_0 );
    level thread _id_7A24( 10, var_0 );
    wait( var_0 * 0.5 );
    level._id_0CFF["rain"] = "";
    wait( var_0 * 0.5 );
}

_id_7A2B( var_0 )
{
    level notify( "rain_change", "hard", var_0 );
    level thread _id_7A24( 8, var_0 );
    wait( var_0 * 0.5 );
    level._id_0CFF["rain"] = "";
    wait( var_0 * 0.5 );
}

_id_7A2A( var_0 )
{
    level notify( "rain_change", "light", var_0 );
    level thread _id_7A24( 5, var_0 );
    wait( var_0 * 0.5 );
    level._id_0CFF["rain"] = "light";
    wait( var_0 * 0.5 );
}

_id_7A2C( var_0 )
{
    level notify( "rain_change", "none", var_0 );
    level thread _id_7A24( 0, var_0 );
    wait( var_0 * 0.5 );
    level._id_0CFF["rain"] = "norain";
    wait( var_0 * 0.5 );
}

_id_7A26( var_0 )
{
    common_scripts\utility::flag_init( "_weather_lightning_enabled" );
    common_scripts\utility::flag_set( "_weather_lightning_enabled" );

    if ( var_0 == "none" )
    {
        level._id_7A27 = 0;
        level._effect["rain_drops"] = level._effect["rain_" + level._id_7A27];
        _id_7A2C( 0.1 );
    }
    else if ( var_0 == "light" )
    {
        level._id_7A27 = 5;
        level._effect["rain_drops"] = level._effect["rain_" + level._id_7A27];
        _id_7A2A( 0.1 );
    }
    else
    {
        level._id_7A27 = 10;
        level._effect["rain_drops"] = level._effect["rain_" + level._id_7A27];
        _id_7A25( 0.1 );
    }
}

_id_5D5E( var_0, var_1 )
{
    [[ var_0 ]]();
    waittillframeend;

    for (;;)
        _id_5D6E( var_0, var_1 );
}

_id_7A24( var_0, var_1 )
{
    level notify( "rain_level_change" );
    level endon( "rain_level_change" );

    if ( level._id_7A27 > var_0 )
    {
        var_2 = level._id_7A27 - var_0;
        var_1 = var_1 / var_2;

        for ( var_3 = 0; var_3 < var_2; var_3++ )
        {
            wait( var_1 );
            level._id_7A27--;
            level._effect["rain_drops"] = level._effect["rain_" + level._id_7A27];
        }
    }

    if ( level._id_7A27 < var_0 )
    {
        var_2 = var_0 - level._id_7A27;
        var_1 = var_1 / var_2;

        for ( var_3 = 0; var_3 < var_2; var_3++ )
        {
            wait( var_1 );
            level._id_7A27++;
            level._effect["rain_drops"] = level._effect["rain_" + level._id_7A27];
        }
    }
}

_id_09C6( var_0 )
{
    if ( !isdefined( level._id_5D6B ) )
    {
        level._id_5D6B = [];
        level._id_5D6C = 0;
    }

    level._id_5D6B[level._id_5D6B.size] = var_0;
}

_id_7492()
{
    var_0 = getentarray( "player", "classname" )[0];

    for (;;)
    {
        playfx( level._effect["rain_drops"], var_0.origin + ( 0, 0, 650 ), var_0.origin + ( 0, 0, 680 ) );
        wait 0.3;
    }
}

_id_7A28()
{
    if ( level._id_7A27 == 0 )
        return _func_0A3( 30 );
    else if ( level._id_7A27 == 1 )
        return _func_0A3( 24 );
    else if ( level._id_7A27 == 2 )
        return _func_0A3( 20 );
    else if ( level._id_7A27 == 3 )
        return _func_0A3( 15 );
    else if ( level._id_7A27 == 4 )
        return _func_0A3( 12 );
    else if ( level._id_7A27 == 5 )
        return _func_0A3( 9 );
    else if ( level._id_7A27 == 6 )
        return _func_0A3( 8 );
    else if ( level._id_7A27 == 7 )
        return _func_0A3( 8 );
    else if ( level._id_7A27 == 8 )
        return _func_0A3( 7 );
    else if ( level._id_7A27 == 9 )
        return _func_0A3( 6 );
    else if ( level._id_7A27 == 10 )
        return _func_0A3( 5 );
}

_id_7A29()
{
    if ( level._id_7A27 == 0 )
        return 20;
    else if ( level._id_7A27 == 1 )
        return 18;
    else if ( level._id_7A27 == 2 )
        return 16;
    else if ( level._id_7A27 == 3 )
        return 14;
    else if ( level._id_7A27 == 4 )
        return 12;
    else if ( level._id_7A27 == 5 )
        return 10;
    else if ( level._id_7A27 == 6 )
        return 9;
    else if ( level._id_7A27 == 7 )
        return 8;
    else if ( level._id_7A27 == 8 )
        return 7;
    else if ( level._id_7A27 == 9 )
        return 6;
    else if ( level._id_7A27 == 10 )
        return 5;
}

_id_5D6E( var_0, var_1 )
{
    level endon( "rain_change" );
    var_2 = gettime() + ( _id_7A29() + _id_7A28() ) * 1000;

    if ( var_2 < level._id_66C4 )
        level._id_66C4 = var_2;

    for (;;)
    {
        common_scripts\utility::_id_3C9F( "_weather_lightning_enabled" );
        var_3 = ( level._id_66C4 - gettime() ) * 0.001;

        if ( var_3 > 0 )
            wait( var_3 );

        if ( !common_scripts\utility::_id_3C77( "_weather_lightning_enabled" ) )
            continue;

        _id_5D6D( var_0, var_1 );
        level._id_66C4 = gettime() + ( _id_7A29() + _id_7A28() ) * 1000;
    }
}

_id_3DAB( var_0 )
{
    if ( isdefined( level._id_5D6C ) )
        common_scripts\_exploder::exploder( level._id_5D6B[level._id_5D6C] );

    [[ var_0 ]]();
}

_id_5D6D( var_0, var_1, var_2 )
{
    var_3[0] = "quick";
    var_3[1] = "double";
    var_3[2] = "triple";
    thread _id_99B0();

    if ( !isdefined( var_2 ) )
        var_2 = randomint( var_3.size );

    var_4 = 0;

    if ( isdefined( level._id_5D6C ) )
    {
        while ( var_4 == level._id_5D6C )
            var_4 = randomint( level._id_5D6B.size );

        level._id_5D6C = var_4;
    }

    switch ( var_3[var_2] )
    {
        case "quick":
            _id_3DAB( var_1 );
            break;
        case "double":
            _id_3DAB( var_1 );
            waitframe();
            _id_3DAB( var_1 );
            break;
        case "triple":
            _id_3DAB( var_1 );
            waitframe();
            _id_3DAB( var_1 );
            wait 0.5;
            _id_3DAB( var_1 );
            break;
    }
}

_id_99B0()
{
    if ( level._id_7A27 == 0 )
        wait( 6 + _func_0A3( 2 ) );
    else if ( level._id_7A27 == 1 )
        wait( 5 + _func_0A3( 1.8 ) );
    else if ( level._id_7A27 == 2 )
        wait( 4.5 + _func_0A3( 1.6 ) );
    else if ( level._id_7A27 == 3 )
        wait( 4 + _func_0A3( 1.6 ) );
    else if ( level._id_7A27 == 4 )
        wait( 3.5 + _func_0A3( 1.5 ) );
    else if ( level._id_7A27 == 5 )
        wait( 3 + _func_0A3( 1.5 ) );
    else if ( level._id_7A27 == 6 )
        wait( 2.5 + _func_0A3( 1.2 ) );
    else if ( level._id_7A27 == 7 )
        wait( 2 + _func_0A3( 1 ) );
    else if ( level._id_7A27 == 8 )
        wait( 1.9 + _func_0A3( 0.5 ) );
    else if ( level._id_7A27 == 9 )
        wait 1.5;
    else if ( level._id_7A27 == 10 )
        wait 1;

    var_0 = spawn( "script_origin", ( 0, 0, 0 ) );
    var_0.origin = level.player.origin + ( 0, 0, 60 );
    var_0 _meth_8055( level.player );

    if ( level._id_7A27 <= 8 )
        var_0 playsound( "elm_thunder_distant", "sounddone" );
    else
    {
        var_0 playsound( "elm_thunder_distant", "sounddone" );
        var_0 thread _id_0321::_id_71AB( "elm_thunder_strike" );
    }

    var_0 waittill( "sounddone" );
    var_0 delete();
}
