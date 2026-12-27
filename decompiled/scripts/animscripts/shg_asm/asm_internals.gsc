// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_7882()
{
    var_0 = spawnstruct();
    var_0._id_5420 = [];
    var_0._id_14E0 = 0;
    var_0._id_3EEF = 0;
    return var_0;
}

_id_7888( var_0 )
{
    return var_0._id_5420.size;
}

_id_7887( var_0, var_1 )
{
    var_0._id_14E0 = ( var_0._id_14E0 + 1 ) % 65536;
    var_0._id_5420[var_0._id_14E0] = var_1;
}

_id_7885( var_0 )
{
    return var_0._id_5420[var_0._id_14E0];
}

_id_7886( var_0 )
{
    var_0._id_3EEF = ( var_0._id_3EEF + 1 ) % 65536;
    var_1 = var_0._id_5420[var_0._id_3EEF];
    var_0._id_5420[var_0._id_3EEF] = undefined;
    return var_1;
}

_id_7883( var_0, var_1 )
{
    var_2 = var_0._id_3EEF + var_1 + 1;
    return var_0._id_5420[var_2];
}

_id_7881( var_0, var_1 )
{
    for ( var_2 = 0; var_2 < var_0._id_5420.size; var_2++ )
    {
        var_3 = var_0._id_5420[var_2];

        if ( isdefined( var_3 ) && var_3 == var_1 )
            return 1;
    }

    return 0;
}

_id_7880( var_0 )
{
    var_0._id_5420 = [];
    var_0._id_14E0 = 0;
    var_0._id_3EEF = 0;
}
