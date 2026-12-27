// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_33C5( var_0, var_1, var_2, var_3 )
{

}

draw_axis( var_0, var_1, var_2, var_3 )
{

}

_id_33B2( var_0, var_1, var_2, var_3, var_4 )
{

}

_id_278C( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_6 = 2.0;

    if ( isdefined( var_5 ) )
        var_6 = var_5;

    var_7 = level.player _id_02C6::_id_27D8( "default", var_6 );
    var_7.x = var_1;
    var_7.y = var_2;
    var_7.sort = 1;
    var_7._id_00C6 = "fullscreen";
    var_7._id_01CA = "fullscreen";
    var_7.alpha = 1.0;

    if ( !isdefined( var_3 ) )
        var_3 = ( 1, 1, 1 );

    var_7.color = var_3;

    if ( isdefined( var_4 ) )
        var_7.label = var_4;

    level._id_2B45[var_0] = var_7;
}

_id_770B( var_0, var_1 )
{
    level._id_2B45[var_0] setvalue( var_1 );
}

_id_770C( var_0, var_1 )
{
    level._id_2B45[var_0] settext( var_1 );
}

_id_20B4( var_0, var_1 )
{
    level._id_2B45[var_0].color = var_1;
}

_id_2D05( var_0 )
{
    level._id_2B45[var_0] destroy();
    level._id_2B45[var_0] = undefined;
}

_id_2AFF( var_0, var_1 )
{

}

_id_2B00( var_0 )
{

}

_id_7715( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    if ( isdefined( var_6 ) )
    {
        foreach ( var_8 in var_6 )
            var_0 endon( var_8 );
    }

    var_10 = undefined;

    for ( var_11 = 0; var_11 < var_5; var_11++ )
    {
        if ( isdefined( var_0 ) )
            var_10 = var_0.origin;

        waitframe();
    }
}
