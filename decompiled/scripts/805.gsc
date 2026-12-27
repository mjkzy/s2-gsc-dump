// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_8B99( var_0, var_1, var_2 )
{
    var_3 = level._id_A2CC[var_1.classname];
    var_4 = _id_0324::_id_0E2D( var_1, var_2 );

    if ( isdefined( var_4 ) && isdefined( var_4._id_9C58 ) && !isdefined( var_4._id_45DF ) )
        return 1;
    else
        return 0;
}

_id_6F55( var_0, var_1, var_2, var_3 )
{
    var_1 endon( "death" );
    var_0 endon( "death" );
    var_4 = "";
    var_5 = level._id_A2CC[var_1.classname];
    var_6 = _id_0324::_id_0E2D( var_1, var_2 );
    var_7 = 0;

    while ( isdefined( var_6._id_9C58 ) && var_6._id_9C58.size > 0 )
    {
        [var_4, var_9] = _id_6FB2( var_0, var_1, var_2, var_6, var_3 );

        if ( var_4 == "trans" )
        {
            if ( isdefined( var_6._id_A394 ) )
                var_1 thread [[ var_6._id_A394 ]]();

            var_2 = var_9;
            _id_0324::_id_48F8( var_0, var_1, var_2, 1 );
            var_6 = _id_0324::_id_0E2D( var_1, var_2 );
        }
        else
            break;

        var_7++;

        if ( var_7 > 10 )
            break;
    }

    if ( var_4 == "exit" )
    {

    }
}

_id_408A( var_0, var_1, var_2, var_3 )
{
    var_4 = [];
    var_5 = [];
    var_6 = 0;
    var_7 = [];
    var_5[var_6] = var_2;
    var_7[var_6] = [ var_2 ];
    var_6++;

    for ( var_8 = 0; var_8 < var_6; var_8++ )
    {
        var_9 = var_5[var_8];
        var_10 = level._id_A2CC[var_1.classname][var_9];

        if ( isdefined( var_10._id_45DF ) )
        {
            if ( !_func_0C0( var_10._id_45DF ) )
            {
                if ( var_10._id_45DF.size > 0 )
                    var_4[var_9] = var_7[var_8];
            }
            else
                var_4[var_9] = var_7[var_8];
        }

        if ( isdefined( var_10._id_9C58 ) )
        {
            foreach ( var_13, var_12 in var_10._id_9C58 )
            {
                if ( _id_5635( var_1, var_13 ) )
                    continue;

                if ( !common_scripts\utility::_id_0F79( var_5, var_13 ) )
                {
                    var_5[var_6] = var_13;
                    var_7[var_6] = common_scripts\utility::_id_0F6F( var_7[var_8], var_13 );
                    var_6++;
                }
            }
        }
    }

    return var_4;
}

_id_5635( var_0, var_1 )
{
    if ( level._id_A2CC[var_0.classname][var_1]._id_8C6E == "tag_turret" )
        return 1;

    return 0;
}

_id_6FB2( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = "";
    var_6 = -1;
    var_7 = -1;
    var_8 = "";
    var_9 = -1;
    var_10 = _id_408A( var_0, var_1, var_2, var_3 );
    var_11 = var_0 _id_0324::_id_41B1();
    [var_13, var_14, var_15, var_16, var_17] = _id_A627( var_10, var_11, var_4 );

    if ( !1 )
    {
        if ( var_6 == -1 )
        {
            if ( isdefined( var_3._id_45DF ) )
            {
                foreach ( var_20, var_19 in var_3._id_45DF )
                    var_8 = var_20;
            }
        }
    }

    if ( !isdefined( var_16 ) )
        return [ "", -1 ];
    else if ( var_2 == var_16 )
        return [ "exit", var_16 ];
    else
    {
        var_21 = var_10[var_16][1];
        return [ "trans", var_21 ];
    }
}

_id_A627( var_0, var_1, var_2 )
{
    var_3 = undefined;
    var_4 = undefined;
    var_5 = undefined;
    var_6 = undefined;
    var_7 = undefined;
    var_8 = undefined;
    var_9 = spawnstruct();

    foreach ( var_18, var_11 in var_0 )
    {
        var_12 = level._id_A2CC[self.classname][var_18];
        [var_14, var_15, var_16] = _id_0331::_id_A626( var_12._id_8C6E, var_12._id_560B, var_12._id_7594, var_1, var_12._id_45DF, var_12._id_A32E, var_12._id_9F21, var_2, var_9 );
        var_17 = 0;

        switch ( var_2 )
        {
            case "ANIMATION_FIRSTFRAME_THATS_CLOSEST_TO_TESTPOS":
            case "ANIMATION_LASTFRAME_THATS_CLOSEST_TO_TESTPOS":
                if ( !isdefined( var_6 ) || var_9._id_3047 < var_6 )
                    var_17 = 1;

                break;
            case "ANIMATION_FIRSTFRAME_THATS_FARTHEST_FROM_TESTPOS":
            case "ANIMATION_LASTFRAME_THATS_FARTHEST_FROM_TESTPOS":
                if ( !isdefined( var_6 ) || var_9._id_3047 > var_6 )
                    var_17 = 1;

                break;
        }

        if ( var_17 )
        {
            var_3 = var_14;
            var_4 = var_15;
            var_5 = var_16;
            var_6 = var_9._id_3047;
            var_7 = var_18;
            var_8 = var_9._id_00D4;
        }
    }

    return [ var_3, var_4, var_5, var_7, var_8 ];
}

_id_411E( var_0 )
{
    if ( !isdefined( self._id_A02C ) )
        return;

    var_1 = getarraykeys( self._id_A02C );
    var_2 = [];

    if ( var_1.size == 2 )
    {
        var_2["right"][0] = 0;
        var_2["right"][1] = 180;
        var_2["left"][0] = 180;
        var_2["left"][1] = 360;
    }
    else if ( var_1.size == 3 )
    {
        if ( common_scripts\utility::_id_0F79( var_1, "front" ) )
        {
            var_2["right"][0] = 60;
            var_2["right"][1] = 180;
            var_2["left"][0] = 180;
            var_2["left"][1] = 240;
            var_2["front"][0] = 240;
            var_2["front"][1] = 360;
            var_2["front"][2] = 0;
            var_2["front"][3] = 60;
        }
        else
        {
            var_2["left"][0] = 0;
            var_2["left"][1] = 120;
            var_2["right"][0] = 120;
            var_2["right"][1] = 240;
            var_2["back"][0] = 240;
            var_2["back"][1] = 360;
        }
    }
    else if ( var_1.size == 3 )
    {
        if ( common_scripts\utility::_id_0F79( var_1, "front" ) )
        {
            var_2["right"][0] = 45;
            var_2["right"][1] = 135;
            var_2["left"][0] = 135;
            var_2["left"][1] = 225;
            var_2["back"][0] = 225;
            var_2["back"][1] = 315;
            var_2["front"][0] = 315;
            var_2["front"][1] = 360;
            var_2["front"][2] = 0;
            var_2["front"][3] = 45;
        }
    }

    var_3 = var_0.origin - self.origin;
    var_4 = vectortoangles( var_3 );
    var_5 = self.angles[1] - var_4[1];
    var_6 = _func_0DC( var_5 );

    if ( !isdefined( self._id_A02C ) || self._id_A02C.size <= 1 )
        return undefined;

    foreach ( var_9, var_8 in var_2 )
    {
        if ( var_8[0] < var_6 && var_6 <= var_8[1] )
            return self._id_A02C[var_9];

        if ( var_8.size >= 4 && var_8[2] < var_6 && var_6 <= var_8[3] )
            return self._id_A02C[var_9];
    }
}

_id_430D( var_0, var_1, var_2 )
{
    var_3 = [];

    foreach ( var_5 in var_1._id_7E77 )
    {
        if ( isalive( var_5 ) && var_5 != var_0 && var_5._id_A390 == var_2._id_7594 )
            var_3[var_3.size] = var_5;
    }

    var_7 = undefined;

    if ( var_3.size > 0 )
    {

    }

    return var_3;
}

_id_4331( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( !isdefined( var_2._id_45E0 ) || var_2._id_45E0.size == 0 )
        return [ var_3, var_4, var_5 ];

    var_4 = undefined;
    var_5 = undefined;
    var_6 = _id_430D( var_0, var_1, var_2 );
    var_7 = undefined;

    if ( var_6.size > 0 )
    {
        if ( var_2._id_45E0[0] == "repeat" )
            var_7 = common_scripts\utility::_id_0F7E( var_2._id_45DF, var_3 );
        else
            var_7 = "" + var_2._id_45E0[0];

        var_3 = var_2._id_45DF[var_7];
    }
    else
        var_7 = common_scripts\utility::_id_0F7E( var_2._id_45DF, var_3 );

    if ( isdefined( var_2._id_A32E ) && _func_0C0( var_2._id_A32E ) )
        var_4 = var_2._id_A32E[var_7];

    if ( isdefined( var_2._id_9F21 ) && _func_0C0( var_2._id_9F21 ) )
        var_5 = var_2._id_9F21[var_7];

    return [ var_3, var_4, var_5 ];
}

_id_8B41( var_0, var_1, var_2 )
{
    var_3 = var_2._id_45E2;

    if ( isdefined( var_2._id_45E0 ) )
    {
        var_4 = undefined;

        if ( isdefined( var_3 ) )
        {
            if ( [[ var_3 ]]( var_0, var_1, var_2 ) )
            {
                wait( var_2._id_45E1 );

                if ( [[ var_3 ]]( var_0, var_1, var_2 ) )
                    return 1;
                else
                    return 0;
            }

            return 0;
            return;
        }

        return 1;
        return;
    }
    else
        return 0;
}

_id_216A( var_0, var_1, var_2 )
{
    var_3 = _id_430D( var_0, var_1, var_2 );

    if ( var_3.size <= 1 )
        return 1;
    else
        return 0;
}

_id_216B( var_0, var_1, var_2 )
{
    var_3 = 40;
    var_4 = level.player.origin - var_1.origin;
    var_5 = vectortoangles( var_4 );
    var_6 = var_1.angles[1] - var_5[1];
    var_7 = _func_0DC( var_6 );
    var_8 = 180 - var_3 * 0.5;
    var_9 = 180 + var_3 * 0.5;

    if ( var_7 < var_8 || var_7 > var_9 )
        return 1;
    else
        return 0;
}

_id_8F1C( var_0, var_1 )
{
    var_2 = var_0._id_7E77;
    var_3 = [];

    foreach ( var_5 in var_1["exit"] )
    {
        foreach ( var_7 in var_2 )
        {
            if ( var_7._id_A390 == var_5 )
            {
                var_3[var_3.size] = var_7;
                var_2 = common_scripts\utility::_id_0F93( var_2, var_7 );
                break;
            }
        }
    }

    var_3 = common_scripts\utility::_id_0F73( var_3, var_2 );
    return var_3;
}
