// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_7430( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 )
{
    if ( getdvarint( "player_notifications" ) == 0 )
        return;

    if ( !isdefined( level._id_0697 ) )
        return;

    if ( !isdefined( level._id_0697[var_0] ) )
        return;

    if ( isdefined( var_9 ) )
        return;

    if ( isdefined( var_8 ) )
        _func_327( &"on_player_notification", 9, var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 );
    else if ( isdefined( var_7 ) )
        _func_327( &"on_player_notification", 8, var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 );
    else if ( isdefined( var_6 ) )
        _func_327( &"on_player_notification", 7, var_0, var_1, var_2, var_3, var_4, var_5, var_6 );
    else if ( isdefined( var_5 ) )
        _func_327( &"on_player_notification", 6, var_0, var_1, var_2, var_3, var_4, var_5 );
    else if ( isdefined( var_4 ) )
        _func_327( &"on_player_notification", 5, var_0, var_1, var_2, var_3, var_4 );
    else if ( isdefined( var_3 ) )
        _func_327( &"on_player_notification", 4, var_0, var_1, var_2, var_3 );
    else if ( isdefined( var_2 ) )
        _func_327( &"on_player_notification", 3, var_0, var_1, var_2 );
    else if ( isdefined( var_1 ) )
        _func_327( &"on_player_notification", 2, var_0, var_1 );
    else
    {
        _func_327( &"on_player_notification", 1, var_0 );
        return;
    }
}

_id_3F1D()
{
    setdvarifuninitialized( "player_notifications", 1 );
    level._id_0698 = [];
    level._id_0698["WEAPON_PICKED_UP"] = ::_id_A8B4;
    level._id_0699 = [];
}

_id_7431()
{
    precachestring( &"on_player_notification" );

    if ( !isdefined( level._id_0697 ) )
    {
        var_0 = [];

        if ( _func_1B2( "sp/player_notifications.csv" ) )
        {
            _id_3F1D();
            var_1 = 0;

            for (;;)
            {
                var_2 = _func_1AE( "sp/player_notifications.csv", var_1, 0 );
                var_3 = _func_1AE( "sp/player_notifications.csv", var_1, 1 );

                if ( !isdefined( var_2 ) )
                    break;

                if ( var_3 == "" )
                    break;
                else if ( var_2 == "" )
                {
                    var_2 = _func_1AE( "sp/player_notifications.csv", var_1, 0 );
                    _func_18C( "PlayerNotifications_Init() failed to find event identifier.  Did you leave it blank?" );
                }
                else
                {
                    var_4 = spawnstruct();
                    var_4._id_38AB = var_2;
                    var_4._id_945F = _func_1AE( "sp/player_notifications.csv", var_1, 1 );
                    var_5 = _func_1AE( "sp/player_notifications.csv", var_1, 6 );

                    if ( var_5 != "y" && var_5 != "Y" )
                    {
                        var_0[var_2] = var_4;
                        var_6 = level._id_0698[var_2];

                        if ( isdefined( var_6 ) )
                            thread [[ var_6 ]]();

                        var_7 = _func_1AE( "sp/player_notifications.csv", var_1, 4 );

                        if ( isdefined( var_7 ) && var_7 != "" && var_7 != "undefined" )
                            _func_13F( var_7 );
                    }
                    else
                        var_8 = 0;

                    var_9 = [];
                    var_10 = 7;
                    var_11 = 12;

                    for ( var_8 = 0; var_8 < var_11 - var_10; var_8++ )
                    {
                        var_12 = _func_1AE( "sp/player_notifications.csv", var_1, var_10 + var_8 );

                        if ( var_12 != "" )
                            var_9[var_9.size] = var_12;
                    }

                    if ( var_9.size > 0 )
                        var_4._id_38CF = var_9;
                }

                var_1++;
            }

            _id_600F();
            waitframe();
            level._id_0697 = var_0;
        }
        else
            waitframe();
    }
}

_id_A8B5()
{
    level.player endon( "death" );

    for (;;)
    {
        level.player waittill( "weapon_taken", var_0 );

        if ( !isdefined( level._id_0699[var_0] ) )
        {
            level._id_0699[var_0] = -1;
            continue;
        }

        level._id_0699[var_0]--;
    }
}

_id_A770( var_0, var_1 )
{
    var_2 = common_scripts\utility::_id_A717( "pickup", "weapon_given" );
    var_3 = var_2[0];
    var_4 = undefined;
    var_5 = 0;
    var_6 = undefined;
    var_7 = undefined;

    if ( var_3 == "pickup" )
    {
        var_6 = var_2[1];

        if ( !isdefined( var_6 ) )
            var_4 = "none";
        else if ( _func_2C6( var_6.classname, "weapon_" ) )
            var_4 = getsubstr( var_6.classname, 7, 9999 );
        else
            var_4 = var_6.classname;

        var_7 = var_2[2];

        if ( isdefined( var_2[3] ) )
            var_5 = var_2[3];
    }
    else
        var_4 = var_2[1];

    return [ var_3, var_4, var_5, var_6, var_7 ];
}

_id_A8B4()
{
    level.player endon( "death" );
    thread _id_A8B5();

    for (;;)
    {
        [var_1, var_2, var_3] = level.player _id_A770( "pickup", "weapon_given" );

        if ( var_2 == "grenade" )
            continue;

        if ( var_1 == "weapon_given" )
        {
            if ( isdefined( level._id_0699[var_2] ) )
            {
                level._id_0699[var_2]++;

                if ( level._id_0699[var_2] <= 0 )
                    continue;
                else
                    level._id_0699[var_2] = undefined;
            }

            if ( var_2 == "medkit_sp" || var_2 == "medkit_quick_sp" || var_2 == "s1_unarmed_water" || var_2 == "enfieldno2_sp_hur_ending" )
                continue;

            if ( _func_2C6( var_2, "alt+" ) )
                continue;
        }

        var_4 = _func_1A9( var_2 );

        if ( var_4 == "grenade" || var_3 )
        {
            var_5 = spawnstruct();
            var_5 = _id_2689( var_5, var_2, 1 );
            _id_83D3( var_5 );
        }
        else
        {
            if ( isdefined( level._id_0697 ) && ( !isdefined( level._id_0697["WEAPON_PICKED_UP"]._id_38CF ) || common_scripts\utility::_id_0F79( level._id_0697["WEAPON_PICKED_UP"]._id_38CF, var_2 ) == 0 ) )
                _id_7430( "WEAPON_PICKED_UP", var_2 );

            _id_4A9E( var_2 );
        }
    }
}

_id_A8A1()
{
    level notify( "kill_watch_for_morale_tier_unlocks" );
    level endon( "kill_watch_for_morale_tier_unlocks" );
    level.player endon( "death" );
    var_0 = level.player _meth_82AA( "specialty_leadership1", 1 );
    var_1 = level.player _meth_82AA( "specialty_leadership2", 1 );
    var_2 = level.player _meth_82AA( "specialty_leadership3", 1 );

    for (;;)
    {
        var_3 = level.player _meth_82AA( "specialty_leadership1", 1 );
        var_4 = level.player _meth_82AA( "specialty_leadership2", 1 );
        var_5 = level.player _meth_82AA( "specialty_leadership3", 1 );

        if ( var_3 != var_0 && var_3 == 1 )
            _id_7430( "MORALE_TIER_1_UNLOCKED" );

        if ( var_4 != var_1 && var_4 == 1 )
            _id_7430( "MORALE_TIER_2_UNLOCKED" );

        if ( var_5 != var_2 && var_5 == 1 )
            _id_7430( "MORALE_TIER_3_UNLOCKED" );

        var_0 = var_3;
        var_1 = var_4;
        var_2 = var_5;
        waitframe();
    }
}

_id_5658( var_0 )
{
    var_1 = undefined;
    var_2 = undefined;
    var_3 = _func_1A3( var_0 );

    if ( !isdefined( var_3 ) )
        var_3 = 0;

    if ( _func_1D8( var_0 ) )
    {
        var_1 = level.player getweaponammoclip( var_0 );
        var_2 = _func_1A3( var_0, level.player );
    }
    else
    {
        var_1 = level.player getweaponammoclip( var_0 ) + level.player getweaponammostock( var_0 );
        var_2 = var_3 + _func_1D6( var_0, level.player );
    }

    if ( var_1 < var_2 )
        return 1;
    else
        return 0;
}

_id_2689( var_0, var_1, var_2 )
{
    if ( !isdefined( var_2 ) )
        var_2 = 0;

    if ( !isdefined( var_0._id_0DAE ) )
        var_0._id_0DAE = [];

    if ( !isdefined( var_0._id_8CE3 ) )
        var_0._id_8CE3 = [];

    if ( !isdefined( var_0._id_403B ) )
        var_0._id_403B = [];

    if ( !isdefined( var_0._id_A1CA ) )
        var_0._id_A1CA = [];

    if ( var_2 || _id_5658( var_1 ) )
    {
        if ( _func_1A9( var_1 ) == "grenade" )
        {
            if ( issubstr( var_1, "smoke" ) )
                var_0._id_8CE3[var_0._id_8CE3.size] = var_1;
            else if ( issubstr( var_1, "ger" ) )
                var_0._id_403B[var_0._id_403B.size] = var_1;
            else
                var_0._id_A1CA[var_0._id_A1CA.size] = var_1;
        }
        else
            var_0._id_0DAE[var_0._id_0DAE.size] = var_1;
    }

    return var_0;
}

_id_83D3( var_0 )
{
    if ( !isdefined( var_0 ) )
        return;

    if ( isdefined( var_0._id_0DAE ) && var_0._id_0DAE.size > 0 )
        _id_7430( "AMMO_COLLECTED", var_0._id_0DAE[0], var_0._id_0DAE[1], var_0._id_0DAE[2], var_0._id_0DAE[3], var_0._id_0DAE[4], var_0._id_0DAE[5], var_0._id_0DAE[6] );

    if ( isdefined( var_0._id_403B ) && var_0._id_403B.size > 0 )
        _id_7430( "GRENADE_GER_COLLECTED", var_0._id_403B[0], var_0._id_403B[1], var_0._id_403B[2], var_0._id_403B[3], var_0._id_403B[4], var_0._id_403B[5], var_0._id_403B[6] );

    if ( isdefined( var_0._id_A1CA ) && var_0._id_A1CA.size > 0 )
        _id_7430( "GRENADE_USA_COLLECTED", var_0._id_A1CA[0], var_0._id_A1CA[1], var_0._id_A1CA[2], var_0._id_A1CA[3], var_0._id_A1CA[4], var_0._id_A1CA[5], var_0._id_A1CA[6] );

    if ( isdefined( var_0._id_8CE3 ) && var_0._id_8CE3.size > 0 )
        _id_7430( "GRENADE_SMOKE_COLLECTED", var_0._id_8CE3[0], var_0._id_8CE3[1], var_0._id_8CE3[2], var_0._id_8CE3[3], var_0._id_8CE3[4], var_0._id_8CE3[5], var_0._id_8CE3[6] );
}

_id_600F()
{
    var_0 = level.player getweaponlistall();

    foreach ( var_2 in var_0 )
        level._id_72FB[var_2] = 1;
}

_id_4A9E( var_0 )
{
    if ( !isdefined( level._id_72FB ) )
        level._id_72FB = [];

    if ( !isdefined( level._id_72FB[var_0] ) )
    {
        level._id_72FB[var_0] = 1;
        _id_7430( "WEAPON_UNLOCKED", var_0 );
    }
}
