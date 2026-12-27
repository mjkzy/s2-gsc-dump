// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_6585( var_0, var_1, var_2, var_3, var_4 )
{
    if ( !_func_344( var_0 ) )
        return;

    level.player _meth_85A7( "snd_start_mus", var_0, var_3, var_1, var_2, var_4 );
}

_id_659A( var_0 )
{
    var_0 = _id_8D49( 1.0, var_0 );
    level.player _meth_85A7( "snd_stop_mus", var_0 );
}

_id_8DD7( var_0, var_1 )
{
    var_0 = clamp( var_0, 0, 1 );
    var_1 = _id_8D49( 1.0, var_1 );
    level.player _meth_85A7( "snd_set_mus_master_vol", var_0, var_1 );
    level._id_071D._id_28E0 = var_0;
}

_id_8D45()
{
    var_0 = 1.0;

    if ( isdefined( level._id_05A5._id_28E0 ) )
        var_0 = level._id_071D._id_28E0;

    return var_0;
}

_id_8D49( var_0, var_1 )
{
    var_2 = var_0;

    if ( isdefined( var_1 ) )
        var_2 = var_1;

    return var_2;
}

_id_8D1D( var_0, var_1 )
{
    var_2 = level.player;
    var_3 = 0;
    var_4 = anglestoforward( var_2.angles );
    var_5 = var_0 - var_2.origin;
    var_6 = vectordot( var_4, var_5 );

    if ( isdefined( var_1 ) )
    {
        var_3 = var_1;

        if ( var_1 > 90 )
            var_1 = 90;

        if ( var_3 < 0 )
            var_3 = 0;
    }

    return var_6 > var_3;
}

_id_8DCC( var_0, var_1, var_2, var_3 )
{
    var_4 = 0.3;
    var_5 = 2;
    var_6 = level.player.origin;
    var_7 = 800;

    if ( isdefined( var_0 ) )
        var_4 = var_0;

    if ( isdefined( var_1 ) )
        var_5 = var_1;

    if ( isdefined( var_2 ) )
        var_6 = var_2;

    if ( isdefined( var_3 ) )
        var_7 = var_3;

    _func_17F( var_4, var_5, var_6, var_7 );
}

_id_8D29( var_0, var_1 )
{
    if ( !isdefined( level._id_11CB._id_7A31 ) )
    {
        level._id_11CB._id_7A31 = spawnstruct();
        level._id_11CB._id_7A31._id_94D7 = var_0;
        level._id_11CB._id_7A31._id_7A30 = 0;
    }

    var_2 = [ var_0, var_1 ];

    foreach ( var_4 in var_2 )
    {
        if ( var_4 > 100 )
            var_4 = 100;

        if ( var_4 < 1 )
            var_4 = 1;
    }

    var_6 = _func_0A4( 1, 100 );
    var_7 = level._id_11CB._id_7A31._id_94D7 + level._id_11CB._id_7A31._id_7A30;

    if ( var_6 <= var_7 )
    {
        level._id_11CB._id_7A31._id_7A30 = 0;
        return 1;
    }

    if ( var_6 >= var_7 )
    {
        level._id_11CB._id_7A31._id_7A30 = level._id_11CB._id_7A31._id_7A30 + var_1;
        return 0;
    }
}

_id_8D69( var_0, var_1 )
{
    var_2 = 0;

    for ( var_3 = 0; var_3 < var_1.size; var_3++ )
    {
        if ( var_0 == var_1[var_3] )
        {
            var_2 = 1;
            break;
        }
    }

    return var_2;
}

_id_8D2F( var_0, var_1, var_2, var_3 )
{
    level.player _meth_82E1( "snd_dpad_action_01", "+actionslot 1" );
    level.player _meth_82E1( "snd_dpad_action_02", "+actionslot 2" );
    level.player _meth_82E1( "snd_dpad_action_03", "+actionslot 3" );
    level.player _meth_82E1( "snd_dpad_action_04", "+actionslot 4" );
    thread _id_8E76( "snd_dpad_action_01", var_0 );
    thread _id_8E76( "snd_dpad_action_02", var_1 );
    thread _id_8E76( "snd_dpad_action_03", var_2 );
    thread _id_8E76( "snd_dpad_action_04", var_3 );
}

_id_8DF6( var_0, var_1 )
{
    level.player _meth_82E1( "snd_right_trigger", "+attack" );
    thread _id_8E76( "snd_right_trigger", var_0 );
}

_id_8E76( var_0, var_1 )
{
    if ( isdefined( var_0 ) )
    {
        for (;;)
        {
            level.player waittill( var_0 );

            if ( isdefined( var_1 ) )
                thread [[ var_1 ]]();

            waitframe();
        }
    }
}

_id_8DFD( var_0, var_1, var_2 )
{
    var_3 = 0;
    var_1 = _id_0359::_id_1225( 1, var_1 );
    var_2 = _id_0359::_id_1225( 0.1, var_2 );

    while ( isdefined( self ) && !var_3 )
    {
        if ( var_1 )
        {
            if ( distance( self.origin, level.player.origin ) < var_0 )
                var_3 = 1;
        }
        else if ( _func_0E1( self.origin, level.player.origin ) < var_0 )
            var_3 = 1;

        wait( var_2 );
    }

    return var_3;
}

_id_8D87( var_0, var_1, var_2, var_3 )
{
    thread _id_8E7C( var_0, var_1, var_2 );
}

_id_8E7C( var_0, var_1, var_2, var_3 )
{
    var_4 = _id_8DFD( var_1, var_2, var_3 );
    level notify( var_0, var_4 );
}

_id_8D25( var_0, var_1, var_2 )
{

}

_id_8D27( var_0, var_1 )
{

}

_id_8D26( var_0 )
{

}

_id_8E71( var_0, var_1, var_2, var_3 )
{

}

_id_8E73( var_0, var_1 )
{

}

_id_8E72( var_0 )
{

}

_id_8D24( var_0, var_1 )
{

}

_id_8DFB( var_0 )
{
    for (;;)
    {
        var_1 = _func_0CB( "axis" );

        foreach ( var_3 in var_1 )
        {
            if ( var_3 _meth_8415() )
            {
                if ( _func_031( var_0 ) )
                    level notify( var_0 );

                return;
            }
        }

        wait 0.2;
    }
}

_id_8DFC( var_0 )
{
    for (;;)
    {
        var_1 = _func_0CB( "axis" );

        foreach ( var_3 in var_1 )
        {
            if ( var_3 _meth_81B9( level.player ) )
            {
                if ( _func_031( var_0 ) )
                    level notify( var_0 );

                return;
            }
        }

        wait 0.2;
    }
}

_id_8D34()
{
    var_0 = 0;
    var_1 = _func_0CB( "axis" );

    foreach ( var_3 in var_1 )
    {
        if ( var_3 _meth_81B9( level.player ) )
        {
            var_0 = 1;
            break;
        }
    }

    return var_0;
}

_id_8D47()
{
    var_0 = 0;
    var_1 = _func_0CB( "axis" );

    foreach ( var_3 in var_1 )
    {
        if ( var_3 _meth_8415() )
            var_0 = var_0 + 1;
    }

    return var_0;
}

_id_071F()
{
    foreach ( var_1 in level._id_071D._id_2602 )
    {
        if ( var_1[1] )
        {
            _func_270( var_1[0] );
            return;
        }
    }

    _func_271();
}

_id_8D31( var_0 )
{
    foreach ( var_3, var_2 in level._id_071D._id_2602 )
    {
        if ( var_2[0] == var_0 )
        {
            level._id_071D._id_2602[var_3][1] = 1;
            _id_071F();
            return;
        }
    }

    _id_0359::_id_12A6( "Trying to enable override sound context that was not configured: " + var_0 );
}

_id_8D2C( var_0 )
{
    foreach ( var_3, var_2 in level._id_071D._id_2602 )
    {
        if ( var_2[0] == var_0 )
        {
            level._id_071D._id_2602[var_3][1] = 0;
            _id_071F();
            return;
        }
    }

    _id_0359::_id_12A6( "Trying to disable override sound context that was not configured: " + var_0 );
}

_id_8DFE( var_0, var_1, var_2 )
{

}

_id_8D14( var_0, var_1, var_2 )
{

}
