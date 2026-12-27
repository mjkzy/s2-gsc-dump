// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_8CC3()
{
    level._id_05A5._id_9453 = spawnstruct();
    level._id_05A5._id_9453._id_65B0 = spawnstruct();
    level._id_05A5._id_9453._id_65B0._id_28D6 = _id_8CF9();
    level._id_05A5._id_9453._id_65B0._id_76B7 = _id_8CF9();
    level._id_05A5._id_9453._id_0CB9 = spawnstruct();
    level._id_05A5._id_9453._id_0CB9._id_28D6 = _id_8CF9();
    level._id_05A5._id_9453._id_0CB9._id_76B7 = _id_8CF9();
}

_id_8CC6( var_0, var_1, var_2, var_3, var_4 )
{
    if ( !_func_344( var_0 ) )
        return;

    var_6 = 1.0;

    if ( isdefined( var_1 ) )
        var_6 = max( var_1, 0 );

    var_7 = 1.0;

    if ( isdefined( var_4 ) )
        var_7 = max( var_4, 0 );

    _id_8CFA( level._id_05A5._id_9453._id_0CB9._id_76B7, level._id_05A5._id_9453._id_0CB9._id_28D6.name, level._id_05A5._id_9453._id_0CB9._id_28D6._id_A60B, level._id_05A5._id_9453._id_0CB9._id_28D6._id_39AC );
    _id_8CFA( level._id_05A5._id_9453._id_0CB9._id_28D6, var_0, var_7, var_6 );
    _func_11A( var_0, var_6, var_7 );
}

_id_8CC5( var_0, var_1, var_2, var_3, var_4 )
{
    if ( !_func_344( var_0 ) )
        return;

    var_6 = 1.0;

    if ( isdefined( var_1 ) )
        var_6 = max( var_1, 0 );

    var_7 = 1.0;

    if ( isdefined( var_2 ) )
        var_7 = var_2;

    var_8 = 1.0;

    if ( isdefined( var_3 ) )
        var_8 = max( var_3, 0 );

    _id_8CFA( level._id_05A5._id_9453._id_65B0._id_76B7, level._id_05A5._id_9453._id_65B0._id_28D6.name, level._id_05A5._id_9453._id_65B0._id_28D6._id_A60B, level._id_05A5._id_9453._id_65B0._id_28D6._id_39AC );
    _id_8CFA( level._id_05A5._id_9453._id_65B0._id_28D6, var_0, var_8, var_6 );

    if ( isdefined( var_4 ) )
    {
        _func_347( var_7, var_4 );
        _func_346( var_0, var_6, var_8, 0 );
    }
    else
        _func_346( var_0, var_6, var_8 );
}

_id_8CC8( var_0, var_1 )
{
    if ( var_0 != "none" )
    {
        if ( !_func_344( var_0 ) )
            return;

        var_3 = 1.0;

        if ( isdefined( var_1 ) )
            var_3 = max( var_1, 0 );

        if ( level._id_05A5._id_9453._id_0CB9._id_28D6.name == var_0 )
        {
            level._id_05A5._id_9453._id_0CB9._id_28D6 = level._id_05A5._id_9453._id_0CB9._id_76B7;
            _id_8CF8( level._id_05A5._id_9453._id_0CB9._id_76B7 );
        }
        else if ( level._id_05A5._id_9453._id_0CB9._id_76B7.name == var_0 )
            _id_8CF8( level._id_05A5._id_9453._id_0CB9._id_76B7 );

        _func_13C( var_3, var_0 );
    }
}

_id_8CCA( var_0, var_1 )
{
    if ( !_func_344( var_0 ) )
        return;

    var_3 = 1.0;

    if ( isdefined( var_1 ) )
        var_3 = max( var_1, 0 );

    if ( level._id_05A5._id_9453._id_65B0._id_28D6.name == var_0 )
    {
        level._id_05A5._id_9453._id_65B0._id_28D6 = level._id_05A5._id_9453._id_65B0._id_76B7;
        _id_8CF8( level._id_05A5._id_9453._id_65B0._id_76B7 );
    }
    else if ( level._id_05A5._id_9453._id_0CB9._id_76B7.name == var_0 )
        _id_8CF8( level._id_05A5._id_9453._id_65B0._id_76B7 );

    _func_347( var_3, var_0 );
}

_id_8CC7( var_0 )
{
    var_1 = 1.0;

    if ( isdefined( var_0 ) )
        var_1 = var_0;

    _func_13C( var_1 );
}

_id_8CC9( var_0 )
{
    var_1 = 1.0;

    if ( isdefined( var_0 ) )
        var_1 = var_0;

    _id_8CF8( level._id_05A5._id_9453._id_65B0._id_28D6 );
    _id_8CF8( level._id_05A5._id_9453._id_65B0._id_76B7 );
    _func_347( var_1 );
}

_id_8CC4( var_0 )
{
    var_1 = 0.009;

    if ( var_0.size == 1 )
        _id_8CFA( level._id_05A5._id_9453._id_0CB9._id_28D6, var_0[0]._id_0BB4, var_0[0]._id_A60B, var_0[0]._id_39AC );
    else if ( var_0.size == 2 )
    {
        _id_8CFA( level._id_05A5._id_9453._id_0CB9._id_76B7, var_0[0]._id_0BB4, var_0[0]._id_A60B, var_0[0]._id_39AC );
        _id_8CFA( level._id_05A5._id_9453._id_0CB9._id_28D6, var_0[1]._id_0BB4, var_0[1]._id_A60B, var_0[1]._id_39AC );
    }

    for ( var_6 = 0; var_6 < var_0.size; var_6++ )
    {
        var_7 = var_0[var_6]._id_0BB4;
        var_8 = max( var_0[var_6]._id_A60B, 0 );
        var_9 = clamp( var_0[var_6]._id_39AC, 0, 1 );

        if ( var_7 != "none" )
        {
            if ( !_func_344( var_7 ) )
                continue;

            if ( var_8 < var_1 )
            {
                _func_13C( var_9, var_7 );
                continue;
            }

            _func_11A( var_7, var_9, var_8, 0 );
        }
    }
}

_id_8CC1()
{
    return level._id_05A5._id_9453._id_0CB9._id_28D6.name;
}

_id_8CC2()
{
    return level._id_05A5._id_9453._id_65B0._id_28D6.name;
}

_id_8CFA( var_0, var_1, var_2, var_3 )
{
    var_0.name = var_1;
    var_0._id_A60B = var_2;
    var_0._id_39AC = var_3;
}

_id_8CF9()
{
    var_0 = spawnstruct();
    var_0.name = "";
    var_0._id_A60B = 0.0;
    var_0._id_39AC = 0.0;
    return var_0;
}

_id_8CF8( var_0 )
{
    var_0.name = "";
    var_0._id_A60B = 0.0;
    var_0._id_39AC = 0.0;
}
