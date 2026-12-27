// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    thread _id_730F();
    waitframe();
    level.player thread _id_7F6E();
}

_id_415B( var_0 )
{
    return _id_02DC::_id_405E( var_0 );
}

_id_422E()
{
    return 1200.0;
}

_id_4220()
{
    return 0.0;
}

_id_4226()
{
    return "j_spine4";
}

_id_4227()
{
    return "+actionslot1";
}

_id_4228()
{
    return 0;
}

_id_4229()
{
    return 0;
}

_id_730F()
{
    level.player endon( "death" );

    if ( isdefined( level.player._id_0DAD ) )
        return;

    level.player._id_0DAD = 0;

    for (;;)
    {
        level.player waittill( "reload_start" );
        level.player._id_0DAD = gettime();
    }
}

_id_A682( var_0, var_1 )
{
    if ( !isdefined( var_0 ) )
        var_0 = "drag";

    level.player endon( "death" );
    var_2 = 0;
    var_3 = 0.0;
    var_4 = 0;
    var_5 = "none";
    var_6 = undefined;

    if ( !isdefined( var_1 ) )
        var_1 = 0.0;

    var_7 = 0;
    var_8 = int( var_1 * 1000.0 );
    level.player _meth_82FF( "ui_ammotoss_button_hold_time", var_8 );

    for (;;)
    {
        if ( ( !isdefined( level.player._id_A1D9 ) || isdefined( level.player._id_A1D9 ) && level.player._id_A1D9 == 1 ) && level.player _meth_8341() )
            var_9 = 1;
        else
            var_9 = 0;

        if ( var_9 == 1 )
        {
            if ( var_2 == 1 )
            {
                var_3 = var_3 + 0.05;

                if ( var_3 >= var_1 )
                    var_4 = 1;
            }
            else
            {
                var_2 = 1;

                if ( var_0 == "drag" )
                    _id_02DD::_id_364A();
                else
                    _id_02E9::_id_364B();
            }
        }
        else
        {
            if ( var_2 )
            {
                if ( var_0 == "drag" )
                    _id_02DD::_id_2F62();
                else
                    _id_02E9::_id_2F63();
            }

            var_3 = 0.0;
            var_2 = 0;
            var_4 = 0;
        }

        if ( var_4 )
        {
            var_3 = 0.0;
            var_2 = 0;
            var_4 = 0;
            level.player._id_A1D9 = 0;
            thread _id_A8AE();
            return 1;
        }

        if ( var_3 == 0.0 && !level.player _meth_8341() )
            return undefined;

        waitframe();
    }
}

_id_A67F( var_0 )
{
    level.player endon( "death" );
    var_1 = undefined;
    var_2 = undefined;
    var_3 = undefined;
    var_4 = 0;
    var_5 = 0.0;
    var_6 = 0;
    var_7 = "none";

    if ( !isdefined( var_0 ) )
        var_0 = 0.0;

    level._id_0DA9 = 0;
    var_8 = 0;
    var_9 = int( var_0 * 1000.0 );
    level.player _meth_82FF( "ui_ammotoss_button_hold_time", var_9 );

    for (;;)
    {
        var_10 = undefined;
        var_11 = undefined;
        var_12 = level.player _id_02DC::_id_4BAC();

        if ( var_12 )
        {
            var_10 = _id_40E5();
            var_13 = level.player getcurrentweapon();
            var_14 = 0;

            if ( !isdefined( var_10 ) && isdefined( var_1 ) )
            {
                var_1 _id_02DD::_id_852C( 0 );
                var_1 _id_0290::_id_0ACD( "twitch", 1 );
                var_1 _id_0290::_id_0ACD( "whizby", 1 );
            }
            else if ( isdefined( var_10 ) && isdefined( var_1 ) && var_10 != var_1 )
            {
                var_1 _id_02DD::_id_852C( 0 );
                var_1 _id_0290::_id_0ACD( "twitch", 1 );
                var_1 _id_0290::_id_0ACD( "whizby", 1 );

                if ( _id_02DC::_id_1F30( var_10 ) )
                    var_10 _id_02DD::_id_852C( 1 );

                var_10 _id_0290::_id_0ACD( "twitch", 0 );
                var_10 _id_0290::_id_0ACD( "whizby", 0 );
            }
            else if ( isdefined( var_10 ) && !isdefined( var_1 ) )
            {
                if ( _id_02DC::_id_1F30( var_10 ) )
                    var_10 _id_02DD::_id_852C( 1 );

                var_10 _id_0290::_id_0ACD( "twitch", 0 );
                var_10 _id_0290::_id_0ACD( "whizby", 0 );
            }

            if ( level.player _meth_833A() && gettime() > level.player._id_0DAD + ( var_0 + 0.05 ) * 1000.0 )
            {
                if ( getdvarint( "ammo_toss_always_headtrack" ) == 1 )
                {
                    if ( isdefined( var_10 ) && isdefined( var_10._id_4BD6 ) )
                        var_10 notify( "headlook_command", "headtrack_off" );

                    if ( isdefined( var_1 ) && isdefined( var_1._id_4BD6 ) )
                        var_1 notify( "headlook_command", "headtrack_off" );
                }

                level._id_0DA9 = 0;
                var_5 = 0.0;
                var_4 = 0;

                if ( getdvarint( "ammo_toss_weap_pickup_priority" ) != 1 )
                {
                    if ( var_8 )
                    {
                        level.player _meth_82CE();
                        var_8 = 0;
                    }
                }
            }
            else if ( var_7 != var_13 && isdefined( var_10 ) )
                var_14 = 1;

            if ( !isdefined( var_1 ) && isdefined( var_10 ) || isdefined( var_1 ) && isdefined( var_10 ) && var_1 == var_10 || var_14 )
            {
                if ( getdvarint( "ammo_toss_always_headtrack" ) == 1 )
                    var_10 _id_0290::_id_0AD2( 1 );

                if ( _id_0292::_id_72EF( var_13 ) )
                {
                    level._id_0DA9 = 1;

                    if ( getdvarint( "ammo_toss_weap_pickup_priority" ) != 1 )
                    {
                        if ( level.player _meth_82CF() )
                        {
                            level.player _meth_82CD();
                            var_8 = 1;
                        }
                    }
                }
            }
            else if ( !isdefined( var_10 ) && isdefined( var_1 ) )
            {
                if ( getdvarint( "ammo_toss_always_headtrack" ) == 1 )
                    var_1 notify( "headlook_command", "headtrack_off" );

                level._id_0DA9 = 0;
                var_5 = 0.0;
                var_4 = 0;

                if ( getdvarint( "ammo_toss_weap_pickup_priority" ) != 1 )
                {
                    if ( var_8 )
                    {
                        level.player _meth_82CE();
                        var_8 = 0;
                    }
                }
            }

            var_7 = var_13;
        }
        else
        {
            level._id_0DA9 = 0;
            var_5 = 0.0;
        }

        if ( isdefined( var_10 ) )
        {
            var_10._id_640D = gettime();
            var_15 = _id_02A6::_id_5540( "+actionslot1" );

            if ( var_15 == 1 )
                var_6 = 1;
            else
            {
                if ( var_4 )
                    var_10 _id_02DD::_id_2F62();

                var_5 = 0.0;
                var_4 = 0;
                var_6 = 0;
            }

            if ( var_6 )
            {
                var_6 = 0;
                var_5 = 0.0;
                var_4 = 0;

                if ( getdvarint( "ammo_toss_weap_pickup_priority" ) != 1 )
                {
                    if ( var_8 )
                        level.player._id_3651 = 1;
                }

                level._id_0DA9 = 0;
                return var_10;
            }
        }

        waitframe();
        var_1 = var_10;
    }
}

_id_A8AE()
{
    level.player endon( "death" );

    while ( level.player _meth_8341() )
        waitframe();

    level.player._id_A1D9 = 1;
}

_id_7F6E()
{
    level.player endon( "death" );
    var_0 = level._id_60C6;
    var_1 = level._id_9127;
    var_2 = level._id_9126;
    var_3 = level._id_9125;

    for (;;)
    {
        if ( getdvarint( "ammo_toss" ) == 1 )
        {
            var_4 = _id_A67F();

            if ( isdefined( var_4 ) && isalive( var_4 ) )
            {
                if ( isdefined( _id_02DC::_id_443E( _id_02DC::_id_421B() ) ) && var_4._id_81B6 == _id_02DC::_id_443E( _id_02DC::_id_421B() )._id_81B6 )
                {
                    if ( !var_4 _meth_8196() && _id_02DC::_id_1F5A( _id_02DC::_id_405D( _id_02DC::_id_421B() ) ) )
                    {
                        level.player thread _id_02DC::_id_718D( _id_02DC::_id_421B() );
                        level.player thread _id_02DC::_id_7B99();
                        var_4 _meth_8579();
                        thread _id_0292::_id_7F65( var_4, "ammo" );
                    }
                    else
                        _id_7F5B( var_4, _id_02DC::_id_42F5( _id_02DC::_id_421B() ), _id_02DC::_id_421B() );
                }

                if ( isdefined( _id_02DC::_id_443E( _id_02DC::_id_421E() ) ) && var_4._id_81B6 == _id_02DC::_id_443E( _id_02DC::_id_421E() )._id_81B6 )
                {
                    if ( !var_4 _meth_8196() && _id_02DC::_id_1F5A( _id_02DC::_id_405D( _id_02DC::_id_421E() ) ) )
                    {
                        level.player thread _id_02DC::_id_718D( _id_02DC::_id_421E() );
                        level.player thread _id_02DC::_id_7BB0();
                        var_4 _meth_8579();
                        thread _id_0292::_id_7F65( var_4, "grenade" );
                    }
                    else
                        _id_7F5B( var_4, _id_02DC::_id_42F5( _id_02DC::_id_421E() ), _id_02DC::_id_421E() );
                }
                else if ( isdefined( _id_02DC::_id_443E( _id_02DC::_id_4221() ) ) && var_4._id_81B6 == _id_02DC::_id_443E( _id_02DC::_id_4221() )._id_81B6 )
                {
                    if ( !var_4 _meth_8196() && _id_02DC::_id_1F5A( _id_02DC::_id_405D( _id_02DC::_id_4221() ) ) )
                    {
                        level.player thread _id_02DC::_id_718D( _id_02DC::_id_4221() );
                        level.player thread _id_02DC::_id_7BB8();
                        var_4 _meth_8579();
                        thread _id_0292::_id_7F65( var_4, "medkit" );
                    }
                    else
                        _id_7F5B( var_4, _id_02DC::_id_42F5( _id_02DC::_id_4221() ), _id_02DC::_id_4221() );
                }

                if ( isdefined( _id_02DC::_id_443E( _id_02DC::_id_4224() ) ) && var_4._id_81B6 == _id_02DC::_id_443E( _id_02DC::_id_4224() )._id_81B6 )
                {
                    if ( !var_4 _meth_8196() && _id_02DC::_id_1F5A( _id_02DC::_id_405D( _id_02DC::_id_4224() ) ) )
                    {
                        level.player thread _id_02DC::_id_718D( _id_02DC::_id_4224() );
                        level.player _id_02DC::_id_7BD4();
                        var_4 _meth_8579();
                        thread _id_02FD::_id_927E( var_4.origin );
                    }
                    else
                        _id_7F5B( var_4, _id_02DC::_id_42F5( _id_02DC::_id_4224() ), _id_02DC::_id_4224() );
                }

                if ( isdefined( _id_02DC::_id_443E( _id_02DC::_id_4222() ) ) && var_4._id_81B6 == _id_02DC::_id_443E( _id_02DC::_id_4222() )._id_81B6 )
                {
                    if ( !var_4 _meth_8196() && _id_02DC::_id_1F5A( _id_02DC::_id_405D( _id_02DC::_id_4222() ) ) )
                    {
                        level.player thread _id_02DC::_id_718D( _id_02DC::_id_4222() );
                        level.player thread _id_02DC::_id_7BBC();
                        var_4 _meth_8579();
                        thread _id_0292::_id_7F65( var_4, "mortar_strike" );
                    }
                    else
                        _id_7F5B( var_4, _id_02DC::_id_42F5( _id_02DC::_id_4222() ), _id_02DC::_id_4222() );
                }

                while ( _id_02A6::_id_5540( "+actionslot1" ) )
                    waitframe();
            }
        }

        waitframe();
    }
}

_id_40E5()
{
    var_0 = [];
    var_1 = undefined;
    var_2 = undefined;
    var_3 = 1000000000.0;
    var_4 = -1000000000.0;
    var_5 = anglestoforward( self _meth_8566() );
    var_6 = _id_02DC::_id_442C();

    foreach ( var_8 in var_6 )
    {
        if ( isalive( var_8 ) && var_8._id_015D != "pain" && !isdefined( var_8._id_55A2 ) && var_8._id_0794._id_64B0 != "traverse" )
        {
            if ( getdvarint( "ammo_toss_only_when_stopped" ) == 0 || getdvarint( "ammo_toss_only_when_stopped" ) == 1 && var_8._id_0794._id_64B0 == "stop" )
                var_0[var_0.size] = var_8;
        }
    }

    var_6 = var_0;
    var_0 = [];

    foreach ( var_8 in var_6 )
    {
        var_11 = vectornormalize( var_8 gettagorigin( "j_spine4" ) - self geteye() );
        var_12 = _func_0AA( clamp( vectordot( var_11, var_5 ), -1.0, 1.0 ) );

        if ( var_12 < 40 )
            var_0[var_0.size] = var_8;
    }

    var_6 = var_0;
    var_0 = [];

    foreach ( var_8 in var_6 )
    {
        var_15 = distancesquared( ( 0.0, 0.0, var_8.origin[2] ), ( 0.0, 0.0, self.origin[2] ) );
        var_16 = _func_211( var_8.origin, self.origin );

        if ( var_16 > var_15 * 2.0 )
            var_0[var_0.size] = var_8;
    }

    var_6 = var_0;
    var_0 = [];

    foreach ( var_8 in var_6 )
    {
        var_19 = distancesquared( self.origin, var_8.origin );
        var_20 = _id_415B( _id_02DC::_id_422B( var_8._id_81B6 ) );

        if ( var_19 < var_20 * var_20 )
            var_0[var_0.size] = var_8;
    }

    var_6 = var_0;
    var_0 = [];

    foreach ( var_8 in var_6 )
    {
        if ( 1 )
        {
            var_11 = vectornormalize( var_8 gettagorigin( "j_spine4" ) - self geteye() );
            var_23 = vectordot( var_11, var_5 );

            if ( var_23 > var_4 )
            {
                var_4 = var_23;
                var_1 = var_8;
            }
        }
        else if ( 0 )
        {
            var_19 = distancesquared( self.origin, var_8.origin );

            if ( var_19 < var_3 )
            {
                var_3 = var_19;
                var_1 = var_8;
            }
        }
    }

    var_8 = var_1;
    return var_8;
}

_id_7F5B( var_0, var_1, var_2 )
{
    var_0 _id_02DD::_id_715E();

    if ( !_id_02DC::_id_2D68( var_2 ) && !var_0 _meth_8196() )
    {
        level.player thread _id_02DC::_id_718D( var_2 );
        level.player common_scripts\utility::_id_A71A( 5.0, var_1, "death", "skipped morale vo" );
        var_0 thread _id_02DC::_id_70EE( var_2 );
    }
}
