// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_47DC( var_0, var_1, var_2, var_3, var_4 )
{
    if ( !isdefined( level._effect ) )
        level._effect = [];

    level._id_47DC[var_0] = var_3;
    var_5 = _id_0321::_id_46B8( var_0, "targetname" );

    if ( !isdefined( var_5 ) )
        return;

    if ( !var_5.size )
        return;

    if ( !isdefined( var_3 ) )
        var_3 = var_1;

    if ( !isdefined( var_2 ) )
        var_2 = _func_0A5( -20, -15 );

    foreach ( var_7 in var_5 )
    {
        if ( !isdefined( level._effect[var_3] ) )
            level._effect[var_3] = loadfx( var_1 );

        if ( !isdefined( var_7.angles ) )
            var_7.angles = ( 0, 0, 0 );

        var_8 = common_scripts\utility::_id_281B( var_3 );
        var_8.v["origin"] = var_7.origin;
        var_8.v["angles"] = var_7.angles;
        var_8.v["fxid"] = var_3;
        var_8.v["delay"] = var_2;

        if ( isdefined( var_4 ) )
            var_8.v["soundalias"] = var_4;

        if ( !isdefined( var_7._id_0165 ) )
            continue;

        var_9 = var_7._id_0165;

        if ( !isdefined( level._id_0643[var_9] ) )
            level._id_0643[var_9] = [];

        level._id_0643[var_9][level._id_0643[var_9].size] = var_8;
    }
}

init()
{
    if ( !isdefined( level._id_47DC ) )
        level._id_47DC = [];

    level._id_0643 = [];
}
