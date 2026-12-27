// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_520D()
{
    level._id_642A = spawnstruct();
    level._id_642A._id_3538 = [];
    level._id_642A._id_90F4 = [];

    if ( _func_1B2( "sp/moraleEarnActionTable.csv" ) )
    {
        var_0 = 1;

        for (;;)
        {
            var_1 = _func_1AE( "sp/moraleEarnActionTable.csv", var_0, 0 );

            if ( !isdefined( var_1 ) || var_1 == "" )
                break;

            level._id_642A._id_3538[var_1] = spawnstruct();
            var_2 = _func_1AE( "sp/moraleEarnActionTable.csv", var_0, 1 );
            var_3 = _func_1AE( "sp/moraleEarnActionTable.csv", var_0, 2 );
            level._id_642A._id_3538[var_1]._id_7546 = _func_0AD( var_2 );
            level._id_642A._id_3538[var_1]._id_0882 = var_3;
            var_0++;
        }
    }

    if ( _func_1B2( "sp/moraleSpendActionTable.csv" ) )
    {
        var_0 = 1;
        level._id_642A._id_6096 = 0;

        for (;;)
        {
            var_1 = _func_1AE( "sp/moraleSpendActionTable.csv", var_0, 0 );

            if ( !isdefined( var_1 ) || var_1 == "" )
                break;

            var_4 = _func_0AD( _func_1AE( "sp/moraleSpendActionTable.csv", var_0, 1 ) );
            var_5 = _func_1AE( "sp/moraleSpendActionTable.csv", var_0, 2 );
            var_6 = int( _func_1AE( "sp/moraleSpendActionTable.csv", var_0, 6 ) );
            var_7 = _func_0AD( _func_1AE( "sp/moraleSpendActionTable.csv", var_0, 7 ) );
            var_3 = _func_1AE( "sp/moraleSpendActionTable.csv", var_0, 5 );
            level._id_642A._id_90F4[var_1] = spawnstruct();
            level._id_642A._id_90F4[var_1]._id_0883 = var_1;
            level._id_642A._id_90F4[var_1]._id_7548 = var_4;
            level._id_642A._id_90F4[var_1]._id_90F3 = var_0;
            level._id_642A._id_90F4[var_1]._id_2948 = 0;
            level._id_642A._id_90F4[var_1]._id_7769 = 0;
            level._id_642A._id_90F4[var_1]._id_4F77 = 0;
            level._id_642A._id_90F4[var_1]._id_6A6F = -1;
            level._id_642A._id_90F4[var_1]._id_3EE3 = var_5;
            level._id_642A._id_90F4[var_1]._id_3E9E = undefined;
            level._id_642A._id_90F4[var_1]._id_083F = var_6;
            level._id_642A._id_90F4[var_1]._id_08BB = var_7;
            level._id_642A._id_90F4[var_1]._id_0882 = var_3;

            if ( level._id_015D == "aachen_b" )
            {
                level._id_642A._id_90F4[var_1]._id_2948 = level.player _meth_820E( "morale_actionPoints_slot" + ( var_0 - 1 ) );
                level._id_642A._id_90F4[var_1]._id_7769 = level.player _meth_820E( "morale_actionProgress_slot" + ( var_0 - 1 ) );
                level._id_642A._id_90F4[var_1]._id_4F77 = level.player _meth_820E( "morale_actionHudStatus_slot" + ( var_0 - 1 ) );
            }
            else
            {
                level.player _meth_820F( "morale_actionPoints_slot" + ( level._id_642A._id_90F4[var_1]._id_90F3 - 1 ), 0 );
                level.player _meth_820F( "morale_actionHudStatus_slot" + ( level._id_642A._id_90F4[var_1]._id_90F3 - 1 ), 0 );
                level.player _meth_820F( "morale_actionProgress_slot" + ( level._id_642A._id_90F4[var_1]._id_90F3 - 1 ), 0 );
            }

            if ( var_4 > level._id_642A._id_6096 )
                level._id_642A._id_6096 = var_4;

            var_0++;
        }
    }

    if ( _func_1B2( "sp/moraleSystemTable.csv" ) )
    {
        var_0 = 1;
        var_8 = _func_1AE( "sp/moraleSystemTable.csv", var_0, 0 );

        if ( !isdefined( var_8 ) || var_8 == "" )
            var_8 = 10.0;

        level._id_642A._id_7547 = _func_0AD( var_8 );
        var_9 = _func_1AE( "sp/moraleSystemTable.csv", var_0, 1 );

        if ( !isdefined( var_9 ) || var_9 == "" )
            var_9 = 30.0;

        level._id_642A._id_6096 = _func_0AD( var_9 );
        var_10 = _func_1AE( "sp/moraleSystemTable.csv", var_0, 2 );

        if ( !isdefined( var_10 ) || var_10 == "" )
            var_10 = 5.0;

        level._id_642A._id_7549 = _func_0AD( var_10 );
    }

    level._id_6429 = 0;
}

_id_520B()
{
    level._id_6427 = [];

    if ( _func_1B2( "sp/_morale_action_items.csv" ) )
    {
        for ( var_0 = 1; var_0 <= 64; var_0++ )
        {
            var_1 = tablelookup( "sp/_morale_action_items.csv", 0, var_0, 1 );

            if ( var_1 == "" )
                var_1 = undefined;

            var_2 = tablelookup( "sp/_morale_action_items.csv", 0, var_0, 2 );

            if ( var_2 == "" )
                var_2 = undefined;

            var_3 = tablelookup( "sp/_morale_action_items.csv", 0, var_0, 3 );

            if ( var_3 == "" )
                var_3 = undefined;

            var_4 = tablelookup( "sp/_morale_action_items.csv", 0, var_0, 4 );

            if ( var_4 == "" )
                var_4 = undefined;

            var_5 = tablelookup( "sp/_morale_action_items.csv", 0, var_0, 5 );

            if ( var_5 == "" )
                var_5 = undefined;

            var_6 = tablelookup( "sp/_morale_action_items.csv", 0, var_0, 6 );

            if ( var_6 == "" )
                var_6 = undefined;

            var_7 = tablelookup( "sp/_morale_action_items.csv", 0, var_0, 7 );

            if ( var_7 == "" )
                var_7 = undefined;

            var_8 = tablelookup( "sp/_morale_action_items.csv", 0, var_0, 8 );

            if ( var_8 == "" )
                var_8 = undefined;

            if ( isdefined( var_1 ) && isdefined( var_2 ) )
            {
                if ( !isdefined( level._id_6427[var_1] ) )
                    level._id_6427[var_1] = [];

                var_9 = level._id_6427[var_1].size;
                level._id_6427[var_1][var_9] = spawnstruct();
                level._id_6427[var_1][var_9]._id_5ADC = var_2;
                level._id_6427[var_1][var_9]._id_502A = var_0;
                level._id_6427[var_1][var_9]._id_A5CE = var_3;
                level._id_6427[var_1][var_9]._id_5CAE = var_4;
                level._id_6427[var_1][var_9]._id_1ECA = var_5;
                level._id_6427[var_1][var_9]._id_5CB4 = var_6;
                level._id_6427[var_1][var_9]._id_1ED0 = var_7;
                var_10 = level.player _meth_85FB( level._id_6427[var_1][var_9]._id_502A );
                level._id_6427[var_1][var_9]._id_2566 = var_10;
            }
        }
    }
}

main()
{
    thread _id_02DB::main();
    thread _id_0292::main();
    thread _id_02FD::main();
    precachestring( &"add_morale_timer" );
    precachestring( &"update_morale_timer" );
    precachestring( &"remove_morale_timer" );
    precachestring( &"finish_morale_timer" );
    precachestring( &"morale_timer_in_range" );
    precachestring( &"update_morale_timer_arrow" );
    precachestring( &"updateMoraleHud" );
    _id_520D();
    _id_520B();
    _id_520E();
    level._id_6428 = [];

    if ( 0 )
        _id_520C();

    level._id_7720 = [];
    level._id_7721 = [];
    setdvarifuninitialized( "morale_required_for_spending", 1 );
    setdvarifuninitialized( "morale_debug_show_points", 0 );
    setdvarifuninitialized( "reset_morale_on_spawn", 0 );
    setdvarifuninitialized( "morale_give_points", 0.0 );
    setdvarifuninitialized( "morale_debug_unlock_all_tiers", 0 );

    if ( level._id_015D != "aachen_b" )
    {
        for ( var_0 = 0; var_0 < 5; var_0++ )
        {
            var_1 = "morale_actionProgress_slot" + var_0;
            level.player _meth_820F( var_1, 0 );
            var_1 = "morale_actionPoints_slot" + var_0;
            level.player _meth_820F( var_1, 0.0 );
        }
    }

    level.player _id_5241();
    level.player thread _id_83D9();
    level.player thread _id_2162();
    level.player thread _id_62DB();
    level._id_641C = 1;
    level.player thread _id_6425();
}

_id_9A77( var_0 )
{
    self._id_640E = var_0;
}

_id_8529( var_0, var_1, var_2 )
{
    if ( !isdefined( var_1 ) )
        var_1 = _id_02D5::_id_4121();

    if ( !isdefined( level._id_6427[var_1] ) && ( !isdefined( level._id_7720[var_1] ) || isdefined( level._id_7720[var_1] ) && !level._id_7720[var_1] ) )
    {
        level._id_7720[var_1] = 1;
        return;
    }

    if ( !isdefined( var_0 ) )
        return;

    foreach ( var_4 in level._id_6427[var_1] )
    {
        if ( _id_55BB( var_0, var_1 ) )
            break;

        if ( var_4._id_5ADC == var_0 )
        {
            if ( var_2 == "drag" )
            {
                var_5 = level.player _meth_820E( "ach_iveGotYou" );

                if ( var_5 < 9 )
                {
                    level.player _meth_820F( "ach_iveGotYou", var_5 + 1 );

                    if ( var_5 + 1 >= 9 )
                        _id_0321::_id_476F( "DRAG" );
                }
            }
            else if ( var_2 == "struggle" )
            {
                var_5 = level.player _meth_820E( "ach_rescuer" );

                if ( var_5 < 10 )
                {
                    level.player _meth_820F( "ach_rescuer", var_5 + 1 );

                    if ( var_5 + 1 >= 10 )
                        _id_0321::_id_476F( "RESCUER" );
                }
            }
            else if ( var_2 == "surrender" )
            {
                var_5 = level.player _meth_820E( "ach_quarterGiven" );

                if ( var_5 < 4 )
                {
                    level.player _meth_820F( "ach_quarterGiven", var_5 + 1 );

                    if ( var_5 + 1 >= 4 )
                        _id_0321::_id_476F( "SURRENDER" );
                }
            }

            level.player _meth_85FC( var_4._id_502A );
            break;
        }
    }

    _func_004();
}

_id_55BB( var_0, var_1 )
{
    if ( !isdefined( var_1 ) )
        var_1 = _id_02D5::_id_4121();

    if ( !isdefined( level._id_6427[var_1] ) )
        return 0;

    foreach ( var_3 in level._id_6427[var_1] )
    {
        if ( isdefined( var_3._id_5ADC ) && var_3._id_5ADC == var_0 )
            return level.player _meth_85FB( var_3._id_502A );
    }

    return 0;
}

_id_421C( var_0, var_1 )
{
    if ( !isdefined( var_1 ) )
        var_1 = _id_02D5::_id_4121();

    if ( !isdefined( level._id_6427[var_1] ) )
        return [ undefined, undefined ];

    foreach ( var_3 in level._id_6427[var_1] )
    {
        if ( isdefined( var_3._id_5ADC ) && var_3._id_5ADC == var_0 )
            return [ var_3._id_5CAE, var_3._id_1ECA ];
    }
}

_id_421F( var_0, var_1 )
{
    if ( !isdefined( var_1 ) )
        var_1 = _id_02D5::_id_4121();

    if ( !isdefined( level._id_6427[var_1] ) )
        return [ undefined, undefined ];

    foreach ( var_3 in level._id_6427[var_1] )
    {
        if ( isdefined( var_3._id_5ADC ) && var_3._id_5ADC == var_0 )
            return [ var_3._id_5CB4, var_3._id_1ED0 ];
    }
}

_id_421D()
{
    return "heroic_drag";
}

_id_4223()
{
    return "heroic_save";
}

_id_4225()
{
    return "heroic_surrender";
}

_id_421B()
{
    return "morale_system_ammo_toss";
}

_id_421E()
{
    return "morale_system_grenade_toss";
}

_id_4222()
{
    return "morale_system_mortar_strike";
}

_id_4224()
{
    return "morale_system_spotting";
}

_id_4221()
{
    return "morale_system_medkit_toss";
}

_id_422A()
{
    return "heroic_surrender";
}

_id_4162( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = _id_02D5::_id_4121();

    var_1 = [];

    foreach ( var_3 in level._id_6427[var_0] )
    {
        if ( isdefined( var_3._id_5ADC ) && issubstr( var_3._id_5ADC, "heroic_drag" ) && var_3._id_2566 )
            var_1[var_1.size] = var_3;
    }

    return var_1;
}

_id_430E( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = _id_02D5::_id_4121();

    var_1 = [];

    foreach ( var_3 in level._id_6427[var_0] )
    {
        if ( isdefined( var_3._id_5ADC ) && issubstr( var_3._id_5ADC, "heroic_save" ) && var_3._id_2566 )
            var_1[var_1.size] = var_3;
    }

    return var_1;
}

_id_4368( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = _id_02D5::_id_4121();

    var_1 = [];

    foreach ( var_3 in level._id_6427[var_0] )
    {
        if ( isdefined( var_3._id_5ADC ) && issubstr( var_3._id_5ADC, "heroic_surrender" ) && var_3._id_2566 )
            var_1[var_1.size] = var_3;
    }

    return var_1;
}

_id_A8B7()
{
    self endon( "death" );

    for (;;)
    {
        var_0 = getdvarfloat( "morale_give_points", 0.0 );

        if ( var_0 != 0.0 )
        {
            _id_475E( var_0 );
            setdvar( "morale_give_points", 0.0 );
        }

        waitframe();
    }
}

_id_83D9()
{
    for (;;)
    {
        _id_53E3();
        wait 0.5;
    }
}

_id_420C()
{
    var_0 = level._id_642A._id_6096;
    self _meth_82FF( "ui_morale_points_max", var_0 );
    return var_0;
}

_id_53E3()
{
    var_0 = self _meth_8646();
    var_1 = 0.0;

    if ( var_0 >= _id_420C() )
        var_1 = 1.0;
    else
    {
        for ( var_2 = var_0; var_2 >= level._id_642A._id_7547; var_2 = var_2 - level._id_642A._id_7547 )
        {

        }

        var_1 = var_2 / level._id_642A._id_7547;
    }

    self _meth_82FF( "ui_morale_points", var_0 );
    self _meth_82FF( "ui_morale_current_percentage", var_1 );
}

_id_2162()
{
    for (;;)
    {
        if ( ( _func_078() || getdvarint( "reset_morale_on_spawn", 0 ) == 1 ) && level.player.health > 0 )
        {
            _id_A093();
            _id_7D3D();
            wait 2.0;
        }

        waitframe();
    }
}

_id_520C()
{
    var_0 = _func_0CD();
    var_1 = _func_0CB();

    foreach ( var_3 in var_0 )
    {
        if ( isdefined( var_3._id_81B6 ) && var_3._id_81B6 != "none" )
        {
            var_4 = _id_02DF::_id_6744( var_3._id_81B6 );
            var_5 = _id_422B( var_4 );

            if ( var_5 != "" )
                var_3 _id_0321::_id_0961( ::_id_7BBB );
        }
    }

    foreach ( var_8 in var_1 )
    {
        if ( isdefined( var_8._id_81B6 ) && var_8._id_81B6 != "none" )
        {
            var_4 = _id_02DF::_id_6744( var_8._id_81B6 );
            var_5 = _id_422B( var_4 );

            if ( var_5 != "" )
                var_8 _id_3634( 1 );
        }
    }
}

_id_422B( var_0 )
{
    if ( isdefined( var_0 ) )
    {
        foreach ( var_2 in level._id_642A._id_90F4 )
        {
            if ( var_2._id_3EE3 == var_0 )
                return var_2._id_0883;
        }
    }

    return "";
}

_id_7BBB()
{
    _id_3634( 1 );
}

_id_3634( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = 0;

    var_1 = _id_422B( self._id_81B6 );

    if ( var_1 != "" )
    {
        if ( level._id_642A._id_90F4[var_1]._id_083F == 0 )
            return;

        if ( !isdefined( self._id_6406 ) || !self._id_6406 )
        {
            self._id_6406 = 1;
            level._id_642A._id_90F4[var_1]._id_3E9E = self;

            if ( level._id_642A._id_90F4[var_1]._id_7769 != 3 )
            {
                level._id_642A._id_90F4[var_1]._id_7769 = 2;

                if ( var_0 )
                    level._id_642A._id_90F4[var_1]._id_2948 = 0;
            }
            else
            {
                level._id_642A._id_90F4[var_1]._id_2948 = level._id_642A._id_90F4[var_1]._id_7548;

                if ( level._id_642A._id_90F4[var_1]._id_4F77 != 0 )
                    _id_0943( level._id_642A._id_90F4[var_1] );
            }

            var_2 = level.player _id_1F5A( level._id_642A._id_90F4[var_1] );

            if ( var_2 )
                level._id_642A._id_90F4[var_1]._id_4F77 = 2;
            else
                level._id_642A._id_90F4[var_1]._id_4F77 = 1;

            level._id_642A._id_90F4[var_1]._id_6A6F = _id_08F6( var_1 );
            _id_A093();
        }
        else
        {

        }
    }
    else
    {

    }
}

_id_2F4E( var_0, var_1 )
{
    var_2 = _id_422B( self._id_81B6 );

    if ( var_2 != "" )
    {
        if ( !isdefined( var_1 ) )
            var_1 = 1;

        if ( var_1 )
            wait 0.1;

        if ( !isdefined( var_0 ) )
            var_0 = 1;

        self._id_6406 = 0;
        level._id_642A._id_90F4[var_2]._id_7769 = 0;
        level._id_642A._id_90F4[var_2]._id_4F77 = 0;

        if ( var_0 )
            level._id_642A._id_90F4[var_2]._id_2948 = 0;

        if ( level._id_642A._id_90F4[var_2]._id_6A6F >= 0 )
        {
            _id_7C6C( level._id_642A._id_90F4[var_2]._id_6A6F );
            level._id_642A._id_90F4[var_2]._id_6A6F = -1;
        }

        level._id_642A._id_90F4[var_2]._id_3E9E _id_02DD::_id_7C9F( 0 );
        _id_A093();
    }
    else
    {

    }
}

_id_2A6F( var_0, var_1, var_2 )
{
    if ( !isdefined( var_0 ) )
        var_0 = 0;

    if ( !isdefined( var_1 ) )
        var_1 = 0;

    if ( !isdefined( var_2 ) )
        var_2 = 0;

    var_3 = _id_422B( self._id_81B6 );

    if ( var_3 != "" )
    {
        self._id_6406 = 0;

        if ( var_0 )
            level._id_642A._id_90F4[var_3]._id_7769 = 2;
        else
            level._id_642A._id_90F4[var_3]._id_7769 = 1;

        if ( var_1 )
        {
            level._id_642A._id_90F4[var_3]._id_4F77 = 1;
            level._id_642A._id_90F4[var_3]._id_3E9E = self;
            level._id_642A._id_90F4[var_3]._id_6A6F = _id_08F6( var_3 );
        }
        else
        {
            if ( level._id_642A._id_90F4[var_3]._id_6A6F >= 0 )
            {
                _id_7C6C( level._id_642A._id_90F4[var_3]._id_6A6F );
                level._id_642A._id_90F4[var_3]._id_6A6F = -1;
            }

            level._id_642A._id_90F4[var_3]._id_4F77 = 0;
        }

        if ( !var_2 )
            level._id_642A._id_90F4[var_3]._id_3E9E _id_02DD::_id_7C9F( 0 );

        _id_A093();
    }
    else
    {

    }
}

_id_9E94()
{
    self._id_6406 = 1;
}

_id_9E8D()
{
    self._id_6406 = 0;
}

_id_08F6( var_0 )
{
    for ( var_1 = 0; var_1 < 5; var_1++ )
    {
        if ( isdefined( level._id_6428[var_1] ) && level._id_6428[var_1] == var_0 )
            return var_1;

        if ( !isdefined( level._id_6428[var_1] ) || level._id_6428[var_1] == "" )
        {
            var_2 = var_1;

            if ( var_2 > 0 )
            {
                while ( var_2 > 0 )
                {
                    var_2 = var_2 - 1;
                    var_3 = level._id_6428[var_2];
                    var_4 = level._id_642A._id_90F4[var_0];
                    var_5 = level._id_642A._id_90F4[var_3];

                    if ( var_4._id_7548 < var_5._id_7548 )
                    {
                        var_6 = var_2 + 1;
                        level._id_6428[var_6] = var_3;
                        level._id_642A._id_90F4[var_3]._id_6A6F = var_6;

                        if ( isdefined( var_5._id_3E9E ) && isdefined( var_5._id_3E9E._id_650E ) )
                        {
                            var_5._id_3E9E._id_650E._id_6426 = var_6;

                            foreach ( var_8 in var_5._id_3E9E._id_650E._id_37A6._id_502B )
                                _func_327( &"morale_update_index", 2, var_8, var_6 );
                        }

                        continue;
                    }

                    var_2 = var_2 + 1;
                    break;
                }
            }

            level._id_6428[var_2] = var_0;
            level._id_6429 = level._id_6429 + 1;
            return var_2;
        }
    }

    return -1;
}

_id_7C6C( var_0 )
{
    for ( var_1 = var_0; var_1 < 5; var_1++ )
    {
        if ( isdefined( level._id_6428[var_1] ) )
        {
            level._id_6428[var_1] = level._id_6428[var_1 + 1];

            if ( isdefined( level._id_6428[var_1] ) && isdefined( level._id_642A._id_90F4[level._id_6428[var_1]] ) )
                level._id_642A._id_90F4[level._id_6428[var_1]]._id_6A6F = var_1;
        }
    }

    level._id_6428[level._id_6429] = "";
    level._id_6429 = level._id_6429 - 1;
}

_id_5241()
{
    if ( level._id_015D != "aachen_b" )
        self _meth_8647( 0.0 );

    self._id_6877 = 0;
    self._id_686F = 0;
    self._id_640E = 1;
    level.player _meth_82FF( "ui_morale_points_per_chevron", level._id_642A._id_7547 );
    level.player _meth_82FF( "ui_morale_points_max", _id_420C() );

    if ( level._id_015D != "aachen_b" )
        level.player _meth_82FF( "ui_morale_current_percentage", 0.0 );
}

_id_852B( var_0 )
{
    level._id_642A._id_7547 = var_0;
    level.player _meth_82FF( "ui_morale_points_per_chevron", level._id_642A._id_7547 );
}

_id_8059()
{
    foreach ( var_1 in level._id_642A._id_90F4 )
    {
        level.player _meth_820F( "morale_actionProgress_slot" + ( var_1._id_90F3 - 1 ), var_1._id_7769 );
        level.player _meth_820F( "morale_actionHudStatus_slot" + ( var_1._id_90F3 - 1 ), var_1._id_4F77 );
        level.player _meth_820F( "morale_actionPoints_slot" + ( var_1._id_90F3 - 1 ), var_1._id_2948 );
    }
}

_id_7D39( var_0 )
{
    if ( level._id_642A._id_90F4[var_0]._id_6A6F >= 0 )
    {
        var_1 = undefined;
        var_2 = undefined;
        var_3 = undefined;

        if ( 0 && _id_0321::_id_7259() )
        {
            var_1 = 2;
            var_2 = 2;
            var_3 = 0;
            level._id_642A._id_90F4[var_0]._id_3E9E _id_02DD::_id_7C9F( 0 );
        }
        else
        {
            var_4 = "morale_actionHudstatus_slot" + ( level._id_642A._id_90F4[var_0]._id_90F3 - 1 );
            var_1 = level.player _meth_820E( var_4 );
            var_4 = "morale_actionProgress_slot" + ( level._id_642A._id_90F4[var_0]._id_90F3 - 1 );
            var_2 = level.player _meth_820E( var_4 );
            var_4 = "morale_actionPoints_slot" + ( level._id_642A._id_90F4[var_0]._id_90F3 - 1 );
            var_3 = level.player _meth_820E( var_4 );
        }

        level._id_642A._id_90F4[var_0]._id_4F77 = var_1;
        level._id_642A._id_90F4[var_0]._id_7769 = var_2;
        level._id_642A._id_90F4[var_0]._id_2948 = var_3;

        if ( var_2 != 3 )
            level._id_642A._id_90F4[var_0]._id_2948 = var_3;
        else
            level._id_642A._id_90F4[var_0]._id_3E9E _id_5FA0( level._id_642A._id_90F4[var_0], 1 );

        var_5 = "ui_morale_actionPoints_slot" + level._id_642A._id_90F4[var_0]._id_6A6F;
        _func_032( var_5, level._id_642A._id_90F4[var_0]._id_2948 );
    }
}

_id_7D3D()
{
    self _meth_8647( 0.0 );
}

_id_4BAC()
{
    if ( getdvarint( "morale_required_for_spending", 0 ) == 0 )
        return 1;

    if ( !self._id_640E )
        return 0;

    foreach ( var_1 in level._id_642A._id_90F4 )
    {
        if ( var_1._id_7769 == 3 )
            return 1;
    }

    return 0;
}

_id_4BAB()
{
    return _id_4BAA( "morale_system_ammo_toss" );
}

_id_4BAD()
{
    return _id_4BAA( "morale_system_grenade_toss" );
}

_id_4BAE()
{
    return _id_4BAA( "morale_system_medkit_toss" );
}

_id_4BB0()
{
    return _id_4BAA( "morale_system_spotting" );
}

_id_4BAF()
{
    return _id_4BAA( "morale_system_mortar_strike" );
}

_id_4BAA( var_0 )
{
    if ( !isdefined( level._id_642A._id_90F4[var_0] ) || !isdefined( level._id_642A._id_90F4[var_0]._id_7769 ) )
    {
        if ( !isdefined( level._id_7721[var_0] ) || level._id_7721[var_0] <= 0 )
            level._id_7721[var_0] = 1;

        return 0;
    }

    if ( getdvarint( "morale_required_for_spending", 0 ) == 0 )
        return 1;

    if ( !self._id_640E )
        return 0;

    if ( level._id_642A._id_90F4[var_0]._id_7769 == 3 )
        return 1;
    else
        return 0;
}

_id_475E( var_0 )
{
    var_1 = undefined;

    if ( self _meth_82AA( "specialty_leadership2", 1 ) )
        var_0 = var_0 * getdvarfloat( "5450", 1.0 );
    else if ( self _meth_82AA( "specialty_leadership1", 1 ) )
        var_0 = var_0 * getdvarfloat( "2230", 1.0 );

    if ( getdvarint( "morale_debug_show_points", 0 ) == 1 )
        _func_18C( "+" + var_0 );

    var_2 = _id_420C();
    var_3 = self _meth_8646();

    if ( var_3 + var_0 > var_2 )
        var_1 = var_2;
    else
        var_1 = var_3 + var_0;

    self notify( "morale_gained" );
    self _meth_8647( var_1 );
    _id_53E3();
    _id_A0B2( var_0 );
}

_id_4841()
{
    var_0 = _id_422B( self._id_81B6 );
    var_1 = level._id_642A._id_90F4[var_0];
    _id_5FA0( var_1 );

    if ( var_1._id_4F77 != 0 )
    {
        var_2 = "ui_morale_actionPoints_slot" + var_1._id_6A6F;
        _func_032( var_2, var_1._id_2948 );
    }
}

_id_A0B2( var_0 )
{
    foreach ( var_2 in level._id_642A._id_90F4 )
    {
        if ( var_2._id_7769 == 2 )
        {
            var_2._id_2948 = var_2._id_2948 + var_0;

            if ( var_2._id_2948 >= var_2._id_7548 )
                _id_5FA0( var_2 );

            if ( var_2._id_4F77 != 0 )
            {
                var_3 = "ui_morale_actionPoints_slot" + var_2._id_6A6F;
                _func_032( var_3, var_2._id_2948 );
            }
        }
    }
}

_id_5FA0( var_0, var_1 )
{
    var_0._id_2948 = var_0._id_7548;
    var_0._id_7769 = 3;

    if ( !isdefined( var_1 ) )
        var_1 = 0;

    if ( var_0._id_0883 == "morale_system_medkit_toss" )
    {
        level._id_7AFA = gettime();
        _func_0F6( self.origin, "script_morale_medkit_toss_available: medkit_toss_time_available %d", int( level._id_7AFA / 1000 ) );
    }

    if ( var_0._id_0883 == "morale_system_ammo_toss" )
    {
        level._id_7AF6 = gettime();
        _func_0F6( self.origin, "script_morale_ammo_toss_available: ammo_toss_time_available %d", int( level._id_7AF6 / 1000 ) );
    }

    if ( var_0._id_0883 == "morale_system_spotting" )
    {
        level._id_7AFE = gettime();
        _func_0F6( self.origin, "script_morale_spotting_available: spotting_time_available %d", int( level._id_7AFE / 1000 ) );
    }

    if ( var_0._id_0883 == "morale_system_grenade_toss" )
    {
        level._id_7AF8 = gettime();
        _func_0F6( self.origin, "script_morale_grenade_toss_available: grenade_toss_time_available %d", int( level._id_7AF8 / 1000 ) );
    }

    if ( var_0._id_0883 == "morale_system_mortar_strike" )
    {
        level._id_7AFC = gettime();
        _func_0F6( self.origin, "script_morale_mortar_toss_available: mortar_toss_time_available %d", int( level._id_7AFC / 1000 ) );
    }

    if ( var_0._id_4F77 != 0 )
    {
        if ( isdefined( level.player ) )
            level.player _id_083C( var_0._id_0883 );

        if ( !var_1 )
            _id_0943( var_0 );
    }
}

_id_422C( var_0 )
{
    return level._id_642A._id_90F4[var_0]._id_2948;
}

_id_852A( var_0, var_1 )
{
    var_2 = level._id_642A._id_90F4[var_0];

    if ( var_2._id_7769 == 2 )
    {
        var_2._id_2948 = var_1;

        if ( var_2._id_2948 >= var_2._id_7548 )
        {
            var_2._id_2948 = var_2._id_7548;
            var_2._id_7769 = 3;

            if ( var_2._id_4F77 != 0 )
                _id_0943( var_2 );
        }

        if ( var_2._id_4F77 != 0 )
        {
            var_3 = "ui_morale_actionPoints_slot" + var_2._id_6A6F;
            _func_032( var_3, var_2._id_2948 );
        }
    }
}

_id_422D( var_0 )
{
    return level._id_642A._id_90F4[var_0]._id_7548;
}

_id_405E( var_0 )
{
    return level._id_642A._id_90F4[var_0]._id_08BB;
}

_id_0943( var_0 )
{
    if ( isdefined( var_0 ) && isdefined( var_0._id_0883 ) && isdefined( var_0._id_3E9E ) )
    {
        var_1 = _id_02DB::_id_415B( var_0._id_0883 );
        var_2 = _id_02DB::_id_422E();
        var_3 = _id_02DB::_id_4220();
        var_4 = _id_02DB::_id_4226();
        var_5 = _id_02DB::_id_4227();
        var_6 = _id_02DB::_id_4228();
        var_7 = _id_02DB::_id_4229();
        var_0._id_3E9E thread _id_02DD::_id_0942( var_0._id_0883, var_0._id_3E9E, var_5, var_4, var_6, var_1, var_2, var_3, undefined, undefined, undefined, undefined, var_7, undefined, undefined, undefined );
    }
}

_id_A093()
{
    for ( var_0 = 0; var_0 < 5; var_0++ )
    {
        if ( isdefined( level._id_6428[var_0] ) && level._id_6428[var_0] != "" )
        {
            var_1 = level._id_6428[var_0];
            var_2 = level._id_642A._id_90F4[var_1]._id_90F3;
            var_3 = "ui_morale_actionID_slot" + var_0;
            _func_032( var_3, var_2 );
            var_4 = level._id_642A._id_90F4[var_1]._id_4F77;
            var_3 = "ui_morale_actionAvailability_slot" + var_0;
            _func_032( var_3, var_4 );
            var_5 = level._id_642A._id_90F4[var_1]._id_2948;
            var_3 = "ui_morale_actionPoints_slot" + var_0;
            _func_032( var_3, var_5 );
        }
        else
        {
            var_2 = -1;
            var_3 = "ui_morale_actionID_slot" + var_0;
            _func_032( var_3, var_2 );
            var_4 = 0;
            var_3 = "ui_morale_actionAvailability_slot" + var_0;
            _func_032( var_3, var_4 );
            var_5 = 0;
            var_3 = "ui_morale_actionPoints_slot" + var_0;
            _func_032( var_3, var_5 );
        }
    }

    _func_226( &"updateMoraleHud" );
}

_id_95CC( var_0 )
{
    if ( getdvarint( "morale_debug_show_points", 0 ) == 1 )
        _func_18C( "-" + var_0 );

    var_1 = self _meth_8646();

    if ( var_1 - var_0 < 0.0 )
        self _meth_8647( 0.0 );
    else
        self _meth_8647( var_1 - var_0 );

    _id_53E3();
}

_id_7B99()
{
    _id_7B97( "morale_system_ammo_toss" );
    self notify( "ammo_toss_registered" );
}

_id_7BB0()
{
    _id_7B97( "morale_system_grenade_toss" );
    self notify( "grenade_toss_registered" );
}

_id_7BB8()
{
    _id_7B97( "morale_system_medkit_toss" );
    self notify( "medkit_toss_registered" );
}

_id_7BD4()
{
    _id_7B97( "morale_system_spotting" );
    self notify( "spotting_registered" );
}

_id_7BBC()
{
    _id_7B97( "morale_system_mortar_strike" );
    self notify( "mortar_strike_registered" );
}

_id_7B97( var_0 )
{
    if ( !isdefined( level._id_642A._id_90F4[var_0] ) || !isdefined( level._id_642A._id_90F4[var_0]._id_2948 ) || !isdefined( level._id_642A._id_90F4[var_0]._id_7769 ) || !isdefined( level._id_642A._id_90F4[var_0]._id_6A6F ) )
    {
        if ( !isdefined( level._id_7721[var_0] ) || level._id_7721[var_0] <= 0 )
            level._id_7721[var_0] = 1;

        return;
    }

    level._id_642A._id_90F4[var_0]._id_2948 = 0;
    level._id_642A._id_90F4[var_0]._id_7769 = 2;
    var_1 = "ui_morale_actionPoints_slot" + level._id_642A._id_90F4[var_0]._id_6A6F;
    _func_032( var_1, level._id_642A._id_90F4[var_0]._id_2948 );
    level._id_642A._id_90F4[var_0]._id_3E9E _id_02DD::_id_7C9F( 1 );
}

_id_7BAC()
{

}

_id_7B9C( var_0 )
{
    _id_8529( var_0, undefined, "surrender" );
    _id_02E7::_id_1FF3( "moraleactions", 1 );
    _id_475E( level._id_642A._id_3538["heroic_surrender"]._id_7546 );
}

_id_7BA8( var_0 )
{
    _id_8529( var_0, undefined, "drag" );
    _id_02E7::_id_1FF3( "moraleactions", 1 );
    _id_475E( level._id_642A._id_3538["heroic_drag"]._id_7546 );
}

_id_7BAF( var_0 )
{
    level endon( "missionfailed" );
    var_1 = _func_0CB( "allies" );
    var_2 = [];

    foreach ( var_4 in var_1 )
    {
        var_5 = 1;

        if ( 1 )
            var_5 = _func_07F( self.origin, var_4.origin, 0, var_4, level.player, 0, var_0 ) || _func_07F( self.origin, var_4 geteye(), 0, var_4, level.player, 0, var_0 ) || _func_07F( self.origin, var_4 _meth_8216( 0.0, 0.0, 0.0 ), 0, var_4, level.player, 0, var_0 );

        if ( var_5 && isdefined( var_4 ) && isalive( var_4 ) && distancesquared( var_4.origin, level.player.origin ) < 22500.0 )
            var_2[var_2.size] = var_4;
    }

    _id_475E( level._id_642A._id_3538["morale_system_grenade_throwback"]._id_7546 );

    if ( issubstr( var_0._id_A9E0, "usa" ) )
        return;

    var_0 waittill( "explode" );
    wait 0.5;
    var_7 = level.player _meth_820E( "ach_potatoMasher" );

    if ( var_7 < 5 )
    {
        level.player _meth_820F( "ach_potatoMasher", var_7 + var_2.size );

        if ( var_7 + var_2.size >= 5 )
            _id_0321::_id_476F( "PROTECTOR" );
    }

    if ( var_2.size > 0 )
        _id_475E( level._id_642A._id_3538["morale_system_grenade_throwback_saved_ally"]._id_7546 );
}

_id_7BB3( var_0, var_1, var_2, var_3 )
{
    if ( isdefined( var_0 ) )
    {
        if ( isdefined( var_0.team ) && var_0.team == self.team )
            return;

        if ( _func_0C1( var_0 ) )
            _id_7BC0();
        else if ( var_0 _id_0323::_id_5845() )
        {
            if ( isdefined( var_0._id_7E77 ) )
            {
                foreach ( var_5 in var_0._id_7E77 )
                {
                    if ( isdefined( var_5 ) )
                        _id_7BC0();
                }
            }
        }

        if ( var_0 _id_A863() )
            _id_7BB1();

        if ( var_0 _id_A864() )
            _id_7BC7( var_0._id_6408, var_0 );

        if ( _id_A868() )
            _id_7BD9();

        if ( _id_2054( var_1 ) )
            _id_7BB9();

        if ( _id_2053( var_1 ) )
            _id_7BAE();
    }
}

_id_7BC0()
{
    _id_475E( level._id_642A._id_3538["morale_system_kill"]._id_7546 );
}

_id_7BC7( var_0, var_1 )
{
    var_2 = var_1._id_4CBE;

    if ( isdefined( var_2 ) && isalive( var_2 ) && ( !var_2 _meth_81CD() || var_2._id_0068 ) )
    {
        _id_8529( var_0, undefined, "struggle" );
        _id_02E7::_id_1FF3( "moraleactions", 1 );
        _id_475E( level._id_642A._id_3538["heroic_save"]._id_7546 );
    }
}

_id_7BB1()
{
    _id_475E( level._id_642A._id_3538["morale_system_headshot_kill"]._id_7546 );
}

_id_7BAE()
{
    _id_475E( level._id_642A._id_3538["morale_system_grenade_kill"]._id_7546 );
}

_id_7BB9()
{
    _id_475E( level._id_642A._id_3538["morale_system_melee_kill"]._id_7546 );
}

_id_7BD9()
{
    _id_475E( level._id_642A._id_3538["morale_system_turret_kill"]._id_7546 );
}

_id_7B9D()
{
    _id_475E( level._id_642A._id_3538["morale_system_assist"]._id_7546 );
}

_id_A864()
{
    if ( isdefined( self._id_55A1 ) )
        return 1;
    else
        return 0;
}

_id_A868()
{
    if ( self _meth_8347() )
        return 1;
    else
        return 0;
}

_id_A863()
{
    if ( isdefined( self._id_2EF0 ) && self._id_2EF0 )
        return 1;

    if ( !isdefined( self._id_0065 ) )
        return 0;

    return self._id_0065 == "helmet" || self._id_0065 == "head" || self._id_0065 == "neck";
}

_id_2054( var_0 )
{
    var_0 = _func_117( var_0 );

    switch ( var_0 )
    {
        case "mod_melee":
            return 1;
        default:
            return 0;
    }

    return 0;
}

_id_2052( var_0 )
{
    var_0 = _func_117( var_0 );

    switch ( var_0 )
    {
        case "splash":
        case "mod_grenade_splash":
        case "mod_grenade":
        case "mod_explosive":
        case "mod_projectile_splash":
        case "mod_projectile":
            return 1;
        default:
            return 0;
    }

    return 0;
}

_id_2053( var_0 )
{
    var_0 = _func_117( var_0 );

    switch ( var_0 )
    {
        case "mod_grenade_splash":
        case "mod_grenade":
            return 1;
        default:
            return 0;
    }

    return 0;
}

_id_924D( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    var_8 = _id_6410( self._id_A01E );
    var_9 = var_8._id_00D4;
    var_10 = self._id_A01E;
    var_8._id_94D8 = var_4;

    if ( !isdefined( var_7 ) )
        var_7 = 0;

    var_8._id_A1EC = var_7;
    var_11 = "tag_origin";
    var_12 = self;

    if ( _func_296( var_0 ) )
    {
        self._id_640F = common_scripts\utility::_id_8FFC();
        self._id_640F.origin = var_0;
        var_12 = self._id_640F;
    }
    else if ( isdefined( var_1 ) && self _meth_8445( var_1 ) != -1 )
        var_11 = var_1;

    if ( !isdefined( var_5 ) || isdefined( var_5 ) && var_5 == "" )
        var_5 = "none";
    else
        _id_02A6::_id_77FA( var_5 );

    var_2 = int( var_2 );
    _func_327( &"add_morale_timer", 6, var_8._id_00D4, var_5, var_12, var_11, var_2, var_7 );
    thread _id_A88D( var_4, var_3, var_8 );
    thread _id_A0B3( var_2, var_4, var_3, var_8, var_6 );
}

_id_A88D( var_0, var_1, var_2 )
{
    level.player endon( "death" );
    self endon( var_0 );
    self waittill( var_1, var_3 );
    thread _id_3BA3( var_3, var_0, var_2 );
}

_id_A0B3( var_0, var_1, var_2, var_3, var_4 )
{
    level.player endon( "death" );
    self endon( var_2 );
    var_5 = gettime();
    var_6 = gettime() + var_0;
    var_7 = getdvarint( "2098" );
    var_7 = var_7 * var_7;

    for (;;)
    {
        _id_2175( var_3, var_7, var_4 );

        if ( gettime() >= var_6 )
        {
            thread _id_3BA3( 0, var_1, var_3 );
            break;
        }

        if ( 0 )
            var_8 = gettime() - var_5;
        else
            var_8 = var_6 - var_5 - ( gettime() - var_5 );

        _func_327( &"update_morale_timer", 3, var_3._id_00D4, var_8, var_0 );
        waitframe();
    }
}

_id_A0B4( var_0 )
{
    var_1 = _id_6410( self._id_A01E );
    _func_327( &"update_morale_timer_arrow", 2, var_1._id_00D4, var_0 );
}

_id_2175( var_0, var_1, var_2 )
{
    var_3 = 1;

    if ( isdefined( var_2 ) )
        var_3 = distancesquared( level.player.origin, var_2.origin ) <= var_1;

    if ( var_3 && ( !isdefined( var_0._id_72AA ) || !var_0._id_72AA ) )
    {
        _func_327( &"morale_timer_in_range", 2, var_0._id_00D4, 1 );
        var_0._id_72AA = 1;
    }
    else if ( !var_3 && ( !isdefined( var_0._id_72AA ) || var_0._id_72AA ) )
    {
        _func_327( &"morale_timer_in_range", 2, var_0._id_00D4, 0 );
        var_0._id_72AA = 0;
    }
}

_id_7C9E( var_0 )
{
    var_1 = _id_6410( self._id_A01E );
    _id_3BA3( var_0, var_1._id_94D8, var_1 );
}

_id_3BA3( var_0, var_1, var_2 )
{
    self notify( var_1, var_0 );
    _id_3690( var_2, var_0 );
}

_id_3690( var_0, var_1 )
{
    if ( var_0._id_A1EC )
    {
        _func_327( &"finish_morale_timer", 2, var_0._id_00D4, var_1 );
        wait 0.5;
    }

    _func_327( &"remove_morale_timer", 1, var_0._id_00D4 );
    _id_6411( var_0._id_59E1 );

    if ( isdefined( self ) && isdefined( self._id_640F ) )
        self._id_640F delete();
}

_id_6410( var_0 )
{
    if ( !isdefined( level._id_6413 ) )
    {
        level._id_6413 = [];
        level._id_640A = 0;
    }

    if ( !isdefined( level._id_6413[var_0] ) )
    {
        level._id_6413[var_0] = spawnstruct();
        level._id_6413[var_0]._id_00D4 = level._id_640A + 1;
        level._id_6413[var_0]._id_59E1 = var_0;
        level._id_6413[var_0]._id_72AA = undefined;
        level._id_640A++;
    }

    return level._id_6413[var_0];
}

_id_6411( var_0 )
{
    if ( isdefined( level._id_6413 ) && isdefined( level._id_6413[var_0] ) )
        level._id_6413[var_0] = undefined;
}

_id_43FB( var_0 )
{
    var_1 = undefined;

    foreach ( var_3 in level._id_642A._id_90F4 )
    {
        if ( isdefined( var_3._id_3E9E ) && var_3._id_3E9E == var_0 )
        {
            var_1 = var_3;
            break;
        }
    }

    return var_1;
}

_id_443D( var_0 )
{
    var_1 = [];

    if ( isdefined( level._id_642A._id_90F4[var_0] ) && isdefined( level._id_642A._id_90F4[var_0]._id_3E9E ) )
        var_1[var_1.size] = level._id_642A._id_90F4[var_0]._id_3E9E;

    return var_1;
}

_id_443E( var_0 )
{
    var_1 = undefined;

    if ( isdefined( var_0 ) )
    {
        if ( isdefined( level._id_642A._id_90F4[var_0] ) && isdefined( level._id_642A._id_90F4[var_0]._id_3E9E ) )
            var_1 = level._id_642A._id_90F4[var_0]._id_3E9E;
    }

    return var_1;
}

_id_4517( var_0 )
{
    var_1 = "";

    if ( isdefined( var_0 ) )
    {
        if ( isdefined( level._id_642A._id_90F4[var_0] ) && isdefined( level._id_642A._id_90F4[var_0]._id_0882 ) )
            var_1 = level._id_642A._id_90F4[var_0]._id_0882;
        else if ( isdefined( level._id_642A._id_3538[var_0] ) && isdefined( level._id_642A._id_3538[var_0]._id_0882 ) )
            var_1 = level._id_642A._id_3538[var_0]._id_0882;
    }

    return var_1;
}

_id_1F30( var_0 )
{
    var_1 = _id_43FB( var_0 );
    return _id_1F5A( var_1 );
}

_id_1F5A( var_0 )
{
    var_1 = 0;
    var_2 = _id_443E( var_0._id_0883 );

    if ( !isdefined( var_2 ) )
        return 0;

    if ( !isdefined( var_2._id_6406 ) || common_scripts\utility::_id_562E( var_2._id_6406 ) )
    {
        switch ( var_0._id_0883 )
        {
            case "morale_system_ammo_toss":
                var_1 = !_id_0292::_id_0D9E();
                break;
            case "morale_system_grenade_toss":
                var_1 = !_id_0292::_id_486D();
                break;
            case "morale_system_medkit_toss":
                var_1 = !_id_02E5::_id_60CA();
                break;
            case "morale_system_spotting":
                var_1 = isdefined( var_0._id_3E9E ) && _id_02FD::_id_0F4D( var_0._id_3E9E.origin ) || getdvarint( "spotting_bypass_enemy_req", 0 ) == 1;
                break;
            case "morale_system_mortar_strike":
                var_1 = ( isdefined( var_0._id_3E9E ) && _id_0292::_id_0F4D( var_0._id_3E9E.origin ) || getdvarint( "spotting_bypass_enemy_req", 0 ) == 1 ) && !( level.player getcurrentweapon() == "grenade_smoke_mortar_strike_sp" );
                break;
        }
    }

    return var_1;
}

_id_442C()
{
    var_0 = [];

    foreach ( var_2 in level._id_642A._id_90F4 )
    {
        if ( _id_4BAA( var_2._id_0883 ) && isdefined( var_2._id_3E9E ) )
        {
            var_3 = isdefined( level.player._id_0DAC ) && level.player._id_0DAC;

            if ( ( var_2._id_0883 == "morale_system_medkit_toss" || var_2._id_0883 == "morale_system_ammo_toss" || var_2._id_0883 == "morale_system_mortar_strike" || var_2._id_0883 == "morale_system_grenade_toss" ) && var_3 )
                continue;

            var_0[var_0.size] = var_2._id_3E9E;
        }
    }

    return var_0;
}

_id_405D( var_0 )
{
    foreach ( var_2 in level._id_642A._id_90F4 )
    {
        if ( var_2._id_0883 == var_0 )
            return var_2;
    }

    return undefined;
}

_id_43FC( var_0 )
{
    foreach ( var_2 in level._id_642A._id_90F4 )
    {
        if ( var_2._id_0883 == var_0 )
            return level._id_642A._id_90F4[var_0]._id_6A6F;
    }

    return -1;
}

_id_4579()
{
    return 5;
}

_id_62DB()
{
    level.player endon( "death" );

    for (;;)
    {
        var_0 = 0;

        foreach ( var_2 in level._id_642A._id_90F4 )
        {
            var_3 = _id_1F5A( var_2 );

            if ( var_3 && var_2._id_4F77 == 1 )
            {
                var_2._id_4F77 = 2;
                var_0 = 1;

                if ( isdefined( var_2._id_3E9E ) )
                {
                    var_4 = _func_0E1( level.player.origin, var_2._id_3E9E.origin );

                    if ( var_4 < var_2._id_08BB )
                        var_2._id_3E9E _id_02DD::_id_852C( 1 );
                }

                continue;
            }

            if ( !var_3 && var_2._id_4F77 == 2 )
            {
                var_2._id_4F77 = 1;
                var_0 = 1;

                if ( isdefined( var_2._id_3E9E ) )
                    var_2._id_3E9E _id_02DD::_id_852C( 0 );
            }
        }

        if ( var_0 )
            _id_A093();

        waitframe();
    }
}

_id_083C( var_0 )
{
    switch ( var_0 )
    {
        case "morale_system_ammo_toss":
            self notify( "ammo_toss_ready" );
            break;
        case "morale_system_grenade_toss":
            self notify( "grenade_toss_ready" );
            break;
        case "morale_system_medkit_toss":
            self notify( "medkit_toss_ready" );
            break;
        case "morale_system_spotting":
            self notify( "spotting_ready" );
            break;
        case "morale_system_mortar_strike":
            self notify( "mortar_strike_ready" );
            break;
        default:
            break;
    }
}

_id_7CA1()
{
    if ( isdefined( level.player._id_644E ) )
    {
        level.player notify( "remove_mortar_strike" );

        if ( common_scripts\utility::_id_562E( level._id_645D ) )
        {
            if ( isdefined( level.player._id_644E._id_645A ) )
            {
                level.player._id_644E._id_645A common_scripts\utility::_id_0FA0( level.player._id_644E._id_645A );

                foreach ( var_1 in level.player._id_644E._id_645A )
                {
                    if ( _func_279( var_1 ) )
                        continue;

                    var_1 _meth_805C();
                    var_1 delete();
                }
            }

            if ( isdefined( level.player._id_644E.grenade ) )
            {
                level.player._id_644E.grenade _meth_805C();
                level.player._id_644E.grenade delete();
            }

            _id_0292::_id_7B91();
        }
        else
            level.player notify( "mortar_strike_interrupt" );
    }
}

_id_852E( var_0 )
{
    level._id_6452 = var_0;
}

_id_8592( var_0 )
{
    level._id_9129 = var_0;
}

_id_520E()
{
    level._id_642B = [];

    if ( _func_1B2( "sp/moraleVO.csv" ) )
    {
        var_0 = 1;

        for (;;)
        {
            var_1 = _func_1AE( "sp/moraleVO.csv", var_0, 0 );

            if ( !isdefined( var_1 ) || var_1 == "" )
                break;

            level._id_642B[var_1] = spawnstruct();
            level._id_642B[var_1]._id_6601 = 0;
            level._id_642B[var_1]._id_65FC = [];
            level._id_642B[var_1]._id_65FC["combat"] = _func_1AE( "sp/moraleVO.csv", var_0, 1 );
            level._id_642B[var_1]._id_65FC["no_combat"] = _func_1AE( "sp/moraleVO.csv", var_0, 2 );
            level._id_642B[var_1]._id_65FC["stealth"] = _func_1AE( "sp/moraleVO.csv", var_0, 3 );
            level._id_642B[var_1]._id_7D18 = [];
            level._id_642B[var_1]._id_7D18["combat"] = _func_1AE( "sp/moraleVO.csv", var_0, 4 );
            level._id_642B[var_1]._id_7D18["no_combat"] = _func_1AE( "sp/moraleVO.csv", var_0, 5 );
            level._id_642B[var_1]._id_7D18["stealth"] = _func_1AE( "sp/moraleVO.csv", var_0, 6 );
            level._id_642B[var_1]._id_7DB9 = [];
            level._id_642B[var_1]._id_7DB9["combat"] = _func_1AE( "sp/moraleVO.csv", var_0, 7 );
            level._id_642B[var_1]._id_7DB9["no_combat"] = _func_1AE( "sp/moraleVO.csv", var_0, 8 );
            level._id_642B[var_1]._id_7DB9["stealth"] = _func_1AE( "sp/moraleVO.csv", var_0, 9 );
            level._id_642B[var_1]._id_0870 = [];
            level._id_642B[var_1]._id_0870["combat"] = _func_1AE( "sp/moraleVO.csv", var_0, 10 );
            level._id_642B[var_1]._id_0870["no_combat"] = _func_1AE( "sp/moraleVO.csv", var_0, 11 );
            level._id_642B[var_1]._id_0870["stealth"] = _func_1AE( "sp/moraleVO.csv", var_0, 12 );
            level._id_642B[var_1]._id_2D69 = 0;
            level._id_642B[var_1]._id_2D67 = [];
            level._id_642B[var_1]._id_2D67["combat"] = _func_1AE( "sp/moraleVO.csv", var_0, 13 );
            level._id_642B[var_1]._id_2D67["no_combat"] = _func_1AE( "sp/moraleVO.csv", var_0, 14 );
            level._id_642B[var_1]._id_2D67["stealth"] = _func_1AE( "sp/moraleVO.csv", var_0, 15 );
            var_0++;
        }

        _id_89BC();
    }
}

_id_6422( var_0 )
{
    var_1 = _id_641F();
    return level._id_642B[var_0]._id_7D18[var_1];
}

_id_6423( var_0 )
{
    var_1 = _id_641F();
    return level._id_642B[var_0]._id_7DB9[var_1];
}

_id_641E( var_0 )
{
    var_1 = _id_641F();
    return level._id_642B[var_0]._id_0870[var_1];
}

_id_6420( var_0 )
{
    var_1 = _id_641F();
    return level._id_642B[var_0]._id_2D67[var_1];
}

_id_6421( var_0 )
{
    var_1 = _id_641F();
    return level._id_642B[var_0]._id_65FC[var_1];
}

_id_0F4D( var_0 )
{
    var_1 = _func_0CB( "axis" );
    var_2 = common_scripts\utility::_id_40B0( var_0, var_1, undefined, 1, 1500.0 );

    if ( var_2.size != 0 )
        return 1;

    return 0;
}

_id_641F()
{
    if ( common_scripts\utility::_id_3C83( "stealth_enabled" ) && common_scripts\utility::_id_3C77( "stealth_enabled" ) && common_scripts\utility::_id_3C83( "sleath_spotted" ) && !common_scripts\utility::_id_3C77( "stealth_spotted" ) )
        return "stealth";
    else if ( _id_0F4D( level.player.origin ) )
        return "combat";

    return "no_combat";
}

_id_42F5( var_0 )
{
    return _id_6422( var_0 );
}

_id_718D( var_0 )
{
    _id_71E8( _id_6422( var_0 ) );
}

_id_718E( var_0 )
{
    _id_71E8( _id_6423( var_0 ) );
}

_id_71AF()
{
    _id_71E8( _id_6424() );
}

_id_70A7( var_0 )
{
    _id_71E8( _id_641E( var_0 ) );
}

_id_70EE( var_0 )
{
    level._id_642B[var_0]._id_2D69 = gettime();
    _id_71E8( _id_6420( var_0 ) );
}

_id_2D68( var_0 )
{
    if ( level._id_642B[var_0]._id_2D69 + 5000 > gettime() )
        return 1;

    return 0;
}

_id_71E8( var_0 )
{
    if ( common_scripts\utility::_id_562E( level._id_641C ) && ( !isdefined( level._id_6F46 ) || level._id_6F46 <= 0 ) )
    {
        if ( var_0 != "" )
        {
            thread _id_6419();
            _id_02A8::_id_859E( self );

            if ( isplayer( self ) )
                level thread _id_0321::_id_2EC5( var_0 );
            else
                thread _id_0321::_id_2EC5( var_0 );

            _id_02A8::_id_23CE( self, var_0 );
            self notify( "single dialogue" );
            self notify( "morale vo done" );
        }
    }
    else
        level.player notify( "skipped morale vo" );
}

_id_6419()
{
    self endon( "death" );
    self endon( "morale vo done" );
    level waittill( "dialogue started" );
    self _meth_8614();
}

_id_6425()
{
    level.player endon( "death" );
    level endon( "force_nag_line" );

    for (;;)
    {
        if ( common_scripts\utility::_id_562E( level._id_641C ) )
        {
            var_0 = _id_442C();
            var_1 = undefined;

            if ( var_0.size != 0 )
                var_1 = _id_41E5( var_0 );

            if ( isdefined( var_1 ) )
            {
                var_2 = _id_422B( var_1._id_81B6 );
                level._id_642B[var_2]._id_6601 = gettime();

                if ( _id_1F5A( level._id_642A._id_90F4[var_2] ) && _id_6421( _id_422B( var_1._id_81B6 ) ) != "" && !_id_02A8::_id_95FE( var_1 ) )
                {
                    var_1 _id_71E8( _id_6421( _id_422B( var_1._id_81B6 ) ) );
                    wait( _func_0A5( 10.0, 40.0 ) );
                }
                else
                {
                    if ( _id_02A8::_id_95FE( var_1 ) )
                        var_3 = 0;

                    waitframe();
                }
            }
            else
                wait 5;
        }

        wait 1;
    }
}

_id_41E5( var_0 )
{
    var_1 = level._id_642B[_id_422B( var_0[0]._id_81B6 )]._id_6601;
    var_2 = var_0[0];

    foreach ( var_4 in var_0 )
    {
        if ( level._id_642B[_id_422B( var_4._id_81B6 )]._id_6601 < var_1 )
        {
            var_1 = level._id_642B[_id_422B( var_4._id_81B6 )]._id_6601;
            var_2 = var_4;
        }
    }

    return var_2;
}

_id_641D( var_0 )
{
    level notify( "force_nag_line" );
    level._id_642B[var_0]._id_6601 = gettime();
    _id_71E8( _id_6421( var_0 ) );
    wait( _func_0A5( 10.0, 40.0 ) );
    level thread _id_6425();
}

_id_641B()
{
    level._id_641C = 1;
}

_id_641A()
{
    level._id_641C = 0;
}

_id_89BC()
{
    var_0 = [];
    var_0["north"] = "dds_psn_thrt_cardinaln";
    var_0["northeast"] = "dds_psn_thrt_cardinalne";
    var_0["east"] = "dds_psn_thrt_cardinale";
    var_0["southeast"] = "dds_psn_thrt_cardinalse";
    var_0["south"] = "dds_psn_thrt_cardinals";
    var_0["southwest"] = "dds_psn_thrt_cardinalsw";
    var_0["west"] = "dds_psn_thrt_cardinalw";
    var_0["northwest"] = "dds_psn_thrt_cardinalnw";
    level._id_642B[_id_4224()]._id_912A = var_0;
}

_id_6424()
{
    var_0 = _func_0CB( "axis" );

    if ( var_0.size == 0 )
        return "";

    var_1 = 0;
    var_2 = 0;

    foreach ( var_4 in var_0 )
    {
        var_1 = var_1 + var_4.origin[0];
        var_2 = var_2 + var_4.origin[1];
    }

    var_6 = var_1 / var_0.size;
    var_7 = var_2 / var_0.size;
    var_8 = animscripts\battlechatter::_id_4490( self.origin, ( var_6, var_7, 0 ) );
    return level._id_642B[_id_4224()]._id_912A[var_8];
}
