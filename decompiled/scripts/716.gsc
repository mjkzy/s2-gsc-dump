// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    level._id_54FB = [];
}

_id_54FD( var_0, var_1 )
{
    if ( 1 )
        return spawnstruct();

    if ( !isdefined( var_1 ) )
        var_1 = 0;

    var_2 = newhudelem();
    var_2.alignx = "right";
    var_2.aligny = "top";
    var_2._id_00C6 = "right";
    var_2._id_01CA = "top";
    var_2.alpha = 0;
    var_2._id_00D4 = level._id_54FB.size;
    var_2._id_8BD0 = var_1;
    var_2 setshader( var_0, 40, 40 );
    level._id_54FB[var_2._id_00D4] = var_2;
    _id_5502();
    return var_2;
}

_id_54FF()
{
    if ( 1 )
        return;

    self._id_8BD0 = 0;
    _id_5502();
}

_id_5500()
{
    if ( 1 )
        return;

    self._id_8BD0 = 1;
    _id_5502();
}

_id_5502()
{
    if ( 1 )
        return;

    var_0 = -18;
    var_1 = 8;
    var_2 = 42;
    var_3 = 0;

    for ( var_4 = 0; var_4 < level._id_54FB.size; var_4++ )
    {
        if ( level._id_54FB[var_4]._id_8BD0 )
        {
            var_5 = var_1 + var_2 * var_3;

            if ( var_5 != level._id_54FB[var_4].y )
            {
                level._id_54FB[var_4].x = var_0;

                if ( level._id_54FB[var_4].alpha != 0 )
                    level._id_54FB[var_4] _meth_8080( 0.3 );

                level._id_54FB[var_4].y = var_5;
            }

            if ( level._id_54FB[var_4].alpha != 1 )
            {
                level._id_54FB[var_4] fadeovertime( 0.3 );
                level._id_54FB[var_4].alpha = 1;
            }

            var_3++;
        }
        else
        {
            level._id_54FB[var_4] fadeovertime( 0.3 );
            level._id_54FB[var_4].alpha = 0;
        }
    }
}

_id_54FE()
{
    if ( 1 )
        return;

    self destroy();
    var_0 = 0;
    var_1 = level._id_54FB;
    level._id_54FB = [];

    for ( var_2 = 0; var_2 < var_1.size; var_2++ )
    {
        if ( isdefined( var_1[var_2] ) )
            level._id_54FB[level._id_54FB.size] = var_1[var_2];
    }

    _id_5502();
}
