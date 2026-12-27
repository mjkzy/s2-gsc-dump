// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_6488( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = level._id_9267 + "_playerstart";

    var_1 = common_scripts\utility::_id_46B5( var_0, "targetname" );

    if ( isdefined( var_1 ) )
        _id_0321::_id_98A3( var_1 );
}

_id_8FAF( var_0, var_1, var_2, var_3 )
{
    if ( !isdefined( var_2 ) )
        var_2 = 1;

    var_4 = getentarray( var_1, "script_noteworthy" );
    var_5 = [];
    var_6 = 0;
    var_7 = [];

    foreach ( var_9 in var_4 )
    {
        if ( _func_194( var_9 ) )
            var_5[var_5.size] = var_9;
    }

    var_11 = common_scripts\utility::_id_46B5( var_0, "targetname" );
    var_12 = 0;

    foreach ( var_14 in var_5 )
    {
        var_15 = var_14 _id_0321::_id_8F71( 1 );

        if ( var_2 )
            var_15 thread _id_0321::_id_7D12();

        var_15 _meth_81C2( var_11.origin, var_11.angles );
        var_15 _meth_81A2( var_15.origin );
        var_7 = common_scripts\utility::_id_0F6F( var_7, var_15 );
        var_12++;

        if ( isdefined( var_3 ) && var_12 >= var_3 )
            return var_7;
    }

    return var_7;
}

_id_898C( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 )
{
    if ( !isalive( self ) )
        return;

    if ( level.player _id_028D::_id_5855() )
        level.player _id_028D::_id_239A();

    if ( !isdefined( var_2 ) )
        var_2 = 0;

    if ( !isdefined( var_3 ) )
        var_3 = 1;

    if ( !isdefined( var_4 ) )
        var_4 = 1;

    if ( !isdefined( var_5 ) )
        var_5 = 1;

    if ( !isdefined( var_6 ) )
        var_6 = 1;

    if ( !isdefined( var_7 ) )
        var_7 = 1;

    if ( !isdefined( var_8 ) )
        var_8 = 1;

    self _meth_812A( 0 );
    _id_0321::_id_2F4F();
    _id_02DC::_id_641A();

    if ( var_3 )
        self _meth_80E6();

    if ( var_4 )
    {
        _id_2F4D();
        _id_4CF0();
    }

    if ( var_5 )
    {
        _id_4CEE();
        _id_4CE9();
        _id_4CDF();
        self._id_2F40 = 1;
    }

    if ( var_8 )
    {
        _id_02CA::_id_9E84();
        _id_02CA::_id_0C16( 0 );
    }

    if ( var_6 )
    {
        self _meth_8058( max( self _meth_8076(), 0.21 * self.maxhealth / self.maxhealth ) );
        _func_226( &"destroy_warning_elem", 1, 0 );
        common_scripts\utility::_id_379A( "medkit_remove_red_overlay_on_use" );
    }

    if ( var_2 )
    {
        self _meth_848D();
        self _meth_8304( 0 );
        self _meth_812B( 0 );
        self _meth_850D( 0 );

        if ( self _meth_82CF() )
            self _meth_82CD();
        else
            self._id_A9E4 = 1;

        if ( self _meth_85EB() )
            self _meth_8326();
        else
            self._id_A9F2 = 1;

        if ( self _meth_85EC() )
            self _meth_8328();
        else
            self._id_A9BC = 1;

        self._id_8C7F = 1;
    }
    else
        self _meth_8322();

    self _meth_8324();
    self _meth_8112( 1 );
    self _meth_8113( 0 );
    self _meth_8114( 0 );
    self _meth_8308( 0 );
    _func_0C8( "5559", 1 );
    level.player._id_898D = level.player _meth_8319( "combatknife_sp" );

    if ( level.player._id_898D )
        level.player takeweapon( "combatknife_sp" );

    if ( var_7 )
        thread _id_A997( 0 );

    if ( isdefined( var_0 ) && var_0 )
    {
        for ( var_9 = 0; self _meth_8178() != "stand"; var_9 = var_9 + 0.05 )
        {
            self _meth_8179( "stand" );
            waitframe();
        }

        while ( self _meth_8126() || self _meth_833B() || self getcurrentweapon( 0 ) != "none" )
        {
            waitframe();
            var_9 = var_9 + 0.05;
        }

        if ( isdefined( var_1 ) && var_1 > var_9 )
            wait( var_1 - var_9 );
    }
}

_id_7343( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = self _meth_8178();

    if ( var_0 == "prone" )
    {
        self _meth_8112( 0 );
        self _meth_8113( 0 );
    }
    else if ( var_0 == "stand" )
    {
        self _meth_8113( 0 );
        self _meth_8114( 0 );
    }
    else if ( var_0 == "crouch" )
    {
        self _meth_8112( 0 );
        self _meth_8114( 0 );
    }
}

_id_7344()
{
    if ( self _meth_8178() == "prone" )
    {
        self _meth_8112( 1 );
        self _meth_8113( 1 );
    }
    else if ( self _meth_8178() == "stand" )
    {
        self _meth_8113( 1 );
        self _meth_8114( 1 );
    }
    else if ( self _meth_8178() == "crouch" )
    {
        self _meth_8112( 1 );
        self _meth_8114( 1 );
    }
}

_id_898A( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = 1;

    _func_0C8( "5559", 0 );
    self _meth_8308( 1 );
    self _meth_8114( 1 );
    self _meth_8113( 1 );
    self _meth_8112( 1 );
    self _meth_8325();
    self _meth_8323();
    self _meth_812A( 1 );

    if ( isdefined( self._id_8C7F ) && self._id_8C7F )
    {
        self _meth_848C();
        self _meth_8304( 1 );
        self _meth_812B( 1 );
        self _meth_850D( 1 );

        if ( !isdefined( self._id_A9E4 ) || !self._id_A9E4 )
            self _meth_82CE();

        if ( !isdefined( self._id_A9F2 ) || !self._id_A9F2 )
            self _meth_8327();

        if ( !isdefined( self._id_A9BC ) || !self._id_A9BC )
            self _meth_8329();

        self._id_8C7F = undefined;
    }

    if ( isdefined( level.player._id_898D ) && level.player._id_898D )
        level.player giveweapon( "combatknife_sp" );

    level.player._id_898D = undefined;

    if ( self _meth_8563() && !isdefined( self._id_3401 ) )
        self _meth_80E7();

    _id_3633();
    _id_8BDB();
    _id_8BD9();
    self._id_2F40 = 0;
    _id_02CA::_id_0C16( 1 );

    if ( getdvarint( "2373" ) == 0 )
        _id_8BD1();

    if ( getdvarint( "1946" ) == 0 )
        _id_8BC6();

    thread _id_A997( var_0 );
    _id_0321::_id_3635();
    _id_02DC::_id_641B();
    level._id_6F46 = 0;
}

_id_A997( var_0 )
{
    self endon( "death" );
    wait 0.1;

    if ( var_0 )
        _id_8BE6();
    else
        _id_4CFE();
}

_id_63DC()
{
    foreach ( var_1 in level.players )
    {
        if ( !isdefined( var_1._id_8EC7 ) )
        {
            var_1._id_8EC7 = var_1 _id_02C6::_id_27D8( "default", 1.75 );
            var_1._id_8EC7._id_00C6 = "center";
            var_1._id_8EC7._id_01CA = "top";
            var_1._id_8EC7.alignx = "center";
            var_1._id_8EC7.aligny = "top";
            var_1._id_8EC7.x = 0;
            var_1._id_8EC7.y = 20;
            var_1._id_8EC7 settext( &"VARIABLE_SCOPE_SNIPER_ZOOM" );
            var_1._id_8EC7.alpha = 0;
            var_1._id_8EC7.sort = 0.5;
            var_1._id_8EC7.foreground = 1;
        }

        var_1._id_3E54 = 1;
    }

    var_3 = 0;
    level.players[0]._id_8EAD = "1929";

    if ( level.players.size == 2 )
        level.players[1]._id_8EAD = "4486";

    foreach ( var_1 in level.players )
    {
        var_1 thread _id_63AD();
        var_1 thread _id_2FA7();
    }

    if ( !isdefined( level._id_A2AC ) )
        level._id_A2AC = [];

    var_6 = undefined;
    var_7 = undefined;

    for (;;)
    {
        var_8 = 0;
        var_7 = var_6;
        var_6 = undefined;

        foreach ( var_10 in level._id_A2AC )
        {
            foreach ( var_1 in level.players )
            {
                if ( var_1 getcurrentweapon() == var_10 && isalive( var_1 ) )
                {
                    var_8 = 1;
                    var_6 = var_1;
                    break;
                }
            }

            if ( var_8 )
                break;
        }

        if ( var_8 && !var_6 _meth_833A() && !var_6 _meth_833B() )
        {
            if ( var_6 _id_0321::_id_5663() && var_6 _meth_8343() )
            {
                var_6 _id_9ED8( var_3 );
                var_3 = 1;

                if ( isdefined( level._id_A2AB ) )
                {
                    var_14 = undefined;
                    var_15 = undefined;
                    var_16 = anglestoforward( var_6 getplayerangles() );
                    var_17 = var_6.origin;

                    foreach ( var_19 in level._id_A2AB )
                    {
                        var_20 = anglestoforward( vectortoangles( var_19 - var_17 ) );
                        var_21 = vectordot( var_16, var_20 );

                        if ( !isdefined( var_14 ) || var_21 > var_15 )
                        {
                            var_14 = var_19;
                            var_15 = var_21;
                        }
                    }

                    if ( isdefined( var_14 ) )
                        _func_0C8( "450", var_14 );
                }
            }
            else if ( var_3 )
            {
                var_3 = 0;

                if ( isdefined( var_6 ) )
                    var_6 _id_9ECF();

                _func_0C8( "450", "0 0 0" );
            }
        }
        else if ( var_3 )
        {
            var_3 = 0;

            if ( isdefined( var_7 ) )
                var_7 _id_9ECF();

            _func_0C8( "450", "0 0 0" );
        }

        waitframe();
    }
}

_id_9ED8( var_0 )
{
    self _meth_8324();
    _func_0C8( self._id_8EAD, self._id_3E54 );
    self._id_8EC7.alpha = 1;

    if ( !var_0 )
        level notify( "variable_sniper_hud_enter" );
}

_id_9ECF()
{
    level notify( "variable_sniper_hud_exit" );
    self _meth_8325();
    _func_0C8( self._id_8EAD, 1 );
    self._id_8EC7.alpha = 0;
}

_id_63AD()
{
    _func_00C( "mag_cycle", "+melee_zoom" );
    _func_00C( "mag_cycle", "+sprint_zoom" );

    for (;;)
    {
        self waittill( "mag_cycle" );

        if ( self._id_8EC7.alpha )
        {
            if ( self._id_3E54 == 0.5 )
            {
                self._id_3E54 = 1;
                continue;
            }

            self._id_3E54 = 0.5;
        }
    }
}

_id_2FA7()
{
    self waittill( "death" );
    _id_9ECF();
}

_id_2EC8( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 )
{
    level endon( "stop_reminders" );
    level endon( "missionfailed" );
    var_9 = undefined;
    var_10 = undefined;
    var_11 = undefined;
    var_12 = undefined;
    var_13 = undefined;

    if ( isdefined( var_5 ) && var_5 == 1 )
    {
        var_10 = var_2;
        var_11 = var_0;
    }

    if ( isdefined( var_3 ) )
        var_3 = var_3 * 1000;
    else
        var_3 = 10000;

    if ( isdefined( var_4 ) )
        var_4 = var_4 * 1000;
    else
        var_4 = 20000;

    if ( !isdefined( var_6 ) )
        var_6 = 0;

    if ( !isdefined( var_7 ) )
        var_7 = 512;

    var_14 = _func_0A5( var_3, var_4 );
    var_15 = gettime();
    var_16 = 0;

    while ( !common_scripts\utility::_id_3C77( var_1 ) )
    {
        if ( var_16 < var_14 )
        {
            var_16 = gettime() - var_15;
            waitframe();
            continue;
        }

        var_12 = undefined;

        if ( _func_0C0( var_0 ) )
        {
            if ( var_6 )
                var_12 = common_scripts\utility::_id_4461( level.player.origin, var_0, var_7 );
            else if ( var_0.size > 0 )
                var_12 = var_0[randomint( var_0.size )];
        }
        else
            var_12 = var_0;

        var_13 = [];

        if ( isdefined( var_12 ) )
        {
            foreach ( var_18 in var_2 )
            {
                if ( _func_031( var_12 ) && var_12 == "radio" )
                {
                    if ( isdefined( level._id_80D1[var_18] ) )
                        var_13 = common_scripts\utility::_id_0F6F( var_13, var_18 );

                    continue;
                }

                if ( isdefined( level.scr_sound[var_12._id_0EC4][var_18] ) )
                    var_13 = common_scripts\utility::_id_0F6F( var_13, var_18 );
            }
        }

        if ( var_13.size > 0 )
        {
            var_14 = _func_0A5( var_3, var_4 );
            var_20 = common_scripts\utility::random( var_13 );

            if ( isdefined( var_9 ) && var_20 == var_9 )
                continue;
            else
            {
                var_9 = var_20;

                if ( !common_scripts\utility::_id_3C77( var_1 ) )
                    _id_718C( var_12, var_20, var_8 );
                else
                    break;
            }

            if ( isdefined( var_5 ) && var_5 == 1 )
                var_2 = common_scripts\utility::_id_0F93( var_2, var_20 );
        }
        else
        {
            if ( isdefined( var_5 ) && var_5 == 1 )
            {
                var_21 = 0;

                if ( _func_0C0( var_0 ) )
                {
                    if ( isdefined( var_12 ) )
                        var_0 = common_scripts\utility::_id_0F93( var_0, var_12 );

                    if ( var_0.size < 1 || !isdefined( var_12 ) || var_2.size < 1 )
                        var_21 = 1;
                }
                else if ( var_2.size < 1 )
                    var_21 = 1;

                if ( var_21 )
                {
                    var_2 = var_10;

                    if ( _func_0C0( var_0 ) )
                        var_0 = var_11;
                }
            }

            waitframe();
        }

        var_15 = gettime();
        var_16 = 0;
    }
}

_id_718C( var_0, var_1, var_2 )
{
    if ( _func_031( var_0 ) && var_0 == "radio" )
    {
        _id_260F();
        level _id_0321::_id_2EC5( var_1 );

        if ( isdefined( var_2 ) )
            level notify( var_2 );

        _id_2610();
    }
    else
    {
        if ( _func_031( var_0 ) )
            return;

        _id_260F();
        var_0 _id_0321::_id_2EC5( var_1 );

        if ( isdefined( var_2 ) )
            level notify( var_2 );

        _id_2610();
        return;
    }
}

_id_260F()
{
    if ( !common_scripts\utility::_id_3C83( "flag_conversation_in_progress" ) )
        common_scripts\utility::flag_init( "flag_conversation_in_progress" );

    common_scripts\utility::flag_waitopen( "flag_conversation_in_progress" );
    common_scripts\utility::flag_set( "flag_conversation_in_progress" );
}

_id_2610()
{
    common_scripts\utility::_id_3C7B( "flag_conversation_in_progress" );
}

_id_0F77( var_0, var_1 )
{
    var_2 = [];

    foreach ( var_4 in var_0 )
    {
        if ( !isdefined( common_scripts\utility::_id_0F7E( var_2, var_4 ) ) )
            var_2[var_2.size] = var_4;
    }

    foreach ( var_4 in var_1 )
    {
        if ( !isdefined( common_scripts\utility::_id_0F7E( var_2, var_4 ) ) )
            var_2[var_2.size] = var_4;
    }

    return var_2;
}

_id_7A3E( var_0, var_1 )
{
    var_2 = [];

    for ( var_3 = 0; var_3 < var_1; var_3++ )
    {
        var_4 = common_scripts\utility::random( var_0 );
        var_2 = common_scripts\utility::_id_0F6F( var_2, var_4 );
        var_0 = common_scripts\utility::_id_0F93( var_0, var_4 );
    }

    return var_2;
}

_id_5B03( var_0 )
{
    var_0 endon( "remove_laser_targeting_device" );
    var_0._id_5C0B = undefined;
    var_0._id_5B0A = 0;
    var_0 _meth_821A( "actionslot4", "dpad_laser_designator" );
    var_0 thread _id_2387();
    var_0 _meth_82E1( "use_laser", "+actionslot 4" );
    var_0 _meth_82E1( "fired_laser", "+attack" );
    var_0 _meth_82E1( "fired_laser", "+attack_akimbo_accessible" );
    var_0._id_5B07 = 1;
    var_0._id_5B08 = 20;
    var_0 childthread _id_63A5();

    for (;;)
    {
        var_0 waittill( "use_laser" );

        if ( var_0._id_5B0A || !var_0._id_5B07 || var_0 _id_8B92() )
        {
            var_0 notify( "cancel_laser" );
            var_0 _meth_80A5();
            var_0._id_5B0A = 0;
            var_0 _meth_8304( 1 );
            wait 0.2;
            var_0 _meth_812B( 1 );
            continue;
        }

        var_0 _meth_80A4();
        var_0 _meth_812B( 0 );
        var_0._id_5B0A = 1;
        var_0 _meth_8304( 0 );
        var_0 thread _id_5B01();
    }
}

_id_8B92()
{
    var_0 = self getcurrentweapon();

    if ( var_0 == "rpg" )
        return 1;

    if ( common_scripts\utility::_id_9467( var_0, "gl" ) )
        return 1;

    if ( isdefined( level._id_5B02 ) && _func_0C0( level._id_5B02 ) )
    {
        foreach ( var_2 in level._id_5B02 )
        {
            if ( var_0 == var_2 )
                return 1;
        }
    }

    if ( self _meth_833A() )
        return 1;

    if ( self _meth_8126() )
        return 1;

    return 0;
}

_id_2387()
{
    self waittill( "remove_laser_targeting_device" );
    self _meth_821A( "actionslot4", "none" );
    self notify( "cancel_laser" );
    self _meth_80A5();
    self._id_5B0A = undefined;
    self _meth_812B( 1 );
    self _meth_8304( 1 );
}

_id_63A5()
{
    for (;;)
    {
        if ( _id_8B92() && isdefined( self._id_5B0A ) && self._id_5B0A )
        {
            self notify( "use_laser" );
            wait 2.0;
        }

        waitframe();
    }
}

_id_5B01()
{
    self endon( "cancel_laser" );

    for (;;)
    {
        self waittill( "fired_laser" );
        var_0 = _id_41E2();
        var_1 = var_0["position"];
        var_2 = var_0["entity"];
        level notify( "laser_coordinates_received" );
        var_3 = undefined;

        if ( isdefined( level._id_5B04 ) && isdefined( var_2 ) && common_scripts\utility::_id_0F79( level._id_5B04, var_2 ) )
        {
            var_3 = var_2;
            level._id_5B04 = common_scripts\utility::_id_0F93( level._id_5B04, var_2 );
        }
        else
            var_3 = _id_46C3( var_1 );

        if ( isdefined( var_3 ) )
        {
            thread _id_5B00( var_3 );
            level notify( "laser_target_painted" );
            wait 0.5;
            self notify( "use_laser" );
        }
    }
}

_id_46C3( var_0 )
{
    if ( !isdefined( level._id_5B05 ) || level._id_5B05.size == 0 )
        return undefined;

    foreach ( var_2 in level._id_5B05 )
    {
        var_3 = _func_0E1( var_0, var_2.origin );
        var_4 = var_0[2] - var_2.origin[2];

        if ( !isdefined( var_2.radius ) )
            continue;

        if ( !isdefined( var_2._id_00BD ) )
            continue;

        if ( var_3 <= var_2.radius && var_4 <= var_2._id_00BD && var_4 >= 0 )
        {
            level._id_5B05 = common_scripts\utility::_id_0F93( level._id_5B05, var_2 );
            return _func_18E( var_2.target, "script_noteworthy" );
        }
    }

    return undefined;
}

_id_41E2()
{
    var_0 = self geteye();
    var_1 = self getplayerangles();
    var_2 = anglestoforward( var_1 );
    var_3 = var_0 + var_2 * 7000;
    var_4 = bullettrace( var_0, var_3, 1, self );
    var_5 = var_4["entity"];

    if ( isdefined( var_5 ) )
        var_4["position"] = var_5.origin;

    return var_4;
}

_id_5B00( var_0 )
{
    level.player endon( "remove_laser_targeting_device" );
    level.player._id_5B07 = 0;
    self _meth_821A( "actionslot4", "dpad_killstreak_hellfire_missile_inactive" );
    _id_0321::_id_3D5F( "allies" );
    var_1 = level.player;
    wait 2.5;

    if ( !isdefined( var_0._id_81E1 ) )
        var_0._id_81E1 = 99;

    wait 1;

    if ( isdefined( var_0._id_81D2 ) )
    {
        var_2 = _id_41AC( "geo_before", var_0._id_81D2 );

        if ( var_2.size > 0 )
            common_scripts\utility::_id_0F71( var_2, ::_meth_805C );

        var_3 = _id_41AC( "geo_after", var_0._id_81D2 );

        if ( var_3.size > 0 )
            common_scripts\utility::_id_0F71( var_3, ::_meth_805B );
    }

    wait( level.player._id_5B08 );
    level.player._id_5B07 = 1;
    self _meth_821A( "actionslot4", "dpad_laser_designator" );
}

_id_41AC( var_0, var_1 )
{
    var_2 = getentarray( var_0, "targetname" );
    var_3 = [];

    foreach ( var_5 in var_2 )
    {
        if ( isdefined( var_5._id_81D2 ) && var_5._id_81D2 == var_1 )
            var_3[var_3.size] = var_5;
    }

    return var_3;
}

_id_2EF6()
{
    var_0 = gettime() * 0.001;

    if ( !isdefined( self._id_2EFB ) )
    {
        self._id_2EFB = var_0;
        self._id_2EFA = self.origin;
        self._id_2EFC = ( 0, 0, 0 );
        self._id_2EF9 = ( 0, 0, 0 );
        self._id_2EF8 = ( 0, 0, 0 );
        self._id_2EF7 = ( 0, 0, 0 );
        self._id_2EFE = ( 0, 0, 0 );
        self._id_2EFD = 0;
    }
    else if ( self._id_2EFB != var_0 )
    {
        var_1 = var_0 - self._id_2EFB;
        self._id_2EFB = var_0;
        self._id_2EF8 = ( self._id_2EF7 - self._id_2EF9 ) / var_1;
        self._id_2EF9 = self._id_2EF7;
        self._id_2EF7 = ( self._id_2EFE - self._id_2EFC ) / var_1;
        self._id_2EFC = self._id_2EFE;
        self._id_2EFE = ( self.origin - self._id_2EFA ) / var_1;
        self._id_2EFA = self.origin;
        self._id_2EFD = length( self._id_2EFE );
    }
}

_id_414F()
{
    _id_2EF6();
    return self._id_2EFD;
}

_id_4150()
{
    _id_2EF6();
    return self._id_2EFE;
}

_id_414D()
{
    _id_2EF6();
    return self._id_2EF7;
}

_id_414E()
{
    _id_2EF6();
    return self._id_2EF8;
}

_id_8BDA( var_0, var_1, var_2, var_3 )
{
    if ( isdefined( var_0 ) )
        _func_0C8( "5616", var_0 );
    else
        _func_0C8( "5616", 15000 );

    if ( isdefined( var_1 ) )
        _func_0C8( "2371", var_1 );
    else
        _func_0C8( "2371", "1" );

    if ( isdefined( var_2 ) )
        _func_0C8( "5559", var_2 );
    else
        _func_0C8( "5559", "0" );

    if ( isdefined( var_3 ) )
        _func_0C8( "2192", var_3 );
    else
        _func_0C8( "2192", "0" );
}

_id_4CEF( var_0, var_1, var_2, var_3 )
{
    if ( isdefined( var_0 ) )
        _func_0C8( "5616", var_0 );
    else
        _func_0C8( "5616", 0 );

    if ( isdefined( var_1 ) )
        _func_0C8( "2371", var_1 );
    else
        _func_0C8( "2371", "0" );

    if ( isdefined( var_2 ) )
        _func_0C8( "5559", var_2 );
    else
        _func_0C8( "5559", "1" );

    if ( isdefined( var_3 ) )
        _func_0C8( "2192", var_3 );
    else
        _func_0C8( "2192", "1" );
}

_id_2F38()
{
    _id_4CEF();
}

_id_361E()
{
    _id_8BDA();
}

_id_7583( var_0, var_1 )
{
    var_2 = _func_18E( var_0, "targetname" );

    if ( !isdefined( var_2 ) )
    {
        var_2 = _func_18E( var_0, "script_noteworthy" );

        if ( !isdefined( var_2 ) )
            return;
    }

    if ( !isdefined( var_1 ) )
        return;

    var_2 _meth_8071( var_1 );
}

_id_4A47( var_0, var_1, var_2 )
{
    level.player endon( "death" );
    level endon( "missionfailed" );

    if ( isdefined( var_2 ) && _func_031( var_2 ) )
        level endon( var_2 );

    if ( !isdefined( var_0 ) || !_func_031( var_0 ) )
        return;

    if ( !isdefined( var_1 ) || !_func_031( var_1 ) || !common_scripts\utility::_id_3C83( var_0 ) )
        return;

    var_3 = _func_18E( var_1, "targetname" );

    if ( !isdefined( var_3 ) )
        var_3 = _func_18E( var_1, "script_noteworthy" );

    if ( !isdefined( var_3 ) )
        return;

    var_3 _meth_8071( 0 );

    for (;;)
    {
        common_scripts\utility::_id_3C9F( var_0 );
        var_3 _meth_8071( 1 );
        common_scripts\utility::flag_waitopen( var_0 );
        var_3 _meth_8071( 0 );
        waitframe();
    }
}

_id_7582( var_0, var_1 )
{
    level.player endon( "death" );
    level endon( "missionfailed" );

    if ( !isdefined( var_0 ) || !_func_031( var_0 ) )
        return;

    if ( !isdefined( var_1 ) || !_func_031( var_1 ) || !common_scripts\utility::_id_3C83( var_0 ) )
        return;

    var_2 = _func_18E( var_1, "targetname" );

    if ( !isdefined( var_2 ) )
        var_2 = _func_18E( var_1, "script_noteworthy" );

    if ( !isdefined( var_2 ) )
        return;

    var_2 _meth_8071( 0 );
    common_scripts\utility::_id_3C9F( var_0 );
    var_2 _meth_8071( 1 );
}

_id_7581( var_0, var_1 )
{
    level.player endon( "death" );
    level endon( "missionfailed" );

    if ( !isdefined( var_0 ) || !_func_031( var_0 ) )
        return;

    if ( !isdefined( var_1 ) || !_func_031( var_1 ) || !common_scripts\utility::_id_3C83( var_0 ) )
        return;

    var_2 = _func_18E( var_1, "targetname" );

    if ( !isdefined( var_2 ) )
        var_2 = _func_18E( var_1, "script_noteworthy" );

    if ( !isdefined( var_2 ) )
        return;

    common_scripts\utility::_id_3C9F( var_0 );
    var_2 _meth_8071( 0 );
}

_id_5FA8()
{
    if ( !isdefined( level._id_35EB ) )
        level._id_35EB = [];

    level._id_35EB = common_scripts\utility::_id_0F6F( level._id_35EB, self );
    self waittill( "death" );
    level._id_35EB = common_scripts\utility::_id_0F93( level._id_35EB, self );
}

_id_7125( var_0, var_1, var_2, var_3 )
{
    var_4 = spawnstruct();
    var_4._id_3F44 = common_scripts\utility::_id_44F5( var_0 );
    var_4.entity = var_1;
    var_4._id_95A6 = var_2;

    if ( isdefined( var_3 ) && var_3 )
    {
        var_4._id_95AB = common_scripts\utility::_id_8FFC();
        var_4._id_95AB _meth_8055( var_1, var_4._id_95A6, ( 0, 0, 0 ), ( 0, 0, 0 ) );
        _func_147( var_4._id_3F44, var_4._id_95AB, "tag_origin" );
        _id_5A0C( var_4 );
    }
    else
        _func_147( var_4._id_3F44, var_4.entity, var_4._id_95A6 );

    return var_4;
}

_id_5A0C( var_0 )
{
    thread _id_5A0D( var_0 );
}

_id_5A0D( var_0 )
{
    var_0.entity waittill( "death" );
    _id_5A0B( var_0 );
}

_id_5A0B( var_0 )
{
    if ( isdefined( var_0._id_95AB ) )
    {
        _func_149( var_0._id_3F44, var_0._id_95AB, "tag_origin" );
        var_0._id_95AB common_scripts\utility::_id_2CBE( 0.05, ::delete );
        var_0._id_95AB = undefined;
        var_0.entity = undefined;
    }
    else if ( isdefined( var_0.entity ) )
    {
        _func_149( var_0._id_3F44, var_0.entity, var_0._id_95A6 );
        var_0.entity = undefined;
    }
}

_id_4D89( var_0, var_1 )
{
    if ( !isdefined( var_1 ) )
        var_1 = 200;

    return _id_4D86( var_0, self.origin, undefined, var_1, undefined, self );
}

_id_4D88( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    return _id_4D83( var_0, var_1, var_2, var_3, 0, var_4, var_5 );
}

_id_4D86( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_6 = common_scripts\utility::_id_8FFC();

    if ( !isdefined( var_1 ) )
    {
        if ( isdefined( var_5 ) )
            var_1 = var_5.origin;
        else
            var_1 = self.origin;
    }

    var_6.origin = var_1;
    return var_6 _id_4D83( var_0, "tag_origin", var_2, var_3, 1, var_4, var_5 );
}

_id_4D83( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    var_7 = _func_19B( level.player );
    var_7.alignx = "center";
    var_7.aligny = "middle";
    var_7.fontscale = 3;
    var_7._id_009A = "buttonprompt";
    var_7._id_017A = 1;
    var_7._id_0134 = 1;

    if ( isdefined( self ) )
    {
        if ( isdefined( var_1 ) )
            var_7 _meth_80C0( self, var_1 );
        else
            var_7 _meth_80C0( self );
    }

    var_8 = _id_4D87( var_0 );
    var_7 settext( var_8 );
    var_7.hidewheninmenu = 1;
    var_7.sort = -1;
    var_7.alpha = 1;

    if ( !isdefined( var_5 ) || !var_5 )
        var_7 thread _id_807F( self, var_1, level.player, var_2, var_3, var_6 );

    var_7._id_68FB = self;

    if ( isdefined( var_4 ) && var_4 )
        var_7._id_2D3D = 1;

    return var_7;
}

_id_807F( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    self endon( "death" );
    var_0 endon( "death" );

    if ( !isdefined( var_3 ) )
        var_3 = getdvarint( "2098" );

    if ( !isdefined( var_4 ) )
        var_4 = 0;

    var_6 = 0;
    self.fontscale = 2;
    self._id_009A = "buttonprompt";
    self._id_017A = 1;

    for (;;)
    {
        if ( isdefined( var_1 ) )
            var_6 = distance( var_0 gettagorigin( var_1 ), var_2 geteye() );
        else
            var_6 = distance( var_0, var_2 geteye() );

        if ( var_4 != 0 && var_6 > var_4 )
            self.alpha = 0;
        else if ( var_3 != 0 && var_6 > var_3 )
        {
            if ( var_4 - var_3 > 0 )
                self.alpha = ( 1 - ( var_6 - var_3 ) / ( var_4 - var_3 ) ) * 0.3;
            else
                self.alpha = 0.3;
        }
        else if ( isdefined( var_5 ) && isdefined( var_5.classname ) && issubstr( var_5.classname, "trigger" ) )
        {
            var_7 = var_2 _meth_851D();

            if ( isdefined( var_7 ) && var_7 == var_5 )
                self.alpha = 1;
            else if ( isdefined( var_5 ) && var_2 istouching( var_5 ) )
                self.alpha = 1;
            else
                self.alpha = 0.3;
        }
        else
            self.alpha = 1;

        waitframe();
    }
}

_id_4D87( var_0 )
{
    switch ( var_0 )
    {
        case "activate":
        case "usereload":
        case "reload":
        case "use":
        case "x":
            return "^3[{+activate}]^7";
        case "gostand":
        case "jump":
        case "a":
            return "^3[{+gostand}]^7";
        case "weapnext":
        case "y":
            return "^3[{+weapnext}]^7";
        case "stance":
        case "crouch":
        case "b":
            return "^3[{+stance}]^7";
        case "rs":
        case "melee":
            return "^3[{+melee}]^7";
        case "breath":
        case "ls":
        case "sprint":
            return "^3[{+sprint}]^7";
        case "attack":
        case "r1":
        case "rt":
            return "^3[{+attack}]^7";
        case "grenade":
        case "frag":
        case "r2":
        case "rb":
            return "^3[{+frag}]^7";
        case "ads":
        case "l1":
        case "lt":
            return "^3[{+ads}]^7";
        case "flash":
        case "smoke":
        case "l2":
        case "lb":
        case "flashbang":
            return "^3[{+smoke}]^7";
        case "pause":
        case "start":
            return "^3[{pause}]^7";
        case "up":
            return "^3[{+actionslot 1}]^7";
        case "down":
            return "^3[{+actionslot 2}]^7";
        case "left":
            return "^3[{+actionslot 3}]^7";
        case "right":
            return "^3[{+actionslot 4}]^7";
        default:
            break;
    }
}

_id_4D82()
{
    if ( isdefined( self._id_2D3D ) && self._id_2D3D )
        self._id_68FB delete();

    if ( isdefined( self ) )
        self destroy();
}

_id_4D85( var_0, var_1 )
{
    while ( isdefined( self ) )
    {
        var_2 = self.alpha;
        self fadeovertime( var_0 / 3 );
        self.alpha = var_1;
        wait( var_0 );

        if ( !isdefined( self ) )
            return;

        self fadeovertime( var_0 / 3 );
        self.alpha = var_2;
        wait( var_0 );
    }
}

_id_1DD2( var_0, var_1, var_2, var_3 )
{
    self endon( var_2 );
    level.player endon( var_2 );
    self endon( "death" );
    thread _id_0321::_id_4D7C( var_0 );
    var_4 = var_1 + "_button_mash_dynamic_hint";
    thread _id_1DDC( var_2, var_4, var_1, var_3 );
    level.player _meth_82E1( var_4, var_1 );

    if ( isdefined( var_3 ) )
        level.player _meth_82E1( var_4, var_3 );

    for (;;)
    {
        self waittill( var_4 );
        level._id_4DC0.alpha = 0.2;
        level._id_4DC0 fadeovertime( 0.3 );
        level._id_4DC0.alpha = 1;
        waitframe();
    }
}

_id_1DDC( var_0, var_1, var_2, var_3 )
{
    self endon( "death" );
    common_scripts\utility::_id_A70C( self, var_0, level.player, var_0 );
    thread _id_0321::_id_4D93();
    level.player _meth_84A7( var_1, var_2 );

    if ( isdefined( var_3 ) )
        level.player _meth_84A7( var_1, var_3 );
}

_id_4D84( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    if ( !isdefined( var_3 ) )
        var_3 = ( 0, 0, 0 );

    self endon( "death" );
    var_7 = common_scripts\utility::_id_8FFC();
    var_7.origin = self gettagorigin( var_0 );
    var_7.origin = var_7.origin + var_3;
    var_7 _meth_8055( self, var_0 );
    var_1 = var_7 _id_4D83( var_1, "TAG_ORIGIN", var_4, var_5, 1, 1 );

    if ( isdefined( var_6 ) )
        var_1.fontscale = var_6;

    var_1 thread _id_4D85( 0.15, 0.1 );
    common_scripts\utility::_id_A70C( self, var_2, level.player, var_2 );
    var_1 _id_4D82();
}

_id_71E3( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    if ( !isdefined( var_6 ) )
        var_6 = 0;

    var_8 = undefined;

    if ( isdefined( var_2 ) || isdefined( var_3 ) || isdefined( var_4 ) || isdefined( var_5 ) )
    {
        var_8 = [];
        var_8["top"] = var_2;
        var_8["left"] = var_3;
        var_8["bottom"] = var_4;
        var_8["right"] = var_5;
    }
    else
    {
        var_8 = [];
        var_8["top"] = 20;
        var_8["left"] = 20;
        var_8["bottom"] = -682;
        var_8["right"] = -1228;
    }

    var_9 = [];
    var_9["add"] = 0;
    var_9["blend"] = 1;
    var_9["blend_add"] = 2;
    var_9["screen_add"] = 3;
    var_9["multiply"] = 4;
    var_9["replace"] = 5;

    if ( !isdefined( var_1 ) )
        var_1 = 0;

    var_10 = var_9[var_1];
    var_11 = getdvarint( "1339" );
    _func_0C8( "1339", 0 );
    var_12 = [];

    if ( isdefined( var_8 ) )
    {
        var_12["top"] = _func_033( "ui_videolog_pos_top" );
        var_12["left"] = _func_033( "ui_videolog_pos_left" );
        var_12["bottom"] = _func_033( "ui_videolog_pos_bottom" );
        var_12["right"] = _func_033( "ui_videolog_pos_right" );
        _func_032( "ui_videolog_pos_top", var_8["top"] );
        _func_032( "ui_videolog_pos_left", var_8["left"] );
        _func_032( "ui_videolog_pos_bottom", var_8["bottom"] );
        _func_032( "ui_videolog_pos_right", var_8["right"] );
    }

    _func_032( "ui_videolog", 1 );
    var_13 = _func_033( "ui_videolog_blendfunc" );
    _func_032( "ui_videolog_blendfunc", var_10 );
    _func_032( "ui_videolog_blur_bkgrnd", var_6 );

    if ( !isdefined( var_7 ) )
        var_7 = level._id_071D._id_2BBF;

    _func_058( var_0, 0, var_7, 1 );

    while ( !_func_05C() )
        waitframe();

    while ( _func_05C() )
        waitframe();

    _func_032( "ui_videolog", 0 );
    _func_032( "ui_videolog_blendfunc", var_13 );
    _func_0C8( "1339", var_11 );

    if ( isdefined( var_8 ) )
    {
        _func_032( "ui_videolog_pos_top", var_12["top"] );
        _func_032( "ui_videolog_pos_left", var_12["left"] );
        _func_032( "ui_videolog_pos_bottom", var_12["bottom"] );
        _func_032( "ui_videolog_pos_right", var_12["right"] );
    }
}

_id_93F2()
{
    if ( _func_05C() )
        _func_05D();
}

_id_70DB( var_0, var_1, var_2 )
{
    level notify( "kill_play_chyron_video" );
    level endon( "kill_play_chyron_video" );
    common_scripts\utility::flag_init( "chyron_video_done" );

    if ( !isdefined( level._id_54C9 ) )
        level._id_54C9 = _func_19B( level.player );

    level._id_54C9 setshader( "black", 1280, 720 );
    level._id_54C9._id_00C6 = "fullscreen";
    level._id_54C9._id_01CA = "fullscreen";
    level._id_54C9.alpha = 1;
    level._id_54C9.foreground = 0;
    _func_058( var_0 );
    var_3 = getdvarint( "5392", 0 );
    _func_0C8( "5392", 1 );

    while ( !_func_05C() )
        waitframe();

    while ( _func_05C() )
        waitframe();

    common_scripts\utility::flag_set( "chyron_video_done" );

    if ( isdefined( var_1 ) )
        wait( var_1 );

    if ( isdefined( var_2 ) )
    {
        level._id_54C9 fadeovertime( var_2 );
        level._id_54C9.alpha = 0;
        wait( var_2 );
    }

    _func_0C8( "5392", var_3 );
    level._id_54C9 destroy();
}

_id_7539( var_0, var_1, var_2 )
{
    if ( !isdefined( var_2 ) )
        var_2 = level.player;

    return vectordot( vectornormalize( var_0 - var_2 geteye() ), anglestoforward( var_2 getplayerangles() ) ) > _func_0A7( var_1 );
}

_id_37CC( var_0, var_1, var_2, var_3 )
{
    return _id_7539( var_0.origin, _func_0AB( _func_0A8( 0.5 * var_2 ) * var_3 / 320.0 ), var_1 );
}

_id_0B1C( var_0 )
{
    _id_0290::_id_0A68( var_0 );
}

_id_0B1D( var_0, var_1 )
{
    _id_0290::_id_0A69( var_0, var_1 );
    return;
}

_id_41B3( var_0 )
{
    var_1 = 500;

    if ( !isdefined( var_0 ) )
        var_0 = 5.0;

    var_2 = self _meth_8549( -1.0, 0.0, 1.0 );
    var_3 = self _meth_8549( 1.0, 0.0, 1.0 );
    var_4 = self _meth_8549( 0.0, 0.0, -1.0 )[2];
    var_5 = var_3[2] - var_4;
    var_6 = vectornormalize( var_3 - var_2 );
    var_7 = distance( var_2, var_3 );
    var_8 = 0;
    var_9 = ( 0, 0, -999999 );
    var_10 = ( 0, 0, 1 );
    var_11 = [];
    var_11[var_11.size] = var_3;

    for ( var_12 = 0; var_12 <= var_7; var_12 = var_12 + var_0 )
    {
        var_13 = var_6 * var_12;
        var_11[var_11.size] = var_2 + var_13;
    }

    var_14 = 6.0;
    var_15 = 60.0;

    foreach ( var_17 in var_11 )
    {
        var_18 = var_17 + ( 0, 0, var_14 );
        var_19 = var_17 - ( 0, 0, var_15 + var_5 );
        var_20 = bullettrace( var_18, var_19, 0, self, 0, 0, 1, 0, 1, 0 );
        var_21 = var_20["position"];

        if ( var_9[2] < var_21[2] )
        {
            var_8 = 1;
            var_9 = var_21;
            var_10 = var_20["normal"];
        }
    }

    if ( var_8 == 0 )
        var_9 = _func_082( self.origin, 12, 0, 100 );

    var_9 = ( self.origin[0], self.origin[1], var_9[2] );
    return var_9;
}

_id_41B4( var_0, var_1 )
{
    var_2 = 500;

    if ( !isdefined( var_0 ) )
        var_0 = 5.0;

    var_3 = 1.0;

    if ( isdefined( var_1 ) )
    {
        if ( var_1 >= 0.0 && var_1 <= 1.0 )
            var_3 = var_1;
    }

    var_4 = self _meth_8549( -1.0 * var_3, var_3, 1.0 );
    var_5 = self _meth_8549( -1.0 * var_3, -1.0 * var_3, 1.0 );
    var_6 = vectornormalize( var_5 - var_4 );
    var_7 = self _meth_8549( var_3, var_3, 1.0 );
    var_8 = self _meth_8549( -1.0 * var_3, var_3, 1.0 );
    var_9 = vectornormalize( var_8 - var_7 );
    var_10 = self _meth_8549( var_3, -1.0 * var_3, 1.0 );
    var_11 = self _meth_8549( -1.0 * var_3, -1.0 * var_3, 1.0 );
    var_12 = vectornormalize( var_11 - var_10 );
    var_13 = self _meth_8549( var_3, var_3, 1.0 );
    var_14 = self _meth_8549( var_3, -1.0 * var_3, 1.0 );
    var_15 = vectornormalize( var_14 - var_13 );
    var_16 = self _meth_8549( 0.0, 0.0, 1.0 );
    var_17 = self _meth_8549( 0.0, 0.0, -1.0 )[2];
    var_18 = var_16[2] - var_17;
    var_19 = distance( var_4, var_5 );
    var_20 = distance( var_7, var_8 );
    var_21 = distance( var_10, var_11 );
    var_22 = distance( var_13, var_14 );
    var_23 = 0;
    var_24 = ( 0, 0, -999999 );
    var_25 = ( 0, 0, 1 );
    var_26 = [];
    var_27 = [];
    var_28 = [];
    var_29 = [];
    var_26[var_26.size] = var_5;
    var_27[var_27.size] = var_14;
    var_28[var_28.size] = var_8;
    var_29[var_29.size] = var_11;

    for ( var_30 = 0; var_30 <= var_19; var_30 = var_30 + var_0 )
    {
        var_31 = var_6 * var_30;
        var_26[var_26.size] = var_4 + var_31;
    }

    for ( var_30 = 0; var_30 <= var_20; var_30 = var_30 + var_0 )
    {
        var_31 = var_9 * var_30;
        var_28[var_28.size] = var_7 + var_31;
    }

    for ( var_30 = 0; var_30 <= var_21; var_30 = var_30 + var_0 )
    {
        var_31 = var_12 * var_30;
        var_29[var_29.size] = var_10 + var_31;
    }

    for ( var_30 = 0; var_30 <= var_22; var_30 = var_30 + var_0 )
    {
        var_31 = var_15 * var_30;
        var_27[var_27.size] = var_13 + var_31;
    }

    var_32 = 6.0;
    var_33 = 60.0;

    foreach ( var_35 in var_26 )
    {
        var_36 = var_35 + ( 0, 0, var_32 );
        var_37 = var_35 - ( 0, 0, var_33 + var_18 );
        var_38 = bullettrace( var_36, var_37, 0, self );
        var_39 = var_38["position"];

        if ( var_24[2] < var_39[2] )
        {
            var_23 = 1;
            var_24 = var_39;
            var_25 = var_38["normal"];
        }
    }

    foreach ( var_35 in var_28 )
    {
        var_36 = var_35 + ( 0, 0, var_32 );
        var_37 = var_35 - ( 0, 0, var_33 + var_18 );
        var_38 = bullettrace( var_36, var_37, 0, self );
        var_39 = var_38["position"];

        if ( var_24[2] < var_39[2] )
        {
            var_23 = 1;
            var_24 = var_39;
            var_25 = var_38["normal"];
        }
    }

    foreach ( var_35 in var_29 )
    {
        var_36 = var_35 + ( 0, 0, var_32 );
        var_37 = var_35 - ( 0, 0, var_33 + var_18 );
        var_38 = bullettrace( var_36, var_37, 0, self );
        var_39 = var_38["position"];

        if ( var_24[2] < var_39[2] )
        {
            var_23 = 1;
            var_24 = var_39;
            var_25 = var_38["normal"];
        }
    }

    foreach ( var_35 in var_27 )
    {
        var_36 = var_35 + ( 0, 0, var_32 );
        var_37 = var_35 - ( 0, 0, var_33 + var_18 );
        var_38 = bullettrace( var_36, var_37, 0, self );
        var_39 = var_38["position"];

        if ( var_24[2] < var_39[2] )
        {
            var_23 = 1;
            var_24 = var_39;
            var_25 = var_38["normal"];
        }
    }

    var_47 = _func_082( self.origin, 15, 1000, 15 );

    if ( var_24[2] < var_47[2] )
    {
        var_23 = 1;
        var_24 = var_47;
    }

    if ( var_23 == 0 )
        var_24 = _func_082( self.origin, 12, 0, 100 );

    var_24 = ( self.origin[0], self.origin[1], var_24[2] );
    return var_24;
}

_id_55E3( var_0, var_1 )
{
    var_2 = var_0 _meth_851D();
    return isdefined( var_2 ) && var_2 == var_1;
}

_id_635B()
{
    var_0 = self;
    var_0 endon( "death" );
    var_0 _meth_82E1( "useButtonDown", "+usereload" );
    var_0 _meth_82E1( "useButtonUp", "-usereload" );
    var_0 _meth_82E1( "useButtonDown", "+activate" );
    var_0 _meth_82E1( "useButtonUp", "-activate" );
    var_1 = undefined;
    var_2 = undefined;
    var_0 thread _id_62EB();

    for (;;)
    {
        var_0 waittill( "useButtonDown" );

        for (;;)
        {
            var_1 = var_0 _meth_851D();

            if ( !var_0 _meth_8341() || isdefined( var_1 ) )
                break;

            waitframe();
        }

        var_1 = var_0 _meth_851D();

        if ( isdefined( var_1 ) )
        {
            var_0 thread _id_6340( var_1 );
            var_0 thread _id_62FF( var_1 );
        }
    }
}

_id_62EB()
{
    var_0 = self;
    var_0 endon( "death" );
    var_0 _meth_82E1( "weapnextButtonDown", "+weapnext" );
    var_1 = undefined;
    var_2 = undefined;

    for (;;)
    {
        var_0 waittill( "weapnextButtonDown" );
        var_1 = var_0 _meth_851D();

        if ( isdefined( var_1 ) )
            var_0 thread _id_6341( var_1 );
    }
}

_id_62FF( var_0 )
{
    var_1 = self;
    var_1 endon( "death" );
    var_0 endon( "death" );
    var_0 endon( "input_button_hold_custom" );
    var_2 = var_1 common_scripts\utility::_id_A74D( "useButtonUp", 2.5 );

    if ( isdefined( var_2 ) || !_id_55E3( var_1, var_0 ) )
        return;

    var_2 = var_1 common_scripts\utility::_id_A74D( "useButtonDown", 0.5 );

    if ( isdefined( var_2 ) || !_id_55E3( var_1, var_0 ) )
        return;

    var_0 notify( "input_double_tap", var_1 );
}

_id_6340( var_0 )
{
    var_1 = self;
    var_1 endon( "death" );
    var_0 endon( "death" );
    var_2 = getdvarint( "5107" );
    var_3 = var_2 - 50;
    var_4 = gettime() + var_3;

    for (;;)
    {
        if ( _func_279( var_0 ) )
            break;

        if ( !var_0 _meth_8562() )
            break;

        if ( !level.player _meth_8341() )
            break;

        if ( !_id_55E3( self, var_0 ) )
            break;

        if ( gettime() >= var_4 )
        {
            var_0 notify( "input_button_hold_custom", self );
            break;
        }

        waitframe();
    }
}

_id_6341( var_0 )
{
    var_1 = self;
    var_1 endon( "death" );
    var_0 endon( "death" );
    var_2 = getdvarint( "5107" );
    var_3 = var_2 - 50;
    var_4 = gettime() + var_3;

    for (;;)
    {
        if ( _func_279( var_0 ) )
            break;

        if ( !var_0 _meth_8562() )
            break;

        if ( !level.player buttonpressed( "BUTTON_Y" ) )
            break;

        if ( !_id_55E3( self, var_0 ) )
            break;

        if ( gettime() >= var_4 )
        {
            var_0 notify( "input_button_hold_custom_button_y", self );
            break;
        }

        waitframe();
    }
}

_id_89AA()
{
    var_0 = [ "CrouchButtonPressed", "+stance", "SwitchWeaponButtonPressed", "+weapnext", "SwitchWeaponButtonReleased", "-weapnext", "SprintButtonPressed", "+sprint", "MeleeButtonPressed", "+melee_zoom", "AttackButtonPressed", "+attack", "AdsButtonPressed", "+toggleads_throw", "FragButtonPressed", "+frag", "SecondaryOffhandButtonPressed", "+smoke", "UseButtonPressed", "+usereload", "UseButtonReleased", "-usereload", "JumpButtonPressed", "+gostand", "SecondaryOffhandButtonReleased", "-smoke", "dpad_left_released", "-actionslot 3", "dpad_down_released", "-actionslot 2" ];
    self._id_7DBF = [];
    var_1 = 0;

    while ( var_1 < var_0.size )
    {
        var_2 = var_0[var_1];
        var_1++;
        var_3 = var_0[var_1];
        var_1++;
        thread _id_89AB( var_2, var_3 );
    }

    if ( !isdefined( level.player._id_7DC1 ) )
        thread _id_89AC();

    if ( !isdefined( level.player._id_A1FD ) )
        thread _id_89EC();

    if ( !isdefined( level.player._id_956F ) )
        thread _id_89CA();
}

_id_7DC0()
{
    if ( !isdefined( level.player._id_7DBF ) || !isdefined( level.player._id_7DBF["CrouchButtonPressed"] ) )
        return 0;

    return level.player._id_7DBF["CrouchButtonPressed"];
}

_id_7DC8()
{
    if ( level.player buttonpressed( "BUTTON_Y" ) )
        return 1;

    if ( !isdefined( level.player._id_7DBF ) || !isdefined( level.player._id_7DBF["SwitchWeaponButtonPressed"] ) )
        return 0;

    return level.player._id_7DBF["SwitchWeaponButtonPressed"];
}

_id_7DC7()
{
    if ( level.player _meth_83C1() )
        return 1;

    if ( !isdefined( level.player._id_7DBF ) || !isdefined( level.player._id_7DBF["SprintButtonPressed"] ) )
        return 0;

    return level.player._id_7DBF["SprintButtonPressed"];
}

_id_7DC4()
{
    if ( level.player _meth_8344() )
        return 1;

    if ( !isdefined( level.player._id_7DBF ) || !isdefined( level.player._id_7DBF["MeleeButtonPressed"] ) )
        return 0;

    return level.player._id_7DBF["MeleeButtonPressed"];
}

_id_7DBE()
{
    if ( level.player _meth_8342() )
        return 1;

    if ( !isdefined( level.player._id_7DBF ) || !isdefined( level.player._id_7DBF["AttackButtonPressed"] ) )
        return 0;

    return level.player._id_7DBF["AttackButtonPressed"];
}

_id_7DBD()
{
    if ( level.player _meth_8343() )
        return 1;

    if ( !isdefined( level.player._id_7DBF ) || !isdefined( level.player._id_7DBF["AdsButtonPressed"] ) )
        return 0;

    return level.player._id_7DBF["AdsButtonPressed"];
}

_id_7DC2()
{
    if ( level.player _meth_82F4() )
        return 1;

    if ( !isdefined( level.player._id_7DBF ) || !isdefined( level.player._id_7DBF["FragButtonPressed"] ) )
        return 0;

    return level.player._id_7DBF["FragButtonPressed"];
}

_id_7DC5()
{
    if ( level.player _meth_82F5() )
        return 1;

    if ( !isdefined( level.player._id_7DBF ) || !isdefined( level.player._id_7DBF["SecondaryOffhandButtonPressed"] ) )
        return 0;

    return level.player._id_7DBF["SecondaryOffhandButtonPressed"];
}

_id_7DCA()
{
    if ( level.player _meth_8341() )
        return 1;

    if ( !isdefined( level.player._id_7DBF ) || !isdefined( level.player._id_7DBF["UseButtonPressed"] ) )
        return 0;

    return level.player._id_7DBF["UseButtonPressed"];
}

_id_7DCB()
{
    if ( !isdefined( level.player._id_7DBF ) || !isdefined( level.player._id_7DBF["UseButtonReleased"] ) )
        return 0;

    return level.player._id_7DBF["UseButtonReleased"];
}

_id_7DC3()
{
    if ( level.player _meth_83E4() )
        return 1;

    if ( !isdefined( level.player._id_7DBF ) || !isdefined( level.player._id_7DBF["JumpButtonPressed"] ) )
        return 0;

    return level.player._id_7DBF["JumpButtonPressed"];
}

_id_7DC9()
{
    if ( !isdefined( level.player._id_7DBF ) || !isdefined( level.player._id_7DBF["SwitchWeaponButtonReleased"] ) )
        return 0;

    return level.player._id_7DBF["SwitchWeaponButtonReleased"];
}

_id_7DC6()
{
    if ( !isdefined( level.player._id_7DBF ) || !isdefined( level.player._id_7DBF["SecondaryOffhandButtonReleased"] ) )
        return 0;

    return level.player._id_7DBF["SecondaryOffhandButtonReleased"];
}

_id_89AB( var_0, var_1 )
{
    if ( isdefined( self._id_7DBF[var_0] ) )
        return;

    self endon( "kill_thread_responsive_" + var_0 );
    var_2 = "responsive_" + var_0;
    self _meth_82E1( var_2, var_1 );
    self._id_7DBF[var_0] = 0;

    for (;;)
    {
        self waittill( var_2 );
        self._id_7DBF[var_0] = 1;
        waitframe();
        waittillframeend;
        self._id_7DBF[var_0] = 0;
    }
}

_id_7DC1()
{
    return level.player._id_32C7 == 2;
}

_id_89AC()
{
    level.player endon( "kill_responsive_doubleJumpButtonPressed" );
    level.player _meth_82E1( "responsive_doubleJumpButtonPressed", "+gostand" );
    level.player._id_32C7 = 0;

    for (;;)
    {
        level.player waittill( "responsive_doubleJumpButtonPressed" );
        level.player._id_32C7 = 1;
        var_0 = gettime() + 500.0;
        level.player common_scripts\utility::waittill_notify_or_timeout( "responsive_doubleJumpButtonPressed", 0.5 );

        if ( gettime() < var_0 )
            level.player._id_32C7 = 2;

        waitframe();
        waittillframeend;
        level.player._id_32C7 = 0;
    }
}

_id_A1FD()
{
    return level.player._id_A1FD > 0;
}

_id_89EC()
{
    level.player endon( "kill_Thread_UseButtonPressedAndHeld_think" );
    level.player._id_A1FD = 0;
    var_0 = undefined;
    var_1 = getdvarint( "5107" );
    var_0 = var_1 - 50;

    for (;;)
    {
        level.player waittill( "responsive_UseButtonPressed" );
        var_2 = gettime() + var_0;

        for (;;)
        {
            if ( !level.player _meth_8341() )
                break;

            if ( isdefined( level.player _meth_851D() ) )
                break;

            if ( gettime() >= var_2 )
            {
                level.player._id_A1FD = 1;
                waitframe();
                waittillframeend;

                if ( level.player _meth_8341() )
                    level.player waittill( "responsive_UseButtonReleased" );

                level.player._id_A1FD = 0;
                break;
            }

            waitframe();
        }
    }
}

_id_956F()
{
    return level.player._id_956F > 0;
}

_id_89CA()
{
    level.player endon( "kill_Thread_SwitchWeaponButtonPressedAndHeld_think" );
    level.player._id_956F = 0;
    var_0 = undefined;
    var_1 = getdvarint( "5107" );
    var_0 = var_1 - 50;

    for (;;)
    {
        level.player waittill( "responsive_SwitchWeaponButtonPressed" );
        var_2 = gettime() + var_0;

        for (;;)
        {
            if ( !level.player buttonpressed( "BUTTON_Y" ) )
                break;

            if ( gettime() >= var_2 )
            {
                level.player._id_956F = 1;
                waitframe();
                waittillframeend;

                if ( level.player buttonpressed( "BUTTON_Y" ) )
                    level.player waittill( "responsive_SwitchWeaponButtonReleased" );

                level.player._id_956F = 0;
                break;
            }

            waitframe();
        }
    }
}

_id_4107( var_0, var_1, var_2 )
{
    [var_4, var_5, var_6, var_7] = _id_4106( var_0, var_0, var_1, var_2 );
    return [ var_4, var_5, var_7 ];
}

_id_4106( var_0, var_1, var_2, var_3 )
{
    var_4 = 0.001;
    var_5 = var_0;
    var_6 = var_1;
    var_7 = var_2;
    var_8 = var_3;
    var_9 = undefined;
    var_10 = var_6 - var_5;
    var_11 = var_8 - var_7;
    var_12 = var_5 - var_7;
    var_13 = vectordot( var_10, var_10 );
    var_14 = vectordot( var_11, var_11 );
    var_15 = vectordot( var_11, var_12 );
    var_16 = 0;

    if ( var_13 <= var_4 && var_14 <= var_4 )
    {
        var_9 = 0;
        var_17 = 0;
        var_18 = var_5;
        var_19 = var_7;
        return [ var_9, vectordot( var_18 - var_19, var_18 - var_19 ), var_18, var_19 ];
    }

    if ( var_13 <= var_4 )
    {
        var_9 = 0;
        var_17 = var_15 / var_14;
        var_17 = clamp( var_17, 0, 1 );
    }
    else
    {
        var_20 = vectordot( var_10, var_12 );

        if ( var_14 <= var_4 )
        {
            var_17 = 0;
            var_9 = clamp( -1 * var_20 / var_13, 0, 1 );
        }
        else
        {
            var_21 = vectordot( var_10, var_11 );
            var_22 = var_13 * var_14 - var_21 * var_21;

            if ( var_22 != 0 )
                var_9 = clamp( ( var_21 * var_15 - var_20 * var_14 ) / var_22, 0, 1 );
            else
                var_9 = 0;

            var_17 = ( var_21 * var_9 + var_15 ) / var_14;

            if ( var_17 < 0 )
            {
                var_17 = 0;
                var_9 = clamp( -1 * var_20 / var_13, 0, 1 );
            }
            else if ( var_17 > 1 )
            {
                var_17 = 1;
                var_9 = clamp( ( var_21 - var_20 ) / var_13, 0, 1 );
            }
        }
    }

    var_18 = var_5 + var_10 * var_9;
    var_19 = var_7 + var_11 * var_17;
    return [ var_17, vectordot( var_18 - var_19, var_18 - var_19 ), var_18, var_19, var_9 ];
}

_id_40B2( var_0, var_1, var_2 )
{
    if ( !isdefined( var_0 ) )
        return [];

    var_3 = [];
    var_4 = strtok( var_0, "," );

    if ( var_4.size > 0 )
    {
        foreach ( var_7, var_6 in var_4 )
        {
            if ( _id_0321::_id_561B( var_6 ) )
            {
                var_3[var_7] = _func_0AD( var_6 );
                continue;
            }

            if ( _func_117( var_6 ) == "undefined" )
            {
                var_3[var_7] = undefined;
                continue;
            }

            var_3[var_7] = undefined;
        }
    }

    return var_3;
}

_id_9890( var_0, var_1, var_2, var_3 )
{
    var_4 = undefined;
    var_5 = undefined;

    if ( isdefined( var_3 ) )
        var_5 = var_2 _meth_8181( var_3 );
    else
        var_5 = var_2.angles;

    if ( isdefined( var_3 ) )
        var_4 = var_2 gettagorigin( var_3 );
    else
        var_4 = var_2.origin;

    return _id_988F( var_0, var_1, var_4, var_5 );
}

_id_988F( var_0, var_1, var_2, var_3 )
{
    var_4 = undefined;
    var_5 = var_0.origin;
    var_6 = var_0.angles;
    var_7 = _func_233( var_6 );

    if ( isdefined( var_1 ) )
        var_4 = var_0 _meth_8181( var_1 );
    else
        var_4 = var_0.angles;

    var_8 = _func_233( var_4 );
    var_9 = _func_110( var_3, var_8 );
    var_10 = _func_110( var_0.angles, var_9 );
    var_11 = undefined;

    if ( isdefined( var_1 ) )
    {
        var_12 = var_0 gettagorigin( var_1 ) - var_5;
        var_11 = _func_112( var_12, var_7 );
    }
    else
        var_11 = ( 0, 0, 0 );

    var_13 = _func_112( var_11, var_10 );
    var_0 _meth_808C();
    var_0.origin = var_2 - var_13;
    var_0.angles = var_10;
    return [ var_2, var_10 ];
}

_id_8FD1()
{
    level._id_8FD5 = [];
    level._id_8FCF = [];
    _id_0321::_id_092D( "axis", ::_id_8FD6 );

    foreach ( var_1 in _func_0CB( "axis" ) )
    {
        if ( !_func_194( var_1 ) && isalive( var_1 ) )
            var_1 _id_8FD6();
    }
}

_id_8FD6()
{
    if ( !_func_0C1( self ) )
        return;

    if ( isdefined( self._id_80FC ) )
    {
        if ( isdefined( level._id_8FD5[self._id_80FC] ) )
            level._id_8FD5[self._id_80FC] = level._id_8FD5[self._id_80FC] + 1;
        else
            level._id_8FD5[self._id_80FC] = 1;

        thread _id_8FD0();
    }
}

_id_8FD0()
{
    var_0 = self._id_80FC;
    common_scripts\utility::_id_A732( "death", "arrested" );

    if ( isdefined( level._id_8FCF[var_0] ) )
        level._id_8FCF[var_0] = level._id_8FCF[var_0] + 1;
    else
        level._id_8FCF[var_0] = 1;
}

_id_8FD4( var_0 )
{
    if ( _func_0C0( var_0 ) )
    {
        var_1 = 0;

        foreach ( var_3 in var_0 )
            var_1 = var_1 + _id_8FD4( var_3 );

        return var_1;
    }

    if ( isdefined( level._id_8FD5[var_0] ) )
        return level._id_8FD5[var_0];
    else
        return 0;
}

_id_8FD3( var_0 )
{
    if ( _func_0C0( var_0 ) )
    {
        var_1 = 0;

        foreach ( var_3 in var_0 )
            var_1 = var_1 + _id_8FD3( var_3 );

        return var_1;
    }

    if ( isdefined( level._id_8FCF[var_0] ) )
        return level._id_8FCF[var_0];
    else
        return 0;
}

_id_8FD2( var_0 )
{
    return _id_8FD4( var_0 ) - _id_8FD3( var_0 );
}

_id_8FD7( var_0, var_1, var_2, var_3 )
{
    if ( !_func_0C0( var_1 ) )
        var_1 = [ var_1 ];

    waittillframeend;

    for (;;)
    {
        var_4 = 0;

        foreach ( var_6 in var_1 )
            var_4 = var_4 + _id_8FD2( var_6 );

        if ( var_4 <= var_0 )
            break;

        if ( isdefined( var_2 ) && common_scripts\utility::_id_3C77( var_2 ) )
            break;

        wait 1;
    }
}

_id_8FD8( var_0, var_1, var_2, var_3 )
{
    if ( !_func_0C0( var_1 ) )
        var_1 = [ var_1 ];

    for (;;)
    {
        var_4 = 0;

        foreach ( var_6 in var_1 )
            var_4 = var_4 + _id_8FD3( var_6 );

        if ( var_4 >= var_0 )
            break;

        if ( isdefined( var_2 ) && common_scripts\utility::_id_3C77( var_2 ) )
            break;

        wait 1;
    }
}

_id_A740( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = self._id_00AE;
    var_6 = self._id_0118;

    if ( isdefined( var_4 ) )
        self._id_0118 = var_4;

    if ( isdefined( var_0 ) )
    {
        self._id_00AE = var_0;

        if ( !isdefined( var_1 ) )
            var_1 = 0;

        childthread _id_67FE( var_1 );
    }

    if ( isdefined( var_2 ) )
        childthread _id_67FD( var_2 );

    self waittill( "stop_waittill_goal_and_delay_or_flag" );
    self._id_00AE = var_5;
    self._id_0118 = var_6;

    if ( isdefined( var_3 ) )
    {
        var_7 = _func_18E( var_3, "targetname" );

        if ( isdefined( var_7 ) )
        {
            if ( var_7.classname == "info_volume" )
            {
                self _meth_81A7();
                self _meth_81A5( var_7 );
            }
        }
    }
}

_id_67FE( var_0 )
{
    self waittill( "goal" );
    self._id_0118 = 0;
    wait( var_0 );
    self notify( "stop_waittill_goal_and_delay_or_flag" );
}

_id_67FD( var_0 )
{
    common_scripts\utility::_id_3C9F( var_0 );
    self notify( "stop_waittill_goal_and_delay_or_flag" );
}

_id_85B7()
{
    self._id_4D3B = 1;
    var_0 = self _meth_85B0();

    foreach ( var_2 in var_0 )
        _func_025( var_2, 1 );
}

_id_2F6A()
{
    self._id_4D3B = 0;
    var_0 = self _meth_85B0();

    foreach ( var_2 in var_0 )
        _func_025( var_2, 0 );
}

_id_3633()
{
    self._id_3633 = 1;
}

_id_2F4D()
{
    self._id_3633 = 0;
}

_id_8BD8()
{
    _func_0C8( "1734", 1 );
}

_id_4CED()
{
    _func_0C8( "1734", 0 );
}

_id_8BD9()
{
    _func_0C8( "1734", 1 );
}

_id_4CEE()
{
    _func_0C8( "1734", 0 );
}

_id_8BDB()
{
    self _meth_82FF( "ui_player_show_medkits_hud", 1 );
}

_id_4CF0()
{
    self _meth_82FF( "ui_player_show_medkits_hud", -1 );
}

_id_3652( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = 1;

    level.player._id_3652 = var_0;
}

_id_8BD1()
{
    _func_0C8( "2373", 1 );
}

_id_4CE9()
{
    _func_0C8( "2373", 0 );
}

_id_8BE6()
{
    var_0 = getdvarint( "5314", 1 );

    if ( var_0 != 1 )
        _func_0C8( "5314", 1 );
}

_id_4CFE()
{
    var_0 = getdvarint( "5314", 1 );

    if ( var_0 != 0 )
        _func_0C8( "5314", 0 );
}

_id_8BC6()
{
    _func_0C8( "1946", 1 );
}

_id_4CDF()
{
    _func_0C8( "1946", 0 );
}

_id_4CD7()
{
    _func_032( "ui_vehicle_chase_icon", 0 );
}

_id_87B4( var_0 )
{
    var_1 = level._id_015D;

    if ( isdefined( var_0 ) )
        var_0 = var_1 + "_" + common_scripts\utility::_id_9AAD( var_0 );
    else
        var_0 = var_1;

    var_2 = 0;

    if ( getdvarint( "377", 0 ) == 0 )
        var_2 = 1;

    _func_327( &"setup_chyron_text", 2, var_0, var_2 );
}

_id_8971( var_0 )
{
    var_1 = level._id_015D;
    var_0 = var_1 + "_" + common_scripts\utility::_id_9AAD( var_0 );
    _func_327( &"setup_nameslocs_text", 1, var_0 );
}

_id_8975( var_0 )
{
    var_1 = level._id_015D + "_" + common_scripts\utility::_id_9AAD( var_0 );
    _func_327( &"setup_objective_messaging", 1, var_1 );
}

_id_2F3C()
{
    level._id_6A32 = getdvarint( "5616" );
    _func_0C8( "5616", 0 );
}

_id_7DE2()
{
    _func_0C8( "5616", level._id_6A32 );
    level._id_6A32 = undefined;
}

_id_A33D( var_0, var_1 )
{
    self endon( "death" );
    var_0 endon( "death" );
    var_0 endon( "player_dismount" );
    thread _id_A33E( var_0 );
    var_2 = var_0.maxhealth;
    var_3 = ( var_0.health - var_0._id_4C17 ) / ( var_2 - var_0._id_4C17 ) * 100;
    _id_84D0( var_3 );
    _id_8BCD( 1 );
    thread _id_A33B( var_0 );
    self _meth_82FF( "ui_vehicle_health_percent", var_3 );

    while ( isdefined( var_0 ) && isdefined( self ) && isalive( self ) )
    {
        if ( isdefined( var_1 ) && common_scripts\utility::_id_3C77( var_1 ) )
        {
            _id_8BCD( 0 );
            return;
        }

        var_3 = ( var_0.health - var_0._id_4C17 ) / ( var_2 - var_0._id_4C17 ) * 100;
        _id_84D0( var_3 );
        waitframe();
    }
}

_id_8BCD( var_0 )
{
    var_1 = 0.0;

    if ( var_0 )
        var_1 = 1.0;

    self _meth_82FF( "ui_show_vehicle_hud", var_1 );
}

_id_A33E( var_0 )
{
    var_0 endon( "player_dismount" );
    var_0 waittill( "death" );
    _id_84D0( 0 );
}

_id_A33B( var_0 )
{
    var_0 waittill( "player_dismount" );
    _id_8BCD( 0 );
}

_id_4026( var_0 )
{
    var_1 = 100;
    _id_84D0( var_1 );
    _id_8BCD( 1 );
    self _meth_82FF( "ui_vehicle_health_percent", var_1 );

    if ( isdefined( var_0 ) )
    {
        common_scripts\utility::_id_3C9F( var_0 );
        _id_8BCD( 0 );
    }
}

_id_84D0( var_0 )
{
    clamp( var_0, 0, 100 );
    var_0 = int( var_0 );
    self _meth_82FF( "ui_vehicle_health_percent", var_0 );
}

_id_423E( var_0, var_1 )
{
    var_2 = undefined;
    var_0 = common_scripts\utility::_id_0FA0( var_0 );

    if ( isdefined( var_1 ) )
    {
        foreach ( var_4 in var_0 )
        {
            if ( distance( var_4.origin, level.player.origin ) > var_1 )
                var_0 = common_scripts\utility::_id_0F93( var_0, var_4 );
        }
    }

    foreach ( var_4 in var_0 )
    {
        if ( _func_0C3( var_4 ) )
            var_7 = level.player _meth_8404( var_4 geteye(), 65 );
        else
            var_7 = level.player _meth_8404( var_4.origin, 65 );

        if ( isdefined( var_7 ) )
        {
            var_4._id_80E2 = common_scripts\utility::_id_302B( var_7, ( 0, 0, 0 ) );

            if ( isdefined( var_2 ) && var_4._id_80E2 < var_2._id_80E2 )
            {
                var_2 = var_4;
                continue;
            }

            if ( !isdefined( var_2 ) )
                var_2 = var_4;
        }
    }

    return var_2;
}

_id_7267( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    var_7 = self;
    var_8 = 0.4;
    var_9 = 3.2;
    var_10 = 1.4;
    var_11 = 12;
    var_12 = 12;
    var_13 = 12;
    var_14 = 10;

    if ( isdefined( var_0 ) )
        var_8 = var_0;

    if ( isdefined( var_1 ) )
        var_9 = var_1;

    if ( isdefined( var_2 ) )
        var_10 = var_2;

    if ( isdefined( var_3 ) )
        var_11 = var_3;

    if ( isdefined( var_4 ) )
        var_12 = var_4;

    if ( isdefined( var_5 ) )
        var_13 = var_5;

    if ( isdefined( var_6 ) )
        var_14 = var_6;

    if ( var_0 > 0 )
    {
        level.player _meth_807B( var_7, "TAG_PLAYER", var_0 );
        wait( var_0 );
    }
    else
        level.player _meth_807A( var_7, "TAG_PLAYER" );

    level.player _meth_8078( var_7, "tag_player", 1, var_12, var_11, var_13, var_14, 1, 0 );
    level.player _meth_8098( var_8, var_9, var_9 / 8, 2 );
}

_id_7266( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = self;
    var_6 = 0.4;
    var_7 = 12;
    var_8 = 12;
    var_9 = 12;
    var_10 = 10;

    if ( isdefined( var_0 ) )
        var_6 = var_0;

    if ( isdefined( var_1 ) )
        var_7 = var_1;

    if ( isdefined( var_2 ) )
        var_8 = var_2;

    if ( isdefined( var_3 ) )
        var_9 = var_3;

    if ( isdefined( var_4 ) )
        var_10 = var_4;

    if ( var_0 > 0 )
    {
        level.player _meth_807B( var_5, "TAG_PLAYER", var_0 );
        wait( var_6 );
    }
    else
        level.player _meth_807A( var_5, "TAG_PLAYER" );

    level.player _meth_8078( var_5, "tag_player", 1, var_7, var_8, var_9, var_10, 1, 0 );
}

_id_7220( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    var_7 = 0.4;
    var_8 = 0;
    var_9 = 0;
    var_10 = 12;
    var_11 = 12;
    var_12 = 12;
    var_13 = 10;

    if ( isdefined( var_0 ) )
        var_14 = var_0;

    if ( isdefined( var_1 ) )
        var_10 = var_1;

    if ( isdefined( var_2 ) )
        var_11 = var_2;

    if ( isdefined( var_3 ) )
        var_12 = var_3;

    if ( isdefined( var_4 ) )
        var_13 = var_4;

    if ( isdefined( var_5 ) )
        var_8 = var_5;

    if ( isdefined( var_6 ) )
        var_9 = var_6;

    level.player _meth_8096( var_7, var_8, var_9, var_11, var_10, var_12, var_13 );
}
