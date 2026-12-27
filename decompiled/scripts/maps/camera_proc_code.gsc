// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_89E2()
{
    level._id_9142["camstyle_boat_intro"] = _id_095C( level.player.origin, 15, 10, 5, 3, 0.01, 0.01, 0, 0.5, 0.3, 0.7, 0, 5.0, 0.5, 0.75, 0, 0.4 );
    level._id_9142["camstyle_beach_prone_idle"] = _id_095C( level.player.origin, 0.1, 0.1, 0.1, 6, 0.01, 0.01, 0, 0.8, 0.8, 0.0, 0, 0.2, 0.2, 0.75, 0, 0.4 );
    level._id_9142["camstyle_beach_idle"] = _id_095C( level.player.origin, 0.2, 0.2, 0.2, 6, 0.5, 0.5, 0, 1, 1, 0.0, 0, 0.5, 1.0, 0.75, 0, 0.4 );
    level._id_9142["camstyle_beach_panic_idle"] = _id_095C( level.player.origin, 0.3, 0.3, 0.3, 8, 0.2, 3, 0, 1.5, 1.25, 0.0, 0, 0.5, 1.0, 0.75, 0, 0.7 );
    level._id_9142["camstyle_beach_sprinting"] = _id_095C( level.player.origin, 1, 1, 1, 99999, 0.5, 1, 0, 1.5, 1, 0.8, 0, 3.33, ( 8, 0.5, 0 ), 0.9, 0, 0.5 );
    level._id_9142["default_flinch_nonads"] = _id_095C( level.player.origin, 3.0, 0.0, 0.0, 0.5, 0.05, 0.3, 0, 3.0, 3.0, 3.0, 1, 1.7, ( 5, 0, 0 ), 0.7, 1 );
    level._id_9142["default_flinch_ads"] = _id_095C( level.player.origin, 3.0, 0.0, 0.0, 0.5, 0.05, 0.3, 0, 3.0, 3.0, 3.0, 1, 1.7, ( 0, 0, 0 ), 0.7, 1 );
    level._id_80F1["DEFAULT_FLINCH_SET"]["ads_idle"] = "default_flinch_ads";
    level._id_80F1["DEFAULT_FLINCH_SET"]["default"] = "default_flinch_nonads";
    level._id_80F1["normandy_beach"]["idle_prone"] = "camstyle_beach_prone_idle";
    level._id_80F1["normandy_beach"]["default"] = "camstyle_beach_idle";
    level._id_80F1["normandy_beach"]["moving_crouch"] = "camstyle_beach_panic_idle";
    level._id_80F1["normandy_beach"]["sprinting_crouch"] = "camstyle_beach_panic_idle";
    level._id_80F1["normandy_beach"]["sprinting"] = "camstyle_beach_sprinting";
    level._id_80F1["DEFAULT_SET"]["sprinting"] = _id_095C( level.player.origin, 0.1, 0, 0.5, 3, 0.1, 1, 0, 1.665, 0.0, 1.665, 0, 3.33, ( 8, 0.5, 0 ), 0.9, 1, 0.5 );
    level._id_80F1["DEFAULT_SET"]["walking"] = _id_095C( level.player.origin, 0, 0, 0, 99999, 0.75, 1, 0, 1.5, 0.0, 0.75, 1, 2.5, ( 1, 0.5, 0 ), 0.9, 0, 0.7 );
    level._id_80F1["DEFAULT_SET"]["moving_crouch"] = _id_095C( level.player.origin, 0, 0, 1, 99999, 0.2, 0.5, 0, 1.5, 0.0, 0.75, 1, 1, ( 2.5, 1, 0 ), 0.9, 0, 0.7 );
    level._id_80F1["DEFAULT_SET"]["idle_prone"] = _id_095C( level.player.origin, 0.1, 0.1, 0.1, 99999, 0.05, 0.05, 0, 0.1, 0.1, 0.1, 0, 0, 0.0, 0.0, 0 );
    level._id_80F1["DEFAULT_SET"]["idle_crouch"] = _id_095C( level.player.origin, 0.4, 0.4, 0.4, 4, 0.5, 0.5, 0, 0.1, 0.1, 0.0, 0, 0.1, 0.1, 0.75, 0, 0.5 );
    level._id_80F1["DEFAULT_SET"]["idle_stand"] = _id_095C( level.player.origin, 0.75, 0.1, 0.15, 1.5, 0.3, 0.5, 0, 0.3, 0.15, 0.0, 0, 0.25, 0.25, 0.75, 0, 0.5 );
    level._id_80F1["DEFAULT_SET"]["moving_prone"] = _id_095C( level.player.origin, 0, 3, 0, 4, 1.0, 0.5, 0, 0.3, 0.3, 0.0, 0, 1.0, 1.0, 0.75, 1, 0.5 );
    level._id_80F1["DEFAULT_SET"]["jumping"] = _id_095C( level.player.origin, 2, 0, 0.5, 4, 0.2, 0.5, 0, 0.7, 0.3, 0.5, 0, 1.0, 1.0, 0.75, 1, 0.5 );
    level._id_80F1["DEFAULT_SET"]["sprint_jumping"] = "jumping";
    level._id_80F1["DEFAULT_SET"]["boost_jumping"] = "jumping";
    level._id_80F1["DEFAULT_SET"]["boost_sliding"] = _id_095C( level.player.origin, 1, 3, 3, 4, 0.2, 0.5, 0, 4, 2.0, 2.0, 0, 1.0, 1.0, 0.75, 1, 0.5 );
    level._id_80F1["DEFAULT_SET"]["sprint_sliding"] = "boost_sliding";
    level._id_80F1["DEFAULT_SET"]["ads_idle"] = _id_095C( level.player.origin, 0, 0, 0, 0.75, 0.05, 0.5, 0, 0.0, 0.0, 0.0, 0, 0.4, 0.15, 0.75, 1, 0.5 );
    level._id_80F1["DEFAULT_SET"]["ads_firing"] = _id_095C( level.player.origin, 0, 0, 0, 1, 0.05, 0.75, 0, 0.0, 0.0, 0.0, 0, 0.7, 0.7, 0.75, 1, 0.7 );
    level._id_80F1["DEFAULT_SET"]["default"] = "noshake";
    level._id_9140["ads_firing"] = [ "ads_idle", "idle_prone", "idle_crouch", "idle_stand" ];
    level._id_9140["ads_idle"] = [ "idle_prone", "idle_crouch", "idle_stand" ];
}

_id_1EA3( var_0 )
{
    _id_1EA1( var_0 );
    level.player endon( "kill_camera_proc_do_shake" );

    for (;;)
    {
        var_1 = level.player _meth_83F2();

        if ( !isdefined( var_1 ) )
            break;
        else
            waitframe();
    }

    thread _id_1EAA();
}

_id_1EA4( var_0 )
{
    _id_1EA1( var_0 );
    level.player endon( "kill_camera_proc_do_shake" );

    for (;;)
    {
        var_1 = level.player getcurrentweapon();

        if ( isdefined( var_1 ) && var_1 != "none" )
            break;
        else
            waitframe();
    }

    thread _id_1EAA();
}

_id_1EA5( var_0, var_1 )
{
    _id_1EA1( var_0 );
    level.player endon( "kill_camera_proc_do_shake" );
    wait( var_1 );
    thread _id_1EAA();
}

_id_1EA2( var_0, var_1, var_2, var_3 )
{
    _id_1EA1( var_0 );
    level.player endon( "kill_camera_proc_do_shake" );

    if ( var_3 )
        var_1 endon( "death" );

    var_1 waittill( var_2 );
    thread _id_1EAA();
}

_id_1EA8( var_0, var_1 )
{
    _id_1EA6( var_0 );
    level.player endon( "kill_camera_proc_do_shake" );
    wait( var_1 );
    thread _id_1EAA();
}

_id_1EA7( var_0, var_1, var_2, var_3 )
{
    _id_1EA6( var_0 );
    level.player endon( "kill_camera_proc_do_shake" );

    if ( var_3 )
        var_1 endon( "death" );

    var_1 waittill( var_2 );
    thread _id_1EAA();
}

_id_1EA6( var_0 )
{
    thread _id_1EAA();
    level._id_80F3 = var_0;
}

_id_1EA1( var_0 )
{
    thread _id_1EAA();
    level._id_80F1["scripted_shake"]["default"] = var_0;
}

_id_1EAA()
{
    level.player notify( "kill_camera_proc_do_shake" );
    level._id_80F3 = "none";
    level._id_80F1["scripted_shake"] = undefined;
}

_id_8554( var_0 )
{
    var_1 = 3.0;
    var_2 = 0.0;
    var_3 = 0.0;
    var_4 = 0.5;
    var_5 = 0.05;
    var_6 = 0.3;
    var_7 = 0;
    var_8 = 3.0;
    var_9 = 3.0;
    var_10 = 3.0;
    var_11 = 1.0;
    var_12 = 15.0;
    var_13 = 0.0;
    var_14 = 4.0;
    var_15 = 5;
    var_16 = 2.0;
    var_17 = 1.7;
    var_18 = 1;
    var_19 = 0.7;
    var_20 = 3.0;
    var_21 = 0.0;
    var_22 = 0.0;
    var_23 = 0.5;
    var_24 = 0.05;
    var_25 = 0.3;
    var_26 = 0;
    var_27 = 3.0;
    var_28 = 3.0;
    var_29 = 3.0;
    var_30 = 1.0;
    var_31 = 15.0;
    var_32 = 0.0;
    var_33 = 4.0;
    var_34 = 5;
    var_35 = 2.0;
    var_36 = 1.7;
    var_37 = 1;
    var_38 = 0.7;
    var_39 = _id_4321( "default", var_0 );
    var_40 = _id_4321( "ads_idle", var_0 );

    if ( !isdefined( var_40 ) )
        var_40 = _id_4321( "ads_firing", var_0 );

    _func_0C8( "4296", 1 );

    if ( _id_02BA::_id_505C() )
    {
        _id_847B( "431", var_39._id_8084, var_40._id_8084, var_1, var_20 );
        _id_847B( "3590", var_39._id_8089, var_40._id_8089, var_2, var_21 );
        _id_847B( "1670", var_39._id_8085, var_40._id_8085, var_3, var_22 );
        _id_847B( "1793", var_39.duration, var_40.duration, var_4, var_23 );
        _id_847B( "383", var_39._id_3513, var_40._id_3513, var_5, var_24 );
        _id_847B( "3228", var_39._id_3512, var_40._id_3512, var_6, var_25 );
        _id_847B( "1740", var_39.radius, var_40.radius, var_7, var_26 );
        _id_847B( "3432", var_39._id_3E9B, var_40._id_3E9B, var_8, var_27 );
        _id_847B( "220", var_39._id_3E9D, var_40._id_3E9D, var_9, var_28 );
        _id_847B( "694", var_39._id_3E9C, var_40._id_3E9C, var_10, var_29 );
        _id_847B( "3352", var_39.exponent, var_40.exponent, var_11, var_30 );
        _id_847B( "3226", var_39._id_3105, var_40._id_3105, -1, -1 );
        _id_847B( "748", var_39._id_9C90, var_40._id_9C90, var_12, var_31 );
        _id_847B( "1422", var_39._id_9C8F, var_40._id_9C8F, var_13, var_32 );
        _id_847B( "1462", var_39._id_9C8E, var_40._id_9C8E, var_14, var_33 );
        _id_847B( "2887", var_39._id_9C8D, var_40._id_9C8D, var_15, var_34 );
        _id_847B( "5631", var_39._id_9C87, var_40._id_9C87, var_16, var_35 );
        _id_847B( "2344", var_39._id_9C5E, var_40._id_9C5E, var_17, var_36 );
        _id_847B( "2003", var_39._id_32B6, var_40._id_32B6, -1, -1 );
        _id_847B( "4909", var_39._id_9C91, var_40._id_9C91, var_19, var_38 );
    }
}

_id_847B( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = undefined;
    var_6 = undefined;

    if ( isdefined( var_1 ) )
        var_5 = var_1;
    else
        var_5 = var_3;

    if ( isdefined( var_2 ) )
        var_6 = var_2;
    else
        var_6 = var_4;

    _func_0C8( var_0, var_5 + " " + var_6 );
}

main()
{
    setdvar( "camera_procs", 1 );
    setdvar( "camera_procs_debug", 0 );
    _id_89E2();
    level._id_80F3 = "none";
    _id_89B6();
    thread _id_8554( "DEFAULT_FLINCH_SET" );
    level.player thread _id_2E4E();
    level.player thread _id_2E4B();
    level.player thread _id_1EAC();
    level.player thread _id_29A3();
}

_id_095C( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11, var_12, var_13, var_14, var_15, var_16, var_17 )
{
    var_18 = spawnstruct();

    if ( isdefined( var_5 ) && var_5 < 0.05 && var_5 > 0.0 )
        var_5 = 0.05;

    if ( isdefined( var_6 ) && var_6 < 0.05 && var_6 > 0.0 )
        var_6 = 0.05;

    var_18._id_8F51 = var_0;
    var_18._id_8084 = var_1;
    var_18._id_8089 = var_2;
    var_18._id_8085 = var_3;
    var_18.duration = var_4;
    var_18._id_3513 = var_5;
    var_18._id_3512 = var_6;
    var_18.radius = var_7;
    var_18._id_3E9B = var_8;
    var_18._id_3E9D = var_9;
    var_18._id_3E9C = var_10;
    var_18._id_3DD5 = var_16;
    var_18._id_8C91 = var_17;

    if ( _func_2A2( var_18._id_8C91 ) )
    {

    }
    else if ( isdefined( var_18._id_8C91 ) && !_func_0C0( var_18._id_8C91 ) && _func_031( var_18._id_8C91 ) )
        var_18._id_8C91 = [ var_18._id_8C91 ];

    var_18._id_3105 = var_15;

    if ( isdefined( var_11 ) )
    {
        var_18._id_32B6 = var_11;

        if ( isdefined( var_12 ) )
            var_18._id_9C5D = var_12;
        else
            var_18._id_9C5D = var_8;

        if ( !isdefined( var_18._id_9C5D ) )
            var_18._id_9C5D = 1.0;

        if ( isdefined( var_13 ) && _func_296( var_13 ) )
        {
            var_18._id_9C90 = var_13[0];
            var_18._id_9C8F = var_13[1];
            var_18._id_9C8E = var_13[2];
        }
        else if ( isdefined( var_13 ) && _func_2A2( var_13 ) )
        {
            var_18._id_9C90 = var_13;
            var_18._id_9C8F = var_13;
            var_18._id_9C8E = var_13;
        }
        else
        {
            var_18._id_9C90 = 1.0;
            var_18._id_9C8F = 1.0;
            var_18._id_9C8E = 1.0;
        }

        if ( isdefined( var_14 ) )
            var_18._id_9C91 = var_14;
        else
            var_18._id_9C91 = 0.75;
    }

    return var_18;
}

_id_4320( var_0, var_1, var_2 )
{
    var_3 = _id_095D( var_0, var_1, var_2 );
    var_3.duration = 99999;
    var_3._id_3513 = 0.5;
    return var_3;
}

_id_095D( var_0, var_1, var_2 )
{
    var_3 = _id_4321( var_1, var_0 );

    if ( !_id_57C8( var_3 ) )
        return;

    var_4 = var_3._id_8089;

    if ( isdefined( var_4 ) )
        var_4 = var_4 * var_2;

    var_5 = var_3._id_8084;

    if ( isdefined( var_5 ) )
        var_5 = var_5 * var_2;

    var_6 = var_3._id_8085;

    if ( isdefined( var_6 ) )
        var_6 = var_6 * var_2;

    var_7 = var_3._id_9C8E;

    if ( isdefined( var_7 ) )
        var_7 = var_7 * var_2;

    var_8 = var_3._id_9C90;

    if ( isdefined( var_8 ) )
        var_8 = var_8 * var_2;

    var_9 = var_3._id_9C8F;

    if ( isdefined( var_9 ) )
        var_9 = var_9 * var_2;

    var_10 = ( var_9, var_8, var_7 );
    var_11 = _id_095C( var_3._id_8F51, var_5, var_4, var_6, var_3.duration, var_3._id_3513, var_3._id_3512, var_3.radius, var_3._id_3E9B, var_3._id_3E9D, var_3._id_3E9C, var_3._id_32B6, var_3._id_9C5D, var_10, var_3._id_9C91, var_3._id_3105, undefined );
    return var_11;
}

_id_89B6()
{
    level._id_80F2 = [];

    foreach ( var_3, var_1 in level._id_80F1 )
    {
        if ( issubstr( var_3, "health" ) )
        {
            var_2 = strtok( var_3, "_" );
            level._id_80F2[level._id_80F2.size] = _func_0AD( var_2[1] );
        }
    }

    _id_8F22();
}

_id_8F22()
{
    for ( var_0 = 0; var_0 < level._id_80F2.size - 1; var_0++ )
    {
        for ( var_1 = 0; var_1 < level._id_80F2.size - 1 - var_0; var_1++ )
        {
            if ( level._id_80F2[var_1 + 1] < level._id_80F2[var_1] )
            {
                var_2 = level._id_80F2[var_1];
                level._id_80F2[var_1] = level._id_80F2[var_1 + 1];
                level._id_80F2[var_1 + 1] = var_2;
            }
        }
    }
}

_id_4C14()
{
    return level.player._id_1EA9;
}

_id_2E4B()
{
    level.player._id_1EA9 = 0;
    var_0 = -1;

    for (;;)
    {
        var_1 = 0;
        var_2 = level.player.health / level.player.maxhealth;

        if ( var_2 != var_0 )
        {
            foreach ( var_4 in level._id_80F2 )
            {
                if ( var_2 <= var_4 && var_0 > var_4 || var_0 <= var_4 && var_2 > var_4 )
                {
                    level.player._id_1EA9 = 1;
                    waitframe();
                    waittillframeend;
                    level.player._id_1EA9 = 0;
                    var_1 = 1;
                    break;
                }
            }
        }

        var_0 = var_2;

        if ( var_1 )
            continue;

        waitframe();
    }
}

_id_4316()
{
    var_0 = undefined;

    if ( isdefined( level._id_80F1["scripted_shake"] ) && level._id_80F1["scripted_shake"].size == 1 )
    {
        var_1 = getarraykeys( level._id_80F1["scripted_shake"] );
        return "scripted_shake";
    }

    if ( level._id_80F3 != "none" )
        return level._id_80F3;

    return "none";
}

_id_8B56()
{
    if ( level.player _meth_8347() )
        return 0;

    if ( isdefined( level.player _meth_83F2() ) )
    {
        if ( _id_4316() == "none" )
            return 0;
    }

    if ( getdvarfloat( "3078" ) != 1.0 )
        return 0;

    return 1;
}

_id_1EAC()
{
    var_0 = "-1";
    var_1 = 0;
    var_2 = "none";
    var_3 = "none";
    var_4 = -1;
    var_5 = -1;
    wait 1;

    for (;;)
    {
        var_4 = getdvarint( "camera_procs" );
        var_2 = _id_4316();

        if ( var_4 == 1 )
        {
            var_6 = _id_8B56();
            var_7 = var_6 != var_1;

            if ( var_6 )
            {
                var_8 = _id_4131( var_0 );
                var_9 = var_2 != var_3;

                if ( var_7 || var_8 != var_0 || var_4 != var_5 || _id_A9BE() || _id_4C14() || var_9 )
                    _id_9559( var_8, var_0 );

                var_0 = var_8;
            }
            else if ( var_7 && !var_6 )
                _id_5A1E();

            var_1 = var_6;
        }

        if ( var_5 == 1 )
        {
            if ( var_4 == 0 )
                _id_5A1E();
            else if ( var_4 == -1 )
                _id_5A1E( 0 );
        }

        var_5 = var_4;
        var_3 = var_2;
        waitframe();
    }
}

_id_5A1E( var_0 )
{
    level notify( "killshake" );

    if ( !isdefined( var_0 ) || var_0 == 1 )
        _func_2C8( 0.1, "player_ambient" );
}

_id_8B74( var_0, var_1, var_2 )
{
    if ( isdefined( var_0._id_3DD5 ) && isdefined( var_2 ) && isdefined( level._id_9140[var_2] ) && common_scripts\utility::_id_0F79( level._id_9140[var_2], var_1 ) )
        return 1;

    return 0;
}

_id_30C3( var_0, var_1 )
{
    level notify( "killshake" );
    level endon( "killshake" );
    _func_2C8( 0.1, "player_ambient" );

    if ( 1 )
        wait 0.1;

    if ( !_id_8B56() )
        return;

    var_2 = 1;
    var_3 = _id_4322();
    var_4 = level.player _id_4321( var_0, var_3 );

    if ( !_id_57C8( var_4 ) )
    {
        _func_2C8( undefined, "player_ambient" );
        return;
    }

    if ( _id_8B74( var_4, var_0, var_1 ) )
    {
        var_4 = _id_4320( var_3, var_0, var_4._id_3DD5 );
        var_2++;
    }

    for (;;)
    {
        if ( isdefined( var_4._id_32B6 ) )
            _func_2CC( var_4._id_8F51, var_4._id_8084, var_4._id_8089, var_4._id_8085, var_4.duration, var_4._id_3513, var_4._id_3512, var_4.radius, var_4._id_3E9B, var_4._id_3E9D, var_4._id_3E9C, undefined, var_4._id_3105, var_4._id_9C90, var_4._id_9C8F, var_4._id_9C8E, var_4._id_9C5D, var_4._id_32B6, 2, 2.0, var_4._id_9C91, "player_ambient" );
        else
            _func_221( var_4._id_8F51, var_4._id_8084, var_4._id_8089, var_4._id_8085, var_4.duration, var_4._id_3513, var_4._id_3512, var_4.radius, var_4._id_3E9B, var_4._id_3E9D, var_4._id_3E9C, undefined, "player_ambient" );

        var_5 = _id_43CD( var_4 );

        if ( isdefined( var_4._id_3DD5 ) )
            var_4 = _id_4320( var_3, var_0, var_4._id_3DD5 );
        else
        {
            var_2++;
            var_4 = level._id_80F1[var_3][var_0 + "_" + var_2];
        }

        if ( !isdefined( var_4 ) )
            break;
        else
            wait( var_5 );
    }
}

_id_43CD( var_0 )
{
    var_1 = var_0.duration;

    if ( !isdefined( var_1 ) )
        var_1 = 99999;

    if ( 0 )
    {
        if ( isdefined( var_0._id_3512 ) )
            var_1 = var_1 - var_0._id_3512;
    }

    if ( var_1 <= 0 )
        var_1 = 0.05;

    return var_1;
}

_id_4322()
{
    var_0 = undefined;
    var_1 = undefined;
    var_2 = 0;
    var_3 = "";
    var_4 = _id_4316();

    if ( var_4 != "none" )
        return var_4;

    var_5 = level.player.health / level.player.maxhealth;

    foreach ( var_7 in level._id_80F2 )
    {
        if ( var_5 < var_7 )
        {
            var_0 = "health_" + var_7;
            return var_0;
        }
    }

    var_9 = self getcurrentweapon( 0 );

    if ( !isdefined( var_9 ) || var_9 == "none" )
        var_9 = "noweapon";

    if ( isdefined( var_9 ) )
    {
        foreach ( var_12, var_11 in level._id_80F1 )
        {
            if ( issubstr( var_9, var_12 ) )
            {
                var_2++;
                var_3 = var_3 + " " + var_12;
                var_1 = var_12;
            }
        }
    }

    if ( isdefined( var_1 ) )
        return var_1;

    return "DEFAULT_SET";
}

_id_4321( var_0, var_1 )
{
    if ( _func_0C0( level._id_80F1[var_1] ) )
    {
        var_2 = level._id_80F1[var_1][var_0];

        if ( _id_57C8( var_2 ) )
            return level._id_80F1[var_1][var_0];
        else if ( _id_57C7( var_2 ) )
        {
            if ( var_2 == "noshake" )
                return "noshake";

            if ( isdefined( level._id_9142[var_2] ) )
                return level._id_9142[var_2];
            else
                return _id_4321( var_2, var_1 );
        }
        else if ( isdefined( level._id_80F1[var_1]["default"] ) )
            return _id_4321( "default", var_1 );
        else
        {

        }
    }
    else if ( level._id_80F1[var_1] == "noshake" )
        return "noshake";
    else
    {

    }

    return undefined;
}

_id_57C8( var_0 )
{
    if ( !isdefined( var_0 ) )
        return 0;

    if ( _func_031( var_0 ) )
        return 0;

    if ( isdefined( var_0._id_3513 ) )
        return 1;
    else
        return 0;
}

_id_57C7( var_0 )
{
    return isdefined( var_0 ) && _func_031( var_0 );
}

_id_9559( var_0, var_1 )
{
    thread _id_30C3( var_0, var_1 );
}

_id_5613( var_0 )
{
    var_1 = level.player _meth_833D();
    var_2 = var_1[0] * var_1[0] + var_1[1] * var_1[1];
    return var_2 > var_0 * var_0;
}

_id_4131( var_0 )
{
    if ( self _meth_8127() && level.player _meth_8343() )
        var_1 = "ads_firing";
    else if ( level.player _meth_8343() )
        var_1 = "ads_idle";
    else
    {
        var_2 = _func_0E5( self _meth_82F9() ) > 0.1936;

        if ( self _meth_8439() )
            var_1 = "sprint_sliding";
        else if ( var_2 && level.player _meth_8178() == "prone" && _id_5613( 35 ) )
            var_1 = "sprinting_prone";
        else if ( var_2 && self _meth_83DD() && level.player _meth_8178() == "crouch" && _id_5613( 3.0 ) )
            var_1 = "sprinting_crouch";
        else if ( var_2 && level.player _meth_8178() == "prone" && _id_5613( 3.0 ) )
            var_1 = "moving_prone";
        else if ( var_2 && level.player _meth_8178() == "crouch" && _id_5613( 3.0 ) )
            var_1 = "moving_crouch";
        else if ( level.player _meth_8178() == "crouch" )
            var_1 = "idle_crouch";
        else if ( level.player _meth_8178() == "prone" )
            var_1 = "idle_prone";
        else if ( self _meth_83B9() )
            var_1 = "boost_jumping";
        else if ( self _meth_83B8() && ( var_0 == "sprinting" || var_0 == "sprint_jumping" ) )
            var_1 = "sprint_jumping";
        else if ( self _meth_83B8() )
            var_1 = "jumping";
        else if ( self _meth_83DD() && _id_5613( 3.0 ) )
            var_1 = "sprinting";
        else if ( self _meth_82E4() )
            var_1 = "mantling";
        else if ( self _meth_851C() )
            var_1 = "dodging";
        else if ( var_2 && _id_5613( 3.0 ) )
            var_1 = "walking";
        else
            var_1 = "idle_stand";
    }

    return var_1;
}

_id_A9BE()
{
    return level.player._id_1EAB;
}

_id_2E4E()
{
    level.player._id_1EAB = 0;

    for (;;)
    {
        level.player waittill( "weapon_change" );
        level.player._id_1EAB = 1;
        waitframe();
        waittillframeend;
        level.player._id_1EAB = 0;
    }
}

_id_29A3()
{
    setdvar( "g_knockback_scripted", 0.0 );
    thread _id_29A4();
}

_id_29A4()
{
    level.player endon( "death" );
    var_0 = level.player getcurrentweapon();

    for (;;)
    {
        level.player waittill( "damage", var_1, var_2, var_3, var_4, var_5 );

        if ( !isdefined( var_3 ) && isdefined( var_2 ) )
            var_3 = level.player.origin - var_2.origin;
        else if ( !isdefined( var_3 ) )
            var_3 = -1 * anglestoforward( level.player.angles );

        var_3 = vectornormalize( var_3 );
        level.player._id_2999 = var_3;

        if ( getdvarfloat( "g_knockback_scripted", 0.0 ) == 0.0 )
        {
            waitframe();
            continue;
        }

        if ( var_5 == "MOD_MELEE" )
        {
            var_6 = getdvarfloat( "g_knockback_scripted" );
            _id_30BE( var_3, var_6 );
        }
    }
}

_id_30BE( var_0, var_1 )
{
    var_0 = ( var_0[0], var_0[1], 0.0 );
    var_0 = vectornormalize( var_0 );
    level.player _meth_83DC( var_0 * var_1 );
    wait 0.5;
    level.player _meth_83DC( ( 0, 0, 0 ) );
}
