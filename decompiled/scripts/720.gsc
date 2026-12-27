// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_5D0F()
{
    if ( !isdefined( level._id_0672 ) )
    {
        level._id_0672 = spawnstruct();
        _id_5D26();
        _id_5D23();
        _id_5D24();
        _id_5D25();
        _id_5D27();
        _id_5D11();
        thread _id_5259();
    }
}

_id_5259()
{
    level._id_82F5 = 0;
    level._id_80D0 = undefined;
    waitframe();
}

_id_38DC( var_0 )
{
    var_1 = level._id_80CF[var_0];
    var_1._id_931A = 0;
    var_1._id_9C59[0] = 0;
    thread _id_38DB( 0, var_1 );

    for ( var_4 = 1; var_4 < var_1._id_9C59.size; var_4++ )
        _id_0321::_id_2CED( var_1.time[var_4], ::_id_38DB, var_4, var_1 );
}

_id_82FD( var_0, var_1 )
{
    var_2 = getdvarint( "scr_prim_edit_lights" );
    var_3 = getdvarint( "scr_prim_light_state" );
    var_4 = getdvarint( "scr_prim_light_num" );
    var_5 = var_0.intensity["curr"];

    while ( var_0._id_08BE )
    {
        var_6 = var_0._id_7584["curr"];
        var_7 = var_0._id_2F0C["curr"];
        var_8 = vectornormalize( anglestoforward( var_0._id_2F0C["curr"] ) );
        var_9 = var_0._id_7584["curr"];
        var_10 = var_0.intensity["curr"];
        var_11 = var_0.color["curr"];
        var_12 = var_0._id_537F["curr"];
        var_13 = var_0._id_6C6F["curr"];
        var_14 = var_0.radius["curr"];
        var_15 = var_0._id_5D12;

        if ( isdefined( var_0._id_112F ) )
        {
            var_19 = var_0._id_1137.origin;
            var_20 = vectornormalize( anglestoforward( var_0._id_1137.angles ) );
            var_21 = vectornormalize( anglestoup( var_0._id_1137.angles ) );
            var_22 = vectornormalize( anglestoright( var_0._id_1137.angles ) );
            var_23 = vectornormalize( var_20 * var_8[0] + var_21 * var_8[2] - var_22 * var_8[1] );
            var_24 = var_20 * var_6[0] + var_21 * var_6[2] - var_22 * var_6[1];
            var_0._id_76F0 _meth_8057();
            var_0._id_76F0.angles = vectortoangles( var_23 );
            var_0._id_76F0.origin = var_19 + var_24;

            if ( isdefined( var_0._id_24A4 ) )
            {
                var_25 = var_0._id_24A4 gettagorigin( var_0._id_24A3 );
                var_0._id_76F0.angles = vectortoangles( vectornormalize( var_25 - var_0._id_76F0.origin ) );
            }

            if ( isdefined( var_0._id_24A5 ) )
                var_0._id_76F0.angles = vectortoangles( vectornormalize( var_0._id_24A5 - var_0._id_76F0.origin ) );

            var_0._id_76F0 _meth_8055( var_0._id_1137 );
        }
        else
        {
            var_0._id_76F0.angles = var_7;

            if ( isdefined( var_0._id_24A4 ) )
            {
                var_25 = var_0._id_24A4 gettagorigin( var_0._id_24A3 );
                var_0._id_76F0.angles = vectortoangles( vectornormalize( var_25 - var_0._id_76F0.origin ) );
            }

            if ( isdefined( var_0._id_24A5 ) )
                var_0._id_76F0.angles = vectortoangles( vectornormalize( var_0._id_24A5 - var_0._id_76F0.origin ) );

            var_0._id_76F0.origin = var_6;
        }

        var_0._id_76F0 _meth_81DF( var_10 );
        var_0._id_76F0 _meth_804C( var_11 );
        var_0._id_76F0 _meth_8025( var_13, var_12 );
        var_0._id_76F0 _meth_804E( var_14 );
        waitframe();
    }
}

_id_38DB( var_0, var_1 )
{
    var_2 = var_1._id_9C59[var_0] * 20.0;
    var_3 = var_0 - 1;

    for ( var_4 = 0; var_4 < var_2; var_4++ )
    {
        var_5 = _func_0AD( var_4 ) / var_2;
        var_6 = 1.0 - var_5;
        var_1._id_7584["curr"] = var_1._id_7584[var_0] * var_5 + var_1._id_7584[var_3] * var_6;
        var_1._id_2F0C["curr"] = var_1._id_2F0C[var_0] * var_5 + var_1._id_2F0C[var_3] * var_6;
        var_1.intensity["curr"] = var_1.intensity[var_0] * var_5 + var_1.intensity[var_3] * var_6;
        var_1.color["curr"] = var_1.color[var_0] * var_5 + var_1.color[var_3] * var_6;
        var_1._id_537F["curr"] = var_1._id_537F[var_0] * var_5 + var_1._id_537F[var_3] * var_6;
        var_1._id_6C6F["curr"] = var_1._id_6C6F[var_0] * var_5 + var_1._id_6C6F[var_3] * var_6;
        var_1.radius["curr"] = var_1.radius[var_0] * var_5 + var_1.radius[var_3] * var_6;
        waitframe();
    }

    var_1._id_7584["curr"] = var_1._id_7584[var_0];
    var_1._id_2F0C["curr"] = var_1._id_2F0C[var_0];
    var_1.intensity["curr"] = var_1.intensity[var_0];
    var_1.color["curr"] = var_1.color[var_0];
    var_1._id_537F["curr"] = var_1._id_537F[var_0];
    var_1._id_6C6F["curr"] = var_1._id_6C6F[var_0];
    var_1.radius["curr"] = var_1.radius[var_0];
    var_1._id_931A = var_0;
}

_id_93E8( var_0 )
{
    var_1 = level._id_80CF[var_0];
    var_1._id_08BE = 0;

    if ( isdefined( var_1._id_112F ) )
    {
        if ( isdefined( var_1._id_76F0 ) )
            var_1._id_76F0 _meth_8057();
    }
}

_id_89B4( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 )
{
    if ( !isdefined( var_3 ) )
        var_3 = ( 0, 0, 0 );

    if ( !isdefined( var_2 ) )
        var_2 = ( 0, 0, 0 );

    if ( !isdefined( var_4 ) )
        var_4 = 5000;

    if ( !isdefined( var_5 ) )
        var_5 = ( 1, 1, 1 );

    if ( !isdefined( var_6 ) )
        var_6 = 60;

    if ( !isdefined( var_7 ) )
        var_7 = 120;

    if ( !isdefined( var_10 ) )
        var_10 = 50;

    var_11 = spawnstruct();
    var_11._id_5D12 = var_1;
    var_11.time[0] = 0;
    var_11._id_2F0C[0] = var_3;
    var_11._id_7584[0] = var_2;
    var_11._id_08BE = 1;
    var_11.color[0] = var_5;
    var_11._id_537F[0] = var_6;
    var_11._id_6C6F[0] = var_7;
    var_11.radius[0] = var_10;
    var_11.intensity[0] = var_4;
    var_11._id_9C59[0] = 0;
    var_11._id_2F0C["curr"] = var_3;
    var_11._id_7584["curr"] = var_2;
    var_11.color["curr"] = var_5;
    var_11._id_537F["curr"] = var_6;
    var_11._id_6C6F["curr"] = var_7;
    var_11.radius["curr"] = var_10;
    var_11.intensity["curr"] = 0.1;
    var_11._id_931A = -1;
    var_11._id_76F0 = _func_18E( var_0, "targetname" );
    var_11._id_112F = undefined;
    var_11._id_112B = undefined;
    var_12 = undefined;

    if ( _func_031( var_8 ) )
    {
        if ( _func_031( var_8 ) )
        {
            var_12 = _func_18E( var_8, "targetname" );
            var_11._id_112F = var_12;
        }
    }
    else
        var_12 = var_8;

    if ( isdefined( var_12 ) )
    {
        var_11._id_112F = var_12;

        if ( !isdefined( var_11._id_112F ) )
            var_11._id_112F = undefined;

        if ( isdefined( var_9 ) && isdefined( var_11._id_112F ) )
            var_11._id_112B = var_9;
        else
            var_11._id_112B = undefined;

        var_11._id_1137 = common_scripts\utility::_id_8FFC();

        if ( isdefined( var_9 ) )
        {
            var_11._id_1137.origin = var_12 gettagorigin( var_9 );
            var_11._id_1137 _meth_8055( var_12, var_9, ( 0, 0, 0 ), ( 0, 0, 0 ) );
        }
        else
        {
            var_11._id_1137.origin = var_12.origin;
            var_11._id_1137 _meth_8055( var_12 );
        }

        var_13 = var_11._id_1137.origin;
        var_14 = vectornormalize( anglestoforward( var_11._id_1137.angles ) );
        var_15 = vectornormalize( anglestoup( var_11._id_1137.angles ) );
        var_16 = vectornormalize( anglestoright( var_11._id_1137.angles ) );
        var_17 = vectornormalize( var_14 * var_3[0] + var_15 * var_3[2] - var_16 * var_3[1] );
        var_18 = var_14 * var_2[0] + var_15 * var_2[2] - var_16 * var_2[1];
        var_11._id_76F0.angles = vectortoangles( var_17 );
        var_11._id_76F0.origin = var_13 + var_18;

        if ( !isdefined( var_11._id_76F0._id_5DB6 ) )
        {
            var_11._id_76F0._id_5DB6 = 1;
            var_11._id_76F0 _meth_8070();
        }

        var_11._id_76F0 _meth_8055( var_11._id_1137 );
    }
    else
    {
        var_11._id_112F = undefined;
        var_11._id_112B = undefined;
    }

    var_19 = 0;

    if ( isdefined( level._id_80CF ) )
        var_19 = level._id_80CF.size;

    var_11._id_502A = var_19;
    level._id_80CF[var_19] = var_11;
    thread _id_82FD( var_11, var_11._id_502A );
    return var_11._id_502A;
}

_id_82F4( var_0, var_1, var_2, var_3 )
{
    var_4 = level._id_80CF[var_0];

    if ( isdefined( var_2 ) )
    {
        var_1 = undefined;

        if ( !isdefined( var_3 ) )
            var_3 = "tag_origin";
    }
    else if ( !isdefined( var_1 ) )
        var_1 = ( 0, 0, 0 );

    level._id_80CF[var_0]._id_24A3 = var_3;
    level._id_80CF[var_0]._id_24A5 = var_1;
    level._id_80CF[var_0]._id_24A4 = var_2;
}

_id_82F7( var_0, var_1, var_2, var_3 )
{
    _id_82F6( var_0, var_1, undefined, undefined, undefined, var_2, undefined, undefined, undefined, var_3 );
}

_id_82FB( var_0, var_1, var_2, var_3 )
{
    _id_82F6( var_0, var_1, var_2, undefined, undefined, undefined, undefined, undefined, undefined, var_3 );
}

_id_82F9( var_0, var_1, var_2, var_3 )
{
    _id_82F6( var_0, var_1, undefined, var_2, undefined, undefined, undefined, undefined, undefined, var_3 );
}

_id_82FA( var_0, var_1, var_2, var_3 )
{
    _id_82F6( var_0, var_1, undefined, var_2, undefined, undefined, undefined, undefined, undefined, var_3 );
}

_id_82F8( var_0, var_1, var_2, var_3, var_4 )
{
    _id_82F6( var_0, var_1, undefined, undefined, undefined, var_2, var_3, undefined, undefined, var_4 );
}

_id_82FC( var_0, var_1, var_2, var_3 )
{
    _id_82F6( var_0, var_1, undefined, undefined, undefined, undefined, undefined, undefined, var_2, var_3 );
}

_id_82F6( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 )
{
    var_10 = level._id_80CF[var_0];
    var_11 = var_10.time.size;

    if ( !isdefined( var_3 ) )
        var_3 = var_10._id_2F0C[var_11 - 1];

    if ( !isdefined( var_2 ) )
        var_2 = var_10._id_7584[var_11 - 1];

    if ( !isdefined( var_4 ) )
        var_4 = var_10.intensity[var_11 - 1];

    if ( !isdefined( var_5 ) )
        var_5 = var_10.color[var_11 - 1];

    if ( !isdefined( var_6 ) )
        var_6 = var_10._id_537F[var_11 - 1];

    if ( !isdefined( var_7 ) )
        var_7 = var_10._id_6C6F[var_11 - 1];

    if ( !isdefined( var_8 ) )
        var_8 = var_10.radius[var_11 - 1];

    var_10.time[var_11] = var_1;
    var_10._id_7584[var_11] = var_2;
    var_10._id_2F0C[var_11] = var_3;
    var_10.intensity[var_11] = var_4;
    var_10.color[var_11] = var_5;
    var_10._id_537F[var_11] = var_6;
    var_10._id_6C6F[var_11] = var_7;
    var_10.radius[var_11] = var_8;
    var_10._id_9C59[var_11] = var_9;
}

_id_5D26()
{
    _func_0C8( "1133", 1 );
    _func_0C8( "5621", 0.087 );
    _func_0C8( "3717", 2 );
    _func_0C8( "5761", 0.0 );
    _func_0C8( "3201", 1.0 );
    _func_0C8( "2812", 16.0 );
    _func_0C8( "162", 2.84 );
    _func_0C8( "3799", 7.823 );
    _func_0C8( "4694", 12.81 );
    _func_0C8( "3613", -3.17 );
    _func_0C8( "1648", -0.0651 );
    _func_0C8( "2679", 1.47 );
    _func_0C8( "5773", -3.17 );
    _func_0C8( "4961", 2.3 );

    if ( level._id_0148 )
        _func_0C8( "2821", 0.4 );
    else
        _func_0C8( "2821", 0.94 );

    _func_0C8( "2788", 0.0 );
    _func_0C8( "3250", 512 );
    _func_0C8( "810", 0.02 );
    _func_0C8( "2442", 0 );
    _func_0C8( "4568", 0.0 );
    _func_0C8( "5385", -10.0 );
    _func_0C8( "1326", -10.0 );

    if ( _func_222() )
    {
        _func_0C8( "3537", 12.0 );
        _func_0C8( "4361", 0.45 );
        _func_0C8( "3315", 25.0 );
        _func_0C8( "2937", 40.0 );
    }
}

_id_80E4( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    var_8 = _func_19B( level.player );
    var_8.x = 0;
    var_8.y = 0;
    var_8._id_910A = 1;
    var_8.alignx = "left";
    var_8.aligny = "top";
    var_8.sort = 1;
    var_8.foreground = 0;
    var_8._id_00C6 = "fullscreen";
    var_8._id_01CA = "fullscreen";
    var_8.alpha = var_4;
    var_8 thread _id_236B();

    if ( isdefined( var_5 ) )
        var_8.x = var_5;

    if ( isdefined( var_6 ) )
        var_8.y = var_6;

    if ( isdefined( var_7 ) )
        var_8.sort = var_7;

    if ( _func_0C0( var_1 ) )
    {
        foreach ( var_10 in var_1 )
            var_8 setshader( var_10, 640, 480 );
    }
    else
        var_8 setshader( var_1, 640, 480 );

    if ( var_0 > 0 )
    {
        var_8.alpha = 0;
        var_12 = 1;

        if ( isdefined( var_2 ) )
            var_12 = var_2;

        var_13 = 1;

        if ( isdefined( var_3 ) )
            var_13 = var_3;

        var_14 = 1;

        if ( isdefined( var_4 ) )
            var_14 = clamp( var_4, 0.0, 1.0 );

        var_15 = 0.05;

        if ( var_12 > 0 )
        {
            var_16 = 0;
            var_17 = var_14 / ( var_12 / var_15 );

            while ( var_16 < var_14 )
            {
                var_8.alpha = var_16;
                var_16 = var_16 + var_17;
                wait( var_15 );
            }
        }

        var_8.alpha = var_14;
        wait( var_0 - ( var_12 + var_13 ) );

        if ( var_13 > 0 )
        {
            if ( isdefined( var_8 ) )
            {
                var_16 = var_14;
                var_18 = var_14 / ( var_13 / var_15 );

                while ( var_16 > 0 )
                {
                    var_8.alpha = var_16;
                    var_16 = var_16 - var_18;
                    wait( var_15 );
                }
            }
        }

        if ( isdefined( var_8 ) )
        {
            var_8.alpha = 0;
            var_8 destroy();
        }
    }

    if ( isdefined( var_8 ) )
    {
        level._id_6CA4 = var_8;
        return level._id_6CA4;
    }
}

_id_236B()
{
    level waittill( "end_screen_effect" );
    self destroy();
}

_id_17FC()
{

}

_id_2F12()
{
    var_0 = _func_19B( level.player );
    var_0.x = 0;
    var_0.y = 0;
    var_0 setshader( "fullscreen_dirt_bottom", 640, 480 );
    var_0 setshader( "fullscreen_dirt_bottom_b", 640, 480 );
    var_0 setshader( "fullscreen_dirt_left", 640, 480 );
    var_0 setshader( "fullscreen_dirt_right", 640, 480 );
    var_0._id_910A = 1;
    var_0.alignx = "left";
    var_0.aligny = "top";
    var_0.sort = 1;
    var_0.foreground = 0;
    var_0._id_00C6 = "fullscreen";
    var_0._id_01CA = "fullscreen";
    var_0.alpha = 1;
    var_0 fadeovertime( 3 );
    var_0.alpha = 0;
}

_id_18A6( var_0 )
{
    self endon( "stop_mask_bob" );
    var_1 = 0;
    var_2 = level.player getplayerangles();
    var_3 = 0;
    var_4 = 0;
    var_5 = var_0.y;
    var_6 = var_0.x;
    var_7 = 0.05;

    for (;;)
    {
        if ( isdefined( var_0 ) )
        {
            var_8 = level.player getplayerangles();
            var_9 = level.player _meth_833D();
            var_10 = var_9[2];
            var_9 = var_9 - var_9 * ( 0, 0, 1 );
            var_11 = length( var_9 );
            var_12 = level.player _meth_8178();
            var_13 = clamp( var_11, 0, 280 ) / 280;
            var_14 = 0.1 + var_13 * 0.25;
            var_15 = 0.1 + var_13 * 0.25;
            var_16 = 1.0;

            if ( var_12 == "crouch" )
                var_16 = 0.75;

            if ( var_12 == "prone" )
                var_16 = 0.4;

            if ( var_12 == "stand" )
                var_16 = 1.0;

            var_17 = 5.0;
            var_18 = 0.9;
            var_19 = level.player _meth_8345();
            var_20 = var_17 * ( 1.0 - var_19 ) + var_18 * var_19;
            var_20 = var_20 * ( 1 + var_13 * 2 );
            var_21 = 5;
            var_22 = var_21 * var_14 * var_16;
            var_23 = var_21 * var_15 * var_16;
            var_1 = var_1 + var_7 * 1000.0 * var_20;
            var_24 = 57.29578;
            var_25 = _func_0A6( var_1 * 0.001 * var_24 );
            var_26 = _func_0A6( var_1 * 0.0007 * var_24 );
            var_27 = _func_0DD( var_8[1] - var_2[1] );
            var_27 = clamp( var_27, -10, 10 );
            var_28 = var_27 / 10 * var_21 * ( 1 - var_14 );
            var_29 = var_28 - var_4;
            var_4 = var_4 + clamp( var_29, -1.0, 1.0 );
            var_30 = clamp( var_10, -200, 200 ) / 200 * var_21 * ( 1 - var_15 );
            var_31 = var_30 - var_3;
            var_3 = var_3 + clamp( var_31, -0.6, 0.6 );
            var_0 _meth_8080( 0.05 );
            var_0.x = var_6 + clamp( var_25 * var_22 + var_4 - var_21, 0 - 2 * var_21, 0 );
            var_0.y = var_5 + clamp( var_26 * var_23 + var_3 - var_21, 0 - 2 * var_21, 0 );
            var_2 = var_8;
        }

        wait( var_7 );
    }
}

_id_3FED( var_0, var_1, var_2, var_3 )
{
    if ( !isdefined( var_0 ) )
        var_0 = 1;

    if ( !isdefined( var_1 ) )
        var_1 = 0;

    if ( !isdefined( var_2 ) )
        var_2 = 1;

    if ( !isdefined( var_3 ) )
        var_3 = 0.25;

    if ( var_0 )
        _id_02C6::_id_39B8( var_1 );

    self._id_3FE8 = _func_19B( self );
    self._id_3FE8.x = 0;
    self._id_3FE8.y = 0;
    self._id_3FE8._id_00C6 = "fullscreen";
    self._id_3FE8._id_01CA = "fullscreen";
    self._id_3FE8.foreground = 0;
    self._id_3FE8.sort = -1;
    self._id_3FE8 setshader( "gasmask_overlay_delta2_top", 650, 138 );
    self._id_3FE8.alpha = 1.0;
    self._id_3FE9 = _func_19B( self );
    self._id_3FE9.x = 0;
    self._id_3FE9.y = 352;
    self._id_3FE9._id_00C6 = "fullscreen";
    self._id_3FE9._id_01CA = "fullscreen";
    self._id_3FE9.foreground = 0;
    self._id_3FE9.sort = -1;
    self._id_3FE9 setshader( "gasmask_overlay_delta2_bottom", 650, 138 );
    self._id_3FE9.alpha = 1.0;
    level.player _id_0321::_id_2CED( 1.0, ::_id_3FE7 );
    thread _id_18A6( self._id_3FE8 );
    thread _id_18A6( self._id_3FE9 );

    if ( var_0 )
    {
        wait( var_3 );
        _id_02C6::_id_39B1( var_2 );
    }
}

_id_3FEB()
{
    _id_02C6::_id_39B8( 0.25 );
    self notify( "stop_mask_bob" );

    if ( isdefined( self._id_3FE8 ) )
    {
        self._id_3FE8 destroy();
        self._id_3FE8 = undefined;
    }

    if ( isdefined( self._id_3FE9 ) )
    {
        self._id_3FE9 destroy();
        self._id_3FE9 = undefined;
    }

    level.player notify( "stop_breathing" );
    wait 0.25;
    _id_02C6::_id_39B1( 1.5 );
}

_id_3FE7()
{
    var_0 = 1.0;
    self endon( "stop_breathing" );

    for (;;)
    {
        _id_0321::_id_71AB( "breathing_gasmask" );
        wait( var_0 );
    }
}

_id_3FEC()
{
    self._id_3FE6 = spawn( "script_model", ( 0, 0, 0 ) );
    self._id_3FE6 setmodel( "prop_sas_gasmask" );
    self._id_3FE6 _meth_8055( self, "tag_eye", ( -4, 0, 2 ), ( 120, 0, 0 ) );
}

_id_3FEA()
{
    if ( isdefined( self._id_3FE6 ) )
        self._id_3FE6 delete();
}

_id_5D25()
{
    _id_279A( "fire", ( 0.972549, 0.62451, 0.345098 ), ( 0.2, 0.1462746, 0.0878432 ), 0.005, 0.2, 8 );
    _id_279A( "blue_fire", ( 0.445098, 0.62451, 0.972549 ), ( 0.05, 0.150451, 0.3078432 ), 0.005, 0.2, 8 );
    _id_279A( "white_fire", ( 0.972549, 0.972549, 0.972549 ), ( 0.2, 0.2, 0.2 ), 0.005, 0.2, 8 );
    _id_279A( "white_fire_dim", ( 0.972549, 0.972549, 0.972549 ), ( 0.2, 0.2, 0.2 ), 0.005, 0.2, 0.5 );
    _id_279A( "street_light", ( 0.972549, 0.972549, 0.972549 ), ( 0.572549, 0.572549, 0.572549 ), 0.005, 0.2, 8 );
    _id_279A( "pulse", ( 0, 0, 0 ), ( 255, 107, 107 ), 0.2, 1, 8 );
    _id_279A( "lightbulb", ( 0.972549, 0.62451, 0.345098 ), ( 0.2, 0.1462746, 0.0878432 ), 0.005, 0.2, 6 );
    _id_279A( "fluorescent", ( 0.972549, 0.62451, 0.345098 ), ( 0.2, 0.1462746, 0.0878432 ), 0.005, 0.2, 7 );
    _id_279A( "static_screen", ( 0.63, 0.72, 0.92 ), ( 0.4, 0.43, 0.48 ), 0.005, 0.2, 7 );
    _id_279A( "sfb_fire", ( 1, 0.65, 0.8 ), ( 0.4, 0.24, 0.3 ), 0.005, 0.2, 8 );
}

_id_2799( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( !isdefined( level._id_0672._id_3D61 ) )
        level._id_0672._id_3D61 = [];

    var_6 = spawnstruct();
    var_6.color = var_1;
    var_6.intensity = var_2;
    var_6._id_608D = var_3;
    var_6._id_61BE = var_4;
    var_6._id_607C = var_5;
    level._id_0672._id_3D61[var_0] = var_6;
}

_id_4197( var_0 )
{
    if ( isdefined( level._id_0672._id_3D61 ) && isdefined( level._id_0672._id_3D61[var_0] ) )
        return level._id_0672._id_3D61[var_0];

    return undefined;
}

_id_711D( var_0, var_1 )
{
    var_2 = _func_18E( var_1, "targetname" );

    if ( !isdefined( var_2 ) )
        return;

    var_3 = _id_4197( var_0 );

    if ( !isdefined( var_3 ) )
        return;

    var_2 _meth_81DF( var_3.intensity );
    var_2._id_5749 = 1;
    var_2._id_574A = 0;
    var_2 thread _id_351C( var_3.color, var_3.intensity, var_3._id_608D, var_3._id_61BE, var_3._id_607C );
    return var_2;
}

_id_279A( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( !isdefined( level._id_0672._id_3D62 ) )
        level._id_0672._id_3D62 = [];

    var_6 = spawnstruct();
    var_6._id_24F2 = var_1;
    var_6._id_24F4 = var_2;
    var_6._id_61BE = var_3;
    var_6._id_607C = var_4;
    var_6.intensity = var_5;
    level._id_0672._id_3D62[var_0] = var_6;
}

_id_4198( var_0 )
{
    if ( isdefined( level._id_0672._id_3D62 ) && isdefined( level._id_0672._id_3D62[var_0] ) )
        return level._id_0672._id_3D62[var_0];

    return undefined;
}

_id_711E( var_0, var_1, var_2 )
{
    var_3 = _func_18E( var_1, "targetname" );

    if ( !isdefined( var_3 ) )
        return;

    var_4 = _id_4198( var_0 );

    if ( !isdefined( var_4 ) )
        return;

    if ( isdefined( var_2 ) )
    {
        if ( var_2 < 0 )
            var_2 = 0;

        var_4.intensity = var_2;
    }

    var_3 _meth_81DF( var_4.intensity );
    var_3._id_5749 = 1;
    var_3._id_574A = 0;
    var_3 thread _id_351B( var_4._id_24F2, var_4._id_24F4, var_4._id_61BE, var_4._id_607C );
    return var_3;
}

_id_93CB( var_0, var_1, var_2 )
{
    var_3 = _func_18E( var_1, "targetname" );

    if ( !isdefined( var_3 ) )
        return;

    if ( !isdefined( var_3._id_5749 ) )
        return;

    if ( isdefined( var_2 ) )
    {
        if ( var_2 < 0 )
            var_2 = 0;
    }

    var_3 _meth_81DF( var_2 );
    var_3 notify( "kill_flicker" );
    var_3._id_5749 = undefined;
}

_id_6F19( var_0, var_1 )
{
    var_2 = _func_18E( var_1, "targetname" );

    if ( !isdefined( var_2 ) )
        return;

    if ( !isdefined( var_2._id_5749 ) )
        return;

    var_2._id_574A = 1;
}

_id_A03E( var_0, var_1 )
{
    var_2 = _func_18E( var_1, "targetname" );

    if ( !isdefined( var_2 ) )
        return;

    if ( !isdefined( var_2._id_5749 ) )
        return;

    var_2._id_574A = 0;
}

_id_351B( var_0, var_1, var_2, var_3 )
{
    self endon( "kill_flicker" );
    self endon( "death" );
    var_4 = var_0;
    var_5 = 0.0;

    for (;;)
    {
        if ( self._id_574A )
            waitframe();
        else
        {
            var_6 = var_4;
            var_4 = var_0 + ( var_1 - var_0 ) * _func_0A3( 1.0 );

            if ( var_2 != var_3 )
                var_5 = var_5 + _func_0A5( var_2, var_3 );
            else
                var_5 = var_5 + var_2;

            if ( var_5 == 0 )
                var_5 = var_5 + 0.0000001;

            for ( var_7 = ( var_6 - var_4 ) * ( 1 / var_5 ); var_5 > 0 && !self._id_574A; var_5 = var_5 - 0.05 )
            {
                self _meth_804C( var_4 + var_7 * var_5 );
                waitframe();
            }
        }
    }
}

_id_351C( var_0, var_1, var_2, var_3, var_4 )
{
    self endon( "kill_flicker" );
    self endon( "death" );
    self _meth_804C( var_0 );
    self _meth_81DF( var_1 );
    thread _id_3BBB();
    var_5 = self.origin;
    var_6 = var_2;
    var_7 = var_2;
    var_8 = var_2;
    var_9 = var_3;
    var_10 = var_4;

    for (;;)
    {
        var_11 = _func_0A5( var_9, var_10 );
        var_12 = var_6 * _func_0A5( 0.1, 1 );
        var_13 = var_7 * _func_0A5( 0.1, 1 );
        var_14 = var_8 * _func_0A5( 0.1, 1 );
        var_15 = var_5 + ( var_12, var_13, var_14 );
        self _meth_82B1( var_15, var_11 );
        wait( var_11 );

        while ( self._id_574A )
            waitframe();
    }
}

_id_3BBB()
{
    var_0 = self _meth_81DE();
    self endon( "kill_flicker" );
    self endon( "death" );
    var_1 = var_0;

    for (;;)
    {
        var_2 = _func_0A5( var_0 * 0.5, var_0 * 1.2 );
        var_3 = _func_0A5( 0.2, 1.0 );
        var_3 = var_3 * 0.75;

        while ( self._id_574A )
            waitframe();

        for ( var_4 = 0; var_4 < var_3; var_4++ )
        {
            var_5 = var_2 * ( var_4 / var_3 ) + var_1 * ( ( var_3 - var_4 ) / var_3 );
            self _meth_81DF( var_5 );
            waitframe();
        }

        var_1 = var_2;
    }
}

_id_27A4( var_0, var_1 )
{
    var_2 = spawnstruct();
    var_3 = getentarray( var_0, "script_noteworthy" );
    var_2._id_5D30 = [];
    var_2._id_6299 = [];

    foreach ( var_5 in var_3 )
    {
        if ( var_5.classname == "script_model" )
            var_2._id_6299[var_2._id_6299.size] = var_5;

        if ( var_5.classname == "light_spot" )
            var_2._id_5D30[var_2._id_5D30.size] = var_5;
    }

    var_2._id_3F73 = var_1;
    return var_2;
}

_id_5D13( var_0, var_1, var_2 )
{
    foreach ( var_4 in self._id_5D30 )
    {
        var_4 _meth_81DF( var_0 );
        var_4 _meth_804C( var_1 );
    }

    if ( var_2 && !isdefined( self._id_A865 ) )
    {
        common_scripts\_exploder::exploder( self._id_3F73 );

        foreach ( var_7 in self._id_6299 )
            var_7 _meth_805B();

        self._id_A865 = 1;
    }
    else if ( isdefined( self._id_A865 ) && !var_2 )
    {
        _id_0321::_id_93C7( self._id_3F73 );

        foreach ( var_7 in self._id_6299 )
            var_7 _meth_805C();

        self._id_A865 = undefined;
    }
}

_id_3D64( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    var_0 endon( "kill_flicker" );
    var_0 endon( "death" );
    var_7 = 0;
    var_8 = 0.0;

    for (;;)
    {
        var_9 = var_7;
        var_7 = _func_0A3( 1.0 );

        if ( var_5 != var_6 )
            var_8 = var_8 + _func_0A5( var_5, var_6 );
        else
            var_8 = var_8 + var_6;

        if ( var_8 == 0 )
            var_8 = var_8 + 0.0000001;

        for ( var_10 = ( var_7 - var_9 ) / var_8; var_8 > 0; var_8 = var_8 - 0.05 )
        {
            var_11 = var_7 - var_8 * var_10;
            var_12 = _func_10A( var_1, var_3, var_11 );
            var_13 = _func_2CA( var_2, var_4, var_11 );
            var_14 = var_11 > 0.5;
            var_0 _id_5D13( var_13, var_12, var_14 );
            waitframe();
        }
    }
}

_id_6F6E( var_0, var_1, var_2, var_3, var_4 )
{
    var_0 endon( "kill_flicker" );
    var_0 endon( "death" );
    var_5 = 2;
    var_6 = 3;
    var_7 = 5;

    for (;;)
    {
        var_8 = clamp( _func_0F3( gettime() * 0.001 * var_5, 0, var_6, 2, var_7 ), 0, 1 );
        var_9 = _func_10A( var_1, var_3, var_8 );
        var_10 = _func_2CA( var_2, var_4, var_8 );
        var_11 = var_8 > 0.5;
        var_0 _id_5D13( var_10, var_9, var_11 );
        waitframe();
    }
}

_id_5C98( var_0, var_1, var_2 )
{
    var_3 = _func_18E( var_0, "targetname" );

    if ( !isdefined( var_3 ) )
        return;

    var_3 endon( "death" );
    var_4 = var_3 _meth_81DE();
    var_3._id_36D5 = var_2;
    var_5 = 0;

    while ( var_5 < var_1 )
    {
        var_6 = var_4 + ( var_2 - var_4 ) * ( var_5 / var_1 );
        var_5 = var_5 + 0.05;
        var_3 _meth_81DF( var_6 );
        waitframe();
    }

    var_3 _meth_81DF( var_2 );
}

_id_5C99( var_0, var_1, var_2 )
{
    var_3 = getentarray( var_0, "targetname" );

    foreach ( var_5 in var_3 )
    {
        var_6 = var_5 _meth_81DE();
        var_5._id_36D5 = var_2;
        var_7 = 0;

        while ( var_7 < var_1 )
        {
            var_8 = var_6 + ( var_2 - var_6 ) * ( var_7 / var_1 );
            var_7 = var_7 + 0.05;
            var_5 _meth_81DF( var_8 );
            waitframe();
        }

        var_5 _meth_81DF( var_2 );
    }
}

_id_5C9A( var_0, var_1, var_2 )
{
    var_3 = _func_18E( var_0, "targetname" );
    var_4 = var_3 _meth_804D();
    var_3._id_36E2 = var_2;
    var_5 = 0;

    while ( var_5 < var_1 )
    {
        var_6 = var_4 + ( var_2 - var_4 ) * ( var_5 / var_1 );
        var_5 = var_5 + 0.05;
        var_3 _meth_804E( var_6 );
        waitframe();
    }

    var_3 _meth_804E( var_2 );
}

_id_8591( var_0, var_1 )
{
    var_2 = _func_18E( var_0, "targetname" );
    var_2 _meth_81DF( var_1 );
}

_id_5C97( var_0, var_1, var_2 )
{
    var_3 = _func_18E( var_0, "targetname" );
    var_4 = var_3 _meth_804B();
    var_3._id_36B2 = var_2;
    var_5 = 0;

    while ( var_5 < var_1 )
    {
        var_6 = var_4 + ( var_2 - var_4 ) * ( var_5 / var_1 );
        var_5 = var_5 + 0.05;
        var_3 _meth_804C( var_6 );
        waitframe();
    }

    var_3 _meth_804C( var_2 );
}

_id_8590( var_0, var_1 )
{
    var_2 = _func_18E( var_0, "targetname" );
    var_2 _meth_804C( var_1 );
}

_id_5D27()
{
    _id_27B3( "red", 0.1, 0.1, 10000, ( 1, 0.2, 0.2 ), 2 );
    _id_27B3( "red2", 0.1, 0.1, 68200000, ( 1, 0.2, 0.2 ), 2 );
    _id_27B3( "yellow", 0.1, 0.1, 68200000, ( 1, 0.7, 0.2 ), 2 );
    _id_27B3( "white", 0.1, 0.1, 68200000, ( 1, 1, 1 ), 2 );
    _id_27B3( "turbine_pulse", 0.1, 0.1, 10000, ( 0.9, 0.9, 1 ), 2 );
}

_id_27B3( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( !isdefined( level._id_0672._id_77B2 ) )
        level._id_0672._id_77B2 = [];

    var_6 = spawnstruct();
    var_6._id_9C69 = var_1;
    var_6._id_9C68 = var_2;
    var_6.intensity = var_3;
    var_6._id_24F3 = var_4;
    var_6._id_686A = var_5;
    level._id_0672._id_77B2[var_0] = var_6;
}

_id_42D3( var_0 )
{
    if ( isdefined( level._id_0672._id_77B2 ) && isdefined( level._id_0672._id_77B2[var_0] ) )
        return level._id_0672._id_77B2[var_0];

    return undefined;
}

_id_7186( var_0, var_1, var_2, var_3 )
{
    var_4 = var_0 + var_1 + "_pulse";
    level notify( var_4 );
    level endon( var_4 );
    var_5 = _func_18E( var_1, "targetname" );

    if ( !isdefined( var_5 ) )
        return;

    var_6 = _id_42D3( var_0 );

    if ( !isdefined( var_6 ) )
        return;

    if ( isdefined( var_2 ) )
    {
        if ( var_2 < 0 )
            var_2 = 0;

        var_6.intensity = var_2;
    }

    var_5 _meth_81DF( var_6.intensity );
    var_5 _meth_804C( var_6._id_24F3 );
    var_7 = var_6._id_686A;
    var_8 = var_5 _meth_81DE();
    var_9 = 0.05;
    var_10 = var_8;
    var_11 = var_6._id_9C69;
    var_12 = var_6._id_9C68;
    var_13 = ( var_8 - var_9 ) / ( var_11 / 0.05 );
    var_14 = ( var_8 - var_9 ) / ( var_12 / 0.05 );
    var_15 = var_6._id_686A;

    for (;;)
    {
        var_16 = 1;
        var_17 = 0;

        while ( var_17 < var_12 )
        {
            var_10 = var_10 - var_14;
            var_10 = clamp( var_10, 0, 1000000000 );
            var_5 _meth_81DF( var_10 );
            var_17 = var_17 + 0.05;
            waitframe();
        }

        if ( isdefined( var_3 ) )
            _id_0321::_id_93C7( var_3 );

        wait 0.8;
        var_17 = 0;

        while ( var_17 < var_11 )
        {
            var_10 = var_10 + var_13;
            var_10 = clamp( var_10, 0, 1000000000 );
            var_5 _meth_81DF( var_10 );
            var_17 = var_17 + 0.05;
            waitframe();
        }

        if ( isdefined( var_3 ) )
            common_scripts\_exploder::exploder( var_3 );

        wait 0.1;

        while ( var_16 < var_15 )
        {
            var_17 = 0;

            while ( var_17 < var_12 )
            {
                var_10 = var_10 - var_14;
                var_10 = clamp( var_10, 0, 300000 );
                var_5 _meth_81DF( var_10 );
                var_17 = var_17 + 0.05;
                waitframe();
            }

            wait 0.1;
            var_17 = 0;

            while ( var_17 < var_11 )
            {
                var_10 = var_10 + var_13;
                var_10 = clamp( var_10, 0, 300000 );
                var_5 _meth_81DF( var_10 );
                var_17 = var_17 + 0.05;
                waitframe();
            }

            wait 0.1;
            var_16 = var_16 + 1;
        }
    }

    return var_5;
}

_id_6284( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11, var_12 )
{
    self endon( "death" );

    if ( isdefined( var_10 ) )
        level endon( var_10 );

    var_13 = getentarray( var_0, "script_noteworthy" );

    if ( !isdefined( var_13 ) )
        return;

    var_14 = [];
    var_15 = [];

    foreach ( var_17 in var_13 )
    {
        if ( var_17.classname == "script_model" )
            var_15[var_15.size] = var_17;

        if ( var_17.classname == "light_spot" || var_17.classname == "light_omni" )
        {
            var_14[var_14.size] = var_17;
            var_18 = var_2;

            if ( var_3 > var_2 )
                var_18 = _func_0A5( var_2, var_3 );

            var_17 _meth_81DF( var_18 );
        }
    }

    var_20 = 0;
    var_21 = undefined;
    var_22 = undefined;
    var_23 = undefined;
    var_24 = undefined;
    var_25 = undefined;
    var_26 = 1;

    if ( _func_0C0( var_11 ) )
    {
        var_21 = var_11["on"];
        var_22 = var_11["off"];
        var_23 = var_11["loop"];
        var_25 = var_11["vol_env"];

        if ( _func_031( var_23 ) )
            var_24 = "model_flicker_preset_" + _id_0363::_id_8D86();
    }

    var_27 = 0;

    if ( isdefined( var_4 ) )
        common_scripts\_exploder::exploder( var_4 );

    while ( var_27 < var_1 || var_1 == 0 )
    {
        var_28 = undefined;

        if ( isdefined( var_12 ) )
            var_29 = var_12;
        else
            var_29 = 0.05;

        var_30 = 0.0;

        if ( isdefined( var_6 ) && isdefined( var_7 ) )
            var_31 = _func_0A5( var_6, var_7 );
        else
            var_31 = _func_0A5( 0.1, 0.8 );

        if ( isdefined( var_8 ) && isdefined( var_9 ) )
            var_32 = _func_0A5( var_8, var_9 );
        else
            var_32 = _func_0A5( 0.1, 0.8 );

        if ( isdefined( var_5 ) )
        {
            foreach ( var_34 in var_14 )
            {
                if ( var_20 )
                {
                    if ( _func_031( var_24 ) )
                        level notify( var_24 );

                    if ( isdefined( var_22 ) )
                        var_34 _id_037C::_id_8DA2( var_22, undefined, undefined, undefined, var_26 );

                    var_20 = 0;
                }
            }

            _id_0321::_id_93C7( var_5 );
        }

        foreach ( var_37 in var_15 )
            var_37 _meth_805C();

        foreach ( var_40 in var_14 )
        {
            var_28 = var_40 _meth_81DE();
            var_40 _meth_81DF( var_29 );
        }

        wait( var_32 );

        if ( isdefined( var_5 ) )
        {
            foreach ( var_34 in var_14 )
            {
                var_18 = var_2;

                if ( var_3 > var_2 )
                    var_18 = _func_0A5( var_2, var_3 );

                var_34 _meth_81DF( var_18 );

                if ( isdefined( var_21 ) && !var_20 )
                {
                    if ( _func_0C0( var_25 ) )
                        var_26 = _id_0363::_id_8D72( var_18, var_25 );

                    if ( isdefined( var_21 ) )
                        var_34 _id_037C::_id_8DA2( var_21, undefined, undefined, undefined, var_26 );

                    if ( isdefined( var_23 ) )
                        var_34 _id_037C::_id_8DA9( var_23, var_24, 0.0, 0.1, var_26 );

                    var_20 = 1;
                }
            }

            common_scripts\_exploder::exploder( var_5 );
        }

        foreach ( var_37 in var_15 )
            var_37 _meth_805B();

        foreach ( var_40 in var_14 )
            var_40 _meth_81DF( var_28 );

        wait( var_31 );

        if ( var_1 != 0 )
            var_27++;
    }
}

_id_5D23()
{
    _id_278F( "default", 1, 1, 4.5, 500, 500, 0.05, 0.5 );
    _id_278F( "viewmodel_blur", 1, 1, 4.5, 500, 500, 0.05, 0.5 );
    _id_278F( "close_none_viewmodel_blur", 1, 50, 4, 1000, 7000, 0.05, 0.5 );
    _id_278F( "river", 1, 104, 4.5, 500, 500, 1.8, 0.5 );
    _id_278F( "medium_none_viewmodel_blur", 1, 500, 10, 1000, 7000, 0.05, 0.5 );
}

_id_278F( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    if ( !isdefined( level._id_0672._id_317C ) )
        level._id_0672._id_317C = [];

    var_8 = [];
    var_8["nearStart"] = var_1;
    var_8["nearEnd"] = var_2;
    var_8["nearBlur"] = var_3;
    var_8["farStart"] = var_4;
    var_8["farEnd"] = var_5;
    var_8["farBlur"] = var_6;
    var_8["bias"] = var_7;
    level._id_0672._id_317C[var_0] = var_8;
}

_id_5D0A( var_0 )
{
    if ( isdefined( level._id_0672._id_317C ) && isdefined( level._id_0672._id_317C[var_0] ) )
        return level._id_0672._id_317C[var_0];
}

_id_178D( var_0, var_1, var_2 )
{
    if ( isdefined( level._id_0672._id_317C ) )
    {
        var_3 = _id_5D0A( var_0 );
        var_4 = _id_5D0A( var_1 );

        if ( isdefined( var_3 ) && isdefined( var_4 ) )
            _id_0298::_id_3169( var_4["nearStart"], var_4["nearEnd"], var_4["nearBlur"], var_4["farStart"], var_4["farEnd"], var_4["farBlur"], var_2, var_4["bias"] );
        else
        {

        }
    }
}

_id_5D24()
{
    _id_2790( "default", 2, 8 );
    _id_2790( "viewmodel_blur", 10, 90 );
    _id_2790( "max", 2, 128 );
}

_id_2790( var_0, var_1, var_2 )
{
    if ( !isdefined( level._id_0672._id_3186 ) )
        level._id_0672._id_3186 = [];

    var_3["start"] = var_1;
    var_3["end"] = var_2;
    level.player._id_A4B0 = var_3["start"];
    level.player._id_A4AF = var_3["end"];
    level._id_0672._id_3186[var_0] = var_3;
}

_id_5D0B( var_0 )
{
    if ( isdefined( level._id_0672._id_3186 ) && isdefined( level._id_0672._id_3186[var_0] ) )
        return level._id_0672._id_3186[var_0];
}

_id_178E( var_0, var_1, var_2 )
{
    if ( isdefined( level._id_0672._id_3186 ) )
    {
        var_3 = _id_5D0B( var_0 );
        var_4 = _id_5D0B( var_1 );

        if ( isdefined( var_3 ) && isdefined( var_4 ) )
            _id_1796( var_3, var_4, var_2 );
        else
        {

        }
    }
}

_id_1796( var_0, var_1, var_2 )
{
    if ( var_2 > 0 )
    {
        var_3 = ( var_1["start"] - var_0["start"] ) * 0.05 / var_2;
        var_4 = ( var_1["end"] - var_0["end"] ) * 0.05 / var_2;
        thread _id_5CA1( var_1, var_3, var_4 );
    }
    else
    {
        level.player._id_A4B0 = var_1["start"];
        level.player._id_A4AF = var_1["end"];
    }
}

_id_5CA1( var_0, var_1, var_2 )
{
    level notify( "lerp_viewmodel_dof" );
    level endon( "lerp_viewmodel_dof" );
    var_3 = 0;
    var_4 = 0;

    while ( !var_3 || !var_4 )
    {
        if ( !var_3 )
        {
            level.player._id_A4B0 = level.player._id_A4B0 + var_1;

            if ( var_1 > 0 && level.player._id_A4B0 > var_0["start"] || var_1 < 0 && level.player._id_A4B0 < var_0["start"] )
            {
                level.player._id_A4B0 = var_0["start"];
                var_3 = 1;
            }
        }

        if ( !var_4 )
        {
            level.player._id_A4AF = level.player._id_A4AF + var_2;

            if ( var_2 > 0 && level.player._id_A4AF > var_0["end"] || var_2 < 0 && level.player._id_A4AF < var_0["end"] )
            {
                level.player._id_A4AF = var_0["end"];
                var_4 = 1;
            }
        }

        level.player _meth_8187( level.player._id_A4B0, level.player._id_A4AF );
        waitframe();
    }
}

_id_5D11()
{
    level._id_0672._id_611B = [];
}

_id_5D09()
{

}

_id_5D1F( var_0, var_1 )
{
    level._id_0672._id_611B[var_0] = var_1;
}

_id_5D10( var_0, var_1, var_2, var_3 )
{
    if ( isdefined( level._id_0672._id_611B[var_0] ) )
    {
        if ( isdefined( var_3 ) )
            thread [[ level._id_0672._id_611B[var_0] ]]( var_1, var_2, var_3 );
        else if ( isdefined( var_2 ) )
            thread [[ level._id_0672._id_611B[var_0] ]]( var_1, var_2 );
        else if ( isdefined( var_1 ) )
            thread [[ level._id_0672._id_611B[var_0] ]]( var_1 );
        else
            thread [[ level._id_0672._id_611B[var_0] ]]();
    }
}

_id_5C87( var_0, var_1, var_2, var_3, var_4 )
{
    for ( var_5 = 0; var_5 <= var_4; var_5 = var_5 + 0.05 )
    {
        var_6 = var_5 / var_4;
        self _meth_8025( _func_2CA( var_0, var_2, var_6 ), _func_2CA( var_1, var_3, var_6 ) );
        waitframe();
    }
}

_id_5D51( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    level notify( "end_lighting_target_dof" );
    level endon( "end_lighting_target_dof" );

    if ( !isdefined( var_3 ) )
        var_3 = 1;

    if ( !isdefined( var_4 ) )
        var_4 = 1;

    level thread _id_5D52();
    waitframe();
    level.player _meth_84B4();
    var_6 = var_2;
    common_scripts\utility::_id_3C7B( "flag_autofocus_on" );

    for (;;)
    {
        if ( isdefined( var_5 ) )
            var_7 = distance( level.player geteye(), var_1 gettagorigin( var_5 ) );
        else
            var_7 = distance( level.player geteye(), var_1.origin );

        var_6 = var_2;

        if ( var_7 < 60 )
            var_6 = var_6 + _func_0AE( 60 - var_7 ) * 0.1;

        level.player _meth_84B7( var_6, var_7, var_3, var_4 );
        wait 0.1;
    }
}

_id_5D52()
{
    level waittill( "end_lighting_target_dof" );
    common_scripts\utility::flag_set( "flag_autofocus_on" );
    level.player _meth_84B5();
}

_id_3AC2()
{
    for ( var_0 = 0; var_0 < 500; var_0++ )
    {
        wait 6;
        _func_18C( "porta_400_1_plusplus" );
        level.player _meth_849A( "clut_film_porta_400_1_plusplus", 0.1 );
        wait 6;
        _func_18C( "porta_160_1_alt_plus" );
        level.player _meth_849A( "clut_film_porta_160_1_alt_plus", 0.1 );
        wait 6;
        _func_18C( "porta_160_1_plusplusplus" );
        level.player _meth_849A( "clut_film_porta_160_1_plusplusplus", 0.1 );
        wait 6;
        _func_18C( "provia_400x_1_plusplus" );
        level.player _meth_849A( "clut_film_provia_400x_1_plusplus", 0.1 );
        wait 6;
        _func_18C( "sensia_100_xp_over" );
        level.player _meth_849A( "clut_film_sensia_100_xp_over", 0.1 );
        wait 6;
        _func_18C( "400h_1_over_plus" );
        level.player _meth_849A( "clut_film_400h_1_over_plus", 0.1 );
        wait 6;
        _func_18C( "porta_800_1_vibrant" );
        level.player _meth_849A( "clut_film_porta_800_1_vibrant", 0.1 );
        wait 6;
        _func_18C( "precisa_100_xp_green" );
        level.player _meth_849A( "clut_film_precisa_100_xp_green", 0.1 );
        wait 6;
        _func_18C( "provia_400x_xp_plus_blue" );
        level.player _meth_849A( "clut_film_provia_400x_xp_plus_blue", 0.1 );
    }
}
