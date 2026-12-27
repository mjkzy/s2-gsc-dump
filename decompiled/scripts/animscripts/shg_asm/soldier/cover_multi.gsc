// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    if ( animscripts\shg_asm\asm_interface::_id_105A() )
        return;

    self endon( "killanimscript" );
    animscripts\shg_asm\soldier\common\cover_common::_id_26FD();
}

_id_0085()
{
    animscripts\shg_asm\soldier\common\cover_common::_id_26FB();
}

_id_428B( var_0 )
{
    switch ( var_0 )
    {
        case "corner_crouch_left":
        case "corner_stand_left":
            return "left";
        case "corner_crouch_right":
        case "corner_stand_right":
            return "right";
        case "cover_crouch":
            return "over";
    }

    return undefined;
}

_id_4018( var_0 )
{
    if ( isdefined( var_0._id_2700 ) )
        return;

    var_1 = [ "corner_stand_left", "corner_stand_right", "corner_crouch_left", "corner_crouch_right", "cover_crouch" ];
    var_2 = [];
    var_3 = var_0 _meth_8037();

    foreach ( var_5 in var_1 )
    {
        [var_7, var_8] = animscripts\shg_asm\asm_interface::_id_104D( var_5 );

        if ( !var_0 _meth_8039( var_7 ) )
            continue;

        var_9 = _id_428B( var_5 );

        if ( !common_scripts\utility::_id_0F79( var_3, var_9 ) )
            continue;

        var_2[var_2.size] = var_5;
    }

    if ( var_2.size == 0 )
        animscripts\shg_asm\soldier\common\shared::_id_2CAD( "Cover Multi node at " + var_0.origin + "does not have any valid directions it can use.", 0.05 );

    var_0._id_2701 = var_3;
    var_0._id_2700 = var_2;
}

_id_8394( var_0, var_1 )
{
    _id_4018( var_0 );

    if ( var_0._id_2700.size == 0 )
        return "cover_crouch";

    if ( !isdefined( var_0._id_26FF ) )
    {
        var_0._id_26FF = spawnstruct();
        var_0._id_26FF._id_83A5 = "cover_crouch";
    }

    var_2 = var_0._id_26FF;
    var_3 = animscripts\shg_asm\asm_interface::_id_104B();

    if ( isdefined( var_1 ) && !animscripts\shg_asm\soldier\common\shared::_id_5615( var_3 ) )
    {
        var_4 = self _meth_81BD( var_1 );
        var_5 = vectortoangles( var_4 - var_0.origin );
        var_6 = _func_0DD( var_5[1] - var_0.angles[1] );

        if ( common_scripts\utility::_id_0F79( var_0._id_2701, "over" ) )
        {
            var_7 = "over";

            if ( var_6 > 30 )
                var_7 = "left";
            else if ( var_6 < -30 )
                var_7 = "right";
        }
        else
        {
            var_7 = "right";

            if ( var_6 > 0 )
                var_7 = "left";
        }

        if ( var_0._id_2700.size > 0 )
            var_2._id_83A5 = var_0._id_2700[0];

        foreach ( var_9 in var_0._id_2700 )
        {
            var_10 = _id_428B( var_9 );

            if ( var_10 == var_7 )
            {
                var_2._id_83A5 = var_9;
                break;
            }
        }
    }

    return var_2._id_83A5;
}
