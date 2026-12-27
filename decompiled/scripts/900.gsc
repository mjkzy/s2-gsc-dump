// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_619E( var_0, var_1, var_2, var_3 )
{
    var_4 = 0.05;
    var_5 = 100.0;
    var_6 = 5.5;
    var_7 = length( var_1._id_A401 );

    if ( var_7 < 1.0 )
        var_1._id_A401 = ( 0, 0, 0 );
    else
    {
        if ( var_7 < var_5 )
            var_8 = var_5;
        else
            var_8 = var_7;

        var_9 = var_8 * var_6 * var_4;
        var_10 = var_7 - var_9;

        if ( var_10 < 0 )
            var_10 = 0;

        var_1._id_A401 = var_10 / var_7 * var_1._id_A401;
    }

    var_11 = _func_0D9( var_2 * var_2 + var_3 * var_3 );

    if ( var_2 < 0 )
        var_12 = _func_0AE( var_2 * 0.7 );
    else
        var_12 = _func_0AE( var_2 );

    var_13 = _func_0AE( var_3 * 0.8 );
    var_14 = max( var_12, var_13 );

    if ( var_14 <= 0 )
        var_15 = 0;
    else
        var_15 = getdvarint( "5502", 190 ) * var_14 / ( 127 * var_11 );

    if ( level.player _id_0321::_id_5663() )
        var_15 = var_15 * 0.4;

    var_16 = var_0 _meth_8178();
    var_17 = 9.0;

    if ( var_16 == "prone" )
    {
        var_15 = var_15 * 0.15;
        var_17 = 19.0;
    }
    else if ( var_16 == "crouch" )
    {
        var_15 = var_15 * 0.65;
        var_17 = 12.0;
    }

    var_18 = 0.5;

    if ( isdefined( var_0._id_648B ) )
        var_18 = var_0._id_648B;

    var_19 = var_0 _meth_8345();

    if ( var_19 > 0.5 )
        var_15 = var_15 * var_18;

    var_15 = var_15 * var_0._id_648A;
    var_20 = anglestoforward( var_1.angles );
    var_21 = anglestoright( var_1.angles );
    var_22 = var_2 * var_20 + var_3 * var_21;
    var_23 = length( var_22 );
    var_24 = vectornormalize( var_22 );
    var_23 = var_23 * var_15;
    var_25 = _func_223( var_1.origin + ( 0, 0, 100 ), var_1.origin + ( 0, 0, -100 ), self );
    var_26 = var_25["normal"];
    var_22 = _id_02EA::_id_750D( var_22, var_26 );
    var_27 = vectordot( var_1._id_A401, var_24 );
    var_28 = var_23 - var_27;

    if ( var_28 <= 0 )
    {

    }
    else
    {
        if ( var_23 < var_5 )
            var_8 = var_5;
        else
            var_8 = var_23;

        var_29 = var_17 * var_4 * var_8;

        if ( var_29 > var_28 )
            var_29 = var_28;

        var_1._id_A401 = var_1._id_A401 + var_29 * var_24;
    }

    var_1._id_A401 = _id_02EA::_id_750D( var_1._id_A401, var_26 );

    if ( var_1._id_A401[0] != 0 || var_1._id_A401[1] != 0 )
        _id_02EA::_id_750F( var_1, var_26, 0 );

    var_30 = _func_081( var_1.origin, var_1.origin + ( 0, 0, -5 ), self );
    var_1.origin = var_30;
}
