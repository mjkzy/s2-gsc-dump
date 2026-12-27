// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_5D8F( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_6 = var_2 / var_5;
    var_7 = var_5 / 20 * 1000 + gettime();

    while ( gettime() < var_7 )
    {
        var_2 = var_2 - var_6;
        waitframe();
    }
}

_id_409C( var_0 )
{
    var_1 = level.player.origin - var_0;
    var_2 = anglestoforward( level.player.angles );
    var_2 = ( var_2[0], var_2[1], 0 );
    var_2 = vectornormalize( var_2 );
    var_3 = var_0 - level.player.origin;
    var_3 = ( var_3[0], var_3[1], 0 );
    var_3 = vectornormalize( var_3 );
    var_4 = vectordot( var_3, var_2 );
    return var_4;
}

_id_734E( var_0, var_1, var_2, var_3 )
{
    if ( level.player _meth_8178() == "prone" )
        return;

    var_4 = undefined;
    var_5 = 15.0;
    var_6 = var_0 - level.player.origin;
    var_7 = _func_0E5( var_6 );

    if ( !isdefined( level._id_3A1F ) )
        level._id_3A1F = _func_0A7( 50.0 );

    if ( !isdefined( level._id_6630 ) )
        level._id_6630 = _func_0A7( 80 );

    var_8 = _id_409C( var_0 );

    if ( var_8 > level._id_3A1F && var_7 < 90000.0 || var_8 > level._id_6630 && var_7 < 10000.0 )
    {
        if ( isdefined( level.player._id_94B1 ) && gettime() < level.player._id_94B1 )
            return;

        if ( !isdefined( var_3 ) || isdefined( var_3 ) && var_3 == 0 )
            wait 0.25;

        if ( isdefined( level.player._id_74B2 ) && level.player._id_74B2 )
            return;
        else if ( isdefined( level.player._id_74B6 ) && level.player._id_74B6 )
            return;

        thread _id_70A8( var_6 );
        _id_30EC( var_0, var_5, var_2 );
    }
}

_id_30EC( var_0, var_1, var_2 )
{
    level.player._id_74B6 = 1;
    level.player._id_94B1 = gettime() + 3000.0;
    var_3 = var_0 - level.player.origin;
    var_3 = ( var_3[0], var_3[1], 0.0 );
    var_3 = vectornormalize( var_3 );
    var_4 = level.player _meth_8178();

    if ( isdefined( var_2 ) && var_2 )
    {
        if ( level.player _meth_8178() == "stand" )
            level.player _meth_8179( "crouch" );
    }

    var_3 = var_3 * -1;

    if ( 1 )
    {
        var_5 = level.player _meth_82F9();
        var_6 = ( var_5[0], 0.0, 0.0 );
        var_7 = _func_112( var_6, level.player.angles );
        var_7 = vectornormalize( var_7 ) * 1.0;
        var_3 = var_3 + var_7;
    }

    level.player _meth_83DC( var_3 * var_1 );
    wait 0.15;
    level.player _meth_83DC( var_3 * var_1 * 0.333 );
    wait 0.1;

    if ( isdefined( var_2 ) && var_2 )
    {
        if ( level.player _meth_8178() == "crouch" )
            level.player _meth_8179( "prone" );

        wait 0.5;
    }

    level.player _meth_83DC( var_3 * var_1 * 0.666 );

    if ( isdefined( var_2 ) && var_2 )
        level.player _meth_8179( var_4 );

    wait 0.2;
    level.player _meth_83DC( var_3 * 0.0 );
    level.player._id_74B6 = undefined;
}

_id_70A8( var_0, var_1 )
{
    if ( !isdefined( var_1 ) || isdefined( var_1 ) && !var_1 )
        _id_0363::_id_8D74( "mortar_concussion" );

    var_2 = undefined;
    var_3 = "direction_based";
    var_4 = anglestoright( level.player.angles );

    if ( var_3 == "random" )
    {
        var_5 = _func_0A3( 100 );

        if ( var_5 < 33.0 )
            var_2 = "va_flinch_large_2";
        else if ( var_5 < 66.0 )
            var_2 = "va_flinch_large_4";
        else
            var_2 = "va_flinch_large_6";
    }
    else if ( var_3 == "direction_based" )
    {
        if ( !isdefined( level._id_3D69 ) )
            level._id_3D69 = _func_0A7( 30 );

        var_4 = ( var_4[0], var_4[1], 0 );
        var_4 = vectornormalize( var_4 );
        var_6 = vectordot( var_0, var_4 );

        if ( var_6 > 0 && var_6 < 1.0 - level._id_3D69 || var_6 < 0 && var_6 > -1.0 + level._id_3D69 )
            var_2 = "va_flinch_large_2";
        else if ( var_6 < 0 )
            var_2 = "va_flinch_large_4";
        else
            var_2 = "va_flinch_large_6";
    }

    level.player _meth_84C5( var_2, 0.2, 0.05 );
    wait 1.5;
    level.player _meth_858C();
}

main()
{
    setdvarifuninitialized( "player_knockdown_mode", "0" );
    thread _id_724E();
}

_id_724E()
{
    level.player endon( "death" );

    for (;;)
    {
        level.player waittill( "player_do_knockdown", var_0 );

        if ( getdvarint( "player_knockdown_mode" ) == 1 )
            _id_30BF( var_0 );

        if ( getdvarint( "player_knockdown_mode" ) == 2 )
            _id_30C0();
    }
}

_id_30C0()
{
    waittillframeend;
    var_0 = ( level.player._id_2999[0], level.player._id_2999[1], 0.0 );
    var_0 = vectornormalize( var_0 ) * -1;
    var_1 = 15.0;
    var_2 = level.player.origin - var_0;
    _id_30EC( var_2, var_1, 1 );
}

_id_30BF( var_0 )
{
    waittillframeend;
    var_1 = 15.0;
    _id_30EC( var_0, var_1, 1 );
}
