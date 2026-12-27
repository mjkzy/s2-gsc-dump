// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

init()
{
    if ( !isdefined( level._id_80CE ) )
        level._id_80CE = [];

    if ( !isdefined( level._id_80CA ) )
        level._id_80CA = [];

    if ( !isdefined( level._id_80CC ) )
        level._id_80CC = [];

    if ( !isdefined( level._id_80C7 ) )
        level._id_80C7 = [];

    if ( !isdefined( level.scr_sound ) )
        level.scr_sound = [];

    if ( !isdefined( level._id_80D1 ) )
        level._id_80D1 = [];

    if ( !isdefined( level._id_80D4 ) )
        level._id_80D4 = [];

    if ( !isdefined( level._id_80C5 ) )
        level._id_80C5[0][0] = 0;

    if ( !isdefined( level._id_80D1 ) )
        level._id_80D1 = [];

    if ( !isdefined( level._id_80CB ) )
        level._id_80CB = [];

    if ( !isdefined( level._id_80C6 ) )
        level._id_80C6 = [];

    common_scripts\utility::_id_27A6( "moreThanThreeHack", 3 );

    if ( _id_0321::_id_5583() )
        common_scripts\utility::_id_27A6( "trace_part_for_efx", 12 );
    else
        common_scripts\utility::_id_27A6( "trace_part_for_efx" );

    {

    }
}

_id_36DD( var_0, var_1, var_2, var_3 )
{
    self endon( "death" );
    var_4 = [];

    foreach ( var_8, var_6 in var_1 )
    {
        var_7 = var_6["guy"];

        if ( !isdefined( var_7 ) )
            continue;

        if ( isdefined( var_3 ) )
        {
            var_4[var_8] = var_3;
            continue;
        }

        var_4[var_8] = var_7._id_0EC4;
    }

    self waittill( var_0 );

    foreach ( var_8, var_6 in var_1 )
    {
        var_7 = var_6["guy"];

        if ( !isdefined( var_7 ) )
            continue;

        if ( isdefined( var_4[var_8] ) && isdefined( level._id_80C5[var_4[var_8]][var_2] ) && isdefined( var_7._id_069D[var_2] ) )
            _id_0E4C( var_7, var_2 );

        var_7._id_066D = gettime();
    }
}

_id_0E04( var_0, var_1, var_2 )
{
    var_3 = _id_40A5( var_2 );
    var_4 = var_3["origin"];
    var_5 = var_3["angles"];
    common_scripts\utility::_id_0F8A( var_0, ::_id_0E05, var_1, var_4, var_5 );
}

_id_0E0A( var_0, var_1, var_2 )
{
    var_3 = _id_40A5( var_2 );
    var_4 = var_3["origin"];
    var_5 = var_3["angles"];
    thread _id_0E05( var_0, var_1, var_4, var_5, "generic" );
}

_id_0E07( var_0, var_1, var_2 )
{
    var_3 = [];
    var_3[0] = var_0;
    _id_0E6E( var_3, var_1, var_2, 0, "generic" );
}

_id_0E0B( var_0, var_1, var_2 )
{
    var_3 = var_0._id_0016;
    var_0 _id_0321::_id_2F51();
    _id_0E08( var_0, "gravity", var_1, var_2 );

    if ( var_3 )
        var_0 _id_0321::_id_3636();
}

_id_0E11( var_0, var_1, var_2, var_3 )
{
    var_4 = [];
    var_4[0] = var_0;
    _id_0E6E( var_4, var_1, var_2, 0.25, "generic", undefined, var_3 );
}

_id_0E0F( var_0, var_1, var_2 )
{
    var_3 = [];
    var_3[0] = var_0;
    _id_0E36( var_3, var_1, var_2, "generic" );
}

_id_0E10( var_0, var_1, var_2 )
{
    var_3 = [];
    var_3[0] = var_0;
    _id_0E49( var_3, var_1, var_2, "generic", ::_id_7A98, ::_id_7A9C );
}

_id_0E3C( var_0, var_1, var_2 )
{
    _id_0E49( var_0, var_1, var_2, undefined, ::_id_7A99, ::_id_7A9C );
}

_id_0E3D( var_0, var_1, var_2 )
{
    _id_0E49( var_0, var_1, var_2, undefined, ::_id_7A9A, ::_id_7A9C );
}

_id_0E0D( var_0, var_1, var_2, var_3 )
{
    var_4 = [];
    var_4["guy"] = var_0;
    var_4["entity"] = self;
    var_4["tag"] = var_3;
    var_5[0] = var_4;
    _id_0E20( var_5, var_1, var_2, "generic" );
}

_id_0DF2( var_0, var_1, var_2, var_3 )
{
    var_4 = _id_40A5( var_3 );
    var_5 = var_4["origin"];
    var_6 = var_4["angles"];
    var_7 = undefined;

    foreach ( var_9 in var_0 )
    {
        var_7 = var_9;
        thread _id_0DF5( var_9, var_1, var_2, var_5, var_6, var_9._id_0EC4, 0 );
    }

    var_7 _id_A67E( var_2 );
    self notify( var_2 );
}

_id_0DF3( var_0, var_1, var_2, var_3 )
{
    var_4 = _id_40A5( var_3 );
    var_5 = var_4["origin"];
    var_6 = var_4["angles"];

    foreach ( var_8 in var_0 )
        thread _id_0DF5( var_8, var_1, var_2, var_5, var_6, var_8._id_0EC4, 1 );

    var_0[0] _id_A67E( var_2 );
    self notify( var_2 );
}

_id_A67E( var_0 )
{
    self endon( "finished_custom_animmode" + var_0 );
    self waittill( "death" );
}

_id_0E08( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_6 = _id_40A5( var_3 );
    var_7 = var_6["origin"];
    var_8 = var_6["angles"];
    thread _id_0DF5( var_0, var_1, var_2, var_7, var_8, "generic", 0, var_4, var_5 );
    var_0 _id_A67E( var_2 );
    self notify( var_2 );
}

_id_0E09( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_6 = _id_40A5( var_3 );
    var_7 = var_6["origin"];
    var_8 = var_6["angles"];
    thread _id_0DF5( var_0, var_1, var_2, var_7, var_8, "generic", 1, var_4, var_5 );
    var_0 _id_A67E( var_2 );
    self notify( var_2 );
}

_id_0DF6( var_0, var_1, var_2, var_3 )
{
    var_4 = [];
    var_4[0] = var_0;
    _id_0DF2( var_4, var_1, var_2, var_3 );
}

_id_0DF4( var_0, var_1, var_2, var_3 )
{
    var_4 = [];
    var_4[0] = var_0;
    _id_0DF3( var_4, var_1, var_2, var_3 );
}

_id_0E06( var_0, var_1, var_2, var_3 )
{
    var_4 = _id_40A5( var_2 );
    var_5 = var_4["origin"];
    var_6 = var_4["angles"];
    thread _id_0E05( var_0, var_1, var_5, var_6, var_3 );
}

_id_0E1C( var_0, var_1, var_2, var_3 )
{
    var_4 = _id_40A5( var_2 );
    var_5 = var_4["origin"];
    var_6 = var_4["angles"];
    thread _id_0E05( var_0, var_1, var_5, var_6, var_3, 1 );
}

_id_10C1( var_0, var_1 )
{
    if ( !isdefined( var_1 ) )
        var_1 = self._id_0EC4;

    var_2 = 0;

    if ( isdefined( level._id_80C5[var_1] ) )
    {
        var_2 = 1;

        if ( isdefined( level._id_80C5[var_1][var_0] ) )
            return;
    }

    var_3 = 0;

    if ( isdefined( level.scr_sound[var_1] ) )
    {
        var_3 = 1;

        if ( isdefined( level.scr_sound[var_1][var_0] ) )
            return;
    }

    if ( var_2 || var_3 )
    {
        if ( var_2 )
        {
            var_4 = getarraykeys( level._id_80C5[var_1] );

            foreach ( var_6 in var_4 )
            {

            }
        }

        if ( var_3 )
        {
            var_4 = getarraykeys( level.scr_sound[var_1] );

            foreach ( var_6 in var_4 )
            {

            }
        }

        return;
    }

    var_10 = getarraykeys( level._id_80C5 );
    var_10 = common_scripts\utility::_id_0F73( var_10, getarraykeys( level.scr_sound ) );

    foreach ( var_12 in var_10 )
    {

    }
}

_id_0E05( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( !isdefined( var_5 ) )
        var_5 = 0;

    var_0._id_3C52 = gettime();

    if ( isdefined( var_4 ) )
        var_6 = var_4;
    else
        var_6 = var_0._id_0EC4;

    var_0 _id_8593( var_1, var_2, var_3, var_6, undefined, var_5 );

    if ( _func_0C1( var_0 ) )
    {
        var_0._id_0626 = var_1;
        var_0._id_0627 = var_5;
        var_0._id_05A1 = var_6;
        var_0 _meth_8195( animscripts\shg_asm\soldier\first_frame::main, animscripts\shg_asm\soldier\first_frame::_id_0085, "anim_first_frame" );
    }
    else
    {
        var_0 _meth_813C();

        if ( _func_0C0( level._id_80C5[var_6][var_1] ) )
        {
            var_7 = 0;
            var_0 _meth_8140( level._id_80C5[var_6][var_1][var_7], 1, 0, 0 );
            var_0 _meth_83CC( level._id_80C5[var_6][var_1][var_7], 0 );
        }
        else
        {
            var_0 _meth_813E( level._id_80C5[var_6][var_1], 1, 0, 0 );
            var_0 _meth_8111( level._id_80C5[var_6][var_1], var_5 );
        }
    }
}

_id_0DF5( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 )
{
    if ( _func_0C1( var_0 ) && var_0 _id_0321::_id_3201() )
        return;

    var_9 = undefined;

    if ( isdefined( var_5 ) )
        var_9 = var_5;
    else
        var_9 = var_0._id_0EC4;

    if ( !isdefined( var_8 ) || !var_8 )
        var_0 _id_8593( var_2, var_3, var_4, var_5, var_6 );

    var_0._id_05A0 = var_1;
    var_0._id_05F4 = var_2;
    var_0._id_072A = self;
    var_0._id_059D = var_2;
    var_0._id_05A1 = var_9;
    var_0._id_05F5 = var_6;
    var_0._id_05F6 = var_7;
    var_0 _meth_8195( animscripts\animmode::main );
}

_id_0E1F( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = [];

    foreach ( var_7 in var_0 )
    {
        var_8 = [];
        var_8["guy"] = var_7;
        var_8["entity"] = self;
        var_8["tag"] = var_3;
        var_8["origin_offset"] = var_4;
        var_5[var_5.size] = var_8;
    }

    _id_0E20( var_5, var_1, var_2 );
}

_id_0E21( var_0, var_1, var_2 )
{
    var_3 = [];
    var_3[0] = var_0;
    _id_0E20( var_3, var_1, var_2 );
}

_id_0E20( var_0, var_1, var_2, var_3 )
{
    if ( !isdefined( var_0 ) )
        return;

    var_0 = common_scripts\utility::_id_0FA0( var_0 );

    if ( var_0.size <= 0 )
        return;

    foreach ( var_5 in var_0 )
    {
        var_6 = var_5["guy"];

        if ( !isdefined( var_6 ) )
            continue;

        if ( !isdefined( var_6._id_059B ) )
            var_6._id_059B = 0;

        if ( !isdefined( var_6._id_069D ) )
            var_6._id_069D = [];

        if ( !isdefined( var_6._id_069E ) )
            var_6._id_069E = [];

        var_6._id_059C = var_1;
        var_6 endon( "death" );
    }

    var_8 = var_0[0]["guy"];

    if ( !isdefined( var_2 ) )
        var_2 = "stop_loop";

    thread _id_36DD( var_2, var_0, var_1, var_3 );
    self endon( var_2 );
    var_9 = "looping anim";
    var_10 = undefined;

    if ( isdefined( var_3 ) )
        var_10 = var_3;
    else
        var_10 = var_8._id_0EC4;

    if ( !_id_10C2( var_1, var_10 ) )
        return;

    foreach ( var_5 in var_0 )
    {
        var_6 = var_5["guy"];

        if ( isdefined( var_6 ) && isdefined( var_10 ) )
            _id_0DE4( var_6, var_1, level._id_80C5[var_10][var_1][0] );
    }

    var_13 = 0;
    var_14 = 0;

    for (;;)
    {
        for ( var_13 = _id_0E91( var_10, var_1 ); var_13 == var_14 && var_13 != 0; var_13 = _id_0E91( var_10, var_1 ) )
        {

        }

        var_14 = var_13;
        var_15 = undefined;
        var_16 = 999999;
        var_17 = undefined;
        var_6 = undefined;

        foreach ( var_37, var_5 in var_0 )
        {
            var_19 = var_5["entity"];
            var_6 = var_5["guy"];
            var_20 = var_19 _id_40A5( var_5["tag"] );
            var_21 = var_20["origin"];
            var_22 = var_20["angles"];

            if ( isdefined( var_5["origin_offset"] ) )
            {
                var_23 = var_5["origin_offset"];
                var_24 = anglestoforward( var_22 );
                var_25 = anglestoright( var_22 );
                var_26 = anglestoup( var_22 );
                var_21 = var_21 + var_24 * var_23[0];
                var_21 = var_21 + var_25 * var_23[1];
                var_21 = var_21 + var_26 * var_23[2];
            }

            if ( isdefined( var_6._id_7C8A ) )
            {
                var_6._id_7C8A = undefined;
                var_0[var_37] = undefined;
                continue;
            }

            var_27 = 0;
            var_28 = 0;
            var_29 = 0;
            var_30 = 0;
            var_31 = undefined;
            var_32 = undefined;
            var_33 = undefined;

            if ( isdefined( var_3 ) )
                var_33 = var_3;
            else
                var_33 = var_6._id_0EC4;

            if ( isdefined( level._id_80CA[var_33] ) && isdefined( level._id_80CA[var_33][var_1] ) && isdefined( level._id_80CA[var_33][var_1][var_13] ) )
            {
                var_27 = 1;
                var_31 = level._id_80CA[var_33][var_1][var_13];
            }

            if ( isdefined( level.scr_sound[var_33] ) && isdefined( level.scr_sound[var_33][var_1] ) && isdefined( level.scr_sound[var_33][var_1][var_13] ) )
            {
                var_28 = 1;
                var_32 = level.scr_sound[var_33][var_1][var_13];
            }

            if ( isdefined( level._id_80C7[var_33] ) && isdefined( level._id_80C7[var_33][var_13 + var_1] ) )
                var_6 playsound( level._id_80C7[var_33][var_13 + var_1] );

            if ( isdefined( level._id_80C5[var_33] ) && isdefined( level._id_80C5[var_33][var_1] ) && ( !_func_0C1( var_6 ) || !var_6 _id_0321::_id_3201() ) )
                var_29 = 1;

            if ( var_29 )
            {
                if ( isdefined( level._id_80C6[var_33] ) )
                {
                    if ( isdefined( level._id_80C6[var_33][var_1] ) )
                        var_34 = level._id_80C6[var_33][var_1];
                    else if ( isdefined( level._id_80C6[var_33][0] ) )
                        var_34 = level._id_80C6[var_33][0];
                    else
                        var_34 = "animScripted";
                }
                else
                    var_34 = "animScripted";

                if ( isdefined( level._id_80CB[var_33] ) && isdefined( level._id_80CB[var_33][var_1] ) )
                    var_35 = level._id_80CB[var_33][var_1];
                else
                    var_35 = 0.2;

                if ( var_34 == "animScripted" )
                    var_6 _id_5B14( var_1, var_33 );

                var_6 _id_21FD( var_34, var_9, var_21, var_22, level._id_80C5[var_33][var_1][var_13], undefined, undefined, var_35, undefined, undefined );
                var_36 = _func_065( level._id_80C5[var_33][var_1][var_13] );

                if ( var_36 < var_16 )
                {
                    var_16 = var_36;
                    var_15 = var_37;
                }

                thread _id_9251( var_6, var_9, var_1, var_33, level._id_80C5[var_33][var_1][var_13] );
                thread _id_0ED9( var_6, var_9, var_1, var_33 );
            }

            if ( var_27 || var_28 )
            {
                if ( _func_0C1( var_6 ) )
                {
                    if ( var_29 )
                        var_6 animscripts\face::_id_807B( var_31, var_32, 1.0 );
                    else
                        var_6 animscripts\face::_id_807B( var_31, var_32, 1.0, var_9 );
                }
                else
                    var_6 _id_0321::_id_71AB( var_32 );

                var_17 = var_37;
            }
        }

        if ( !isdefined( var_6 ) )
            break;

        if ( isdefined( var_15 ) )
        {
            var_0[var_15]["guy"] waittillmatch( var_9, "end" );
            waittillframeend;
            continue;
        }

        if ( isdefined( var_17 ) )
        {
            var_0[var_17]["guy"] waittill( var_9 );
            continue;
        }

        return;
    }
}

_id_21FD( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 )
{
    if ( !isdefined( var_8 ) )
        var_8 = 1;

    if ( !isdefined( var_9 ) )
        var_9 = 1;

    switch ( var_0 )
    {
        case "animScripted":
            self _meth_8139( var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_9 );
            break;
        case "setAnim":
            self _meth_8146( var_4, var_8, var_7, var_9 );
            break;
        case "setAnimLimited":
            self _meth_8147( var_4, var_8, var_7, var_9 );
            break;
        case "setAnimLimitedRestart":
            self _meth_8149( var_4, var_8, var_7, var_9 );
            break;
        case "setAnimRestart":
            self _meth_8148( var_4, var_8, var_7, var_9 );
            break;
        case "setAnimKnob":
            self _meth_813E( var_4, var_8, var_7, var_9 );
            break;
        case "setAnimKnobLimited":
            self _meth_813F( var_4, var_8, var_7, var_9 );
            break;
        case "setAnimKnobLimitedRestart":
            self _meth_8141( var_4, var_8, var_7, var_9 );
            break;
        case "setAnimKnobRestart":
            self _meth_8140( var_4, var_8, var_7, var_9 );
            break;
        case "setFlaggedAnim":
            self _meth_810B( var_1, var_4, var_8, var_7, var_9 );
            break;
        case "setFlaggedAnimLimited":
            self _meth_810C( var_1, var_4, var_8, var_7, var_9 );
            break;
        case "setFlaggedAnimLimitedRestart":
            self _meth_810E( var_1, var_4, var_8, var_7, var_9 );
            break;
        case "setFlaggedAnimRestart":
            self _meth_810D( var_1, var_4, var_8, var_7, var_9 );
            break;
        case "setFlaggedAnimKnob":
            self _meth_814D( var_1, var_4, var_8, var_7, var_9 );
            break;
        case "setFlaggedAnimKnobLimited":
            self _meth_814E( var_1, var_4, var_8, var_7, var_9 );
            break;
        case "setFlaggedAnimKnobLimitedRestart":
            self _meth_8108( var_1, var_4, var_8, var_7, var_9 );
            break;
        case "setFlaggedAnimKnobRestart":
            self _meth_8107( var_1, var_4, var_8, var_7, var_9 );
            break;
        default:
            break;
    }
}

_id_9251( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_0 notify( "stop_sequencing_notetracks" );
    thread _id_678E( var_0, var_1, self, var_2, var_3, var_4, var_5 );
}

_id_0E72( var_0, var_1 )
{

}

_id_0E71( var_0, var_1 )
{
    foreach ( var_3 in var_0 )
        var_3 thread _id_0E72( self, var_1 );
}

_id_0E6E( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    if ( !isdefined( var_3 ) )
        var_3 = -1;

    _id_0E73( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 );
}

_id_0E77( var_0, var_1, var_2, var_3, var_4 )
{
    _id_0E73( var_0, var_1, var_2, 0.25, var_3, undefined, var_4 );
}

_id_0E73( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    if ( !isdefined( var_7 ) )
        var_7 = 1;

    var_8 = self;

    if ( !isdefined( var_6 ) )
        var_6 = 1.0;

    foreach ( var_10 in var_0 )
    {
        if ( !isdefined( var_10 ) )
            continue;

        if ( !isdefined( var_10._id_059B ) )
            var_10._id_059B = 0;

        if ( !isdefined( var_10._id_069D ) )
            var_10._id_069D = [];

        if ( !isdefined( var_10._id_069E ) )
            var_10._id_069E = [];

        var_10._id_059C = var_1;
    }

    var_12 = _id_40A5( var_2 );
    var_13 = var_12["origin"];
    var_14 = var_12["angles"];

    if ( !isdefined( var_5 ) )
        var_5 = 0;

    var_15 = undefined;
    var_16 = 999999;

    if ( var_5 )
        var_16 = 0;

    var_17 = undefined;
    var_18 = undefined;
    var_19 = undefined;
    var_20 = "single anim";
    var_21 = -1;

    if ( !var_7 )
    {
        var_22 = undefined;

        if ( isdefined( var_4 ) )
            var_22 = var_4;
        else
            var_22 = var_0[0]._id_0EC4;

        var_21 = _id_0E91( var_22, var_1 );
    }

    var_22 = [];

    foreach ( var_36, var_10 in var_0 )
    {
        var_24 = 0;
        var_25 = 0;
        var_26 = 0;
        var_27 = 0;
        var_28 = undefined;
        var_29 = undefined;
        var_30 = undefined;

        if ( isdefined( var_4 ) )
            var_30 = var_4;
        else
            var_30 = var_10._id_0EC4;

        var_22[var_36] = var_30;

        if ( isdefined( level._id_80CA[var_30] ) && isdefined( level._id_80CA[var_30][var_1] ) )
        {
            var_24 = 1;
            var_29 = level._id_80CA[var_30][var_1];
            var_19 = var_29;
        }

        if ( isdefined( level.scr_sound[var_30] ) && isdefined( level.scr_sound[var_30][var_1] ) )
        {
            var_25 = 1;
            var_28 = level.scr_sound[var_30][var_1];
        }

        if ( isdefined( level._id_80C5[var_30] ) && isdefined( level._id_80C5[var_30][var_1] ) && ( !_func_0C1( var_10 ) || !var_10 _id_0321::_id_3201() ) )
            var_26 = 1;

        if ( isdefined( level._id_80C7[var_30] ) && isdefined( level._id_80C7[var_30][var_1] ) )
            var_10 playsound( level._id_80C7[var_30][var_1] );

        if ( var_26 )
        {
            if ( isdefined( level._id_80C6[var_30] ) )
            {
                if ( isdefined( level._id_80C6[var_30][var_1] ) )
                    var_31 = level._id_80C6[var_30][var_1];
                else if ( isdefined( level._id_80C6[var_30][0] ) )
                    var_31 = level._id_80C6[var_30][0];
                else
                    var_31 = "animScripted";
            }
            else
                var_31 = "animScripted";

            if ( isdefined( level._id_80CB[var_30] ) && isdefined( level._id_80CB[var_30][var_1] ) )
                var_32 = level._id_80CB[var_30][var_1];
            else
                var_32 = 0.2;

            if ( !var_7 )
                var_33 = level._id_80C5[var_30][var_1][var_21];
            else if ( _func_0C0( level._id_80C5[var_30][var_1] ) )
            {
                var_21 = _id_0E91( var_30, var_1 );
                var_33 = level._id_80C5[var_30][var_1][var_21];
            }
            else
                var_33 = level._id_80C5[var_30][var_1];

            _id_0DE4( var_10, var_1, var_33 );

            if ( var_31 == "animScripted" )
                var_10 _id_5B14( var_1, var_30 );

            if ( isplayer( var_10 ) )
            {
                var_34 = level._id_80C5[var_30]["root"];
                var_10 _meth_8146( var_34, 0, var_32, var_6 );
                var_10 _meth_810B( var_20, var_33, 1, var_32, var_6 );
            }
            else
                var_10 _id_21FD( var_31, var_20, var_13, var_14, var_33, undefined, undefined, var_32, undefined, var_6 );

            var_35 = _func_065( var_33 );

            if ( _func_066( var_33, "finish" ) )
                var_35 = var_35 * _func_067( var_33, "finish" )[0];

            if ( var_35 < var_16 && !var_5 || var_35 > var_16 && var_5 )
            {
                var_16 = var_35;
                var_15 = var_36;
            }

            thread _id_9251( var_10, var_20, var_1, var_30, var_33 );
            thread _id_0ED9( var_10, var_20, var_1, var_30 );
        }

        if ( var_24 || var_25 )
        {
            if ( var_24 )
            {
                if ( var_25 )
                    var_10 thread _id_2CD6( var_1, var_24, var_28, level._id_80CA[var_30][var_1] );

                thread _id_0E01( var_10, var_1, level._id_80CA[var_30][var_1] );
                var_18 = var_36;
            }
            else if ( _func_0C1( var_10 ) )
            {
                if ( var_26 )
                    var_10 animscripts\face::_id_807B( var_29, var_28, 1.0 );
                else
                {
                    if ( !isdefined( var_10._id_2F84 ) || !var_10._id_2F84 )
                        var_29 = "auto";

                    var_10 animscripts\face::_id_807B( var_29, var_28, 1.0, "single dialogue" );
                }
            }
            else if ( isdefined( var_10._id_8173 ) )
            {
                if ( !isdefined( var_10._id_2F84 ) || !var_10._id_2F84 )
                    var_29 = "auto";

                var_10 animscripts\face::_id_807B( var_29, var_28, 1.0, "single dialogue" );
            }
            else
            {
                var_10 thread _id_0363::_id_8D51( var_10, 0, var_28, "single dialogue" );

                if ( var_10 _meth_8525() )
                    var_10 thread _id_0E03( "single dialogue" );
            }

            var_17 = var_36;
        }
    }

    if ( isdefined( var_15 ) )
    {
        var_37 = spawnstruct();
        var_37 thread _id_0DF7( var_0[var_15], var_1 );
        var_37 thread _id_0DE9( var_0[var_15], var_1, var_16, var_3 );
        var_37 waittill( var_1 );
    }
    else if ( isdefined( var_18 ) )
    {
        var_37 = spawnstruct();
        var_37 thread _id_0DF7( var_0[var_18], var_1 );
        var_37 thread _id_0E02( var_0[var_18], var_1, var_19 );
        var_37 waittill( var_1 );
    }
    else if ( isdefined( var_17 ) )
    {
        var_37 = spawnstruct();
        var_37 thread _id_0DF7( var_0[var_17], var_1 );
        var_37 thread _id_0DF8( var_0[var_17], var_1 );
        var_37 waittill( var_1 );
    }

    foreach ( var_36, var_10 in var_0 )
    {
        if ( !isdefined( var_10 ) )
            continue;

        var_39 = var_22[var_36];

        if ( isdefined( var_39 ) && isdefined( level._id_80C5[var_39] ) && isdefined( level._id_80C5[var_39][var_1] ) && isdefined( var_10._id_069D[var_1] ) )
        {
            if ( isplayer( var_10 ) )
            {
                var_34 = level._id_80C5[var_39]["root"];
                var_10 _meth_8146( var_34, 1, 0.2 );
                var_10 _meth_813D( var_10._id_069D[var_1], 0.2 );
            }

            _id_0E4C( var_10, var_1 );
        }

        var_10._id_066D = gettime();
    }

    self notify( var_1 );
}

_id_0DE4( var_0, var_1, var_2 )
{
    if ( !isdefined( var_0._id_069D ) )
        var_0._id_069D = [];

    if ( !isdefined( var_0._id_069E ) )
        var_0._id_069E = [];

    if ( isdefined( var_0._id_069D[var_1] ) )
        var_0._id_069E[var_1]++;
    else
    {
        var_0._id_069D[var_1] = var_2;
        var_0._id_069E[var_1] = 1;
    }

    var_0._id_059B++;
}

_id_0E4C( var_0, var_1 )
{
    var_0._id_069E[var_1]--;

    if ( var_0._id_069E[var_1] == 0 )
    {
        var_0._id_069E[var_1] = undefined;
        var_0._id_069D[var_1] = undefined;
    }

    var_0._id_059B--;
}

_id_0DF1( var_0 )
{
    var_1 = 0;

    foreach ( var_3 in var_0._id_069E )
        var_1 = var_1 + var_3;

    return var_1;
}

_id_0DF7( var_0, var_1 )
{
    self endon( var_1 );
    var_0 waittill( "death" );

    if ( isdefined( var_0._id_0E1B ) && var_0._id_0E1B )
        return;

    self notify( var_1 );
}

_id_0E02( var_0, var_1, var_2 )
{
    self endon( var_1 );
    var_3 = _func_065( var_2 );
    wait( var_3 );
    self notify( var_1 );
}

_id_0DF8( var_0, var_1 )
{
    self endon( var_1 );
    var_0 waittill( "single dialogue" );
    self notify( var_1 );
}

_id_0DE9( var_0, var_1, var_2, var_3 )
{
    self endon( var_1 );
    var_0 endon( "death" );
    var_2 = var_2 - var_3;

    if ( var_3 >= 0 && var_2 > 0 )
    {
        var_0 _id_0321::_id_A743( "single anim", "end", var_2 );

        if ( var_3 > 0 )
            var_0 _meth_813C();
    }
    else
        var_0 waittillmatch( "single anim", "end" );

    self notify( var_1 );
}

_id_0ED9( var_0, var_1, var_2, var_3 )
{
    if ( isdefined( var_0._id_3244 ) && var_0._id_3244 )
        return;

    var_0 endon( "stop_sequencing_notetracks" );
    var_0 endon( "death" );
    var_0 animscripts\shared::_id_3222( var_1, undefined, undefined, 1 );
}

_id_0900( var_0 )
{
    for ( var_1 = 0; var_1 < level._id_0EE0; var_1++ )
    {
        if ( isdefined( self._id_0EE5[var_1] ) )
            continue;

        self._id_0EE5[var_1] = var_0;
        return;
    }

    var_2 = getarraykeys( self._id_0EE5 );
    var_3 = var_2[0];
    var_4 = self._id_0EE5[var_3]._id_36AD;

    for ( var_1 = 1; var_1 < var_2.size; var_1++ )
    {
        var_5 = var_2[var_1];

        if ( self._id_0EE5[var_5]._id_36AD < var_4 )
        {
            var_4 = self._id_0EE5[var_5]._id_36AD;
            var_3 = var_5;
        }
    }

    self._id_0EE5[var_3] = var_0;
}

_id_0EDE( var_0, var_1 )
{
    var_1 = _func_117( var_1 );
    var_2 = getarraykeys( self._id_0EE5 );

    for ( var_3 = 0; var_3 < var_2.size; var_3++ )
    {
        var_4 = var_2[var_3];

        if ( self._id_0EE5[var_4]._id_0EB3 != var_0 )
            continue;

        if ( self._id_0EE5[var_4]._id_6765 != var_1 )
            continue;

        self._id_0EE5[var_4]._id_36AD = gettime() + 60000;
        return 1;
    }

    return 0;
}

_id_0EE4( var_0, var_1, var_2 )
{
    var_1 = _func_117( var_1 );
    _id_0971();

    if ( var_1 == "end" )
        return;

    if ( _id_0EDE( var_0, var_1 ) )
        return;

    var_3 = spawnstruct();
    var_3._id_0EB3 = var_0;
    var_3._id_6765 = var_1;
    var_3._id_0EC4 = var_2;
    var_3._id_36AD = gettime() + 60000;
    _id_0900( var_3 );
}

_id_0EE1( var_0, var_1 )
{
    _id_0971();
    var_2 = spawnstruct();
    var_2._id_0EB3 = var_0;
    var_2._id_6765 = "#" + var_0;
    var_2._id_0EC4 = var_1;
    var_2._id_36AD = gettime() + 60000;

    if ( _id_0EDE( var_0, var_2._id_6765 ) )
        return;

    _id_0900( var_2 );
}

_id_0EE2( var_0, var_1, var_2 )
{
    _id_0971();
    var_0 = var_1 + var_0;
    var_3 = spawnstruct();
    var_3._id_0EB3 = var_0;
    var_3._id_6765 = "#" + var_0;
    var_3._id_0EC4 = var_2;
    var_3._id_36AD = gettime() + 60000;

    if ( _id_0EDE( var_0, var_3._id_6765 ) )
        return;

    _id_0900( var_3 );
}

_id_678E( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    var_0 endon( "stop_sequencing_notetracks" );

    if ( !isdefined( var_6 ) || !var_6 )
        var_0 endon( "death" );

    if ( isdefined( var_2 ) )
        var_7 = var_2;
    else
        var_7 = self;

    var_8 = undefined;

    if ( isdefined( var_4 ) )
        var_8 = var_4;
    else
        var_8 = var_0._id_0EC4;

    var_9 = spawnstruct();
    var_9._id_2E72 = [];
    var_10 = [];

    if ( isdefined( var_8 ) && isdefined( level._id_80CE[var_8] ) )
    {
        if ( isdefined( var_3 ) && isdefined( level._id_80CE[var_8][var_3] ) )
            var_10[var_3] = level._id_80CE[var_8][var_3];

        if ( isdefined( level._id_80CE[var_8]["any"] ) )
            var_10["any"] = level._id_80CE[var_8]["any"];
    }

    foreach ( var_19, var_12 in var_10 )
    {
        foreach ( var_14 in level._id_80CE[var_8][var_19] )
        {
            foreach ( var_16 in var_14 )
            {
                if ( isdefined( var_16["dialog"] ) )
                    var_9._id_2E72[var_16["dialog"]] = 1;
            }
        }
    }

    var_23 = 0;
    var_24 = 0;

    for (;;)
    {
        var_9._id_2EDB = 0;
        var_21 = undefined;

        if ( !var_23 && isdefined( var_8 ) && isdefined( var_3 ) )
        {
            var_23 = 1;
            var_25 = undefined;
            var_24 = isdefined( level._id_80CE[var_8] ) && isdefined( level._id_80CE[var_8][var_3] ) && isdefined( level._id_80CE[var_8][var_3]["start"] );

            if ( !var_24 )
                continue;

            var_21 = "start";
        }
        else
            var_0 waittill( var_1, var_21 );

        if ( isdefined( var_6 ) && !var_6 && !isdefined( var_0 ) )
            return;

        if ( var_21 == "end" )
            return;

        foreach ( var_19, var_12 in var_10 )
        {
            if ( isdefined( level._id_80CE[var_8][var_19][var_21] ) )
            {
                foreach ( var_16 in level._id_80CE[var_8][var_19][var_21] )
                    _id_0E16( var_16, var_0, var_9, var_7 );
            }
        }

        var_29 = getsubstr( var_21, 0, 3 );

        if ( _id_0363::_id_8D52( var_29, var_21, var_0, var_8, var_3, var_7, 1 ) )
            continue;

        if ( var_29 == "sd_" )
        {
            var_30 = getsubstr( var_21, 3 );
            var_0 thread _id_0321::_id_8CD0( var_30 );
            continue;
        }

        if ( var_29 == "fx_" )
        {
            var_31 = strtok( _func_117( getsubstr( var_21, 3 ) ), ",() ;" );

            if ( var_31.size == 2 )
            {
                if ( var_31[0] == "exploder" )
                {
                    common_scripts\_exploder::exploder( var_31[1] );
                    continue;
                }
                else if ( var_31[0] == "stop_exploder" )
                {
                    _id_0321::_id_93C7( var_31[1] );
                    continue;
                }
                else
                {
                    _func_147( level._effect[var_31[0]], var_0, var_31[1] );
                    continue;
                }
            }
            else if ( var_31.size == 3 )
            {
                if ( var_31[0] == "playfxontag" )
                {
                    _func_147( level._effect[var_31[1]], var_0, var_31[2] );
                    continue;
                }
                else if ( var_31[0] == "stopfxontag" )
                {
                    _func_148( level._effect[var_31[1]], var_0, var_31[2] );
                    continue;
                }
                else if ( var_31[0] == "killfxontag" )
                {
                    _func_149( level._effect[var_31[1]], var_0, var_31[2] );
                    continue;
                }
            }
            else if ( var_31.size == 11 )
            {
                var_32 = ( _func_0AD( var_31[2] ), _func_0AD( var_31[3] ), _func_0AD( var_31[4] ) );
                var_33 = ( _func_0AD( var_31[5] ), _func_0AD( var_31[6] ), _func_0AD( var_31[7] ) );
                var_34 = ( _func_0AD( var_31[8] ), _func_0AD( var_31[9] ), _func_0AD( var_31[10] ) );
                playfx( level._effect[var_31[1]], var_32, var_33, var_34 );
            }
        }

        var_29 = getsubstr( var_21, 0, 4 );

        if ( var_29 == "psr_" )
        {
            var_30 = getsubstr( var_21, 4 );
            _id_0321::_id_78B4( var_30 );
            continue;
        }

        switch ( var_21 )
        {
            case "ignoreall true":
                self._id_00CA = 1;
                break;
            case "ignoreall false":
                self._id_00CA = 0;
                break;
            case "ignoreme true":
                self._id_00CE = 1;
                break;
            case "ignoreme false":
                self._id_00CE = 0;
                break;
            case "allowdeath true":
                self._id_0013 = 1;
                break;
            case "allowdeath false":
                self._id_0013 = 0;
                break;
            case "autoface_off":
                var_0._id_2F84 = 1;
                break;
            case "autoface_on":
                var_0._id_2F84 = undefined;
                break;
        }
    }
}

_id_0E16( var_0, var_1, var_2, var_3 )
{
    if ( isdefined( var_0["function"] ) )
    {
        if ( !isdefined( var_0["function_args"] ) )
            self thread [[ var_0["function"] ]]( var_1 );
        else
            self thread [[ var_0["function"] ]]( var_1, var_0["function_args"] );
    }

    if ( isdefined( var_0["flag"] ) )
        common_scripts\utility::flag_set( var_0["flag"] );

    if ( isdefined( var_0["flag_clear"] ) )
        common_scripts\utility::_id_3C7B( var_0["flag_clear"] );

    if ( isdefined( var_0["notify"] ) )
        level notify( var_0["notify"] );

    if ( isdefined( var_0["attach gun left"] ) )
    {
        var_1 _id_48D6();
        return;
    }

    if ( isdefined( var_0["attach gun right"] ) )
    {
        var_1 _id_48D7();
        return;
    }

    if ( isdefined( var_0["detach gun"] ) )
    {
        var_1 _id_48D3( var_0 );
        return;
    }

    if ( isdefined( var_0["attach model"] ) )
    {
        if ( isdefined( var_0["selftag"] ) )
            var_1 attach( var_0["attach model"], var_0["selftag"] );
        else
            var_3 attach( var_0["attach model"], var_0["tag"] );

        return;
    }

    if ( isdefined( var_0["detach model"] ) )
    {
        waittillframeend;

        if ( isdefined( var_0["selftag"] ) )
            var_1 detach( var_0["detach model"], var_0["selftag"] );
        else
            var_3 detach( var_0["detach model"], var_0["tag"] );
    }

    if ( isdefined( var_0["sound"] ) )
    {
        var_4 = undefined;

        if ( !isdefined( var_0["sound_stays_death"] ) )
            var_4 = 1;

        var_5 = undefined;

        if ( isdefined( var_0["sound_on_tag"] ) )
            var_5 = var_0["sound_on_tag"];

        var_1 thread _id_0321::play_sound_on_tag( var_0["sound"], var_5, var_4 );
    }

    if ( isdefined( var_0["playersound"] ) )
        level.player playsound( var_0["playersound"] );

    if ( !var_2._id_2EDB )
    {
        if ( isdefined( var_0["dialog"] ) && isdefined( var_2._id_2E72[var_0["dialog"]] ) )
        {
            var_1 animscripts\face::_id_807B( undefined, var_0["dialog"], 1.0 );
            var_2._id_2E72[var_0["dialog"]] = undefined;
            var_2._id_2EDB = 1;
        }
    }

    if ( isdefined( var_0["create model"] ) )
        _id_0DE3( var_1, var_0 );
    else if ( isdefined( var_0["delete model"] ) )
        _id_0E4B( var_1, var_0 );

    if ( isdefined( var_0["selftag"] ) )
    {
        if ( isdefined( var_0["effect"] ) )
        {
            var_6 = isdefined( var_0["moreThanThreeHack"] );

            if ( var_6 )
                common_scripts\utility::_id_5E61( "moreThanThreeHack" );

            _func_147( level._effect[var_0["effect"]], var_1, var_0["selftag"] );

            if ( var_6 )
                common_scripts\utility::_id_A038( "moreThanThreeHack" );
        }

        if ( isdefined( var_0["stop_effect"] ) )
            _func_148( level._effect[var_0["stop_effect"]], var_1, var_0["selftag"] );

        if ( isdefined( var_0["swap_part_to_efx"] ) )
        {
            _func_147( level._effect[var_0["swap_part_to_efx"]], var_1, var_0["selftag"] );
            var_1 _meth_8050( var_0["selftag"] );
        }

        if ( isdefined( var_0["trace_part_for_efx"] ) )
        {
            var_7 = undefined;
            var_8 = common_scripts\utility::_id_44F5( var_0["trace_part_for_efx"] );

            if ( isdefined( var_0["trace_part_for_efx_water"] ) )
                var_7 = common_scripts\utility::_id_44F5( var_0["trace_part_for_efx_water"] );

            var_9 = 0;

            if ( isdefined( var_0["trace_part_for_efx_delete_depth"] ) )
                var_9 = var_0["trace_part_for_efx_delete_depth"];

            var_1 thread _id_9B82( var_0["selftag"], var_8, var_7, var_9 );
        }

        if ( isdefined( var_0["trace_part_for_efx_canceling"] ) )
            var_1 thread _id_9B83( var_0["selftag"] );
    }

    if ( isdefined( var_0["tag"] ) && isdefined( var_0["effect"] ) )
        _func_147( level._effect[var_0["effect"]], var_3, var_0["tag"] );

    if ( isdefined( var_0["selftag"] ) && isdefined( var_0["effect_looped"] ) )
        _func_147( level._effect[var_0["effect_looped"]], var_1, var_0["selftag"] );

    if ( isdefined( var_0["lui_notify"] ) )
        _func_226( var_0["lui_notify"], 0 );

    if ( isdefined( var_0["omnvar"] ) )
        _func_032( var_0["omnvar"], var_0["value"] );
}

_id_9B83( var_0 )
{
    self notify( "cancel_trace_for_part_" + var_0 );
}

_id_9B82( var_0, var_1, var_2, var_3 )
{
    var_4 = "trace_part_for_efx";
    self endon( "cancel_trace_for_part_" + var_0 );
    var_5 = self gettagorigin( var_0 );
    var_6 = 0;
    var_7 = spawnstruct();
    var_7._id_5B3D = self gettagorigin( var_0 );
    var_7._id_4DD3 = 0;
    var_7._id_6E8B = var_0;
    var_7._id_4DD4 = 0;
    var_7._id_359B = var_1;
    var_7._id_9336 = 0;
    var_7._id_5B33 = gettime();

    while ( isdefined( self ) && !var_7._id_4DD3 )
    {
        common_scripts\utility::_id_5E61( var_4 );
        _id_9914( var_7 );
        common_scripts\utility::_id_A03A( var_4 );

        if ( var_7._id_9336 == 1 && gettime() - var_7._id_5B33 > 3000 )
            return;
    }

    if ( !isdefined( self ) )
        return;

    if ( isdefined( var_2 ) && var_7._id_4DD4 )
        var_1 = var_2;

    playfx( var_1, var_7._id_5B3D );

    if ( var_3 == 0 )
        self _meth_8050( var_0 );
    else
        thread _id_4D15( var_7._id_5B3D[2] - var_3, var_0 );
}

_id_4D15( var_0, var_1 )
{
    self endon( "entitydeleted" );

    while ( self gettagorigin( var_1 )[2] > var_0 )
        waitframe();

    self _meth_8050( var_1 );
}

_id_9914( var_0 )
{
    var_1 = undefined;

    if ( !isdefined( self ) )
        return;

    var_0._id_2910 = self gettagorigin( var_0._id_6E8B );

    if ( var_0._id_2910 != var_0._id_5B3D )
    {
        var_0._id_5B33 = gettime();
        var_0._id_9336 = 0;

        if ( !_func_07E( var_0._id_5B3D, var_0._id_2910, 0, self ) )
        {
            var_2 = bullettrace( var_0._id_5B3D, var_0._id_2910, 0, self );

            if ( var_2["fraction"] < 1.0 )
            {
                var_0._id_5B3D = var_2["position"];
                var_0._id_4DD4 = var_2["surfacetype"] == "water";
                var_0._id_4DD3 = 1;
                return;
            }
            else
            {

            }
        }
    }
    else
        var_0._id_9336 = 1;

    var_0._id_5B3D = var_0._id_2910;
}

_id_0DE3( var_0, var_1 )
{
    if ( !isdefined( var_0._id_831C ) )
        var_0._id_831C = [];

    var_2 = var_0._id_831C.size;
    var_0._id_831C[var_2] = spawn( "script_model", ( 0, 0, 0 ) );
    var_0._id_831C[var_2] setmodel( var_1["create model"] );
    var_0._id_831C[var_2].origin = var_0 gettagorigin( var_1["selftag"] );
    var_0._id_831C[var_2].angles = var_0 _meth_8181( var_1["selftag"] );
}

_id_0E4B( var_0, var_1 )
{
    for ( var_2 = 0; var_2 < var_0._id_831C.size; var_2++ )
    {
        if ( isdefined( var_1["explosion"] ) )
        {
            var_3 = anglestoforward( var_0._id_831C[var_2].angles );
            var_3 = var_3 * 120;
            var_3 = var_3 + var_0._id_831C[var_2].origin;
            playfx( level._effect[var_1["explosion"]], var_0._id_831C[var_2].origin );
            radiusdamage( var_0._id_831C[var_2].origin, 350, 700, 50 );
        }

        var_0._id_831C[var_2] delete();
    }
}

_id_48D6()
{
    if ( !isdefined( self._id_48D5 ) )
        return;

    self._id_48D5 delete();
    self._id_0082 = 1;
    animscripts\shared::_id_7008( self._id_01D0, "left" );
}

_id_48D7()
{
    if ( !isdefined( self._id_48D5 ) )
        return;

    self._id_48D5 delete();
    self._id_0082 = 1;
    animscripts\shared::_id_7008( self._id_01D0, "right" );
}

_id_48D3( var_0 )
{
    if ( isdefined( self._id_48D5 ) )
        return;

    var_1 = self gettagorigin( var_0["tag"] );
    var_2 = self _meth_8181( var_0["tag"] );
    var_3 = 0;

    if ( isdefined( var_0["suspend"] ) )
        var_3 = var_0["suspend"];

    var_4 = spawn( "weapon_" + self._id_01D0, var_1, var_3 );
    var_4.angles = var_2;
    self._id_48D5 = var_4;
    animscripts\shared::_id_7008( self._id_01D0, "none" );
    self._id_0082 = 0;
}

_id_10C2( var_0, var_1 )
{
    if ( !isdefined( level._id_80C5[var_1][var_0] ) )
        return 0;

    if ( !_func_0C0( level._id_80C5[var_1][var_0] ) )
        return 0;

    return 1;
}

_id_0E91( var_0, var_1 )
{
    var_2 = level._id_80C5[var_0][var_1].size;
    var_3 = randomint( var_2 );

    if ( var_2 > 1 )
    {
        var_4 = 0;
        var_5 = 0;

        for ( var_6 = 0; var_6 < var_2; var_6++ )
        {
            if ( isdefined( level._id_80C5[var_0][var_1 + "weight"] ) )
            {
                if ( isdefined( level._id_80C5[var_0][var_1 + "weight"][var_6] ) )
                {
                    var_4++;
                    var_5 = var_5 + level._id_80C5[var_0][var_1 + "weight"][var_6];
                }
            }
        }

        if ( var_4 == var_2 )
        {
            var_7 = _func_0A3( var_5 );
            var_5 = 0;

            for ( var_6 = 0; var_6 < var_2; var_6++ )
            {
                var_5 = var_5 + level._id_80C5[var_0][var_1 + "weight"][var_6];

                if ( var_7 < var_5 )
                {
                    var_3 = var_6;
                    break;
                }
            }
        }
    }

    return var_3;
}

_id_0E3A( var_0, var_1, var_2, var_3, var_4 )
{
    thread _id_0E36( var_0, var_1, var_4 );
    var_5 = spawnstruct();
    var_5._id_7AA1 = 0;

    foreach ( var_7 in var_0 )
    {
        var_5._id_7AA1++;
        thread _id_5053( var_7, var_2, var_3, var_4, var_5 );
    }

    for (;;)
    {
        var_5 waittill( "reached_position" );

        if ( var_5._id_7AA1 <= 0 )
            return;
    }
}

_id_A64F()
{
    self endon( "death" );
    self waittill( "anim_reach_complete" );
}

_id_5053( var_0, var_1, var_2, var_3, var_4 )
{
    var_0 _id_A64F();
    var_4._id_7AA1--;
    var_4 notify( "reached_position" );

    if ( isalive( var_0 ) )
        _id_0E23( var_0, var_1, var_2, var_3 );
}

_id_40A5( var_0 )
{
    var_1 = undefined;
    var_2 = undefined;

    if ( !isdefined( var_0 ) || _func_117( var_0 ) == "tag_origin" )
    {
        var_1 = self.origin;
        var_2 = self.angles;

        if ( !isdefined( var_2 ) )
            var_2 = ( 0, 0, 0 );
    }
    else
    {
        var_1 = self gettagorigin( var_0 );
        var_2 = self _meth_8181( var_0 );
    }

    var_3 = [];
    var_3["angles"] = var_2;
    var_3["origin"] = var_1;
    return var_3;
}

_id_40A6( var_0, var_1, var_2 )
{
    var_3 = "generic_human";

    if ( isdefined( var_0._id_0EC4 ) )
        var_3 = var_0._id_0EC4;

    if ( isdefined( level._id_80C5[var_3] ) && isdefined( level._id_80C5[var_3][var_1] ) )
    {
        if ( _func_0C0( level._id_80C5[var_3][var_1] ) )
            return _func_06D( self.origin, self.angles, level._id_80C5[var_3][var_1][0] );
        else
            return _func_06D( self.origin, self.angles, level._id_80C5[var_3][var_1] );
    }

    return _id_40A5( var_2 )["origin"];
}

_id_0E48( var_0, var_1, var_2, var_3 )
{
    thread _id_62A3( var_0 );
    _id_0E49( var_0, var_1, var_2, var_3, ::_id_7A9B, ::_id_7A9C );
}

_id_62A3( var_0 )
{
    var_1 = 0.3;
    waittillframeend;

    for (;;)
    {
        var_0 = _id_0321::_id_7C7F( var_0 );
        var_2 = [];
        var_3 = 0;

        foreach ( var_8, var_5 in var_0 )
        {
            var_6 = var_5._id_00AD;

            if ( isdefined( var_5._id_7A95 ) )
                var_6 = var_5._id_7A95;

            var_7 = distance( var_5.origin, var_6 );
            var_2[var_5._id_A01E] = var_7;

            if ( var_7 <= 4 )
            {
                var_0[var_8] = undefined;
                continue;
            }

            var_3 = var_3 + var_7;
        }

        if ( var_0.size <= 1 )
            break;

        var_3 = var_3 / var_0.size;

        foreach ( var_5 in var_0 )
        {
            var_10 = var_2[var_5._id_A01E] - var_3;
            var_11 = var_10 * 0.003;

            if ( var_11 > var_1 )
                var_11 = var_1;
            else if ( var_11 < var_1 * -1 )
                var_11 = var_1 * -1;

            var_5._id_64BA = 1 + var_11;
        }

        waitframe();
    }

    foreach ( var_5 in var_0 )
    {
        if ( isalive( var_5 ) )
            var_5._id_64BA = 1;
    }
}

_id_0E42( var_0, var_1 )
{
    if ( _func_0C0( var_0 ) )
    {
        foreach ( var_3 in var_0 )
            thread _id_0E42( var_3, var_1 );

        return;
    }

    var_3 = var_0;
    var_3 endon( "new_anim_reach" );
    wait( var_1 );
    var_3 notify( "goal" );
}

_id_0E36( var_0, var_1, var_2, var_3, var_4 )
{
    return _id_0E49( var_0, var_1, var_2, var_3, ::_id_7A9B, ::_id_7A9C, undefined, var_4 );
}

_id_0E49( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    var_8 = _id_40A5( var_2 );
    var_9 = var_8["origin"];
    var_10 = var_8["angles"];

    if ( isdefined( var_6 ) )
    {
        self.type = var_6;
        self._id_0FCD = "stand";
    }

    var_11 = spawnstruct();
    var_12 = 0;
    var_13 = 0;

    foreach ( var_15 in var_0 )
    {
        if ( isdefined( var_6 ) )
            var_15._id_016D = self;

        if ( isdefined( var_3 ) )
            var_16 = var_3;
        else
            var_16 = var_15._id_0EC4;

        if ( isdefined( var_16 ) && isdefined( level._id_80C5[var_16] ) && isdefined( level._id_80C5[var_16][var_1] ) )
        {
            if ( _func_0C0( level._id_80C5[var_16][var_1] ) )
                var_17 = _func_06D( var_9, var_10, level._id_80C5[var_16][var_1][0] );
            else
                var_17 = _func_06D( var_9, var_10, level._id_80C5[var_16][var_1] );
        }
        else
            var_17 = var_9;

        var_13++;
        var_15 thread _id_1700( var_11, var_17, var_4, var_5, var_1, var_7 );
    }

    var_19 = 1;
    var_11 thread _id_633E( thisthread, var_0, self, var_6 );

    while ( var_13 )
    {
        var_11 waittill( "reach_notify", var_15, var_20 );

        if ( isdefined( var_15 ) )
            var_15._id_0E47 = var_20;

        if ( !var_20 )
            var_19 = 0;

        var_13--;
    }

    _id_0E40( var_0, self, var_6 );
    var_11 notify( "end_reach_thread_monitor" );
    return var_19;
}

_id_0E40( var_0, var_1, var_2 )
{
    foreach ( var_4 in var_0 )
    {
        if ( isalive( var_4 ) && var_4._id_0E47 )
        {
            var_4._id_00AE = var_4._id_6A58;
            var_4._id_016D = undefined;
            var_4._id_0192 = 0;
        }

        if ( isdefined( var_4 ) )
            var_4._id_0E47 = undefined;
    }

    if ( isdefined( var_2 ) )
        var_1.type = undefined;
}

_id_633E( var_0, var_1, var_2, var_3 )
{
    self endon( "end_reach_thread_monitor" );

    while ( isdefined( var_0 ) )
        waitframe();

    foreach ( var_5 in var_1 )
    {
        if ( isdefined( var_5 ) )
        {
            var_5._id_0E47 = 1;
            var_5._id_7A93 = 1;
            var_5 notify( "goal" );

            if ( isdefined( var_5.name ) )
            {

            }
            else
            {

            }

            continue;
        }
    }

    _id_0E40( var_1, var_2, var_3 );
}

_id_0E41( var_0 )
{
    if ( !isalive( var_0 ) )
        return;

    if ( isdefined( var_0._id_6A58 ) )
        var_0._id_00AE = var_0._id_6A58;

    var_0._id_016D = undefined;
    var_0._id_0192 = 0;
}

_id_0E89( var_0, var_1, var_2 )
{
    var_3 = _id_40A5( var_2 );
    var_4 = var_3["origin"];
    var_5 = var_3["angles"];

    foreach ( var_7 in var_0 )
    {
        var_8 = _func_06D( var_4, var_5, level._id_80C5[var_7._id_0EC4][var_1] );
        var_9 = _func_06E( var_4, var_5, level._id_80C5[var_7._id_0EC4][var_1] );

        if ( _func_0C1( var_7 ) )
        {
            var_7 _meth_81C1( var_8 );
            continue;
        }

        var_7.origin = var_8;
        var_7.angles = var_9;
    }
}

_id_0E24( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_6 = _id_40A5( var_2 );
    var_7 = var_6["origin"];
    var_8 = var_6["angles"];

    foreach ( var_10 in var_0 )
    {
        var_11 = _func_06D( var_7, var_8, level._id_80C5[var_10._id_0EC4][var_1] );
        var_12 = _func_06E( var_7, var_8, level._id_80C5[var_10._id_0EC4][var_1] );

        if ( _func_0C1( var_10 ) )
            continue;

        var_10 _meth_82B1( var_11, var_3, var_4, var_5 );
        var_10 _meth_82B8( var_12, var_3, var_4, var_5 );
    }
}

_id_0E12( var_0, var_1, var_2 )
{
    var_3 = _id_40A5( var_2 );
    var_4 = var_3["origin"];
    var_5 = var_3["angles"];
    var_6 = _func_06D( var_4, var_5, level._id_80C5["generic"][var_1] );
    var_7 = _func_06E( var_4, var_5, level._id_80C5["generic"][var_1] );

    if ( _func_0C1( var_0 ) )
        var_0 _meth_81C1( var_6 );
    else
    {
        var_0.origin = var_6;
        var_0.angles = var_7;
    }
}

_id_0E7C( var_0, var_1, var_2 )
{
    return _id_0E7D( var_0, "generic", var_1, var_2 );
}

_id_0E7D( var_0, var_1, var_2, var_3 )
{
    var_4 = _id_40A5( var_3 );
    var_5 = var_4["origin"];
    var_6 = var_4["angles"];
    var_7 = _func_06D( var_5, var_6, level._id_80C5[var_1][var_2] );
    var_8 = _func_06D( var_5, var_6, level._id_80C5[var_1][var_2] );
    var_9 = spawn( "script_model", var_7 );
    var_9 setmodel( var_0 );
    var_9.angles = var_8;
    return var_9;
}

_id_0E7E( var_0, var_1 )
{
    self attach( var_0, var_1 );
}

_id_0E1E( var_0, var_1 )
{
    var_2 = self gettagorigin( var_1 );
    var_3 = spawn( "script_model", var_2 );
    var_3 setmodel( var_0 );
    var_3 _meth_8055( self, var_1, ( 0, 0, 0 ), ( 0, 0, 0 ) );
    return var_3;
}

_id_0E7F( var_0, var_1, var_2 )
{
    var_3 = _id_40A5( var_2 );
    var_4 = var_3["origin"];
    var_5 = var_3["angles"];
    var_6 = spawnstruct();

    foreach ( var_8 in var_0 )
    {
        var_9 = _func_06D( var_4, var_5, level._id_80C5[var_8._id_0EC4][var_1] );
        var_8.origin = var_9;
    }
}

_id_7A94( var_0, var_1 )
{
    common_scripts\utility::_id_A732( "death", "goal" );
    var_2 = isalive( self ) && distancesquared( self.origin, var_1 ) <= 2500;
    var_0 notify( "reach_notify", self, var_2 );
}

_id_1700( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    self endon( "death" );
    self endon( "new_anim_reach" );
    var_1 = [[ var_2 ]]( var_1 );
    thread _id_7A94( var_0, var_1 );
    _id_0321::_id_84C2( var_1 );
    self._id_7A95 = var_1;
    self._id_00AE = 0;
    self waittill( "goal" );

    if ( isdefined( self._id_7A93 ) )
        self._id_7A93 = undefined;

    self notify( "anim_reach_complete" );
    [[ var_3 ]]();
    self notify( "new_anim_reach" );
}

_id_7A9B( var_0 )
{
    if ( isdefined( self._id_293D ) )
    {

    }

    self._id_6A58 = self._id_00AE;
    self._id_6A65 = self._id_011D;
    self._id_6A66 = self._id_011E;
    self._id_011D = 128;
    self._id_011E = 128;
    self._id_6A6B = isdefined( self._id_81AD );

    if ( !isdefined( self._id_6F53 ) )
        _id_0321::_id_2F19();

    _id_0DEF( 1 );
    self._id_3C74 = self._id_0098;
    self._id_0098 = 0;

    if ( !isdefined( self._id_016D ) && !isdefined( self._id_6A2A ) )
        self._id_6A2A = _id_0290::_id_0ACD( "arrivals", 0 );

    self._id_7A95 = undefined;
    self._id_293D = 1;
    return var_0;
}

_id_7A9C()
{
    _id_0DEF( 0 );
    self._id_0098 = self._id_3C74;
    self._id_3C74 = undefined;
    self._id_011D = self._id_6A65;
    self._id_011E = self._id_6A66;

    if ( isdefined( self._id_6A2A ) )
    {
        _id_0290::_id_0ACD( "arrivals", self._id_6A2A );
        self._id_6A2A = undefined;
    }

    if ( self._id_6A6B )
    {
        if ( !isdefined( self._id_6F53 ) )
            _id_0321::_id_3602();

        _id_0321::_id_3601();
        self._id_6A6B = undefined;
    }

    self._id_293D = undefined;
}

_id_0DEF( var_0 )
{
    if ( isdefined( self._id_3240 ) )
        return;

    self _meth_819E( var_0 );
    return;
}

_id_7A98( var_0 )
{
    var_0 = _id_7A9B( var_0 );
    _id_0290::_id_0ACD( "arrivals", 1 );
    return var_0;
}

_id_7A99( var_0 )
{
    var_1 = self _meth_8137( var_0 );
    var_0 = var_1;
    var_0 = _id_7A9B( var_0 );
    _id_0290::_id_0ACD( "arrivals", 0 );
    return var_0;
}

_id_7A9A( var_0 )
{
    var_1 = self _meth_8137( var_0 );
    var_0 = var_1;
    var_0 = _id_7A9B( var_0 );
    _id_0290::_id_0ACD( "arrivals", 1 );
    return var_0;
}

_id_8631()
{
    self _meth_810F( level._id_80C8[self._id_0EC4] );
}

_id_0E79( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    self endon( "death" );
    var_6[0] = var_0;

    if ( !isdefined( var_3 ) )
        var_3 = 0;

    _id_0E6E( var_6, var_1, var_2, var_3, var_4, undefined, var_5 );
}

_id_0E7A( var_0, var_1, var_2, var_3 )
{
    self endon( "death" );
    var_4[0] = var_0;
    _id_0E6E( var_4, var_1, var_2, 0.25, undefined, undefined, var_3 );
}

_id_0E78( var_0, var_1, var_2, var_3, var_4 )
{
    self endon( "death" );
    var_5[0] = var_0;
    _id_0E6E( var_5, var_1, var_2, 0.25, undefined, undefined, var_4 );
}

_id_0E3B( var_0, var_1, var_2, var_3, var_4 )
{
    self endon( "death" );
    var_5[0] = var_0;
    _id_0E3A( var_5, var_1, var_2, var_3, var_4 );
}

_id_0E45( var_0, var_1, var_2, var_3 )
{
    self endon( "death" );
    var_4[0] = var_0;
    return _id_0E36( var_4, var_1, var_2, undefined, var_3 );
}

_id_0E39( var_0, var_1, var_2, var_3 )
{
    self endon( "death" );
    var_4[0] = var_0;
    _id_0E37( var_4, var_1, var_2, var_3 );
}

_id_0E38( var_0, var_1, var_2, var_3, var_4 )
{
    self endon( "death" );
    var_5[0] = var_0;
    var_6 = _id_40A5( var_2 );
    var_7 = var_6["origin"];
    var_8 = var_6["angles"];
    var_9 = var_0._id_0EC4;

    if ( isdefined( level._id_80C5[var_9][var_1] ) )
    {
        if ( _func_0C0( level._id_80C5[var_9][var_1] ) )
            var_10 = level._id_80C5[var_9][var_1][0];
        else
            var_10 = level._id_80C5[var_9][var_1];

        var_7 = _func_06D( var_7, var_8, var_10 );
        var_8 = _func_06D( var_7, var_8, var_10 );
    }

    var_11 = spawn( "script_origin", var_7 );
    var_11.angles = var_8;

    if ( isdefined( var_3 ) )
        var_11.type = var_3;
    else
        var_11.type = self.type;

    if ( isdefined( var_4 ) )
        var_11._id_0FCD = var_4;
    else
        var_11._id_0FCD = self _meth_8038();

    var_0._id_016D = var_11;
    _id_0E37( var_5, var_1, var_2 );
    var_0._id_016D = undefined;
    var_11 delete();

    while ( var_0._id_0794._id_64B0 != "stop" )
        waitframe();
}

_id_0E37( var_0, var_1, var_2, var_3 )
{
    self endon( "death" );
    _id_0E49( var_0, var_1, var_2, undefined, ::_id_7A98, ::_id_7A9C, var_3 );
}

_id_0E23( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    self endon( "death" );

    if ( isdefined( var_0 ) && _func_0C0( var_0 ) )
        return;

    var_0 endon( "death" );
    var_6 = [];
    var_6["guy"] = var_0;
    var_6["entity"] = self;
    var_6["tag"] = var_3;
    var_6["origin_offset"] = var_5;
    var_7[0] = var_6;
    _id_0E20( var_7, var_1, var_2, var_4 );
}

_id_0E8A( var_0, var_1, var_2 )
{
    self endon( "death" );
    var_3[0] = var_0;
    _id_0E89( var_3, var_1, var_2 );
}

_id_08FF( var_0, var_1 )
{
    if ( !isdefined( level._id_2568 ) )
        level._id_2568[var_0][0] = var_1;
    else if ( !isdefined( level._id_2568[var_0] ) )
        level._id_2568[var_0][0] = var_1;
    else
    {
        for ( var_2 = 0; var_2 < level._id_2568[var_0].size; var_2++ )
        {
            if ( level._id_2568[var_0][var_2] == var_1 )
                return;
        }

        level._id_2568[var_0][level._id_2568[var_0].size] = var_1;
    }
}

_id_0E76( var_0, var_1, var_2, var_3, var_4 )
{
    if ( !isdefined( var_3 ) )
        var_3 = 0;

    if ( isdefined( var_0._id_5B40 ) )
        _id_0321::_id_A643( var_0._id_5B40, 0.5 );

    _id_0321::_id_3F12( ::_id_0E79, var_0, var_1, var_2, var_3, undefined, var_4 );

    if ( isalive( var_0 ) )
        var_0._id_5B40 = gettime();
}

_id_0E0E( var_0, var_1, var_2, var_3, var_4 )
{
    var_0 endon( "death" );

    if ( !isdefined( var_3 ) )
        var_3 = 0;

    if ( isdefined( var_0._id_5B40 ) )
        _id_0321::_id_A643( var_0._id_5B40, 0.5 );

    if ( isdefined( var_4 ) )
        _id_0321::_id_3F18( var_4, ::_id_0E79, var_0, var_1, var_2, var_3, "generic" );
    else
        _id_0321::_id_3F12( ::_id_0E79, var_0, var_1, var_2, var_3, "generic" );

    if ( isalive( var_0 ) )
        var_0._id_5B40 = gettime();
}

_id_0DFA( var_0 )
{
    foreach ( var_2 in var_0 )
        var_2 _meth_819E( 0 );
}

_id_0E32( var_0 )
{
    foreach ( var_2 in var_0 )
        var_2 _meth_819E( 1 );
}

_id_7CEB( var_0, var_1, var_2, var_3, var_4 )
{
    var_1 = _func_117( var_1 );
    var_5 = level._id_80CE[var_0][var_2][var_1];
    var_2 = _id_41AB( var_2 );
    var_6 = -1;

    if ( !isdefined( var_5 ) || !_func_0C0( var_5 ) || var_5.size < 1 )
        return;

    for ( var_7 = 0; var_7 < var_5.size; var_7++ )
    {
        if ( isdefined( var_5[var_7][var_3] ) )
        {
            if ( !isdefined( var_4 ) || var_5[var_7][var_3] == var_4 )
            {
                var_6 = var_7;
                break;
            }
        }
    }

    if ( var_6 < 0 )
        return;

    if ( var_5.size == 1 )
        var_5 = [];
    else
        var_5 = common_scripts\utility::_id_0F9A( var_5, var_6 );

    level._id_80CE[var_0][var_2][var_1] = var_5;
}

_id_09CF( var_0, var_1, var_2, var_3 )
{
    var_1 = _func_117( var_1 );
    var_2 = _id_41AB( var_2 );
    var_4 = _id_094B( var_0, var_1, var_2 );
    level._id_80CE[var_0][var_2][var_1][var_4] = [];
    level._id_80CE[var_0][var_2][var_1][var_4]["dialog"] = var_3;
}

_id_094B( var_0, var_1, var_2 )
{
    var_1 = _func_117( var_1 );
    _id_094C( var_0, var_1, var_2 );
    return level._id_80CE[var_0][var_2][var_1].size;
}

_id_094C( var_0, var_1, var_2 )
{
    var_1 = _func_117( var_1 );

    if ( !isdefined( level._id_80CE ) )
        level._id_80CE = [];

    if ( !isdefined( level._id_80CE[var_0] ) )
        level._id_80CE[var_0] = [];

    if ( !isdefined( level._id_80CE[var_0][var_2] ) )
        level._id_80CE[var_0][var_2] = [];

    if ( !isdefined( level._id_80CE[var_0][var_2][var_1] ) )
        level._id_80CE[var_0][var_2][var_1] = [];
}

_id_09D6( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_1 = _func_117( var_1 );
    var_2 = _id_41AB( var_2 );
    var_6 = _id_094B( var_0, var_1, var_2 );
    level._id_80CE[var_0][var_2][var_1][var_6] = [];
    level._id_80CE[var_0][var_2][var_1][var_6]["sound"] = var_3;

    if ( isdefined( var_4 ) )
        level._id_80CE[var_0][var_2][var_1][var_6]["sound_stays_death"] = 1;

    if ( isdefined( var_5 ) )
        level._id_80CE[var_0][var_2][var_1][var_6]["sound_on_tag"] = var_5;
}

_id_675D( var_0, var_1, var_2, var_3 )
{
    var_4 = _id_4140();
    _id_09D6( var_4._id_0EC4, var_0, var_4._id_0E67, var_1, var_2, var_3 );
}

_id_09D4( var_0, var_1, var_2, var_3 )
{
    var_1 = _func_117( var_1 );
    var_2 = _id_41AB( var_2 );
    var_4 = _id_094B( var_0, var_1, var_2 );
    level._id_80CE[var_0][var_2][var_1][var_4] = [];
    level._id_80CE[var_0][var_2][var_1][var_4]["playersound"] = var_3;
}

_id_41AB( var_0 )
{
    if ( !isdefined( var_0 ) )
        return "any";

    return var_0;
}

_id_09DC( var_0, var_1, var_2 )
{
    if ( !isdefined( level._id_80C7[var_0] ) )
        level._id_80C7[var_0] = [];

    level._id_80C7[var_0][var_1] = var_2;
}

_id_09CA( var_0, var_1, var_2, var_3 )
{
    var_2 = _func_117( var_2 );
    var_1 = _id_41AB( var_1 );
    var_4 = _id_094B( var_0, var_2, var_1 );
    var_5 = [];
    var_5["sound"] = var_3;
    var_5["created_by_animSound"] = 1;
    level._id_80CE[var_0][var_1][var_2][var_4] = var_5;
}

_id_09CB( var_0, var_1, var_2, var_3, var_4 )
{
    var_1 = _func_117( var_1 );
    var_4 = _id_41AB( var_4 );
    var_5 = _id_094B( var_0, var_1, var_4 );
    var_6 = [];
    var_6["attach model"] = var_2;
    var_6["selftag"] = var_3;
    level._id_80CE[var_0][var_4][var_1][var_5] = var_6;
}

_id_09CD( var_0, var_1, var_2, var_3, var_4 )
{
    var_1 = _func_117( var_1 );
    var_4 = _id_41AB( var_4 );
    var_5 = _id_094B( var_0, var_1, var_4 );
    var_6 = [];
    var_6["detach model"] = var_2;
    var_6["selftag"] = var_3;
    level._id_80CE[var_0][var_4][var_1][var_5] = var_6;
}

_id_09CE( var_0, var_1, var_2, var_3 )
{
    var_1 = _func_117( var_1 );
    var_2 = _id_41AB( var_2 );
    var_4 = _id_094B( var_0, var_1, var_2 );
    var_5 = [];
    var_5["detach gun"] = 1;
    var_5["tag"] = "tag_weapon_right";

    if ( isdefined( var_3 ) )
        var_5["suspend"] = var_3;

    level._id_80CE[var_0][var_2][var_1][var_4] = var_5;
}

_id_09CC( var_0, var_1, var_2, var_3, var_4 )
{
    var_1 = _func_117( var_1 );
    var_3 = _id_41AB( var_3 );
    var_5 = _id_094B( var_0, var_1, var_3 );
    var_6 = [];
    var_6["function"] = var_2;
    var_6["function_args"] = var_4;
    level._id_80CE[var_0][var_3][var_1][var_5] = var_6;
}

_id_09D7( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    common_scripts\utility::_id_44F5( var_3 );
    var_1 = _func_117( var_1 );
    var_2 = _id_41AB( var_2 );
    var_6 = _id_094B( var_0, var_1, var_2 );
    var_7 = [];
    var_7["effect"] = var_3;
    var_7["selftag"] = var_4;

    if ( isdefined( var_5 ) )
        var_7["moreThanThreeHack"] = var_5;

    level._id_80CE[var_0][var_2][var_1][var_6] = var_7;
}

_id_09D8( var_0, var_1, var_2, var_3, var_4 )
{
    common_scripts\utility::_id_44F5( var_3 );
    var_1 = _func_117( var_1 );
    var_2 = _id_41AB( var_2 );
    var_5 = _id_094B( var_0, var_1, var_2 );
    var_6 = [];
    var_6["stop_effect"] = var_3;
    var_6["selftag"] = var_4;
    level._id_80CE[var_0][var_2][var_1][var_5] = var_6;
}

_id_675F( var_0, var_1, var_2 )
{
    var_3 = _id_4140();
    common_scripts\utility::_id_092C( var_1, var_1 );
    _id_09D9( var_3._id_0EC4, var_0, var_3._id_0EDB, var_1, var_2 );
}

_id_675E( var_0, var_1, var_2 )
{
    var_3 = _id_4140();
    common_scripts\utility::_id_092C( var_1, var_1 );
    _id_09D8( var_3._id_0EC4, var_0, var_3._id_0EDB, var_1, var_2 );
}

_id_09D9( var_0, var_1, var_2, var_3, var_4 )
{
    common_scripts\utility::_id_44F5( var_3 );
    var_1 = _func_117( var_1 );
    var_2 = _id_41AB( var_2 );
    var_5 = _id_094B( var_0, var_1, var_2 );
    var_6 = [];
    var_6["swap_part_to_efx"] = var_3;
    var_6["selftag"] = var_4;
    level._id_80CE[var_0][var_2][var_1][var_5] = var_6;
}

_id_6760( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_6 = _id_4140();

    if ( var_0 != "start" && !_func_066( var_6 _id_0321::_id_4417( var_6._id_0E67 ), var_0 ) )
        return;

    common_scripts\utility::_id_092C( var_3, var_3 );

    if ( isdefined( var_4 ) )
        common_scripts\utility::_id_092C( var_4, var_4 );

    _id_09DA( var_6._id_0EC4, var_0, var_1, var_6._id_0E67, var_2, var_3, var_4, var_5 );
}

_id_675C( var_0, var_1, var_2 )
{
    var_3 = _id_4140();

    if ( var_0 != "start" && !_func_066( var_3 _id_0321::_id_4417( var_3._id_0E67 ), var_0 ) )
        return;

    common_scripts\utility::_id_092C( var_2, var_2 );
    _id_09D7( var_3._id_0EC4, var_0, var_3._id_0E67, var_2, var_1, 1 );
}

_id_4140()
{
    var_0 = level._id_28EC;
    return var_0;
}

_id_09DA( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    common_scripts\utility::_id_44F5( var_5 );
    var_1 = _func_117( var_1 );
    var_3 = _id_41AB( var_3 );
    var_8 = _id_094B( var_0, var_1, var_3 );
    var_9 = [];
    var_9["trace_part_for_efx"] = var_5;
    var_9["trace_part_for_efx_water"] = var_6;
    var_9["trace_part_for_efx_cancel"] = var_2;
    var_9["trace_part_for_efx_delete_depth"] = var_7;
    var_9["selftag"] = var_4;
    level._id_80CE[var_0][var_3][var_1][var_8] = var_9;

    if ( isdefined( var_2 ) )
    {
        var_9 = [];
        var_9["trace_part_for_efx_canceling"] = var_2;
        var_9["selftag"] = var_4;
        var_8 = _id_094B( var_0, var_2, var_3 );
        level._id_80CE[var_0][var_3][var_2][var_8] = var_9;
    }
}

_id_09D0( var_0, var_1, var_2, var_3 )
{
    var_1 = _func_117( var_1 );
    var_3 = _id_41AB( var_3 );
    var_4 = _id_094B( var_0, var_1, var_3 );
    var_5 = [];
    var_5["flag"] = var_2;
    level._id_80CE[var_0][var_3][var_1][var_4] = var_5;

    if ( !isdefined( level._id_3C77 ) || !isdefined( level._id_3C77[var_2] ) )
        common_scripts\utility::flag_init( var_2 );
}

_id_09D1( var_0, var_1, var_2, var_3 )
{
    var_1 = _func_117( var_1 );
    var_3 = _id_41AB( var_3 );
    var_4 = _id_094B( var_0, var_1, var_3 );
    var_5 = [];
    var_5["flag_clear"] = var_2;
    level._id_80CE[var_0][var_3][var_1][var_4] = var_5;

    if ( !isdefined( level._id_3C77 ) || !isdefined( level._id_3C77[var_2] ) )
        common_scripts\utility::flag_init( var_2 );
}

_id_09D3( var_0, var_1, var_2, var_3 )
{
    var_1 = _func_117( var_1 );
    var_3 = _id_41AB( var_3 );
    var_4 = _id_094B( var_0, var_1, var_3 );
    var_5 = [];
    var_5["notify"] = var_2;
    level._id_80CE[var_0][var_3][var_1][var_4] = var_5;
}

_id_09D2( var_0, var_1, var_2, var_3 )
{
    var_1 = _func_117( var_1 );
    var_3 = _id_41AB( var_3 );
    var_4 = _id_094B( var_0, var_1, var_3 );
    var_5 = [];
    var_5["lui_notify"] = var_2;
    level._id_80CE[var_0][var_3][var_1][var_4] = var_5;
}

_id_09D5( var_0, var_1, var_2, var_3, var_4 )
{
    var_1 = _func_117( var_1 );
    var_4 = _id_41AB( var_4 );
    var_5 = _id_094B( var_0, var_1, var_4 );
    var_6 = [];
    var_6["omnvar"] = var_2;
    var_6["value"] = var_3;
    level._id_80CE[var_0][var_4][var_1][var_5] = var_6;
}

#using_animtree("generic_human");

_id_2F78( var_0 )
{
    if ( !isdefined( var_0 ) || var_0 )
    {
        self._id_167B = 1;
        self _meth_813D( %head, 0.2 );
        self _meth_813D( %s2_head_add, 0.2 );
        self._id_39A9 = undefined;
    }
    else
        self._id_167B = undefined;
}

_id_0E01( var_0, var_1, var_2 )
{
    var_0 endon( "death" );
    self endon( var_1 );
    var_3 = 0.05;
    var_0 notify( "endFacialAnim" );
    waittillframeend;
    _id_2F78();
    var_4 = isdefined( var_0.headmodel ) && _func_38C( var_0.headmodel );
    var_0 _id_0E4D( var_4 );
    var_0 _meth_8107( "face_done_" + var_1, var_2, 1, 0, 1 );
    thread _id_3DEE( var_0, var_1, var_2 );
    thread _id_23E1( var_0, "face_done_" + var_1, var_1 );
}

_id_3DEE( var_0, var_1, var_2 )
{
    var_0 endon( "death" );
    var_0 endon( "stop_loop" );
    self endon( var_1 );

    for (;;)
    {
        _id_2F78();
        var_3 = isdefined( var_0.headmodel ) && _func_38C( var_0.headmodel );
        var_0 _id_0E4D( var_3 );
        var_0 _meth_814E( "face_done_" + var_1, var_2, 1, 0, 1 );
        waitframe();
    }
}

_id_455D()
{
    if ( isdefined( self.headmodel ) && _func_38C( self.headmodel ) )
    {
        if ( issubstr( self.headmodel, "tucker" ) )
            var_0 = %generic_talker_blend_zussman;
        else
            var_0 = %generic_talker_blend_pierson;
    }
    else
    {
        var_1 = self _meth_8445( "jnt_lips_L" );

        if ( var_1 != -1 )
            var_0 = %generic_talker_bs;
        else if ( _func_0C3( self ) && self _meth_8138() )
            var_0 = %generic_talker_axis;
        else
            var_0 = %generic_talker_allies;
    }

    return var_0;
}

_id_7499( var_0 )
{
    if ( self._id_0F48 != "soldier" )
        return;

    _id_9400();

    if ( level.player _meth_8345() < 0.5 && distancesquared( self.origin, level.player.origin ) > 250000 )
        return;

    if ( isdefined( self.headmodel ) && _func_38C( self.headmodel ) )
        var_1 = 1;
    else
        var_1 = 0;

    switch ( var_0 )
    {
        case "idle":
        case "cover":
            if ( var_1 )
            {
                if ( issubstr( self.headmodel, "jduhamel" ) )
                    var_2 = common_scripts\utility::random( [ %s2_face_bs_pie_idle_a, %s2_face_bs_pie_idle_b, %s2_face_bs_pie_idle_c ] );
                else if ( issubstr( self.headmodel, "jpierce" ) )
                    var_2 = common_scripts\utility::random( [ %s2_face_bs_tur_idle_a, %s2_face_bs_tur_idle_b, %s2_face_bs_tur_idle_c ] );
                else if ( issubstr( self.headmodel, "jtucker" ) )
                    var_2 = common_scripts\utility::random( [ %s2_face_bs_zus_idle_a, %s2_face_bs_zus_idle_b, %s2_face_bs_zus_idle_c ] );
                else if ( issubstr( self.headmodel, "kcoubal" ) )
                    var_2 = common_scripts\utility::random( [ %s2_face_bs_sti_idle_a, %s2_face_bs_sti_idle_b, %s2_face_bs_sti_idle_c ] );
                else if ( issubstr( self.headmodel, "alpay" ) )
                    var_2 = common_scripts\utility::random( [ %s2_face_bs_cro_idle_a, %s2_face_bs_cro_idle_b, %s2_face_bs_cro_idle_c ] );
                else
                    var_2 = common_scripts\utility::random( [ %s2_face_bs_idle_a, %s2_face_bs_idle_b, %s2_face_bs_idle_c ] );
            }
            else
                var_2 = common_scripts\utility::random( [ %s2_face_idle_a, %s2_face_idle_b, %s2_face_idle_c ] );

            break;
        case "run":
            if ( var_1 )
            {
                if ( issubstr( self.headmodel, "jduhamel" ) )
                    var_2 = common_scripts\utility::random( [ %s2_face_bs_pie_run_a, %s2_face_bs_pie_run_b ] );
                else if ( issubstr( self.headmodel, "jpierce" ) )
                    var_2 = common_scripts\utility::random( [ %s2_face_bs_tur_run_a, %s2_face_bs_tur_run_b ] );
                else if ( issubstr( self.headmodel, "jtucker" ) )
                    var_2 = common_scripts\utility::random( [ %s2_face_bs_zus_run_a, %s2_face_bs_zus_run_b ] );
                else if ( issubstr( self.headmodel, "kcoubal" ) )
                    var_2 = common_scripts\utility::random( [ %s2_face_bs_sti_run_a, %s2_face_bs_sti_run_b ] );
                else if ( issubstr( self.headmodel, "alpay" ) )
                    var_2 = common_scripts\utility::random( [ %s2_face_bs_cro_run_a, %s2_face_bs_cro_run_b ] );
                else
                    var_2 = common_scripts\utility::random( [ %s2_face_bs_run_a, %s2_face_bs_run_b ] );
            }
            else
                var_2 = common_scripts\utility::random( [ %s2_face_run_a, %s2_face_run_b ] );

            break;
        case "aim":
            if ( var_1 )
            {
                if ( issubstr( self.headmodel, "jduhamel" ) )
                    var_2 = %s2_face_bs_pie_aim_a;
                else if ( issubstr( self.headmodel, "jpierce" ) )
                    var_2 = %s2_face_bs_tur_aim_a;
                else if ( issubstr( self.headmodel, "jtucker" ) )
                    var_2 = %s2_face_bs_zus_aim_a;
                else if ( issubstr( self.headmodel, "kcoubal" ) )
                    var_2 = %s2_face_bs_sti_aim_a;
                else if ( issubstr( self.headmodel, "alpay" ) )
                    var_2 = %s2_face_bs_cro_aim_a;
                else
                    var_2 = %s2_face_bs_aim_b;
            }
            else
                var_2 = %s2_face_aim_b;

            break;
        case "pain":
            if ( var_1 )
            {
                if ( issubstr( self.headmodel, "jduhamel" ) )
                    var_2 = common_scripts\utility::random( [ %s2_face_bs_pie_pain_a, %s2_face_bs_pie_pain_b, %s2_face_bs_pie_pain_c, %s2_face_bs_pie_pain_d ] );
                else if ( issubstr( self.headmodel, "jpierce" ) )
                    var_2 = common_scripts\utility::random( [ %s2_face_bs_tur_pain_a, %s2_face_bs_tur_pain_b, %s2_face_bs_tur_pain_c, %s2_face_bs_tur_pain_d ] );
                else if ( issubstr( self.headmodel, "jtucker" ) )
                    var_2 = common_scripts\utility::random( [ %s2_face_bs_zus_pain_a, %s2_face_bs_zus_pain_b, %s2_face_bs_zus_pain_c, %s2_face_bs_zus_pain_d ] );
                else if ( issubstr( self.headmodel, "kcoubal" ) )
                    var_2 = common_scripts\utility::random( [ %s2_face_bs_sti_pain_a, %s2_face_bs_sti_pain_b, %s2_face_bs_sti_pain_c, %s2_face_bs_sti_pain_d ] );
                else if ( issubstr( self.headmodel, "alpay" ) )
                    var_2 = common_scripts\utility::random( [ %s2_face_bs_cro_pain_a, %s2_face_bs_cro_pain_b, %s2_face_bs_cro_pain_c, %s2_face_bs_cro_pain_d ] );
                else
                    var_2 = common_scripts\utility::random( [ %s2_face_bs_pain_a, %s2_face_bs_pain_b, %s2_face_bs_pain_c, %s2_face_bs_pain_d ] );
            }
            else
                var_2 = common_scripts\utility::random( [ %s2_face_pain_a, %s2_face_pain_b, %s2_face_pain_c, %s2_face_pain_d ] );

            break;
        case "death":
            if ( var_1 )
            {
                if ( issubstr( self.headmodel, "jduhamel" ) )
                    var_2 = common_scripts\utility::random( [ %s2_face_bs_pie_death_a, %s2_face_bs_pie_death_b, %s2_face_bs_pie_death_c, %s2_face_bs_pie_death_d ] );
                else if ( issubstr( self.headmodel, "jpierce" ) )
                    var_2 = common_scripts\utility::random( [ %s2_face_bs_tur_death_a, %s2_face_bs_tur_death_b, %s2_face_bs_tur_death_c, %s2_face_bs_tur_death_d ] );
                else if ( issubstr( self.headmodel, "jtucker" ) )
                    var_2 = common_scripts\utility::random( [ %s2_face_bs_zus_death_a, %s2_face_bs_zus_death_b, %s2_face_bs_zus_death_c, %s2_face_bs_zus_death_d ] );
                else if ( issubstr( self.headmodel, "kcoubal" ) )
                    var_2 = common_scripts\utility::random( [ %s2_face_bs_sti_death_a, %s2_face_bs_sti_death_b, %s2_face_bs_sti_death_c, %s2_face_bs_sti_death_d ] );
                else if ( issubstr( self.headmodel, "alpay" ) )
                    var_2 = common_scripts\utility::random( [ %s2_face_bs_cro_death_a, %s2_face_bs_cro_death_b, %s2_face_bs_cro_death_c, %s2_face_bs_cro_death_d ] );
                else
                    var_2 = common_scripts\utility::random( [ %s2_face_bs_death_a, %s2_face_bs_death_b, %s2_face_bs_death_c, %s2_face_bs_death_d ] );
            }
            else
                var_2 = common_scripts\utility::random( [ %s2_face_death_a, %s2_face_death_b, %s2_face_death_c, %s2_face_death_d ] );

            break;
        default:
            return;
    }

    thread animscripts\face::_id_7497( var_2, undefined, 0.5 );
}

_id_9400()
{
    if ( self._id_0F48 != "soldier" )
        return;

    self _meth_813D( %head, 0.2 );
    self _meth_813D( %s2_head_add, 0.2 );
}

_id_0E4D( var_0 )
{
    if ( var_0 )
    {
        self _meth_8146( %scripted_talking, 1, 0.4 );
        self _meth_813D( %scripted_talking_no_sgx, 0.2 );
    }
    else
    {
        self _meth_8146( %scripted_talking_no_sgx, 5, 0.4 );
        self _meth_813D( %scripted_talking, 0.2 );
    }
}

_id_0DF0()
{
    self _meth_813D( %head, 0.2 );
    self _meth_813D( %s2_head_add, 0.2 );
    self _meth_813D( %scripted_talking, 0.2 );
    self _meth_813D( %scripted_talking_no_sgx, 0.2 );
}

_id_0E03( var_0 )
{
    self endon( "death" );

    if ( _func_0C1( self ) && !isalive( self ) )
        return;

    var_1 = 0.05;
    self notify( "endFacialAnim" );
    self endon( "endFacialAnim" );
    waittillframeend;
    var_2 = _id_455D();
    self _meth_8141( var_2, 1, 0, 1 );
    var_3 = isdefined( self.headmodel ) && _func_38C( self.headmodel );
    _id_0E4D( var_3 );
    _id_2F78();
    _id_859D( var_0, var_2, var_3 );
    var_1 = 0.3;
    _id_0DF0();
    _id_2F78( 0 );
}

_id_859D( var_0, var_1, var_2 )
{
    self endon( var_0 );

    for (;;)
    {
        wait 0.2;
        self _meth_813F( var_1, 1, 0, 1 );
        _id_0E4D( var_2 );
        _id_2F78();
    }
}

_id_95FC( var_0 )
{
    self endon( "death" );
    var_1 = _id_455D();
    self _meth_8141( var_1, 1, 0, 1 );
    var_2 = isdefined( self.headmodel ) && _func_38C( self.headmodel );
    _id_0E4D( var_2 );
    _id_2F78();
    wait( var_0 );
    var_3 = 0.3;
    _id_0DF0();
    _id_2F78( 0 );
}

_id_4741( var_0, var_1 )
{
    var_2 = var_0[1] - var_1[1];
    var_2 = _func_0DD( var_2 );
    return var_2;
}

_id_5ED0( var_0, var_1 )
{
    self notify( "lookline" );
    self endon( "lookline" );
    self endon( var_1 );
    self endon( "death" );

    for (;;)
        waitframe();
}

_id_0E43( var_0, var_1, var_2 )
{
    var_3 = spawnstruct();
    var_3._id_005C = var_0.size;

    foreach ( var_5 in var_0 )
        thread _id_7AA2( var_5, var_1, var_2, var_3 );

    while ( var_3._id_005C )
        var_3 waittill( "reached_goal" );

    self notify( "stopReachIdle" );
}

_id_7AA2( var_0, var_1, var_2, var_3 )
{
    _id_0E45( var_0, var_1 );
    var_3._id_005C--;
    var_3 notify( "reached_goal" );

    if ( var_3._id_005C > 0 )
        _id_0E23( var_0, var_2, "stopReachIdle" );
}

_id_2CD6( var_0, var_1, var_2, var_3 )
{
    if ( _func_066( var_3, "dialog" ) )
        self waittillmatch( "face_done_" + var_0, "dialog" );

    if ( var_1 )
        animscripts\face::_id_807B( undefined, var_2, 1.0 );
    else
        animscripts\face::_id_807B( undefined, var_2, 1.0, "single dialogue" );
}

_id_23E1( var_0, var_1, var_2 )
{
    var_0 endon( "death" );
    var_0 waittillmatch( var_1, "end" );
    var_3 = 0.3;
    var_0 _id_0DF0();
    _id_2F78( 0 );
}

_id_0E82( var_0, var_1, var_2 )
{
    var_3 = _id_40A5( var_2 );
    var_4 = var_3["origin"];
    var_5 = var_3["angles"];
    common_scripts\utility::_id_0FB2( var_0, ::_id_8593, var_1, var_4, var_5 );
}

_id_0E83( var_0, var_1, var_2 )
{
    var_3[0] = var_0;
    _id_0E82( var_3, var_1, var_2 );
}

_id_8593( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_6 = undefined;

    if ( isdefined( var_3 ) )
        var_6 = var_3;
    else
        var_6 = self._id_0EC4;

    if ( isdefined( var_4 ) && var_4 )
        var_7 = level._id_80C5[var_6][var_0][0];
    else if ( _func_0C0( level._id_80C5[var_6][var_0] ) )
        var_7 = common_scripts\utility::random( level._id_80C5[var_6][var_0] );
    else
        var_7 = level._id_80C5[var_6][var_0];

    var_8 = _func_06D( var_1, var_2, var_7 );
    var_9 = _func_06E( var_1, var_2, var_7 );

    if ( isdefined( var_5 ) && var_5 != 0 )
    {
        var_10 = _func_083( var_7, 0, var_5 );
        var_11 = _func_212( var_7, 0, var_5 );
        var_12 = _func_111( var_8, var_9, ( 0, 0, 0 ), ( 0, 0, 0 ), var_10, var_11 );
        var_8 = var_12["origin"];
        var_9 = var_12["angles"];
    }

    if ( _func_0C1( self ) )
    {
        if ( isdefined( self._id_0E81 ) )
            var_8 = _id_0321::_id_4883( var_8 );

        self _meth_81C2( var_8, var_9 );
    }
    else if ( isdefined( self._id_003B ) && self._id_003B == "script_vehicle" )
        self _meth_8279( var_8, var_9 );
    else
    {
        self.origin = var_8;
        self.angles = var_9;
    }
}

_id_0DEC( var_0, var_1 )
{
    var_2 = [];
    var_2["guy"] = self;
    var_2["entity"] = self;
    return var_2;
}

_id_0DEB( var_0, var_1 )
{
    var_2 = [];
    var_2["guy"] = self;
    var_2["entity"] = var_0;
    var_2["tag"] = var_1;
    return var_2;
}

_id_0971()
{
    if ( !isdefined( self._id_0EE5 ) )
        self._id_0EE5 = [];

    var_0 = 0;

    for ( var_1 = 0; var_1 < level._id_0EE5.size; var_1++ )
    {
        if ( self == level._id_0EE5[var_1] )
        {
            var_0 = 1;
            break;
        }
    }

    if ( !var_0 )
        level._id_0EE5[level._id_0EE5.size] = self;
}

_id_0E6A( var_0, var_1, var_2 )
{
    var_0 thread _id_0E69( var_1, var_2 );
}

_id_0E68( var_0, var_1, var_2 )
{
    common_scripts\utility::_id_0FB2( var_0, ::_id_0E69, var_1, var_2 );
}

_id_0E69( var_0, var_1, var_2 )
{
    var_3 = undefined;

    if ( isdefined( var_2 ) )
        var_3 = var_2;
    else
        var_3 = self._id_0EC4;

    var_4 = _id_0321::_id_4418( var_0, var_3 );

    if ( _func_0C0( var_4 ) )
        var_4 = var_4[0];

    self _meth_810B( "single anim", var_4, 1, 0, var_1 );
}

_id_0E6B( var_0, var_1, var_2 )
{
    common_scripts\utility::_id_0FB2( var_0, ::_id_0E66, var_1, var_2 );
}

_id_0E66( var_0, var_1 )
{
    var_2 = _id_0321::_id_4417( var_0 );
    self _meth_8111( var_2, var_1 );
}

_id_5B14( var_0, var_1 )
{
    if ( !isdefined( self._id_5B13 ) )
    {
        self._id_5B13 = gettime();
        return;
    }

    var_2 = gettime();

    if ( self._id_5B13 == var_2 )
    {
        self endon( "death" );
        waitframe();
    }

    self._id_5B13 = var_2;
}

_id_844D( var_0, var_1 )
{
    if ( _id_0290::_id_0AAE() )
        return;

    var_0._id_92EB = level._id_80C5[var_0._id_0EC4][var_1];
}

_id_2782( var_0, var_1, var_2, var_3, var_4 )
{
    if ( !isdefined( var_3 ) )
        var_3 = "generic";
    else
        level._id_80C8[var_3] = var_0;

    var_5 = spawnstruct();
    var_5._id_0EEB = var_0;
    var_5.model = var_4;

    if ( isdefined( var_4 ) )
        level._id_80CD[var_3] = var_4;

    if ( isdefined( var_2 ) )
        level._id_80C5[var_3][var_1] = var_2;

    var_5._id_0EC4 = var_3;
    var_5._id_0E67 = var_1;
    level._id_28EC = var_5;
}
