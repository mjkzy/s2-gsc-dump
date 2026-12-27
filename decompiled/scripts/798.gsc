// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

init()
{
    level._id_A1B1 = 1;
    _id_A1AF();

    if ( isdefined( level.player ) )
        _id_A1AE( level.player );
}

_id_A1AF()
{
    level._id_A1A5 = [];
    level._id_A1A5["kills"] = "ch_kills";
    level._id_A1A5["mementos"] = "ch_mementos";
    level._id_A1A5["moraleactions"] = "ch_moraleactions";
    level._id_A1A3 = [];
    level._id_A1A1 = [];
    level._id_A1A4 = [];
    var_0 = 0;

    for (;;)
    {
        var_1 = int( _func_1AE( "sp/upgrade_challenges.csv", var_0, 0 ) );
        var_2 = _func_1AE( "sp/upgrade_challenges.csv", var_0, 1 );

        if ( var_2 == "" )
            break;

        level._id_A1A3[var_2] = var_1;
        level._id_A1A2[var_1] = [];
        level._id_A1A1[var_1] = _func_1AE( "sp/upgrade_challenges.csv", var_0, 4 );
        level._id_A1A4[var_1] = 0;
        var_3 = 10;

        for (;;)
        {
            var_4 = int( _func_1AE( "sp/upgrade_challenges.csv", var_0, var_3 ) );

            if ( var_4 <= 0 )
                break;

            level._id_A1A2[var_1][level._id_A1A2[var_1].size] = var_4;
            var_3++;
        }

        var_0++;
    }
}

_id_A1AE( var_0 )
{
    var_0 _id_02E7::_id_9311( ::_id_A1B2 );

    if ( getdvarint( "upgrade_system_off" ) != 1 )
    {
        if ( isdefined( level._id_A1A3 ) && level._id_A1A3.size > 0 )
        {
            var_0.stats["upgradeChallengeStage"] = [];
            var_0.stats["upgradeChallengeProgress"] = [];

            if ( !isdefined( var_0.stats["upgradePoints"] ) )
                var_0.stats["upgradePoints"] = 0;

            foreach ( var_3, var_2 in level._id_A1A5 )
                var_0 _id_A1B2( var_3, 0 );
        }
    }
}

_id_9A74( var_0 )
{
    level._id_A1B1 = var_0;
}

_id_4764( var_0 )
{
    if ( getdvarint( "upgrade_system_off" ) != 1 )
        _id_A1B2( "kills", var_0 );
}

_id_4763( var_0 )
{
    if ( getdvarint( "upgrade_system_off" ) != 1 )
    {
        _id_A1B2( "headshots", var_0 );
        _id_4764( var_0 );
    }
}

_id_4762( var_0 )
{
    if ( getdvarint( "upgrade_system_off" ) != 1 )
    {
        _id_A1B2( "kills_grenades", var_0 );
        _id_4764( var_0 );
    }
}

_id_A1B2( var_0, var_1 )
{
    if ( getdvarint( "upgrade_system_off" ) == 1 )
        return;

    if ( isdefined( var_0 ) && var_0 == "kills" && isdefined( level._id_A1B1 ) && !level._id_A1B1 )
        return;

    if ( isdefined( level._id_A1A5 ) && isdefined( level._id_A1A5[var_0] ) )
    {
        if ( !isdefined( level._id_A1A3[level._id_A1A5[var_0]] ) )
            return;

        var_2 = level._id_A1A3[level._id_A1A5[var_0]];
        var_3 = _func_033( "ui_pm_t_" + var_0 );
        _func_032( "ui_pm_t_" + var_0, var_3 + var_1 );

        if ( var_0 == "mementos" )
        {
            var_4 = int( self _meth_820E( "sp_upgradeChallengeStage_" + var_2 ) );

            if ( !isdefined( self.stats["upgradeChallengeStage"][var_0] ) )
            {
                self.stats["mementosUpgradePoints"] = 0;
                _func_032( "ui_pm_g_start_mementos", var_4 );
            }

            self.stats["upgradeChallengeStage"][var_0] = var_4;
            var_5 = int( self _meth_820E( "sp_upgradeChallengeProgress_" + var_2 ) );

            if ( !isdefined( self.stats["upgradeChallengeProgress"][var_0] ) )
                _func_032( "ui_pm_p_start_mementos", var_5 );

            self.stats["upgradeChallengeProgress"][var_0] = var_5;
        }
        else if ( var_0 == "moraleactions" )
        {
            var_4 = int( self _meth_820E( "sp_upgradeChallengeStage_" + var_2 ) );

            if ( !isdefined( self.stats["upgradeChallengeStage"][var_0] ) )
            {
                self.stats["moraleActionsUpgradePoints"] = 0;
                _func_032( "ui_pm_g_start_moraleactions", var_4 );
            }

            self.stats["upgradeChallengeStage"][var_0] = var_4;
            var_5 = int( self _meth_820E( "sp_upgradeChallengeProgress_" + var_2 ) );

            if ( !isdefined( self.stats["upgradeChallengeProgress"][var_0] ) )
                _func_032( "ui_pm_p_start_moraleactions", var_5 );

            self.stats["upgradeChallengeProgress"][var_0] = var_5;
        }
        else
        {
            var_4 = 0;

            if ( !isdefined( self.stats["upgradeChallengeStage"][var_0] ) )
            {
                var_4 = int( self _meth_820E( "sp_upgradeChallengeStage_" + var_2 ) );
                self.stats["upgradeChallengeStage"][var_0] = var_4;
            }
            else
                var_4 = self.stats["upgradeChallengeStage"][var_0];

            var_5 = 0;

            if ( !isdefined( self.stats["upgradeChallengeProgress"][var_0] ) )
            {
                var_5 = int( self _meth_820E( "sp_upgradeChallengeProgress_" + var_2 ) );
                self.stats["upgradeChallengeProgress"][var_0] = var_5;
            }
            else
                var_5 = self.stats["upgradeChallengeProgress"][var_0];
        }

        if ( var_0 == "moraleactions" )
        {
            if ( !isdefined( var_1 ) || var_1 != 0 )
                _id_031D::_id_7430( "HEROIC_ACTION_PERFORMED" );
        }
        else if ( var_0 == "mementos" )
        {
            if ( !isdefined( var_1 ) || var_1 != 0 )
                _id_031D::_id_7430( "MEMENTO_COLLECTED" );
        }

        var_6 = level._id_A1A2[var_2].size - 1;
        var_7 = level._id_A1A2[var_2][var_6];

        if ( var_4 >= var_6 && var_5 >= var_7 )
        {
            _func_032( "ui_pm_g_" + var_0, level._id_A1A2[var_2][var_6] );
            _func_032( "ui_pm_p_" + var_0, var_7 );
            return;
        }

        var_8 = level._id_A1A2[var_2][var_4];
        var_9 = var_5;
        var_5 = var_5 + var_1;
        var_10 = 0;

        while ( var_4 <= var_6 && var_5 >= var_8 && !var_10 )
        {
            _func_297( level._id_A1A1[var_2] );

            if ( var_0 == "mementos" )
                _id_A1A7( var_2 );
            else if ( var_0 == "moraleactions" )
                _id_A1A8( var_2 );
            else
                _id_A1A6( var_2 );

            if ( var_4 >= var_6 && var_5 >= var_7 )
            {
                var_5 = var_7;
                var_10 = 1;
                continue;
            }

            var_5 = var_5 - var_8;
            var_4++;

            if ( var_4 <= var_6 )
                var_8 = level._id_A1A2[var_2][var_4];
        }

        self.stats["upgradeChallengeStage"][var_0] = var_4;
        self.stats["upgradeChallengeProgress"][var_0] = var_5;
        _func_032( "ui_pm_g_" + var_0, level._id_A1A2[var_2][var_4] );
        _func_032( "ui_pm_p_" + var_0, var_5 );

        if ( var_0 == "mementos" )
            _id_2543( var_0, 1 );
    }
}

_id_A1A7( var_0, var_1 )
{
    _id_2544( 1 );
    self.stats["mementosUpgradePoints"]++;
    level._id_A1A4[var_0] = self.stats["mementosUpgradePoints"];
    var_2 = _func_1AE( "sp/upgrade_challenges.csv", var_0, 6 );
    _func_032( var_2, level._id_A1A4[var_0] );
}

_id_A1A8( var_0, var_1 )
{
    if ( !isdefined( self.stats["upgradePoints"] ) )
        self.stats["upgradePoints"] = 0;

    self.stats["upgradePoints"]++;
    self.stats["moraleActionsUpgradePoints"]++;
    level._id_A1A4[var_0] = self.stats["moraleActionsUpgradePoints"];
    var_2 = _func_1AE( "sp/upgrade_challenges.csv", var_0, 6 );
    _func_032( var_2, level._id_A1A4[var_0] );
}

_id_A1A6( var_0 )
{
    if ( !isdefined( self.stats["upgradePoints"] ) )
        self.stats["upgradePoints"] = 0;

    self.stats["upgradePoints"]++;
    level._id_A1A4[var_0] = level._id_A1A4[var_0] + 1;
    var_1 = _func_1AE( "sp/upgrade_challenges.csv", var_0, 6 );
    _func_032( var_1, level._id_A1A4[var_0] );
}

_id_2544( var_0 )
{
    if ( isdefined( level.player ) )
    {
        var_1 = level.player;
        var_2 = int( var_1 _meth_820E( "sp_upgradePoints" ) );
        var_3 = var_2 + var_0;

        if ( var_3 > var_2 )
        {
            _id_031D::_id_7430( "UPGRADE_POINT_EARNED" );
            var_1 _meth_820F( "sp_upgradePoints", var_3 );
        }
    }
}

_id_2543( var_0, var_1 )
{
    if ( isdefined( level.player ) )
    {
        var_2 = level.player;
        var_3 = level._id_A1A3[level._id_A1A5[var_0]];
        var_4 = 0;

        if ( isdefined( var_2.stats["upgradeChallengeStage"][var_0] ) )
        {
            var_4 = var_2.stats["upgradeChallengeStage"][var_0];
            var_5 = int( var_2 _meth_820E( "sp_upgradeChallengeStage_" + var_3 ) );

            if ( var_4 > var_5 )
                var_2 _meth_820F( "sp_upgradeChallengeStage_" + var_3, var_4 );
        }

        var_6 = 0;

        if ( isdefined( var_2.stats["upgradeChallengeProgress"][var_0] ) )
        {
            var_6 = var_2.stats["upgradeChallengeProgress"][var_0];
            var_7 = int( var_2 _meth_820E( "sp_upgradeChallengeProgress_" + var_3 ) );

            if ( var_6 != var_7 )
                var_2 _meth_820F( "sp_upgradeChallengeProgress_" + var_3, var_6 );
        }

        if ( var_1 )
            _func_004();
    }
}

_id_2542()
{
    if ( getdvarint( "upgrade_system_off" ) == 1 )
        return;

    if ( isdefined( level.player ) )
    {
        var_0 = level.player;

        if ( !isdefined( var_0.stats["upgradePoints"] ) )
            var_0.stats["upgradePoints"] = 0;

        _id_2544( var_0.stats["upgradePoints"] );

        if ( isdefined( level._id_A1A5 ) )
        {
            foreach ( var_4, var_2 in level._id_A1A5 )
            {
                if ( var_4 == "mementos" )
                    continue;

                var_3 = var_4;

                if ( !isdefined( level._id_A1A3[level._id_A1A5[var_3]] ) )
                    continue;

                if ( !isdefined( level._id_A1A5[var_3] ) )
                    continue;

                _id_2543( var_3, 0 );
            }
        }

        var_5 = [];
        var_5["kills"] = _id_434C( "kills" );
        var_5["mementos"] = _id_434C( "mementos" );
        var_5["moraleactions"] = _id_434C( "moraleactions" );
        _func_0F5( "script_player_challenges: kills %d, mementos %d, heroic_actions %d", var_5["kills"], var_5["mementos"], var_5["moraleactions"] );
        _func_004();
    }
}

_id_434C( var_0 )
{
    var_1 = 0;
    var_2 = 0;

    if ( isdefined( level.player.stats["upgradeChallengeStage"][var_0] ) )
    {
        var_2 = level.player.stats["upgradeChallengeStage"][var_0];

        foreach ( var_5, var_4 in level._id_A1A2[level._id_A1A3[level._id_A1A5[var_0]]] )
        {
            if ( var_2 > var_5 )
                var_1 = var_1 + var_4;
        }
    }

    var_6 = 0;

    if ( isdefined( level.player.stats["upgradeChallengeProgress"][var_0] ) )
    {
        var_6 = level.player.stats["upgradeChallengeProgress"][var_0];
        var_1 = var_1 + var_6;
    }

    return var_1;
}
