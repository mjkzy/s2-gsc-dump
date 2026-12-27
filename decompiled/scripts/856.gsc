// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_8973( var_0, var_1 )
{
    if ( !isdefined( var_0 ) || !isdefined( level._id_0CF0[var_0] ) )
    {
        _id_2A6E( var_1 );
        return 0;
    }

    if ( level._id_37F1[var_1] == var_0 )
        return 0;

    level._id_37F1[var_1] = var_0;
    _id_A1DF( var_0, var_1 );
    return 1;
}

_id_A1DF( var_0, var_1 )
{
    if ( level.player _id_0321::_id_3794( "player_has_red_flashing_overlay" ) )
        return;

    _id_0375::_id_8DD4( var_0, var_1 );
}

_id_2A6E( var_0 )
{
    level._id_37F1[var_0] = "";
    level.player _meth_8123( var_0 );
}

_id_A1F1( var_0 )
{
    if ( level.player _id_0321::_id_3794( "player_has_red_flashing_overlay" ) )
        return;

    _id_035E::_id_7FEE( var_0 );
}

_id_2A71()
{
    _id_035E::_id_7FE9();
}

_id_0D1E( var_0, var_1, var_2 )
{
    _id_0359::_id_12A8( "ambientDelay called, this is deprecated! Use new preset string tables." );
}

_id_0D20( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    _id_0359::_id_12A8( "ambientEvent called, this is deprecated! Use new preset string tables." );
}

_id_0D21( var_0 )
{
    _id_0359::_id_12A8( "ambientEventStart called, this is deprecated! Use maps_utility::set_ambient( track, fade_ )." );
    _id_0321::_id_840C( var_0 );
}

_id_9183( var_0 )
{
    _id_0359::_id_12A8( "start_ambient_event called, this is deprecated! Use maps_utility::set_ambient( track, fade_ )." );
    _id_0321::_id_840C( var_0 );
}
