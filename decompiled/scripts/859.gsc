// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_6274()
{
    if ( !isdefined( level._id_05A5 ) )
        level._id_05A5 = spawnstruct();

    if ( !isdefined( level._id_05A5._id_625D ) )
        level._id_05A5._id_625D = spawnstruct();

    level._id_05A5._id_625D._id_28E1 = undefined;
    level._id_05A5._id_625D._id_ACAE = [];
}

_id_627A( var_0, var_1 )
{
    if ( !isdefined( level._id_05A5._id_625D._id_28E1 ) || var_0 != level._id_05A5._id_625D._id_28E1 )
    {
        _func_34B( 0.0 );

        if ( isdefined( var_1 ) )
            _func_349( var_0, var_1 );
        else
            _func_349( var_0 );

        level._id_05A5._id_625D._id_28E1 = var_0;
    }
}

_id_627B( var_0 )
{
    foreach ( var_2 in level._id_05A5._id_625D._id_ACAE )
    {
        if ( var_0 != var_2 )
        {
            _func_34E( var_2 );
            _func_34A( var_2, 1.0 );
            level._id_05A5._id_625D._id_ACAE[var_2] = undefined;
        }
    }

    _id_627C( var_0 );
}

_id_6273( var_0, var_1 )
{
    var_2 = 1.0;

    if ( isdefined( var_1 ) )
        var_2 = var_1;

    if ( !isdefined( var_0 ) )
    {
        foreach ( var_0 in level._id_05A5._id_625D._id_ACAE )
        {
            _func_34E( var_0 );
            _func_34A( var_0, var_2 );
            level._id_05A5._id_625D._id_ACAE[var_0] = undefined;
        }
    }
    else if ( isdefined( level._id_05A5._id_625D._id_ACAE[var_0] ) )
    {
        _func_34E( var_0 );
        _func_34A( var_0, var_2 );
        level._id_05A5._id_625D._id_ACAE[var_0] = undefined;
    }
}

_id_626E( var_0, var_1, var_2, var_3 )
{
    if ( isdefined( var_0 ) && var_0 != "none" )
    {
        if ( var_1 == 0 )
            _id_6273( var_0, 0.0 );
        else
        {
            _id_627C( var_0 );
            _func_34C( var_0, var_1, 0.0 );
        }
    }

    if ( isdefined( var_2 ) && var_2 != "none" )
    {
        if ( var_3 == 0 )
            _id_6273( var_2, 0.0 );
        else
        {
            _id_627C( var_2 );
            _func_34C( var_2, var_3, 0.0 );
        }
    }
}

_id_6271( var_0 )
{
    var_0 = _id_0359::_id_1225( 0, var_0 );
    _func_34B( var_0 );
}

_id_6275( var_0 )
{
    _func_34D( var_0 );
}

_id_6276( var_0 )
{
    _func_34E( var_0 );
}

_id_626C( var_0, var_1 )
{
    if ( isdefined( var_1 ) )
        _func_349( var_0, var_1 );
    else
        _func_349( var_0 );
}

_id_6278( var_0, var_1, var_2 )
{
    var_3 = 0.0;

    if ( isdefined( var_2 ) )
        var_3 = var_2;

    _func_349( var_0, var_3, var_1 );
}

_id_626D( var_0, var_1, var_2 )
{
    var_1 = clamp( var_1, 0, 1 );
    var_3 = 0.0;

    if ( isdefined( var_2 ) )
        var_3 = var_2;

    _func_34C( var_0, var_1, var_3 );
}

_id_6270( var_0, var_1 )
{
    if ( isdefined( var_1 ) )
        _func_34A( var_0, var_1 );
    else
        _func_34A( var_0 );

    if ( isdefined( level._id_05A5._id_625D._id_28E1 ) && level._id_05A5._id_625D._id_28E1 == var_0 )
        level._id_05A5._id_625D._id_28E1 = undefined;
}

_id_626B( var_0, var_1, var_2 )
{
    var_3 = 0.0;

    if ( isdefined( var_2 ) )
        var_3 = var_2;

    _func_349( var_0, var_3, 1.0, var_1 );
}

_id_6277( var_0, var_1 )
{
    var_2 = [];

    if ( _func_031( var_0 ) )
    {
        var_2[var_2.size] = var_0;
        var_2[var_2.size] = 0.0;
    }
    else
    {
        foreach ( var_4 in var_0 )
        {
            var_2[var_2.size] = var_4;
            var_2[var_2.size] = 0.0;
        }
    }

    _id_626B( "mm_mute", var_2, var_1 );
}

_id_6272( var_0 )
{
    if ( isdefined( var_0 ) )
        _func_34A( "mm_mute", var_0 );
    else
        _func_34A( "mm_mute" );
}

_id_6279( var_0, var_1 )
{
    var_2 = [];
    var_2[var_2.size] = "set_all";
    var_2[var_2.size] = 0.0;

    if ( _func_031( var_0 ) )
    {
        var_2[var_2.size] = var_0;
        var_2[var_2.size] = 1.0;
    }
    else
    {
        foreach ( var_4 in var_0 )
        {
            var_2[var_2.size] = var_4;
            var_2[var_2.size] = 1.0;
        }
    }

    _id_626B( "mm_solo", var_2, var_1 );
}

_id_626F( var_0 )
{
    if ( isdefined( var_0 ) )
        _func_34A( "mm_solo", var_0 );
    else
        _func_34A( "mm_solo" );
}

_id_627C( var_0 )
{
    if ( !isdefined( level._id_05A5._id_625D._id_ACAE[var_0] ) )
    {
        _func_349( var_0 );
        _func_34D( var_0 );
        level._id_05A5._id_625D._id_ACAE[var_0] = var_0;
    }
}
