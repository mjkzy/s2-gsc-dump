// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

init()
{
    setdvarifuninitialized( "ui_upgrades_last_category", 1 );
    _id_A1AD();
    _id_A1AC();

    if ( getdvarint( "upgrade_system_off" ) != 1 )
        level thread _id_A1A9();
}

_id_A1AD()
{
    level._id_A1B3 = [];
    level._id_A1BF = [];
    level._id_A1C0 = [];
    level._id_A1B5 = [];
    level._id_A1B7 = [];
    level._id_A1BB = [];
    level._id_A1B9 = [];
    level._id_A1B6 = [];
    level._id_A1B8 = [];
    level._id_A1BC = [];
    level._id_A1BA = [];
    var_0 = 0;

    for (;;)
    {
        var_1 = _func_1AE( "sp/upgrade_table.csv", var_0, 0 );

        if ( var_1 == "" )
            break;

        var_2 = int( var_1 );
        var_3 = _func_1AE( "sp/upgrade_table.csv", var_0, 1 );
        var_4 = _func_1AE( "sp/upgrade_table.csv", var_0, 5 );

        if ( var_3 == "" || var_4 == "" )
        {

        }
        else
        {
            level._id_A1C0[var_3] = var_2;
            level._id_A1BF[var_2] = var_3;
            level._id_A1B5[var_2] = var_4;
            var_5 = _func_1AE( "sp/upgrade_table.csv", var_0, 6 );
            var_6 = _func_0AD( _func_1AE( "sp/upgrade_table.csv", var_0, 7 ) );
            var_7 = _func_0AD( _func_1AE( "sp/upgrade_table.csv", var_0, 8 ) );

            if ( isdefined( var_5 ) && var_5 != "" && isdefined( var_6 ) && isdefined( var_7 ) )
            {
                level._id_A1B7[var_2] = var_5;
                level._id_A1BB[var_2] = var_6;
                level._id_A1B9[var_2] = var_7;
            }

            var_8 = _func_1AE( "sp/upgrade_table.csv", var_0, 9 );

            if ( var_8 != "" )
            {
                level._id_A1B6[var_2] = var_8;
                var_9 = _func_1AE( "sp/upgrade_table.csv", var_0, 10 );
                var_10 = _func_0AD( _func_1AE( "sp/upgrade_table.csv", var_0, 11 ) );
                var_11 = _func_0AD( _func_1AE( "sp/upgrade_table.csv", var_0, 12 ) );

                if ( isdefined( var_9 ) && var_9 != "" && isdefined( var_10 ) && isdefined( var_11 ) )
                {
                    level._id_A1B8[var_2] = var_9;
                    level._id_A1BC[var_2] = var_10;
                    level._id_A1BA[var_2] = var_11;
                }
            }

            if ( var_4 != "" )
                level._id_A1B3[var_2] = ::_id_A1B4;
        }

        var_0++;
    }
}

_id_A1A9()
{
    self notify( "upgrade_change_monitor" );
    self endon( "upgrade_change_monitor" );
    setdvarifuninitialized( "upgrades_changed", 0 );

    for (;;)
    {
        if ( getdvarint( "upgrades_changed" ) )
        {
            setdvar( "upgrades_changed", 0 );
            _id_A1AC();
        }

        wait 0.25;
    }
}

_id_A1AC()
{
    foreach ( var_1 in level.players )
        var_1 thread _id_A1AB();
}

_id_A1AB()
{
    if ( getdvarint( "upgrade_system_off" ) != 1 )
    {
        foreach ( var_1 in level._id_A1C0 )
            _id_A1C1( level._id_A1BF[var_1] );

        foreach ( var_1 in level._id_A1C0 )
        {
            if ( _id_0320::_id_A1B0( var_1 ) )
                _id_A1AA( level._id_A1BF[var_1] );
        }

        _id_A1BE();
    }
    else
    {
        foreach ( var_1 in level._id_A1C0 )
        {
            self _meth_820F( "sp_upgradePoints", 0 );
            self _meth_820F( "sp_upgradePurchased", var_1, 0 );
            _id_A1C1( level._id_A1BF[var_1] );
        }
    }
}

_id_A1BD( var_0, var_1 )
{
    switch ( var_0 )
    {
        case "specialty_detectexplosive":
            level.player._id_38F9["show_grenades"] = var_1;
            break;
        case "specialty_detectintel":
            level.player._id_38F9["intel_mode"] = var_1;
            break;
        case "specialty_toughness1":
        case "specialty_toughness2":
        case "specialty_toughness3":
            if ( var_1 )
                _id_02E5::_id_85A7( var_0 );

            break;
        case "specialty_extendeddetectgren":
            if ( var_1 )
                level.player._id_2E55 = 5;
            else
                level.player._id_2E55 = 0;

            break;
    }
}

_id_A1B4( var_0, var_1 )
{
    if ( var_1 )
    {
        self setperk( level._id_A1B5[var_0], 1, 0 );

        if ( isdefined( level._id_A1B7[var_0] ) )
            _func_0C8( level._id_A1B7[var_0], level._id_A1B9[var_0] );

        if ( isdefined( level._id_A1B6[var_0] ) )
        {
            self setperk( level._id_A1B6[var_0], 1, 0 );

            if ( isdefined( level._id_A1B8[var_0] ) )
                _func_0C8( level._id_A1B8[var_0], level._id_A1BA[var_0] );
        }

        _id_A1BD( level._id_A1B5[var_0], 1 );
    }
    else
    {
        self unsetperk( level._id_A1B5[var_0], 1 );

        if ( isdefined( level._id_A1B7[var_0] ) )
            _func_0C8( level._id_A1B7[var_0], level._id_A1BB[var_0] );

        if ( isdefined( level._id_A1B6[var_0] ) )
        {
            self unsetperk( level._id_A1B6[var_0], 1 );

            if ( isdefined( level._id_A1B8[var_0] ) )
                _func_0C8( level._id_A1B8[var_0], level._id_A1BC[var_0] );
        }

        _id_A1BD( level._id_A1B5[var_0], 0 );
    }
}

_id_A1AA( var_0 )
{
    var_1 = level._id_A1C0[var_0];

    if ( isdefined( level._id_A1B3[var_1] ) )
        self [[ level._id_A1B3[var_1] ]]( var_1, 1 );

    self notify( "give_perk", var_0 );
}

_id_A1C1( var_0 )
{
    var_1 = level._id_A1C0[var_0];

    if ( isdefined( level._id_A1B3[var_1] ) )
        self [[ level._id_A1B3[var_1] ]]( var_1, 0 );

    self notify( "take_perk", var_0 );
}

_id_A1BE()
{
    _func_0F5( "script_player_upgrades: slightofhand01 %d, slightofhand02 %d, toughness01 %d, toughness02 %d, toughness03 %d, marathon01 %d, marathon02 %d, gungho01 %d, agility01 %d, agility02 %d, leadership01 %d, leadership02 %d, packrat01 %d, packrat02 %d, medic01 %d, medic02 %d, medic03 %d, sharpshooter01 %d, sharpshooter02 %d, sharpshooter03 %d, fighter01 %d, veteran01 %d", int( self _meth_820E( "sp_upgradePurchased", 0 ) ), int( self _meth_820E( "sp_upgradePurchased", 1 ) ), int( self _meth_820E( "sp_upgradePurchased", 2 ) ), int( self _meth_820E( "sp_upgradePurchased", 3 ) ), int( self _meth_820E( "sp_upgradePurchased", 4 ) ), int( self _meth_820E( "sp_upgradePurchased", 5 ) ), int( self _meth_820E( "sp_upgradePurchased", 6 ) ), int( self _meth_820E( "sp_upgradePurchased", 7 ) ), int( self _meth_820E( "sp_upgradePurchased", 8 ) ), int( self _meth_820E( "sp_upgradePurchased", 9 ) ), int( self _meth_820E( "sp_upgradePurchased", 10 ) ), int( self _meth_820E( "sp_upgradePurchased", 11 ) ), int( self _meth_820E( "sp_upgradePurchased", 12 ) ), int( self _meth_820E( "sp_upgradePurchased", 13 ) ), int( self _meth_820E( "sp_upgradePurchased", 14 ) ), int( self _meth_820E( "sp_upgradePurchased", 15 ) ), int( self _meth_820E( "sp_upgradePurchased", 16 ) ), int( self _meth_820E( "sp_upgradePurchased", 17 ) ), int( self _meth_820E( "sp_upgradePurchased", 18 ) ), int( self _meth_820E( "sp_upgradePurchased", 19 ) ), int( self _meth_820E( "sp_upgradePurchased", 20 ) ), int( self _meth_820E( "sp_upgradePurchased", 21 ) ) );
}
