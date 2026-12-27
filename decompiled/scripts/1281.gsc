// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_5340()
{
    level._id_79C4 = spawnstruct();
    level._id_79C4.options = [];
    level._id_79C4._id_5FEE = 0;

    if ( getdvarint( "233" ) )
        return;

    var_0 = _func_1B1( "mp/raidSettingsMapObjectives.csv", 0, level._id_015D );

    if ( var_0 < 0 )
        level._id_79C4._id_5FEE = 0;
    else
        level._id_79C4._id_5FEE = int( _func_1AE( "mp/raidSettingsMapObjectives.csv", var_0, 1 ) );

    var_1 = _func_27A( "mp/raidSettingsOptionValues.csv" );

    for ( var_2 = 0; var_2 < var_1; var_2++ )
    {
        var_3 = _func_1AE( "mp/raidSettingsOptionValues.csv", var_2, 0 );
        var_4 = _func_1AE( "mp/raidSettingsOptionValues.csv", var_2, 1 + level._id_79C4._id_5FEE );

        if ( var_4 == "" )
            var_4 = tablelookup( "mp/raidSettingsOptionValues.csv", 0, var_3, 1 );

        level._id_79C4.options[var_3] = var_4;
    }
}

_id_4646( var_0 )
{
    if ( getdvarint( "233" ) )
        return 0;

    if ( _func_133() )
    {
        var_1 = _func_132( "raidData", var_0 );

        if ( isdefined( var_1 ) )
            return var_1;
    }
    else
    {
        var_2 = level._id_79C4.options[var_0];

        if ( isdefined( var_2 ) )
            return var_2;
    }

    return 0;
}

_id_4648( var_0 )
{
    return int( _id_4646( var_0 ) );
}

_id_4647( var_0 )
{
    return _func_0AD( _id_4646( var_0 ) );
}
