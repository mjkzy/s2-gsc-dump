// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    if ( common_scripts\utility::_id_562E( level._id_27F6 ) )
        return;

    _id_87A7();
    _id_8798();
}

_id_87A7()
{
    level._id_19D5["gametype_think"] = ::_id_1AAD;
    level._id_19D5["bot_entrance_update"] = ::_id_1AAC;
    level._id_1B31 = ::_id_1A11;
}

_id_8798()
{
    maps\mp\bots\_bots_util::_id_1B20( 1 );
    level.pathnodecount = _func_0B7().size;
    level._id_5B19 = 0;
    level._id_1A88["useHoldBuildObjective"] = ::_id_A1E3;
    level._id_1A88["bombObjective"] = ::bomb_objective_is_ready_to_set_up;
    level._id_1A88["multiBombObjective"] = ::bomb_objective_is_ready_to_set_up;
    level._id_1A88["destructionObjective"] = ::destruction_objective_is_ready_to_set_up;
    level._id_1A89["captureObjective"] = ::_id_1FAF;
    level._id_1A89["useHoldBuildObjective"] = ::_id_A1E4;
    level._id_1A89["bombObjective"] = ::_id_18C2;
    level._id_1A89["multiBombObjective"] = ::_id_18C2;
    level._id_1A89["escortObjective"] = ::_id_3818;
    level._id_1A89["escortContinueObjective"] = ::_id_3818;
    level._id_1A89["multipleObjective"] = ::_id_6519;
    level._id_1A89["relayObjective"] = ::_id_289A;
    level._id_1A89["destructionObjective"] = ::destruction_objective_setup;
    level._id_1A89["hostageObjective"] = ::hostage_objective_setup;
    level._id_1A89["secureDropsObjective"] = ::secure_drop_objective_setup;
    level._id_1A89["flagsObjective"] = ::momentum_objective_setup;
    level._id_1A89["safeObjective"] = ::opensafe_objective_setup;
    level._id_1A8A["captureObjective"] = ::_id_1FB0;
    level._id_1A8A["useHoldBuildObjective"] = ::_id_A1E5;
    level._id_1A8A["bombObjective"] = ::_id_18C3;
    level._id_1A8A["multiBombObjective"] = ::_id_18C3;
    level._id_1A8A["escortObjective"] = ::_id_3819;
    level._id_1A8A["escortContinueObjective"] = ::_id_3819;
    level._id_1A8A["multipleObjective"] = ::_id_651A;
    level._id_1A8A["relayObjective"] = ::_id_289B;
    level._id_1A8A["destructionObjective"] = ::destruction_objective_think;
    level._id_1A8A["hostageObjective"] = ::hostage_objective_think;
    level._id_1A8A["secureDropsObjective"] = ::secure_drop_objective_think;
    level._id_1A8A["flagsObjective"] = ::momentum_objective_think;
    level._id_1A8A["safeObjective"] = ::opensafe_objective_think;
    level thread _id_1E46();
    level thread handle_objective_completion();
}

_id_1AAD()
{
    self notify( "bot_raid_think" );
    self endon( "bot_raid_think" );
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );
    level endon( "game_end_vignette" );

    while ( !isdefined( level._id_19E8 ) )
        waitframe();

    while ( _id_0505::introvignetteactiveforplayer( self ) )
        waitframe();

    self _meth_8353( "separation", 0 );
    self _meth_8353( "grenade_objectives", 1 );
    self _meth_8353( "use_obj_path_style", 1 );
    var_0 = undefined;
    self._id_5B29 = 0;
    self._id_1957 = 1;
    self._id_6903 = undefined;
    childthread _id_1B15();
    childthread _id_395C();

    for (;;)
    {
        if ( level._id_A27E["both"].size > level.pathnodecount * 0.5 )
        {
            waitframe();
            continue;
        }

        var_1 = _id_412E();

        if ( !isdefined( var_1 ) )
        {
            self [[ self._id_6F7F ]]();
            waitframe();
            continue;
        }

        if ( isdefined( var_1._id_6E78 ) )
        {
            var_2 = 0;

            foreach ( var_4 in level._id_79AE._id_08DB )
            {
                if ( var_4._id_695A == var_1._id_6E78 )
                    var_2 = 1;
            }

            if ( !var_2 )
            {
                waitframe();
                continue;
            }
        }

        var_6 = !isdefined( var_0 ) || var_1._id_695A != var_0._id_695A;

        if ( var_6 )
        {
            if ( can_set_up_objective( var_1 ) )
            {
                _id_1977();

                if ( isdefined( var_0 ) )
                    var_0._id_1B39 = undefined;

                var_7 = level._id_1A89[var_1._id_0165];

                if ( isdefined( var_7 ) )
                    [[ var_7 ]]( var_1 );

                var_0 = var_1;
            }
        }

        if ( isdefined( level._id_1A8A[var_1._id_0165] ) )
        {
            _id_196D( var_1 );
            var_8 = isdefined( var_0 ) && var_1._id_695A == var_0._id_695A;

            if ( var_8 )
            {
                childthread _id_1B24( var_1 );
                childthread bot_defensive_structure_think( var_1 );
                childthread _id_194C( var_1 );
                self [[ level._id_1A8A[var_1._id_0165] ]]( var_1 );
            }
        }
        else
            self [[ self._id_6F7F ]]();

        waitframe();
    }
}

can_set_up_objective( var_0 )
{
    var_1 = level._id_1A88[var_0._id_0165];

    if ( isdefined( var_1 ) && ![[ var_1 ]]( var_0 ) )
        return 0;

    if ( isdefined( var_0._id_94CE ) )
    {
        var_2 = _id_4060( var_0 );

        foreach ( var_4 in var_2 )
        {
            var_1 = level._id_1A88[var_4._id_0165];

            if ( isdefined( var_1 ) && ![[ var_1 ]]( var_4 ) )
                return 0;
        }
    }

    return 1;
}

_id_1FAF( var_0, var_1, var_2 )
{
    var_3 = !common_scripts\utility::_id_562E( var_2 );

    if ( var_3 )
    {
        if ( _id_1A25() )
            self._id_3026 = _func_0A5( 200, 1200 );
    }

    if ( isdefined( var_0._id_1B39 ) )
        return;

    var_0._id_1B39 = spawnstruct();
    var_4 = var_0._id_1FBA._id_9D65;
    var_0._id_1B39._id_1FB2 = maps\mp\bots\_bots_gametype_common::_id_1A08( var_4 );
    var_4 thread _id_6325( var_0 );
    var_0._id_1B39._id_6638 = _func_0B9( var_4.origin, 256, 0 )[0];

    if ( !common_scripts\utility::_id_562E( var_1 ) )
        thread _id_87A5( var_0 );
}

_id_1FB0( var_0 )
{
    level endon( "objectiveComplete" );
    var_1 = var_0._id_1FBA._id_9D65;

    if ( !isdefined( var_1 ) )
        return;

    var_2 = undefined;

    if ( isdefined( var_0.zonecenternode ) )
        var_2["nearest_node_to_center"] = var_0.zonecenternode;

    if ( _id_1A25() )
    {
        if ( !_id_1A2A( var_1 ) )
            _id_1968( var_1, var_0._id_1B39._id_1FB2, var_2 );
    }

    if ( _id_1A2C() )
    {
        if ( _id_1FAE( var_1 ) )
        {
            if ( _id_1A2A( var_1 ) && self _meth_835F() == "objective" )
                maps\mp\bots\_bots_strategy::_id_19A3();

            if ( !_id_1A2A( var_1 ) )
                _id_199E( var_1, var_0._id_1B39._id_1FB2, "critical", var_2 );
        }
        else
        {
            if ( !isdefined( self._id_1F1E ) )
                self._id_1F1E = randomint( 100 ) > 50 && level._id_015D == "mp_raid_cobra";

            if ( self._id_1F1E )
            {
                if ( !_id_1A35( var_1 ) )
                {
                    if ( !isdefined( var_0._id_1B39._id_2C35 ) )
                    {
                        var_0._id_1B39._id_2C35 = [];

                        foreach ( var_5, var_4 in level._id_A27E["both"] )
                            var_0._id_1B39._id_2C35[var_0._id_1B39._id_2C35.size] = _func_39A( var_5 );
                    }

                    _id_1AA5( var_1, var_0._id_1B39._id_2C35, "warCaptureObjDefend", undefined, undefined );
                }
            }
            else
            {
                if ( _id_1A2A( var_1 ) && self _meth_835F() == "critical" )
                    maps\mp\bots\_bots_strategy::_id_19A3();

                if ( !_id_1A2A( var_1 ) )
                    _id_199E( var_1, var_0._id_1B39._id_1FB2, "objective", var_2 );
            }
        }
    }

    if ( _id_195D( var_0, var_1, var_0._id_1B39._id_1FB2 ) )
        _id_1B09( var_1, var_0._id_1B39._id_1FB2, var_0._id_0165 );
}

_id_195D( var_0, var_1, var_2 )
{
    if ( _id_1A25() )
    {
        var_3 = _id_19F0( var_2 );

        if ( var_3 < self._id_3026 )
            return 1;
    }

    if ( _id_1A2C() )
    {
        if ( _id_6922( var_0, 10000 ) )
            return 0;

        if ( _id_1FAE( var_1 ) )
            return 1;
    }

    return 0;
}

is_capture_objective( var_0 )
{
    return var_0 == "captureObjective";
}

_id_1FAE( var_0 )
{
    if ( var_0._id_1FBA._id_931A == "taking" || var_0._id_1FBA._id_931A == "contested" )
        return 1;

    return 0;
}

_id_1968( var_0, var_1, var_2 )
{
    self._id_291F = var_0;

    if ( !isdefined( var_2 ) )
        var_2 = [];

    if ( _id_1A25() )
    {
        var_2["min_goal_time"] = 2;
        var_2["max_goal_time"] = 4;
    }

    maps\mp\bots\_bots_strategy::_id_196B( var_0.origin, var_1, var_0, var_2 );
}

_id_199E( var_0, var_1, var_2, var_3 )
{
    self._id_291F = var_0;
    var_3["override_goal_type"] = var_2;
    maps\mp\bots\_bots_strategy::_id_196B( var_0.origin, var_1, var_0, var_3 );
}

_id_1A2A( var_0 )
{
    if ( !maps\mp\bots\_bots_util::_id_1A28() )
        return 0;

    return self._id_291F == var_0;
}

_id_6325( var_0 )
{
    level endon( "game_ended" );
    var_1 = _func_1F7( self.origin );
    var_2 = _id_04FF::_id_6937( var_0._id_695A );

    while ( isdefined( self ) && !common_scripts\utility::_id_3C77( var_2 ) )
    {
        var_3 = "none";

        if ( isdefined( self._id_1FBA ) )
            var_3 = self._id_1FBA _id_04D1::_id_445B();

        if ( var_3 == "neutral" || var_3 == "none" || self._id_1FBA._id_931A == "contested" )
            _func_1E8( var_1, "free" );
        else
            _func_1E8( var_1, var_3 );

        wait 1.0;
    }

    _func_1E8( var_1, "free" );
}

_id_19F0( var_0 )
{
    var_1 = common_scripts\utility::_id_40B0( self.origin, var_0 );
    return distance( self.origin, var_1[0].origin );
}

_id_A1E3( var_0 )
{
    var_1 = var_0 _id_0502::_id_207E( "build_trigger" );

    if ( common_scripts\utility::_id_562E( var_1._id_9D9F ) )
        return 0;

    return 1;
}

_id_A1E4( var_0 )
{
    self _meth_837B( "scripted" );
    self _meth_8353( "no_enemy_search", 1 );
    self _meth_8353( "can_approach_bad_place_goals", 1 );
    self _meth_8353( "dont_path_to_enemy", 1 );

    if ( _id_1A25() )
    {
        if ( self._id_6F7D == "cqb" )
            self._id_6903 = "build";
        else if ( self._id_6F7D == "camper" )
            self._id_6903 = "protect";
        else
            self._id_6903 = common_scripts\utility::random( [ "build", "protect" ] );

        if ( self._id_6903 == "protect" )
        {
            var_1 = 0;

            foreach ( var_3 in level.players )
            {
                if ( isalive( var_3 ) && isbot( var_3 ) && isdefined( var_3.team ) && var_3.team == self.team )
                {
                    if ( isdefined( var_3._id_6903 ) && var_3._id_6903 == "build" )
                    {
                        var_1 = 1;
                        break;
                    }
                }
            }

            if ( !var_1 )
                self._id_6903 = "build";
        }

        if ( self._id_6903 == "build" )
        {
            self._id_66E4 = 1;
            self _meth_8353( "force_sprint", 1 );
        }
    }

    if ( isdefined( var_0._id_1B39 ) )
        return;

    var_0._id_1B39 = spawnstruct();
    var_5 = var_0 _id_0502::_id_207E( "build_trigger" );
    var_0._id_1B39._id_1D2B = _func_1F3( var_5, 1 );
    level._id_664A = [];
    level._id_3BA8 = [];
    var_0._id_1B39._id_A268 = [];
    var_6 = maps\mp\_utility::getaverageorigin( var_0._id_1B39._id_1D2B );
    var_7 = common_scripts\utility::_id_40B0( var_6, var_0._id_1B39._id_1D2B )[0];
    var_0._id_1B39._id_52CD = _func_201( var_7.origin );
    var_0._id_1B39._id_52C9 = _func_0B6( "attacker_look_node", "script_noteworthy" );
    thread _id_87A5( var_0 );
    var_8 = _func_0B6( "bridge_nodes", "targetname" );

    foreach ( var_10 in var_8 )
        _func_3AB( var_10, 0 );
}

_id_A1E5( var_0 )
{
    level endon( "objectiveComplete" );

    if ( !isdefined( var_0._id_601F ) )
        return;

    var_1 = var_0 _id_0502::_id_207D( "build_trigger" );
    var_2 = var_1[0];

    if ( _id_1A25() )
    {
        if ( self._id_6903 == "build" )
        {
            if ( !isdefined( self._id_671B ) )
                self._id_671B = common_scripts\utility::random( var_0._id_1B39._id_1D2B );

            if ( !self _meth_8367() || distancesquared( self _meth_835C(), self._id_671B.origin ) > 4 )
                self _meth_8356( self._id_671B.origin, 0, "critical" );

            if ( self istouching( var_2 ) )
            {
                _id_7CC5();
                self _meth_8354( "prone" );

                while ( self _meth_8178() != "prone" )
                    waitframe();

                _id_A720();
                self _meth_8356( self.origin, 0, "critical" );

                for (;;)
                {
                    self _meth_8380( "use", 0.6 );
                    wait 0.5;
                }
            }
        }
        else if ( self._id_6903 == "protect" )
        {
            if ( !_id_1A35( var_2 ) )
            {
                self._id_2C6E = 0.1;
                var_3 = var_0._id_1B39._id_52C9;

                if ( !isdefined( var_0._id_1B39._id_A268["attackers"] ) || common_scripts\utility::_id_562E( level._id_664A["attackers"] ) )
                    _id_3B84( var_0, "attackers", var_3, 0 );

                var_4 = common_scripts\utility::random( var_3 );
                var_5["min_goal_time"] = 20;
                var_5["max_goal_time"] = 40;
                var_5["nearest_node_to_center"] = var_4;
                var_5["override_watch_nodes"] = _id_4206( var_0, "attackers" );
                var_5["override_goal_type"] = "critical";
                var_5["dont_leave_goal_during_combat"] = 1;
                _id_1AA5( var_2, var_0._id_1B39._id_A268["attackers"], "warUseHoldObjAttack", var_4.origin, var_5 );
            }
        }
        else
        {

        }
    }
    else if ( !_id_1A35( var_2 ) )
    {
        self._id_2C6E = 0.1;
        var_3 = var_0._id_1B39._id_1D2B;

        if ( !isdefined( var_0._id_1B39._id_A268["defenders"] ) || common_scripts\utility::_id_562E( level._id_664A["defenders"] ) )
            _id_3B84( var_0, "defenders", var_3, 1 );

        var_4 = common_scripts\utility::random( var_3 );
        var_5["min_goal_time"] = 20;
        var_5["max_goal_time"] = 40;
        var_5["score_flags"] = "strict_los";
        var_5["nearest_node_to_center"] = var_4;
        var_5["override_watch_nodes"] = _id_4206( var_0, "defenders" );
        var_5["override_goal_type"] = "critical";
        var_5["dont_leave_goal_during_combat"] = 1;
        _id_1AA5( var_2, var_0._id_1B39._id_A268["defenders"], "warUseHoldObjDefend", var_4.origin, var_5 );
    }

    if ( _id_1960( var_0 ) )
        _id_1B09( var_2, var_0._id_1B39._id_1D2B, var_0._id_0165 );
}

_id_1960( var_0 )
{
    if ( _id_1A2C() )
    {
        if ( _id_6922( var_0, 20000 ) )
            return 0;
    }

    return 1;
}

_id_4206( var_0, var_1 )
{
    if ( var_1 == "defenders" )
        return var_0._id_1B39._id_52CD;
    else if ( var_1 == "attackers" )
        return var_0._id_1B39._id_52C9;
}

_id_3B84( var_0, var_1, var_2, var_3 )
{
    var_4 = [];

    foreach ( var_12, var_6 in level._id_A27E[var_1] )
    {
        var_7 = _func_39A( var_12 );

        if ( var_7 _meth_8389() )
            continue;

        var_8 = 0;

        foreach ( var_10 in var_2 )
        {
            if ( _func_1F4( var_7, var_10, 1 ) )
            {
                var_8 = 1;
                break;
            }
        }

        if ( var_8 )
            var_4[var_4.size] = var_7;
    }

    if ( !isdefined( var_0._id_1B39._id_A268[var_1] ) )
        var_0._id_1B39._id_A268[var_1] = var_4;

    level._id_664A[var_1] = undefined;

    if ( !common_scripts\utility::_id_562E( var_3 ) )
        var_2 = undefined;

    thread _id_28BD( var_0, var_1, var_4, var_2 );
}

_id_28BD( var_0, var_1, var_2, var_3 )
{
    level notify( "cull_defend_nodes_over_time_" + var_1 );
    level endon( "cull_defend_nodes_over_time_" + var_1 );
    level endon( "objectiveComplete" );
    level endon( "game_ended" );

    if ( isdefined( var_3 ) )
    {
        var_4 = 0;

        for ( var_5 = 0; var_5 < var_2.size; var_5++ )
        {
            var_6 = var_2[var_5];
            var_7 = 0;

            foreach ( var_9 in var_3 )
            {
                var_4++;
                var_10 = _func_07F( var_6.origin + ( 0, 0, 60 ), var_9.origin + ( 0, 0, 11 ), 0, undefined );

                if ( var_10 )
                {
                    var_7 = 1;
                    break;
                }
            }

            if ( !var_7 )
            {
                var_2[var_5] = var_2[var_2.size - 1];
                var_2[var_2.size - 1] = undefined;
                var_5--;
            }

            if ( var_4 >= 10 )
            {
                waitframe();
                var_4 = 0;
            }
        }
    }

    var_12 = _id_0502::_id_3B80( _id_0502::_id_447F( game[var_1] ) ).origin;
    var_13 = 0;

    for ( var_5 = 0; var_5 < var_2.size; var_5++ )
    {
        var_9 = var_2[var_5];
        var_13++;
        var_14 = _func_1F5( var_12, var_9.origin, 1, undefined, var_9 );
        var_15 = 0;

        if ( isdefined( var_14 ) && var_14.size > 0 )
        {
            var_15 = 1;

            foreach ( var_17 in var_14 )
            {
                var_18 = 0;

                if ( _func_3A7( var_17, game[var_1] ) )
                    var_18 = 1;
                else if ( isdefined( var_17._id_0165 ) )
                {
                    if ( var_1 == "defenders" && var_17._id_0165 == "defenders_dont_pass" )
                        var_18 = 1;
                    else if ( var_1 == "attackers" && var_17._id_0165 == "attackers_dont_pass" )
                        var_18 = 1;
                }

                if ( var_18 )
                {
                    var_15 = 0;
                    break;
                }
            }
        }

        if ( !var_15 )
        {
            var_2[var_5] = var_2[var_2.size - 1];
            var_2[var_2.size - 1] = undefined;
            var_5--;
        }

        if ( var_13 >= 2 )
        {
            waitframe();
            var_13 = 0;
        }
    }

    var_0._id_1B39._id_A268[var_1] = var_2;
    level._id_3BA8[var_1] = 1;
    _id_7DCC();
}

bomb_objective_is_ready_to_set_up( var_0 )
{
    var_1 = var_0 _id_0502::_id_207E( "trigger" );

    if ( common_scripts\utility::_id_562E( var_1._id_9D9F ) )
        return 0;

    return 1;
}

_id_18C2( var_0, var_1, var_2 )
{
    var_3 = !common_scripts\utility::_id_562E( var_2 );

    if ( var_3 )
    {
        self._id_3026 = _func_0A5( 200, 1200 );
        self._id_6903 = common_scripts\utility::random( [ "quick", "careful" ] );
    }

    if ( isdefined( var_0._id_1B39 ) )
        return;

    var_0._id_1B39 = spawnstruct();
    var_4 = var_0 _id_0502::_id_207E( "trigger" );
    var_0._id_1B39._id_18D0 = _func_1F3( var_4, 1 );
    var_0._id_1B39._id_6638 = var_0._id_1B39._id_18D0[0];

    if ( !common_scripts\utility::_id_562E( var_1 ) )
    {
        var_5 = _func_0B6( "bridge_nodes", "targetname" );

        foreach ( var_7 in var_5 )
            _func_3AB( var_7, 0 );

        thread _id_18C1( var_0 );
        thread _id_87A5( var_0 );
    }
}

is_bomb_objective( var_0 )
{
    return var_0 == "bombObjective" || var_0 == "multiBombObjective";
}

_id_18C1( var_0 )
{
    level endon( "objectiveComplete" );

    for (;;)
    {
        level common_scripts\utility::_id_A70A( "bomb_planted", "bomb_defused" );
        var_1 = _id_04F7::_id_440F();

        foreach ( var_3 in var_1 )
        {
            if ( var_3._id_56FC )
            {
                var_4 = var_3 _id_0502::_id_207C( "bomb_traversal_start" );
                var_3 _id_1A11( var_4 );
            }
        }
    }
}

_id_18C3( var_0 )
{
    level endon( "objectiveComplete" );
    var_1 = var_0 _id_0502::_id_207E( "trigger" );

    if ( _id_1A25() )
    {
        if ( !common_scripts\utility::_id_562E( var_0._id_18F9 ) )
            _id_7066( var_0, "plant" );
        else if ( !_id_1A35( var_1 ) )
            _id_1AA4( var_1, 550 );
    }
    else if ( !common_scripts\utility::_id_562E( var_0._id_18F9 ) )
    {
        if ( !_id_1A35( var_1 ) )
            _id_1AA4( var_1, 800 );
    }
    else
        _id_7066( var_0, "defuse" );

    if ( _id_195C( var_0, var_0._id_1B39._id_18D0 ) )
        _id_1B09( var_1, var_0._id_1B39._id_18D0, var_0._id_0165 );
}

_id_195C( var_0, var_1 )
{
    if ( _id_1A2C() )
    {
        var_2 = 10000;

        if ( level._id_015D == "mp_raid_cobra" )
            var_2 = 30000;

        if ( _id_6922( var_0, var_2 ) )
            return 0;
    }

    var_3 = _id_19F0( var_1 );

    if ( var_3 < self._id_3026 )
        return 1;

    return 0;
}

_id_7066( var_0, var_1 )
{
    if ( !isdefined( self._id_671B ) )
    {
        var_2 = common_scripts\utility::_id_40B0( self.origin, var_0._id_1B39._id_18D0 );
        var_3 = randomint( 8 );
        self._id_671B = var_2[var_3];
    }

    var_4 = self._id_6903 == "careful";

    if ( var_4 )
    {
        if ( _id_1A25() )
        {
            var_5 = maps\mp\gametypes\_gamelogic::_id_46E5() / 1000.0;

            if ( var_5 > 0 && var_5 < 20 )
                var_4 = 0;
        }
        else if ( common_scripts\utility::_id_562E( var_0._id_18F9 ) )
        {
            var_5 = ( var_0._id_2CA0 - gettime() ) / 1000.0;

            if ( var_5 > 0 && var_5 < 10 )
                var_4 = 0;
        }
    }

    if ( var_4 )
    {
        if ( distancesquared( self.origin, self._id_671B.origin ) > 40000 )
        {
            if ( !maps\mp\bots\_bots_util::_id_1A28() )
                maps\mp\bots\_bots_strategy::_id_196A( self._id_671B.origin, 200 );
        }
        else
        {
            if ( maps\mp\bots\_bots_util::_id_1A2D() )
                maps\mp\bots\_bots_strategy::_id_19A3();

            if ( !self _meth_8367() || distancesquared( self _meth_835C(), self._id_671B.origin ) > 4 )
                self _meth_8356( self._id_671B.origin, 0, "objective" );
        }
    }
    else
    {
        if ( maps\mp\bots\_bots_util::_id_1A2D() )
            maps\mp\bots\_bots_strategy::_id_19A3();

        if ( !self _meth_8367() || distancesquared( self _meth_835C(), self._id_671B.origin ) > 4 )
            self _meth_8356( self._id_671B.origin, 0, "critical" );
    }

    if ( _func_211( self.origin, self._id_671B.origin ) < 256 )
    {
        _id_7CC5();
        self _meth_8354( "prone" );

        while ( self _meth_8178() != "prone" )
            waitframe();

        _id_A720();
        self _meth_8356( self.origin, 0, "critical" );

        while ( var_1 == "plant" && !var_0._id_18F9 || var_1 == "defuse" && var_0._id_18F9 )
        {
            self _meth_8380( "use", 0.6 );
            wait 0.5;
        }

        self _meth_8358();
    }
}

_id_3818( var_0, var_1, var_2 )
{
    var_3 = !common_scripts\utility::_id_562E( var_2 );

    if ( var_3 )
    {
        self._id_3026 = _func_0A5( 200, 1200 );
        self._id_5B63 = 0;
        self._id_66B5 = 0;

        if ( _id_1A25() )
        {
            self _meth_837B( "scripted" );
            self _meth_8353( "force_sprint", 1 );
            var_4 = 0;

            if ( self _meth_837D( "strategyLevel" ) == 1 )
                var_4 = 40;
            else if ( self _meth_837D( "strategyLevel" ) >= 2 )
                var_4 = 80;

            self._id_1F4A = randomint( 100 ) < var_4;
        }
        else
        {
            self._id_6903 = common_scripts\utility::random( [ "clear_enemies", "block_tank" ] );

            if ( self._id_6903 == "block_tank" )
            {
                self _meth_837B( "scripted" );
                self _meth_8353( "force_sprint", 1 );
            }
        }
    }

    if ( isdefined( var_0._id_1B39 ) )
        return;

    var_0._id_1B39 = spawnstruct();
    thread _id_8540( var_0 );

    if ( !common_scripts\utility::_id_562E( var_1 ) )
        thread _id_87A5( var_0 );
}

_id_8540( var_0 )
{
    var_1 = var_0._id_A2C8;

    while ( !isdefined( var_0._id_1B39._id_6638 ) )
    {
        var_0._id_1B39._id_6638 = _func_0B9( var_1.origin, 256, 0 )[0];
        waitframe();
    }
}

_id_5575( var_0 )
{
    return var_0 == "escortObjective" || var_0 == "escortContinueObjective";
}

handle_objective_completion()
{
    level endon( "game_ended" );

    for (;;)
    {
        level waittill( "objectiveComplete" );

        foreach ( var_1 in level.players )
        {
            if ( isbot( var_1 ) )
            {
                if ( var_1 maps\mp\bots\_bots_util::_id_1A2D() )
                    var_1 maps\mp\bots\_bots_strategy::_id_19A3();
            }
        }

        var_3 = level._id_79AE.completedobjectives[level._id_79AE.completedobjectives.size - 1];

        if ( isdefined( level._id_1B45 ) )
        {
            foreach ( var_5 in level._id_1B45 )
            {
                if ( var_3._id_695A == var_5 )
                    var_3._id_A2C8._id_9EDD._id_1B3A = 1;
            }
        }

        foreach ( var_8 in level._id_79C2._id_9F96 )
        {
            if ( isdefined( var_8 ) && isdefined( var_8._id_817E ) && var_8._id_817E == var_3._id_695A )
                var_8._id_1B3A = 1;
        }
    }
}

_id_3819( var_0 )
{
    level endon( "objectiveComplete" );

    if ( !isdefined( var_0._id_A2C8._id_1B49 ) || !isdefined( var_0._id_5024 ) )
        return;

    if ( _id_1A25() )
    {
        if ( _id_96F0( var_0 ) )
        {
            var_1 = var_0._id_17DA._id_4C28;

            if ( distancesquared( self.origin, var_1._id_9D65.origin ) < 1048576 )
            {
                if ( bot_can_use_defensive_structures() && defensive_structure_is_usable( var_1 ) )
                    bot_use_defensive_structure( var_1, var_0 );
            }
        }

        if ( gettime() > self._id_66B5 )
        {
            var_2 = _id_43B7( var_0._id_A2C8, undefined, "front" );

            if ( var_2.size == 0 )
                return;

            self._id_671B = common_scripts\utility::random( var_2 );
            self._id_66B5 = gettime() + _func_0A4( 5000, 15000 );
        }

        if ( gettime() > self._id_5B63 + 500 || !self _meth_8367() )
        {
            if ( var_0._id_5024 == "contested" )
            {
                var_3 = _id_43B7( var_0._id_A2C8, "front" );

                if ( var_3.size == 0 )
                    return;

                var_4 = common_scripts\utility::_id_40B0( self.origin, var_3 );
                _id_8485( var_0._id_A2C8, var_4[0], "critical" );
            }
            else
            {
                if ( self _meth_835F() == "critical" )
                    self _meth_8358();

                _id_8485( var_0._id_A2C8, self._id_671B, "guard" );
            }

            self._id_5B63 = gettime();
        }

        if ( self._id_1F4A && self _meth_8367() )
        {
            var_5 = distancesquared( self.origin, self _meth_835C() );

            if ( var_5 < 16384 )
                self _meth_8354( "crouch" );
            else if ( var_5 > 65536 && self _meth_8178() == "crouch" )
                self _meth_8354( "none" );
        }
    }
    else
    {
        if ( _id_96F1( var_0 ) )
        {
            var_1 = var_0._id_17DE._id_4C28;

            if ( distancesquared( self.origin, var_1._id_9D65.origin ) < 1048576 )
            {
                if ( bot_can_use_defensive_structures() && defensive_structure_is_usable( var_1 ) )
                    bot_use_defensive_structure( var_1, var_0 );
            }
        }

        if ( self._id_6903 == "block_tank" )
        {
            if ( gettime() > self._id_5B63 + 250 || !self _meth_8367() )
            {
                var_3 = _id_43B7( var_0._id_A2C8, "front" );
                var_6 = undefined;

                if ( var_3.size > 0 )
                {
                    var_4 = common_scripts\utility::_id_40B0( self.origin, var_3 );
                    var_6 = var_4[0];
                }

                set_defender_escort_goal( var_6, var_0._id_A2C8, "critical" );
                self._id_5B63 = gettime();
            }

            if ( self _meth_8367() )
            {
                if ( distancesquared( self.origin, self _meth_835C() ) < 256 )
                    self _meth_8354( "prone" );
                else if ( self _meth_8178() != "stand" )
                    self _meth_8354( "none" );
            }
        }
        else if ( self._id_6903 == "clear_enemies" )
        {
            if ( gettime() > self._id_66B5 )
            {
                var_2 = _id_43B7( var_0._id_A2C8 );
                self._id_671B = undefined;

                if ( var_2.size >= 0 )
                    self._id_671B = common_scripts\utility::random( var_2 );

                self._id_66B5 = gettime() + _func_0A4( 5000, 15000 );
            }

            if ( gettime() > self._id_5B63 + 500 || !self _meth_8367() )
            {
                if ( self _meth_835F() == "critical" )
                    self _meth_8358();

                set_defender_escort_goal( self._id_671B, var_0._id_A2C8, "guard" );
                self._id_5B63 = gettime();
            }
        }
        else
        {

        }
    }

    var_7 = var_0._id_A2C8._id_3850;
    var_8 = maps\mp\bots\_bots_gametype_common::_id_1A08( var_7 );

    if ( var_8.size > 0 && _id_195F( var_0._id_A2C8._id_1B49 ) )
        _id_1B09( var_0._id_A2C8._id_3850, var_8, var_0._id_0165 );
}

set_defender_escort_goal( var_0, var_1, var_2 )
{
    var_3 = 0;

    if ( isdefined( var_0 ) )
    {
        var_4 = _func_0B9( var_0.origin, 256, 0 );

        if ( var_4.size == 0 )
            return;

        var_5 = var_4[0];
        var_6 = _func_366( var_5 );
        var_3 = common_scripts\utility::_id_562E( level._id_A27E["defenders"][var_6] );
    }

    if ( var_3 )
    {
        _id_8485( var_1, var_0, var_2 );
        self.altambushnode = undefined;
        return;
    }

    var_7 = undefined;
    var_8 = var_1 _meth_84C8();
    var_9 = undefined;

    while ( !var_3 )
    {
        var_8 = var_8 _meth_864F();
        var_7 = var_8.origin;
        var_10 = _func_0B9( var_7, 512, 0 );
        var_5 = var_10[0];
        var_6 = _func_366( var_5 );
        var_3 = common_scripts\utility::_id_562E( level._id_A27E["defenders"][var_6] );

        if ( var_3 && !isdefined( self.altambushnode ) )
        {
            var_11 = [];

            for ( var_12 = 0; var_12 < var_10.size; var_12++ )
            {
                if ( common_scripts\utility::_id_562E( level._id_A27E["defenders"][_func_366( var_10[var_12] )] ) )
                    var_11[var_11.size] = var_10[var_12];
            }

            var_9 = self _meth_8366( var_11, var_11.size * 0.15, "node_ambush", var_5.origin );

            if ( isdefined( var_9 ) )
            {
                var_7 = var_9.origin;
                self.altambushnode = var_7;
            }
            else
                var_7 = self.origin;
        }
        else if ( isdefined( self.altambushnode ) )
            var_7 = self.altambushnode;
    }

    self _meth_8356( var_7, 16, var_2, undefined, undefined, 1 );
}

_id_96F0( var_0 )
{
    if ( var_0._id_5024 == "blocked" && var_0 _id_04FF::_id_3840() )
    {
        if ( isdefined( var_0._id_17DA ) )
            return 1;
    }

    return 0;
}

_id_96F1( var_0 )
{
    if ( var_0._id_5024 == "blocked" && var_0 _id_04FF::_id_3842() )
    {
        if ( isdefined( var_0._id_17DE ) )
            return 1;
    }

    return 0;
}

_id_43B7( var_0, var_1, var_2 )
{
    var_3 = [];

    foreach ( var_5 in var_0._id_1B49 )
    {
        if ( isdefined( var_1 ) )
        {
            if ( var_5._id_8C3A != var_1 )
                continue;
        }

        if ( isdefined( var_2 ) )
        {
            if ( var_5._id_8C3A == var_2 )
                continue;
        }

        var_6 = _func_0BA( var_5.origin );

        if ( isdefined( var_6 ) )
        {
            var_7 = _func_366( var_6 );

            if ( _id_1A25() )
            {
                if ( isdefined( level._id_54F9["attackers"][var_7] ) )
                    continue;
            }
            else if ( _id_1A2C() )
            {
                if ( isdefined( level._id_54F9["defenders"][var_7] ) )
                    continue;
            }
        }

        var_3[var_3.size] = var_5;
    }

    return var_3;
}

_id_8485( var_0, var_1, var_2 )
{
    var_3 = var_1.origin;

    if ( var_0._id_01C4 > 1 )
    {
        if ( var_1._id_8C3A == "front" && var_0._id_01C1 == "forward" )
        {
            var_4 = anglestoforward( var_1.angles );
            var_3 = var_1.origin + var_4 * 25;
        }
        else if ( var_1._id_8C3A == "back" && var_0._id_01C1 == "reverse" )
        {
            var_4 = anglestoforward( var_1.angles );
            var_3 = var_1.origin + -1 * var_4 * 25;
        }
    }

    self _meth_8356( var_3, 16, var_2, undefined, undefined, 1 );
}

_id_195F( var_0 )
{
    var_1 = _id_19F0( var_0 );

    if ( var_1 < self._id_3026 && var_1 > 100 )
        return 1;

    return 0;
}

_id_3815( var_0 )
{
    return var_0._id_5024 == "forward" || var_0._id_5024 == "contested";
}

_id_3817( var_0 )
{
    return var_0._id_5024 == "enemy";
}

_id_3816( var_0 )
{
    return var_0._id_5024 == "normal";
}

_id_3814( var_0 )
{
    return var_0._id_383C._id_2947;
}

_id_6519( var_0 )
{
    if ( !isdefined( self._id_94CD ) || !_id_94CC( self._id_94CD ) )
        _id_8393( var_0 );

    if ( !isdefined( self._id_94CD ) )
        return 0;

    var_1 = level._id_1A89[self._id_94CD._id_0165];

    if ( isdefined( var_1 ) )
        [[ var_1 ]]( self._id_94CD, 1 );

    self._id_66B1 = gettime() + _func_0A4( 2000, 10000 );

    if ( isdefined( var_0._id_1B39 ) )
        return;

    var_0._id_1B39 = spawnstruct();

    foreach ( var_3 in var_0._id_94CE )
    {
        var_1 = level._id_1A89[var_3._id_0165];

        if ( isdefined( var_1 ) )
            [[ var_1 ]]( var_3, 1, 1 );
    }

    var_5 = [];

    foreach ( var_3 in var_0._id_94CE )
        var_5[var_5.size] = var_3._id_1B39._id_6638;

    var_8 = maps\mp\_utility::getaverageorigin( var_5 );
    var_0._id_1B39._id_6638 = _func_0B9( var_8, 512, 0 )[0];
    thread _id_87A5( var_0 );
}

_id_94CC( var_0 )
{
    return common_scripts\utility::_id_0F79( level._id_79AE._id_08DB, var_0 );
}

_id_4060( var_0 )
{
    var_1 = [];

    foreach ( var_3 in var_0._id_94CE )
    {
        if ( _id_94CC( var_3 ) )
            var_1[var_1.size] = var_3;
    }

    return var_1;
}

_id_414A( var_0 )
{
    var_1 = [];

    foreach ( var_3 in var_0 )
    {
        if ( _id_5575( var_3._id_0165 ) )
        {
            if ( _id_1A25() )
                var_1[var_1.size] = var_3;
            else if ( _id_1A2C() )
            {
                if ( _id_3815( var_3 ) )
                    var_1[var_1.size] = var_3;
            }

            continue;
        }

        if ( is_capture_objective( var_3._id_0165 ) )
        {
            if ( _id_1A2C() && _id_1FAE( var_3._id_1FBA._id_9D65 ) )
            {
                var_4 = 0;

                foreach ( var_6 in level.players )
                {
                    if ( isdefined( var_6.team ) && var_6.team == self.team )
                    {
                        if ( isdefined( var_6._id_94CD ) && var_6._id_94CD == var_3 )
                            var_4++;
                    }
                }

                if ( var_4 <= 2 )
                    var_1[var_1.size] = var_3;
            }

            continue;
        }

        if ( is_bomb_objective( var_3._id_0165 ) )
        {
            if ( _id_1A2C() && common_scripts\utility::_id_562E( var_3._id_18F9 ) )
            {
                var_4 = 0;

                foreach ( var_6 in level.players )
                {
                    if ( isdefined( var_6.team ) && var_6.team == self.team )
                    {
                        if ( isdefined( var_6._id_94CD ) && var_6._id_94CD == var_3 )
                            var_4++;
                    }
                }

                if ( var_4 <= 2 )
                    var_1[var_1.size] = var_3;
            }

            continue;
        }

        if ( is_hostage_objective( var_3._id_0165 ) )
        {
            if ( _id_1A2C() && var_3._id_5024 == "inUse" || var_3._id_5024 == "contested" )
            {
                var_4 = 0;

                foreach ( var_6 in level.players )
                {
                    if ( isdefined( var_6.team ) && var_6.team == self.team )
                    {
                        if ( isdefined( var_6._id_94CD ) && var_6._id_94CD == var_3 )
                            var_4++;
                    }
                }

                if ( var_4 <= 2 )
                    var_1[var_1.size] = var_3;
            }

            continue;
        }
    }

    if ( var_1.size > 0 )
        return var_1;

    var_13 = [];

    foreach ( var_3 in var_0 )
    {
        if ( _id_5575( var_3._id_0165 ) )
        {
            if ( _id_1A2C() )
            {
                if ( _id_3814( var_3 ) > 0.33 )
                    var_13[var_13.size] = var_3;
            }

            continue;
        }

        if ( is_capture_objective( var_3._id_0165 ) )
            continue;

        if ( is_bomb_objective( var_3._id_0165 ) )
            continue;

        if ( is_hostage_objective( var_3._id_0165 ) )
            continue;
    }

    return var_13;
}

_id_8393( var_0 )
{
    var_1 = _id_4060( var_0 );

    if ( var_1.size == 0 )
    {
        self._id_94CD = undefined;
        return 0;
    }

    var_2 = _id_414A( var_1 );

    if ( var_2.size > 0 )
        var_3 = common_scripts\utility::random( var_2 );
    else
        var_3 = common_scripts\utility::random( var_1 );

    if ( isdefined( self._id_94CD ) && var_3 == self._id_94CD )
        return 0;

    _id_1977();
    self._id_94CD = var_3;
    return 1;
}

_id_651A( var_0 )
{
    level endon( "objectiveComplete" );
    var_1 = 0;

    if ( !isdefined( self._id_94CD ) || !common_scripts\utility::_id_0F79( level._id_79AE._id_08DB, self._id_94CD ) )
        var_1 = 1;
    else if ( gettime() > self._id_66B1 )
    {
        self._id_66B1 = gettime() + _func_0A4( 2000, 5000 );

        if ( _id_1A2C() )
        {
            var_2 = self._id_94CD._id_0165;

            if ( _id_5575( var_2 ) )
            {
                var_3 = _id_3816( self._id_94CD );
                var_4 = _id_3817( self._id_94CD ) && _id_3814( self._id_94CD ) <= 0.33;
                var_5 = 0;

                if ( _id_3817( self._id_94CD ) )
                {
                    var_6 = 0;
                    var_7 = 0;

                    foreach ( var_9 in level.players )
                    {
                        if ( isdefined( var_9.team ) && var_9.team == self.team )
                        {
                            var_6++;

                            if ( var_9 != self && isdefined( var_9._id_94CD ) && var_9._id_94CD == self._id_94CD )
                                var_7++;
                        }
                    }

                    if ( var_7 >= var_6 / 3 )
                        var_5 = 1;
                }

                if ( var_3 || var_4 || var_5 )
                {
                    var_11 = _id_414A( _id_4060( var_0 ) );

                    if ( var_11.size > 0 )
                        var_1 = 1;
                }
            }
            else if ( is_capture_objective( var_2 ) || is_bomb_objective( var_2 ) || is_hostage_objective( var_2 ) )
            {
                var_11 = _id_414A( _id_4060( var_0 ) );

                if ( var_11.size > 0 )
                {
                    if ( var_11.size > 1 || var_11[0] != self._id_94CD )
                        var_1 = 1;
                }
            }
        }
    }

    if ( var_1 )
    {
        var_12 = _id_8393( var_0 );

        if ( var_12 )
        {
            var_13 = level._id_1A89[self._id_94CD._id_0165];

            if ( isdefined( var_13 ) )
                [[ var_13 ]]( self._id_94CD, 1 );
        }
    }

    if ( isdefined( self._id_94CD ) && isdefined( level._id_1A8A[self._id_94CD._id_0165] ) )
        self [[ level._id_1A8A[self._id_94CD._id_0165] ]]( self._id_94CD );
}

secure_drop_objective_setup( var_0 )
{
    self._id_3026 = _func_0A5( 200, 1200 );

    if ( maps\mp\bots\_bots_util::_id_1A2D() )
        maps\mp\bots\_bots_strategy::_id_19A3();

    if ( isdefined( var_0._id_1B39 ) )
        return;

    var_0._id_1B39 = spawnstruct();
    var_0._id_1B39.prev_attackers_at_drop = 0;
    var_0._id_1B39.was_drop_trigger_defined = 0;
}

secure_drop_objective_contains_attackers( var_0 )
{
    if ( var_0._id_A222._id_689F[game["attackers"]] > 0 )
        return 1;

    return 0;
}

secure_drop_objective_contains_defenders( var_0 )
{
    if ( var_0._id_A222._id_689F[game["defenders"]] > 0 )
        return 1;

    return 0;
}

secure_drop_objective_think( var_0 )
{
    level endon( "objectiveComplete" );

    if ( !isdefined( var_0._id_A222 ) )
    {
        if ( isdefined( var_0.drop_sites ) )
        {
            if ( !maps\mp\bots\_bots_util::_id_1A32() )
            {
                var_1 = var_0.drop_sites[0];
                var_2 = common_scripts\utility::random( var_1 );
                maps\mp\bots\_bots_strategy::_id_1A8D( var_2.origin, 512 );
            }
        }
        else
        {
            if ( maps\mp\bots\_bots_util::_id_1A2D() )
                maps\mp\bots\_bots_strategy::_id_19A3();

            self [[ self._id_6F7F ]]();
        }

        return;
    }

    var_3 = var_0._id_A222._id_9D65;
    var_0._id_1B39.current_drop_site = var_0.current_drop_site;
    var_4 = [];
    var_5 = [];

    if ( isdefined( var_3 ) )
        var_5 = maps\mp\bots\_bots_gametype_common::_id_1A08( var_3 );

    if ( isdefined( var_3 ) && var_5.size > 0 )
    {
        if ( !var_0._id_1B39.was_drop_trigger_defined && maps\mp\bots\_bots_util::_id_1A2D() )
            maps\mp\bots\_bots_strategy::_id_19A3();

        if ( _id_1A25() )
        {
            if ( !bot_is_securing_drop( var_3 ) )
                bot_secure_drop( var_3, var_5, "critical", var_4 );
        }
        else if ( secure_drop_objective_contains_attackers( var_0 ) )
        {
            if ( _id_1A35( var_3 ) && self _meth_835F() == "objective" )
                maps\mp\bots\_bots_strategy::_id_19A3();

            if ( !_id_1A35( var_3 ) )
                bot_protect_drop_nodes( var_3, var_5, "warProtectDropZone", "critical", var_0._id_A222.origin, var_4 );
        }
        else
        {
            if ( bot_is_protecting_drop( var_3 ) && self _meth_835F() == "critical" )
                maps\mp\bots\_bots_strategy::_id_19A3();

            if ( !bot_is_protecting_drop( var_3 ) )
                bot_protect_drop( var_3, 1500, "objective", var_4 );
        }

        if ( bot_can_throw_grenade_at_secure_drop_objective( var_0, var_5 ) )
            _id_1B09( var_3, var_5, var_0._id_0165 );
    }
    else if ( isdefined( var_0._id_1B39.current_drop_site ) )
    {
        if ( !isdefined( var_0._id_1B39.prev_drop_site ) || var_0._id_1B39.prev_drop_site != var_0._id_1B39.current_drop_site )
        {
            if ( maps\mp\bots\_bots_util::_id_1A2D() )
                maps\mp\bots\_bots_strategy::_id_19A3();
        }

        if ( !maps\mp\bots\_bots_util::_id_1A32() )
            maps\mp\bots\_bots_strategy::_id_1A8D( var_0.current_drop_site.origin, 1200 );

        var_0._id_1B39.prev_drop_site = var_0._id_1B39.current_drop_site;
    }

    var_0._id_1B39.was_drop_trigger_defined = isdefined( var_3 );
}

bot_protect_drop( var_0, var_1, var_2, var_3 )
{
    self._id_291F = var_0;
    var_3["nearest_node_to_center"] = _func_0BA( var_0.origin );

    if ( !isdefined( var_3["nearest_node_to_center"] ) )
    {
        var_4 = common_scripts\utility::_id_40B0( var_0.origin, _func_0B8( var_0.origin, 256, 0 ) );

        if ( var_4.size > 0 )
            var_3["nearest_node_to_center"] = var_4[0];
    }

    var_3["override_goal_type"] = var_2;
    maps\mp\bots\_bots_strategy::_id_1AA6( var_0.origin, var_1, var_3 );
}

bot_protect_drop_nodes( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    self._id_291F = var_0;
    var_5["override_goal_type"] = var_3;
    maps\mp\bots\_bots_strategy::_id_1AA7( var_1, var_4, var_2, var_5 );
}

bot_is_protecting_drop( var_0 )
{
    if ( !maps\mp\bots\_bots_util::_id_1A33() || !isdefined( self._id_291F ) )
        return 0;

    return self._id_291F == var_0;
}

bot_secure_drop( var_0, var_1, var_2, var_3 )
{
    self._id_291F = var_0;
    var_3["override_goal_type"] = var_2;
    maps\mp\bots\_bots_strategy::_id_196B( var_0.origin, var_1, var_0, var_3 );
}

bot_is_securing_drop( var_0 )
{
    if ( !maps\mp\bots\_bots_util::_id_1A28() || !isdefined( self._id_291F ) )
        return 0;

    return self._id_291F == var_0;
}

bot_can_throw_grenade_at_secure_drop_objective( var_0, var_1 )
{
    if ( _id_1A2C() )
    {
        var_2 = 10000;

        if ( !secure_drop_objective_contains_attackers( var_0 ) )
            return 0;

        if ( _id_6922( var_0, var_2 ) )
            return 0;
    }
    else if ( !secure_drop_objective_contains_defenders( var_0 ) )
        return 0;

    var_3 = _id_19F0( var_1 );

    if ( var_3 < self._id_3026 )
        return 1;

    return 0;
}

momentum_objective_setup( var_0 )
{
    self _meth_837B( "scripted" );
    self _meth_8353( "no_enemy_search", 1 );
    self _meth_8353( "can_approach_bad_place_goals", 1 );
    self _meth_8353( "dont_path_to_enemy", 1 );

    if ( _id_1A25() )
    {
        if ( self._id_6F7D == "cqb" )
            self._id_6903 = "build";
        else if ( self._id_6F7D == "camper" )
            self._id_6903 = "protect";
        else
            self._id_6903 = common_scripts\utility::random( [ "build", "protect" ] );

        self.prev_momentum_point = undefined;

        if ( self._id_6903 == "protect" )
        {
            var_1 = 0;

            foreach ( var_3 in level.players )
            {
                if ( isalive( var_3 ) && isbot( var_3 ) && isdefined( var_3.team ) && var_3.team == self.team )
                {
                    if ( isdefined( var_3._id_6903 ) && var_3._id_6903 == "build" )
                    {
                        var_1 = 1;
                        break;
                    }
                }
            }

            if ( !var_1 )
                self._id_6903 = "build";
        }

        if ( self._id_6903 == "build" )
        {
            self._id_66E4 = 1;
            self _meth_8353( "force_sprint", 1 );
        }
    }

    if ( isdefined( var_0._id_1B39 ) )
        return;

    var_0._id_1B39 = spawnstruct();
    thread _id_87A5( var_0 );
}

momentum_objective_think( var_0 )
{
    level endon( "objectiveComplete" );

    if ( !isdefined( var_0._id_62CF ) )
        return;

    var_1 = var_0._id_62CF;
    var_2 = var_1[var_0._id_292D];
    var_0._id_1B39.momentum_point_nodes = _func_1F3( var_2, 1 );

    if ( _id_1A25() )
    {
        if ( self._id_6903 == "build" )
        {
            if ( !isdefined( self._id_671B ) || !isdefined( self.prev_momentum_point ) || var_2 != self.prev_momentum_point )
            {
                self._id_671B = common_scripts\utility::random( var_0._id_1B39.momentum_point_nodes );
                self.prev_momentum_point = var_2;

                if ( self _meth_8178() == "prone" )
                    self _meth_8354( "none" );
            }

            if ( !self _meth_8367() || distancesquared( self _meth_835C(), self._id_671B.origin ) > 4 )
                self _meth_8356( self._id_671B.origin, 0, "critical" );

            if ( self istouching( var_2 ) )
            {
                _id_7CC5();
                self _meth_8354( "prone" );

                while ( self _meth_8178() != "prone" )
                    waitframe();

                _id_A720();
                self _meth_8356( self.origin, 0, "critical" );

                while ( self istouching( var_2 ) )
                {
                    self _meth_8380( "use", 0.6 );
                    wait 0.5;
                }
            }
        }
        else if ( self._id_6903 == "protect" )
        {
            if ( !_id_1A35( var_2 ) )
                _id_1AA4( var_2, 300 );
        }
        else
        {

        }
    }
    else if ( !_id_1A35( var_2 ) )
        _id_1AA4( var_2, 200 );

    if ( bot_can_throw_grenade_at_momentum_objective( var_0 ) )
        _id_1B09( var_2, var_0._id_1B39.momentum_point_nodes, var_0._id_0165 );
}

bot_can_throw_grenade_at_momentum_objective( var_0 )
{
    if ( _id_1A2C() )
    {
        if ( _id_6922( var_0, 20000 ) )
            return 0;
    }

    return 1;
}

_id_289A( var_0 )
{
    self._id_3026 = _func_0A5( 200, 1200 );

    if ( isdefined( var_0._id_1B39 ) )
        return;

    var_0._id_1B39 = spawnstruct();

    foreach ( var_2 in var_0._id_3CC2 )
    {
        var_3 = 0;

        if ( common_scripts\utility::_id_562E( var_2._id_9D9F ) )
        {
            var_3 = 1;
            var_2 common_scripts\utility::_id_9DA3();
        }

        var_2._id_6638 = _func_0B9( var_2.origin, 256, 0 )[0];
        var_2._id_671A = _func_1F3( var_2, 1 );

        if ( var_3 )
            var_2 common_scripts\utility::_id_9D9F();
    }

    var_5 = [];

    foreach ( var_7 in var_0._id_3CC2 )
        var_5 = common_scripts\utility::_id_0F6F( var_5, var_7._id_6638 );

    foreach ( var_10 in var_0._id_3CB8 )
        var_5 = common_scripts\utility::_id_0F6F( var_5, var_10 );

    var_12 = maps\mp\_utility::getaverageorigin( var_5 );
    var_0._id_1B39._id_6638 = _func_0B9( var_12, 512, 0 )[0];
    thread _id_87A5( var_0 );
}

_id_289B( var_0 )
{
    level endon( "objectiveComplete" );
    var_1 = var_0._id_3CC2;
    var_2 = [];

    foreach ( var_4 in var_1 )
    {
        if ( !( isdefined( var_4._id_2566 ) && var_4._id_2566 ) )
            var_2[var_2.size] = var_4;
    }

    if ( _id_1A25() )
    {
        if ( !isdefined( self._id_291F ) || isdefined( self._id_291F._id_2566 ) && self._id_291F._id_2566 )
            self._id_291F = common_scripts\utility::random( var_2 );

        if ( _id_198E() )
        {
            if ( !isdefined( self._id_76D1 ) )
            {
                self._id_76D1 = self _meth_837D( "allowGrenades" );
                self._id_66E4 = 1;
                self _meth_837C( "allowGrenades", 0 );
                self _meth_837B( "scripted" );
                self _meth_8353( "force_sprint", 1 );
            }

            if ( !isdefined( self._id_671B ) )
            {
                if ( var_0.targetname == "tank_refuel" && isdefined( level._id_97C5 ) )
                {
                    var_6 = undefined;

                    foreach ( var_8 in level._id_97C5 )
                    {
                        if ( var_8.classname == "script_vehicle" && var_8._id_01C4 == 0 && var_8 istouching( var_0._id_3CB8[0] ) )
                        {
                            var_6 = var_8;
                            break;
                        }
                    }

                    if ( isdefined( var_6 ) )
                        self._id_671B = common_scripts\utility::random( var_6._id_1B49 );
                    else
                    {
                        var_10 = _func_1F3( var_0._id_3CB8[0], 1 );

                        foreach ( var_12 in var_10 )
                        {
                            if ( !var_12 _meth_8389() )
                            {
                                self._id_671B = var_12;
                                break;
                            }
                        }
                    }
                }
                else
                {
                    var_10 = _func_1F3( var_0._id_3CB8[0], 1 );

                    foreach ( var_12 in var_10 )
                    {
                        if ( !var_12 _meth_8389() )
                        {
                            self._id_671B = var_12;
                            break;
                        }
                    }
                }
            }

            if ( maps\mp\bots\_bots_util::_id_1A2D() )
                maps\mp\bots\_bots_strategy::_id_19A3();

            if ( !self _meth_8367() || distancesquared( self _meth_835C(), self._id_671B.origin ) > 4 )
                self _meth_8356( self._id_671B.origin, 0, "critical" );
        }
        else
        {
            if ( isdefined( self._id_76D1 ) )
            {
                self _meth_837C( "allowGrenades", self._id_76D1 );
                self._id_66E4 = 0;
                self._id_76D1 = undefined;
                self _meth_837B( undefined );
                self _meth_8353( "force_sprint", 0 );
                self._id_671B = undefined;
            }

            var_16 = self._id_291F._id_A223._id_2016;

            if ( _id_198B( self._id_291F ) )
            {
                if ( !maps\mp\bots\_bots_util::_id_1A27() )
                {
                    if ( maps\mp\bots\_bots_util::_id_1A2D() )
                        maps\mp\bots\_bots_strategy::_id_19A3();

                    self _meth_8358();
                    var_17 = _id_198C( self._id_291F );
                    maps\mp\bots\_bots_strategy::_id_1A0C( var_17, 500 );
                }
            }
            else if ( !_id_198A( var_16 ) )
                _id_198F( var_16 );
            else
            {
                if ( maps\mp\bots\_bots_util::_id_1A2D() )
                    maps\mp\bots\_bots_strategy::_id_19A3();

                if ( self _meth_835F() == "critical" )
                    self _meth_8358();

                if ( self._id_291F._id_671A.size > 0 )
                {
                    if ( !self _meth_8367() || distancesquared( self _meth_835C(), self._id_291F.origin ) > 10000 )
                        self _meth_8356( common_scripts\utility::random( self._id_291F._id_671A ).origin, 16, "objective", undefined, 300 );
                }
            }
        }
    }
    else
    {
        if ( !isdefined( self._id_291F ) || isdefined( self._id_291F._id_2566 ) && self._id_291F._id_2566 )
            self._id_291F = common_scripts\utility::random( var_2 );

        if ( var_2.size > 1 )
        {
            var_18 = _id_42B4( self._id_291F );
            var_19 = _id_198D( self._id_291F, var_2 );
            var_20 = _id_42B4( var_19 );

            if ( var_20.size + 1 < var_18.size )
                self._id_291F = var_19;
        }

        var_16 = self._id_291F._id_A223._id_2016;

        if ( !_id_198A( var_16 ) )
        {
            self _meth_8353( "force_sprint", 1 );
            _id_198F( var_16 );
        }
        else if ( !maps\mp\bots\_bots_util::_id_1A33() )
        {
            self _meth_8358();
            self _meth_8353( "force_sprint", 0 );
            var_21["nearest_node_to_center"] = self._id_291F._id_6638;
            maps\mp\bots\_bots_strategy::_id_1AA6( self._id_291F._id_6638.origin, 700, var_21 );
        }
    }

    if ( _id_195E( self._id_291F._id_671A ) )
        _id_1B09( self._id_291F, self._id_291F._id_671A, var_0._id_0165 );
}

_id_198E()
{
    return isdefined( self._id_2013 );
}

_id_198B( var_0 )
{
    var_1 = _id_198C( var_0 );
    return isdefined( var_1 );
}

_id_198C( var_0 )
{
    var_1 = var_0._id_A223._id_2016;
    return var_1._id_2006;
}

_id_198A( var_0 )
{
    return var_0 _id_04D1::_id_5715();
}

_id_198F( var_0 )
{
    var_1 = var_0._id_2006;

    if ( !isdefined( var_1 ) )
        var_2 = var_0._id_9D65.origin;
    else
        var_2 = var_1.origin;

    if ( maps\mp\bots\_bots_util::_id_1A2D() )
        maps\mp\bots\_bots_strategy::_id_19A3();

    self _meth_8356( var_2, 16, "critical" );
}

_id_198D( var_0, var_1 )
{
    var_2 = common_scripts\utility::_id_0F93( var_1, var_0 );
    return var_2[0];
}

_id_42B4( var_0 )
{
    var_1 = [];
    var_2 = maps\mp\bots\_bots_gametype_common::_id_41FB( game["defenders"] );

    foreach ( var_4 in var_2 )
    {
        if ( _func_0C1( var_4 ) )
        {
            if ( isdefined( var_4._id_291F ) && var_4._id_291F == var_0 )
                var_1 = common_scripts\utility::_id_0F6F( var_1, var_4 );

            continue;
        }

        if ( distancesquared( var_4.origin, var_0.origin ) < 490000 )
            var_1 = common_scripts\utility::_id_0F6F( var_1, var_4 );
    }

    return var_1;
}

_id_195E( var_0 )
{
    if ( _id_1A25() )
    {
        var_1 = _id_19F0( var_0 );

        if ( var_1 < self._id_3026 )
            return 1;
    }

    return 0;
}

opensafe_objective_setup( var_0 )
{
    self._id_3026 = _func_0A5( 200, 1200 );

    if ( isdefined( var_0._id_1B39 ) )
        return;

    var_0._id_1B39 = spawnstruct();

    foreach ( var_2 in var_0.flagcontainers )
    {
        var_3 = 0;

        if ( common_scripts\utility::_id_562E( var_2._id_9D9F ) )
        {
            var_3 = 1;
            var_2 common_scripts\utility::_id_9DA3();
        }

        var_2._id_6638 = _func_0B9( var_2.origin, 256, 0 )[0];
        var_2._id_671A = _func_1F3( var_2, 1 );

        if ( var_3 )
            var_2 common_scripts\utility::_id_9D9F();
    }

    foreach ( var_2 in var_0._id_3CC2 )
    {
        var_3 = 0;

        if ( common_scripts\utility::_id_562E( var_2._id_9D9F ) )
        {
            var_3 = 1;
            var_2 common_scripts\utility::_id_9DA3();
        }

        var_2._id_6638 = _func_0B9( var_2.origin, 256, 0 )[0];
        var_2._id_671A = _func_1F3( var_2, 1 );

        if ( var_3 )
            var_2 common_scripts\utility::_id_9D9F();
    }

    var_7 = [];

    foreach ( var_9 in var_0._id_3CC2 )
        var_7 = common_scripts\utility::_id_0F6F( var_7, var_9._id_6638 );

    foreach ( var_12 in var_0._id_3CB8 )
        var_7 = common_scripts\utility::_id_0F6F( var_7, var_12 );

    var_14 = maps\mp\_utility::getaverageorigin( var_7 );
    var_0._id_1B39._id_6638 = _func_0B9( var_14, 512, 0 )[0];
    thread _id_87A5( var_0 );
}

opensafe_objective_think( var_0 )
{
    level endon( "objectiveComplete" );
    var_1 = var_0.flagcontainers;
    var_2 = var_0._id_3CC2;
    var_3 = [];
    var_4 = [];

    foreach ( var_6 in var_1 )
    {
        if ( !( isdefined( var_6._id_2566 ) && var_6._id_2566 ) )
            var_3[var_3.size] = var_6;
    }

    foreach ( var_6 in var_2 )
    {
        if ( !( isdefined( var_6._id_2566 ) && var_6._id_2566 ) && ( !common_scripts\utility::_id_562E( var_6._id_9D9F ) || !_id_198A( var_6._id_A223._id_2016 ) ) )
            var_4[var_4.size] = var_6;
    }

    var_10 = common_scripts\utility::_id_0F73( var_3, var_4 );

    if ( _id_1A25() )
    {
        if ( !isdefined( self._id_291F ) )
            self._id_291F = common_scripts\utility::random( var_10 );
        else if ( isdefined( self._id_291F._id_2566 ) && self._id_291F._id_2566 )
            self._id_291F = common_scripts\utility::_id_4461( self.origin, var_10 );

        if ( _id_198E() )
        {
            if ( !isdefined( self._id_76D1 ) )
            {
                self._id_76D1 = self _meth_837D( "allowGrenades" );
                self._id_66E4 = 1;
                self _meth_837C( "allowGrenades", 0 );
                self _meth_837B( "scripted" );
                self _meth_8353( "force_sprint", 1 );
            }

            if ( !isdefined( self._id_671B ) )
            {
                if ( var_0.targetname == "tank_refuel" && isdefined( level._id_97C5 ) )
                {
                    var_11 = undefined;

                    foreach ( var_13 in level._id_97C5 )
                    {
                        if ( var_13.classname == "script_vehicle" && var_13._id_01C4 == 0 && var_13 istouching( var_0._id_3CB8[0] ) )
                        {
                            var_11 = var_13;
                            break;
                        }
                    }

                    if ( isdefined( var_11 ) )
                        self._id_671B = common_scripts\utility::random( var_11._id_1B49 );
                    else
                    {
                        var_15 = _func_1F3( var_0._id_3CB8[0], 1 );

                        foreach ( var_17 in var_15 )
                        {
                            if ( !var_17 _meth_8389() )
                            {
                                self._id_671B = var_17;
                                break;
                            }
                        }
                    }
                }
                else
                {
                    var_15 = _func_1F3( var_0._id_3CB8[0], 1 );

                    foreach ( var_17 in var_15 )
                    {
                        if ( !var_17 _meth_8389() )
                        {
                            self._id_671B = var_17;
                            break;
                        }
                    }
                }
            }

            if ( maps\mp\bots\_bots_util::_id_1A2D() )
                maps\mp\bots\_bots_strategy::_id_19A3();

            if ( !self _meth_8367() || distancesquared( self _meth_835C(), self._id_671B.origin ) > 4 )
            {
                self _meth_8356( self._id_671B.origin, 0, "critical" );
                wait 1;
            }
        }
        else
        {
            if ( isdefined( self._id_76D1 ) )
            {
                self _meth_837C( "allowGrenades", self._id_76D1 );
                self._id_66E4 = 0;
                self._id_76D1 = undefined;
                self _meth_837B( undefined );
                self _meth_8353( "force_sprint", 0 );
                self._id_671B = undefined;
            }

            if ( common_scripts\utility::_id_0F79( var_1, self._id_291F ) )
            {
                if ( self istouching( self._id_291F ) )
                {
                    _id_7CC5();
                    _id_A720();
                    self _meth_8356( self.origin, 0, "critical" );

                    while ( self istouching( self._id_291F ) && !( isdefined( self._id_291F._id_2566 ) && self._id_291F._id_2566 ) )
                    {
                        self _meth_8380( "use", 0.6 );
                        wait 0.5;
                    }
                }
                else
                {
                    if ( maps\mp\bots\_bots_util::_id_1A2D() )
                        maps\mp\bots\_bots_strategy::_id_19A3();

                    if ( self _meth_835F() == "critical" )
                        self _meth_8358();

                    if ( self._id_291F._id_671A.size > 0 )
                    {
                        if ( !self _meth_8367() || distancesquared( self _meth_835C(), self._id_291F.origin ) > 10000 )
                        {
                            self _meth_8356( common_scripts\utility::random( self._id_291F._id_671A ).origin, 16, "objective", undefined, 200 );
                            wait 1;
                        }
                    }
                }
            }
            else
            {
                var_21 = self._id_291F._id_A223._id_2016;

                if ( _id_198B( self._id_291F ) )
                {
                    if ( !maps\mp\bots\_bots_util::_id_1A27() )
                    {
                        if ( maps\mp\bots\_bots_util::_id_1A2D() )
                            maps\mp\bots\_bots_strategy::_id_19A3();

                        self _meth_8358();
                        var_22 = _id_198C( self._id_291F );
                        maps\mp\bots\_bots_strategy::_id_1A0C( var_22, 500 );
                    }
                }
                else if ( !_id_198A( var_21 ) )
                    _id_198F( var_21 );
                else
                {
                    if ( maps\mp\bots\_bots_util::_id_1A2D() )
                        maps\mp\bots\_bots_strategy::_id_19A3();

                    if ( self _meth_835F() == "critical" )
                        self _meth_8358();

                    if ( self._id_291F._id_671A.size > 0 )
                    {
                        if ( !self _meth_8367() || distancesquared( self _meth_835C(), self._id_291F.origin ) > 10000 )
                        {
                            self _meth_8356( common_scripts\utility::random( self._id_291F._id_671A ).origin, 16, "objective", undefined, 200 );
                            wait 1;
                        }
                    }
                }
            }
        }
    }
    else
    {
        if ( !isdefined( self._id_291F ) || isdefined( self._id_291F._id_2566 ) && self._id_291F._id_2566 )
            self._id_291F = common_scripts\utility::random( var_10 );

        if ( var_10.size > 1 )
        {
            var_23 = _id_42B4( self._id_291F );
            var_24 = _id_198D( self._id_291F, var_10 );
            var_25 = _id_42B4( var_24 );

            if ( var_25.size + 1 < var_23.size )
                self._id_291F = var_24;
        }

        if ( !common_scripts\utility::_id_0F79( var_1, self._id_291F ) )
        {
            var_21 = self._id_291F._id_A223._id_2016;

            if ( !_id_198A( var_21 ) )
            {
                self _meth_8353( "force_sprint", 1 );
                _id_198F( var_21 );
                return;
            }
        }
        else if ( !maps\mp\bots\_bots_util::_id_1A33() )
        {
            self _meth_8358();
            self _meth_8353( "force_sprint", 0 );
            var_26["nearest_node_to_center"] = self._id_291F._id_6638;
            maps\mp\bots\_bots_strategy::_id_1AA6( self._id_291F._id_6638.origin, 700, var_26 );
        }
    }
}

destruction_objective_is_ready_to_set_up( var_0 )
{
    var_1 = var_0 _id_0502::_id_207C( "destructionTarget" );

    foreach ( var_3 in var_1 )
    {
        if ( !isdefined( var_3._id_006A ) || !isdefined( var_3.maxhealth ) )
            return 0;
    }

    return 1;
}

destruction_objective_setup( var_0 )
{
    if ( isdefined( var_0._id_1B39 ) )
        return;

    var_0._id_1B39 = spawnstruct();
    var_0._id_1B39.destructiontargets = var_0 _id_0502::_id_207C( "destructionTarget" );

    foreach ( var_2 in var_0._id_1B39.destructiontargets )
    {
        var_3 = var_2 _id_0502::_id_207C( "destructionNode" );
        var_2._id_010D = var_3[0];
        var_2 thread makedestructiontargetsentient( var_0 );
    }

    var_5 = maps\mp\_utility::getaverageorigin( var_0._id_1B39.destructiontargets );
    var_6 = _func_0B8( var_5, 512, 0 );
    var_0._id_1B39._id_6638 = common_scripts\utility::_id_40B0( var_5, var_6 )[0];
    var_7 = common_scripts\utility::_id_0F73( var_0 _id_0502::_id_207C( "destructionOvertimeZone" ), var_0 _id_0502::_id_207C( "overtime_trigger" ) );
    var_0.objective_zone_trigger = var_7[0];
    var_8 = _func_0B6( "defenders_dont_use", "script_noteworthy" );

    foreach ( var_10 in var_8 )
        _func_39D( var_10, game["defenders"], 1 );

    thread _id_87A5( var_0 );
}

makedestructiontargetsentient( var_0 )
{
    common_scripts\utility::_id_5FA9( game["defenders"], undefined, undefined, undefined, 1 );
    self._id_01AA = -500;
    waittill_destruction_entity_destroyed( var_0 );
    common_scripts\utility::free_entity_sentient_mp();
}

waittill_destruction_entity_destroyed( var_0 )
{
    var_1 = _id_04FF::_id_6937( var_0._id_695A );

    while ( !destruction_target_is_destroyed( self ) && !common_scripts\utility::_id_3C77( var_1 ) )
        waitframe();
}

destruction_target_is_destroyed( var_0 )
{
    return var_0._id_006A >= var_0.maxhealth;
}

destruction_target_is_repairable( var_0 )
{
    return common_scripts\utility::_id_562E( var_0.repairenabled ) && common_scripts\utility::_id_562E( var_0.canrepair ) && var_0 _meth_8562() && var_0 _meth_8691( self );
}

destruction_objective_think( var_0 )
{
    level endon( "objectiveComplete" );

    if ( !isdefined( self.objectivetarget ) || destruction_target_is_destroyed( self.objectivetarget ) )
    {
        self.objectivetarget = get_new_destruction_target( var_0 );
        self._id_671B = undefined;

        if ( isdefined( self.objectivetarget ) && _id_1A25() )
        {
            var_1 = _func_204( self.objectivetarget._id_010D );
            var_2 = common_scripts\utility::_id_40B1( self.objectivetarget._id_010D.origin, var_1 );
            self._id_671B = var_2[randomint( 3 )];
        }
    }

    if ( _id_1A25() )
    {
        if ( isdefined( self._id_671B ) )
            self _meth_8357( self._id_671B, "guard" );

        foreach ( var_4 in var_0._id_1B39.destructiontargets )
        {
            if ( !destruction_target_is_destroyed( var_4 ) )
                self _meth_8161( var_4 );
        }
    }
    else
    {
        if ( !maps\mp\bots\_bots_util::_id_1A1C() )
        {
            var_6 = [];
            var_7 = get_repairable_objects( var_0 );

            foreach ( var_9 in var_7 )
            {
                if ( self _meth_8371( var_9, 1 ) )
                    var_6[var_6.size] = var_9;
            }

            if ( var_6.size > 0 )
            {
                var_11 = common_scripts\utility::random( var_6 );

                if ( maps\mp\bots\_bots_util::_id_1A2D() )
                    maps\mp\bots\_bots_strategy::_id_19A3();

                self _meth_8356( var_11._id_010D.origin, 0, "guard", vectortoangles( var_11.origin - var_11._id_010D.origin )[1] );
                var_12 = maps\mp\bots\_bots_util::_id_1B21();

                if ( var_12 == "goal" )
                {
                    while ( isdefined( var_11 ) && !destruction_target_is_destroyed( var_11 ) && destruction_target_is_repairable( var_11 ) )
                    {
                        if ( !self _meth_8367() || !maps\mp\bots\_bots_util::_id_1B1C( self _meth_835C(), var_11._id_010D.origin ) )
                            break;

                        self _meth_8380( "use", 0.3 );
                        wait 0.25;
                    }
                }
            }
        }

        if ( isdefined( var_0._id_5024 ) && var_0._id_5024 == "contested" )
        {
            var_13 = get_alive_destruction_targets( var_0 );

            if ( !isdefined( self.objectivecounter ) || self.objectivecounter != var_13.size )
            {
                if ( maps\mp\bots\_bots_util::_id_1A2D() )
                    maps\mp\bots\_bots_strategy::_id_19A3();

                self.objectivecounter = var_13.size;
            }

            if ( !_id_1A35( var_0.overtimezone ) )
            {
                var_13 = get_alive_destruction_targets( var_0 );
                var_14 = [];

                foreach ( var_4 in var_13 )
                {
                    var_16 = maps\mp\_utility::array_combine_no_dupes( [ var_4._id_010D ], _func_204( var_4._id_010D ) );
                    var_14 = maps\mp\_utility::array_combine_no_dupes( var_14, var_16 );
                }

                if ( var_14.size > 0 )
                {
                    _id_1AA5( var_0.objective_zone_trigger, var_14, "warDestructionDefendTargets", undefined, undefined );
                    return;
                }

                return;
            }
        }
        else if ( !_id_1A35( self.objectivetarget ) )
            _id_1AA4( self.objectivetarget, level.botsdestructionobjectivedefenseradius );
    }
}

get_repairable_objects( var_0 )
{
    var_1 = [];

    foreach ( var_3 in var_0._id_1B39.destructiontargets )
    {
        if ( !destruction_target_is_destroyed( var_3 ) && destruction_target_is_repairable( var_3 ) )
            var_1[var_1.size] = var_3;
    }

    return var_1;
}

get_alive_destruction_targets( var_0 )
{
    var_1 = [];

    foreach ( var_3 in var_0._id_1B39.destructiontargets )
    {
        if ( !destruction_target_is_destroyed( var_3 ) )
            var_1[var_1.size] = var_3;
    }

    return var_1;
}

get_new_destruction_target( var_0 )
{
    if ( isdefined( self.objectivetarget ) && _id_1A25() )
        var_1 = common_scripts\utility::_id_40B0( self.origin, var_0._id_1B39.destructiontargets );
    else
        var_1 = common_scripts\utility::array_randomize( var_0._id_1B39.destructiontargets );

    foreach ( var_3 in var_1 )
    {
        if ( !destruction_target_is_destroyed( var_3 ) )
            return var_3;
    }
}

hostage_objective_setup( var_0, var_1, var_2 )
{
    var_3 = !common_scripts\utility::_id_562E( var_2 );

    if ( var_3 )
        self._id_6903 = common_scripts\utility::random( [ "quick", "careful" ] );

    if ( isdefined( var_0._id_1B39 ) )
        return;

    var_0._id_1B39 = spawnstruct();
    var_0.rescue_hostage_triggers = var_0 _id_0502::_id_207C( "hostage_rescue_trigger" );

    foreach ( var_5 in var_0.rescue_hostage_triggers )
        var_5._id_671A = _func_1F3( var_5, 1 );

    var_7 = var_0 _id_0502::_id_207C( "door_trigger" );
    var_0.doortrigger = var_7[0];
    var_0.doortrigger._id_671A = _func_1F3( var_0.doortrigger, 1 );
    var_8 = var_0 _id_0502::_id_207C( "hostage_room_trigger" );
    var_0.hostage_room_trigger = var_8[0];
    var_0.hostage_room_trigger._id_671A = _func_1F3( var_0.hostage_room_trigger, 1 );
    var_9 = var_0 _id_0502::_id_207C( "hostage_building_trigger" );
    var_0.hostage_building_trigger = var_9[0];
    var_0.hostage_building_trigger._id_671A = _func_1F3( var_0.hostage_building_trigger, 1 );
    var_10 = maps\mp\_utility::getaverageorigin( var_0.rescue_hostage_triggers );
    var_0._id_1B39._id_6638 = _func_0BA( var_10 );

    if ( !common_scripts\utility::_id_562E( var_1 ) )
        thread _id_87A5( var_0 );
}

hostage_objective_think( var_0 )
{
    level endon( "objectiveComplete" );

    if ( _id_1A25() )
    {
        if ( !common_scripts\utility::_id_562E( var_0.doorunlocked ) )
            bot_use_raid_trigger( var_0.doortrigger );
        else
        {
            if ( !isdefined( self.objectivetarget ) )
            {
                var_1 = [];

                foreach ( var_3 in var_0.rescue_hostage_triggers )
                {
                    if ( isdefined( var_3 ) )
                        var_1[var_1.size] = var_3;
                }

                self.objectivetarget = common_scripts\utility::random( var_1 );
            }

            if ( isdefined( self.objectivetarget ) )
                bot_use_raid_trigger( self.objectivetarget );
        }
    }
    else if ( var_0._id_5024 == "inUse" || var_0._id_5024 == "contested" )
    {
        if ( !common_scripts\utility::_id_562E( var_0.doorunlocked ) )
        {
            if ( !_id_1A35( var_0.doortrigger ) )
                _id_1AA5( var_0.doortrigger, var_0.doortrigger._id_671A, "warHostageObjDefendDoor", undefined, undefined );
        }
        else if ( !_id_1A35( var_0.hostage_room_trigger ) )
            _id_1AA5( var_0.hostage_room_trigger, var_0.hostage_room_trigger._id_671A, "warHostageObjDefendRoom", undefined, undefined );
    }
    else if ( !_id_1A35( var_0.hostage_building_trigger ) )
    {
        if ( !isdefined( var_0._id_1B39._id_2C35 ) )
        {
            var_0._id_1B39._id_2C35 = [];

            foreach ( var_6 in var_0.hostage_building_trigger._id_671A )
            {
                if ( common_scripts\utility::_id_562E( level._id_A27E["both"][_func_366( var_6 )] ) )
                    var_0._id_1B39._id_2C35[var_0._id_1B39._id_2C35.size] = var_6;
            }
        }

        _id_1AA5( var_0.hostage_building_trigger, var_0._id_1B39._id_2C35, "warHostageObjDefend", undefined, undefined );
    }
}

is_hostage_objective( var_0 )
{
    return var_0 == "hostageObjective";
}

_id_1B24( var_0 )
{
    if ( !isdefined( self._id_66B9 ) )
        self._id_66B9 = gettime() + _func_0A4( 2000, 8000 );

    if ( gettime() < self._id_66B9 )
        return;

    self._id_66B9 = gettime() + _func_0A4( 2000, 8000 );

    if ( common_scripts\utility::_id_562E( self._id_66E4 ) )
        return;

    if ( !isdefined( var_0._id_1B39._id_08E7 ) || var_0._id_1B39._id_08E7.size == 0 )
        return;

    if ( maps\mp\bots\_bots_strategy::_id_1A14( "build_wall" ) || self _meth_835F() == "tactical" )
        return;

    if ( maps\mp\bots\_bots_util::_id_1A1C() || maps\mp\bots\_bots_util::_id_1A36() )
        return;

    var_1 = [];
    var_2 = [];

    for ( var_3 = 0; var_3 < var_0._id_1B39._id_08E7.size; var_3++ )
    {
        var_4 = var_0._id_1B39._id_08E7[var_3];

        if ( _id_A7CB( var_4 ) )
        {
            var_0._id_1B39._id_08E7[var_3] = var_0._id_1B39._id_08E7[var_0._id_1B39._id_08E7.size - 1];
            var_0._id_1B39._id_08E7[var_0._id_1B39._id_08E7.size - 1] = undefined;
            var_3--;
            continue;
        }

        if ( _id_A7CA( var_4 ) )
            continue;

        if ( !_id_1AFB( var_4 ) )
            continue;

        if ( common_scripts\utility::_id_562E( var_4.onlyusewhenbuilt ) )
        {
            if ( var_4._id_2599 )
                var_1[var_1.size] = var_4;
        }
        else if ( !var_4._id_2599 )
            var_1[var_1.size] = var_4;

        if ( var_4._id_5708 )
            var_2[var_2.size] = var_4;
    }

    if ( var_1.size == 0 && var_2.size == 0 )
        return;

    var_5 = common_scripts\utility::_id_0F73( var_1, var_2 );
    var_6 = common_scripts\utility::_id_40B0( self.origin, var_5 );
    var_7 = 512;

    if ( isdefined( level.bots_build_walls_radius ) )
        var_7 = level.bots_build_walls_radius;

    var_8 = distance( self.origin, var_6[0].origin );

    if ( var_8 < 0 || var_8 > var_7 )
        return;

    var_9 = 25;

    if ( _id_6922( var_0, 20000 ) )
        var_9 = var_9 + 25;

    if ( maps\mp\bots\_bots_util::_id_193A() )
    {
        if ( var_8 < 64 )
            var_9 = var_9 + 50;
        else if ( var_8 < 128 )
            var_9 = var_9 + 35;
        else if ( var_8 < 256 )
            var_9 = var_9 + 25;
    }

    if ( randomint( 100 ) >= var_9 )
        return;

    var_10 = var_6[0];

    if ( common_scripts\utility::_id_562E( var_10._id_1956 ) )
        var_11 = common_scripts\utility::random( [ var_10._id_19A5, var_10._id_193D ] );
    else if ( _id_1A2F() )
        var_11 = var_10._id_19A5;
    else
        var_11 = var_10._id_193D;

    var_12 = undefined;

    if ( _id_1A25() )
        var_12 = common_scripts\utility::random( var_11.build_nodes_attackers_team );
    else if ( _id_1A2C() )
        var_12 = common_scripts\utility::random( var_11.build_nodes_defenders_team );

    var_13 = spawnstruct();
    var_13._id_68FB = var_10;
    var_13._id_087F = ::_id_1D30;
    var_13._id_8B3E = ::_id_1D31;
    var_13._id_81CA = vectortoangles( var_10.origin - var_12.origin )[1];
    var_13._id_6C13 = var_0._id_695A;
    maps\mp\bots\_bots_strategy::_id_1A85( "build_wall", var_12.origin, 10, var_13 );
}

_id_1AFB( var_0 )
{
    if ( var_0._id_1B46 == "defenders" && _id_1A25() )
        return 0;

    if ( var_0._id_1B46 == "attackers" && _id_1A2C() )
        return 0;

    if ( var_0._id_1B4F == "defending" && _id_1A26() )
        return 0;

    if ( var_0._id_1B4F == "attacking" && _id_1A2F() )
        return 0;

    return 1;
}

_id_A7C5( var_0 )
{
    if ( !isdefined( var_0._id_19A5._id_A240 ) )
        return 0;

    if ( !isdefined( var_0._id_193D._id_A240 ) )
        return 0;

    return 1;
}

_id_A7CA( var_0 )
{
    if ( isdefined( var_0._id_19A5._id_A240 ) && common_scripts\utility::_id_562E( var_0._id_19A5._id_A240._id_54F5 ) )
        return 1;

    if ( isdefined( var_0._id_193D._id_A240 ) && common_scripts\utility::_id_562E( var_0._id_193D._id_A240._id_54F5 ) )
        return 1;

    return 0;
}

_id_A7CB( var_0 )
{
    if ( !isdefined( var_0._id_19A5 ) )
        return 1;

    if ( !isdefined( var_0._id_193D ) )
        return 1;

    return 0;
}

_id_1D30( var_0 )
{
    var_1 = var_0._id_68FB;
    var_2 = 0;

    if ( self _meth_837D( "strategyLevel" ) == 1 )
        var_2 = 40;
    else if ( self _meth_837D( "strategyLevel" ) >= 2 )
        var_2 = 80;

    _id_7CC5();
    var_3 = 0;

    if ( randomint( 100 ) < var_2 )
    {
        var_3 = 1;
        self _meth_8354( "prone" );
        wait 0.5;
    }

    _id_A720();

    if ( var_1._id_56FC || !_id_A7C5( var_1 ) || _id_A7CA( var_1 ) )
    {
        if ( var_3 )
            self _meth_8354( "none" );

        self._id_1B2F = undefined;
        return;
    }

    childthread maps\mp\bots\_bots_gametype_common::_id_67FA();
    var_4 = var_1._id_19A5._id_A240._id_A23F / 1000.0 + 1.0;
    self _meth_8380( "use", var_4 );
    var_5 = maps\mp\bots\_bots_util::_id_1B16( var_4, "use_interrupted" );

    if ( var_3 )
        self _meth_8354( "none" );

    self._id_1B2F = undefined;
}

_id_1D31( var_0 )
{
    var_1 = var_0._id_68FB;

    if ( !isdefined( var_1 ) )
        return 1;

    if ( var_1._id_56FC )
        return 1;

    if ( !_id_A7C5( var_1 ) )
        return 1;

    if ( _id_A7CA( var_1 ) )
        return 1;

    if ( maps\mp\bots\_bots_util::_id_1A1C() )
        return 1;

    var_2 = _id_412E();

    if ( !isdefined( var_2 ) || var_2._id_695A != var_0._id_6C13 )
        return 1;

    return 0;
}

_id_3B86( var_0 )
{
    var_0._id_1B39._id_08E7 = [];
    var_1 = _id_04F7::_id_440F();

    foreach ( var_3 in var_1 )
    {
        var_3._id_19A5 = undefined;
        var_3._id_193D = undefined;
        var_3._id_1956 = undefined;
        var_3._id_1B46 = "any";
        var_3._id_1B47 = "any";
        var_3._id_1B4F = "defending";
        var_3.botwhencandestroy = "attacking";
    }

    var_5 = [];

    foreach ( var_3 in var_1 )
    {
        if ( common_scripts\utility::_id_562E( var_3._id_2F16 ) )
            continue;

        if ( isdefined( var_3._id_8260 ) )
        {
            if ( var_3._id_8260 == "raid_wall_single_destroy" )
                continue;

            if ( var_3._id_8260 == "bots_ignore" )
                continue;
        }

        var_5[var_5.size] = var_3;
    }

    foreach ( var_3 in var_5 )
    {
        wall_calculate_defender_and_attacker_triggers( var_0, var_3 );

        if ( !isdefined( var_3._id_19A5 ) || !isdefined( var_3._id_193D ) )
            continue;

        if ( isdefined( var_3._id_8251 ) )
        {
            if ( issubstr( var_3._id_8251, "bot_defender_team_only" ) )
            {
                var_3._id_1B46 = "defenders";
                var_3._id_1B47 = "attackers";
            }
            else if ( issubstr( var_3._id_8251, "bot_attacker_team_only" ) )
            {
                var_3._id_1B46 = "attackers";
                var_3._id_1B47 = "defenders";
            }

            if ( issubstr( var_3._id_8251, "bot_zone_attackers_only" ) )
            {
                var_3._id_1B4F = "attacking";
                var_3.botwhencandestroy = "defending";
            }
        }

        var_0._id_1B39._id_08E7[var_0._id_1B39._id_08E7.size] = var_3;

        if ( var_3._id_56FC )
        {
            var_9 = var_3 _id_0502::_id_207C( "bomb_traversal_start" );
            var_3 _id_1A11( var_9 );
        }
    }
}

wall_calculate_defender_and_attacker_triggers( var_0, var_1 )
{
    if ( isdefined( var_1._id_8260 ) && var_1._id_8260 == "bots_destroy_as_build" )
    {
        var_1.onlyusewhenbuilt = 1;
        var_2 = var_1 _id_0502::_id_207D( "explosive_trigger" );
        var_1._id_19A5 = var_2[0];
        var_1._id_19A5.build_nodes_defenders_team = _func_1F3( var_1._id_19A5, 1 );
        var_1._id_193D = var_1._id_19A5;
    }
    else if ( !isdefined( var_1._id_19A5 ) || !isdefined( var_1._id_193D ) )
    {
        var_2 = var_1 _id_0502::_id_207D( "repair_trigger" );

        foreach ( var_4 in var_2 )
        {
            var_5 = var_4._id_A240._id_5412 == "none";

            if ( var_5 )
                var_4.origin = var_4.origin + ( 0, 0, 50000 );

            var_4.build_nodes_all = _func_1F3( var_4, 1 );
            var_4.build_nodes_defenders_team = [];

            foreach ( var_7 in var_4.build_nodes_all )
            {
                var_8 = _func_366( var_7 );

                if ( common_scripts\utility::_id_562E( level._id_A27E["defenders"][var_8] ) )
                    var_4.build_nodes_defenders_team[var_4.build_nodes_defenders_team.size] = var_7;
            }

            var_4.build_nodes_attackers_team = [];

            foreach ( var_7 in var_4.build_nodes_all )
            {
                var_8 = _func_366( var_7 );

                if ( common_scripts\utility::_id_562E( level._id_A27E["attackers"][var_8] ) )
                    var_4.build_nodes_attackers_team[var_4.build_nodes_attackers_team.size] = var_7;
            }

            if ( var_5 )
                var_4.origin = var_4.origin - ( 0, 0, 50000 );
        }

        if ( !wall_triggers_are_reachable_for_current_objective( var_2 ) )
            return;

        if ( var_2.size == 2 )
        {
            var_13 = _func_203( var_0._id_1B39._id_6638.origin, maps\mp\_utility::getaverageorigin( var_2[0].build_nodes_all ) );
            var_14 = _func_203( var_0._id_1B39._id_6638.origin, maps\mp\_utility::getaverageorigin( var_2[1].build_nodes_all ) );

            if ( var_13 < var_14 )
            {
                var_1._id_19A5 = var_2[0];
                var_1._id_193D = var_2[1];
            }
            else
            {
                var_1._id_19A5 = var_2[1];
                var_1._id_193D = var_2[0];
            }

            if ( isdefined( var_1._id_8251 ) )
            {
                if ( issubstr( var_1._id_8251, "bot_reverse_defenders_side" ) )
                {
                    var_15 = var_1._id_19A5;
                    var_16 = var_1._id_193D;
                    var_1._id_19A5 = var_16;
                    var_1._id_193D = var_15;
                }

                if ( issubstr( var_1._id_8251, "bot_build_either_side" ) )
                {
                    var_1._id_1956 = 1;
                    return;
                }

                return;
            }
        }
        else if ( var_2.size == 1 )
        {
            var_1._id_19A5 = var_2[0];
            var_1._id_193D = var_2[0];
        }
    }
}

wall_triggers_are_reachable_for_current_objective( var_0 )
{
    foreach ( var_2 in var_0 )
    {
        if ( var_2.build_nodes_defenders_team.size > 0 && var_2.build_nodes_attackers_team.size > 0 )
            return 1;
    }

    return 0;
}

_id_1A11( var_0 )
{
    if ( !isdefined( self._id_1B47 ) )
        return;

    foreach ( var_2 in var_0 )
    {
        var_3 = "";
        var_4 = "";

        if ( self._id_1B47 == "any" )
        {
            if ( self.botwhencandestroy == "attacking" )
            {
                var_3 = game["defenders"];
                var_4 = game["attackers"];

                if ( _id_193E() )
                {
                    var_3 = game["attackers"];
                    var_4 = game["defenders"];
                }

                if ( isdefined( self._id_982D ) && isdefined( self._id_982D["build_animated"] ) && isdefined( self._id_982D["build_animated"][0] ) && isdefined( self._id_982D["build_animated"][0].model ) && self._id_982D["build_animated"][0].model == "tun_guard_tower_01" )
                {
                    var_5 = var_3;
                    var_3 = var_4;
                    var_4 = var_5;
                }
            }
            else if ( self.botwhencandestroy == "defending" )
            {
                var_3 = game["attackers"];
                var_4 = game["defenders"];

                if ( _id_193E() )
                {
                    var_3 = game["defenders"];
                    var_4 = game["attackers"];
                }
            }
        }
        else if ( self._id_1B47 == "defenders" )
        {
            var_3 = game["attackers"];
            var_4 = game["defenders"];
        }
        else if ( self._id_1B47 == "attackers" )
        {
            var_3 = game["defenders"];
            var_4 = game["attackers"];
        }

        _func_39D( var_2, var_3, 1 );
        _func_39D( var_2, var_4, 0 );
    }
}

_id_395C()
{
    self notify( "explosive_traversal_killstreak_think" );
    self endon( "explosive_traversal_killstreak_think" );

    for (;;)
    {
        if ( has_use_object_traversal_on_path() )
        {
            _id_7CC5();

            while ( has_use_object_traversal_on_path() )
                waitframe();

            self._id_1B2F = undefined;
        }

        waitframe();
    }
}

has_use_object_traversal_on_path()
{
    var_0 = self _meth_86AC();

    if ( isdefined( var_0 ) )
    {
        if ( var_0._id_001E == "bot_plant_bomb" || var_0._id_001E == "bot_use_object" )
            return 1;
    }

    return 0;
}

_id_194C( var_0 )
{
    if ( !isdefined( self._id_66B8 ) )
        self._id_66B8 = gettime() + _func_0A4( 2000, 10000 );

    if ( gettime() < self._id_66B8 )
        return;

    self._id_66B8 = gettime() + _func_0A4( 2000, 10000 );

    if ( common_scripts\utility::_id_562E( self._id_66E4 ) )
        return;

    if ( !isdefined( var_0._id_1B39._id_08E5 ) || var_0._id_1B39._id_08E5.size == 0 )
        return;

    if ( maps\mp\bots\_bots_strategy::_id_1A14( "build_turret" ) || self _meth_835F() == "tactical" )
        return;

    if ( maps\mp\bots\_bots_util::_id_1A1C() || maps\mp\bots\_bots_util::_id_1A36() )
        return;

    var_1 = [];

    foreach ( var_3 in var_0._id_1B39._id_08E5 )
    {
        if ( _id_9F2F( var_3 ) )
            continue;

        if ( _id_9F2E( var_3 ) || !isdefined( var_3._id_1D4F ) )
            continue;

        if ( _id_1A25() && common_scripts\utility::_id_562E( var_3._id_2C7F ) )
            continue;

        if ( _id_1A2C() && common_scripts\utility::_id_562E( var_3._id_119B ) )
            continue;

        var_1[var_1.size] = var_3;
    }

    if ( var_1.size == 0 )
        return;

    var_5 = common_scripts\utility::_id_40B0( self.origin, var_1 );
    var_6 = 512;
    var_7 = distance( self.origin, var_5[0].origin );

    if ( var_7 < 0 || var_7 > var_6 )
        return;

    var_8 = 25;

    if ( _id_6922( var_0, 20000 ) )
        var_8 = var_8 + 25;

    if ( maps\mp\bots\_bots_util::_id_193A() )
    {
        var_9 = anglestoforward( self getplayerangles() );
        var_10 = anglestoforward( var_5[0].angles );

        if ( vectordot( var_9, var_10 ) > 0.5 )
        {
            if ( var_7 < 64 )
                var_8 = var_8 + 50;
            else if ( var_7 < 128 )
                var_8 = var_8 + 35;
            else if ( var_7 < 256 )
                var_8 = var_8 + 25;
        }
    }

    if ( randomint( 100 ) >= var_8 )
        return;

    var_11 = var_5[0];
    var_12 = spawnstruct();
    var_12._id_68FB = var_11;
    var_12._id_087F = ::_id_1D2C;
    var_12._id_8B3E = ::_id_1D2D;
    var_12._id_81CA = var_11._id_010D.angles[1];
    var_12._id_6C13 = var_0._id_695A;
    maps\mp\bots\_bots_strategy::_id_1A85( "build_turret", var_11._id_010D.origin, 10, var_12 );
}

_id_1B15()
{
    self notify( "bot_use_turret_think" );
    self endon( "bot_use_turret_think" );

    for (;;)
    {
        common_scripts\utility::_id_A71A( _func_0A5( 2, 10 ), "built_turret" );

        if ( common_scripts\utility::_id_562E( self._id_66E4 ) )
            continue;

        var_0 = _id_412E();

        if ( !isdefined( self._id_9EF3 ) )
        {
            if ( !isdefined( var_0 ) || !isdefined( var_0._id_1B39 ) )
                continue;

            if ( !isdefined( var_0._id_1B39._id_08E5 ) || var_0._id_1B39._id_08E5.size == 0 )
                continue;

            if ( maps\mp\bots\_bots_strategy::_id_1A14() )
                continue;

            if ( maps\mp\bots\_bots_util::_id_1A1C() || maps\mp\bots\_bots_util::_id_1A36() )
                continue;

            var_1 = [];

            foreach ( var_3 in var_0._id_1B39._id_08E5 )
            {
                if ( !var_3 _meth_8562() )
                    continue;

                if ( isdefined( var_3.classname ) && var_3.classname == "misc_turret" && isdefined( var_3 _meth_80E2() ) )
                    continue;

                if ( _id_9F2F( var_3 ) )
                    continue;

                if ( _id_1A25() && common_scripts\utility::_id_562E( var_3._id_2C7F ) )
                    continue;

                if ( _id_1A2C() && common_scripts\utility::_id_562E( var_3._id_119B ) )
                    continue;

                if ( var_3.type == "emplaced" && !self _meth_8362( var_3._id_010D ) )
                    continue;

                var_1[var_1.size] = var_3;
            }

            if ( var_1.size == 0 )
                continue;

            var_5 = common_scripts\utility::_id_40B0( self.origin, var_1 );
            var_6 = var_5[0];
            var_7 = 512;

            if ( isdefined( var_6._id_8260 ) && var_6._id_8260 == "tower_turret" )
                var_7 = 2048;

            if ( isdefined( level.botgetmaxturretdistscalar ) )
                var_7 = var_7 * [[ level.botgetmaxturretdistscalar ]]( var_6 );

            var_8 = _func_0E1( self.origin, var_6.origin );

            if ( var_8 < 0 || var_8 > var_7 )
                continue;

            var_9 = 25;
            var_10 = 20000;

            if ( level._id_015D == "mp_raid_d_day" && var_0._id_695A == "capture_bunkers" && _id_1A2C() )
                var_10 = 60000;

            if ( _id_6922( var_0, var_10 ) )
                var_9 = var_9 + 25;

            if ( isdefined( level.botgetincreasedturretchance ) )
                var_9 = var_9 + [[ level.botgetincreasedturretchance ]]( var_6 );

            if ( maps\mp\bots\_bots_util::_id_193A() && var_6.type == "emplaced" )
            {
                var_11 = anglestoforward( self getplayerangles() );
                var_12 = anglestoforward( var_6.angles );

                if ( vectordot( var_11, var_12 ) > 0.5 )
                {
                    if ( var_8 < 64 )
                        var_9 = var_9 + 50;
                    else if ( var_8 < 128 )
                        var_9 = var_9 + 35;
                    else if ( var_8 < 256 )
                        var_9 = var_9 + 25;
                }
            }
            else if ( var_6.type == "trigger_on_vehicle" )
            {
                if ( self _meth_8367() )
                {
                    if ( distancesquared( self _meth_835C(), var_6.origin ) < 65536 )
                        var_9 = var_9 + 25;
                }
            }

            if ( randomint( 100 ) >= var_9 )
                continue;

            var_13 = var_6;
        }
        else
            var_13 = self._id_9EF3;

        childthread _id_6357( var_13 );
        var_14 = "";

        if ( var_13.type == "trigger_on_vehicle" )
        {
            var_15 = var_13._id_9EDD._id_A2C8;
            childthread _id_7A97( var_15 );

            for (;;)
            {
                var_14 = maps\mp\bots\_bots_util::_id_1B21( undefined, "turret_invalid", "touching_turret", "new_objective" );

                if ( var_14 != "script_goal_changed" )
                    break;
            }
        }
        else
        {
            var_16 = undefined;

            if ( var_13.type == "stationary_trigger" )
            {
                var_17 = _func_1F3( var_13, 1 );
                var_16 = common_scripts\utility::random( var_17 );
            }
            else
                var_16 = var_13._id_010D;

            self _meth_8357( var_16, "tactical", var_16.angles[1] );
            var_18 = self _meth_84D1( 1 );

            if ( isdefined( var_18 ) && var_18 == var_13 )
                var_14 = "touching_turret";
            else
                var_14 = maps\mp\bots\_bots_util::_id_1B21( undefined, "turret_invalid", "touching_turret", "new_objective" );
        }

        self notify( "done_seeking_turret" );

        if ( var_14 == "goal" || var_14 == "touching_turret" )
        {
            if ( _func_1EF( self ) )
            {
                common_scripts\utility::_id_0615();
                var_13 enableplayeruse( self );
                waitframe();
            }

            waitframe();
            self _meth_8380( "use", 0.5 );
            wait 0.5;

            if ( !self _meth_8347() )
            {
                self _meth_8380( "use", 0.5 );
                wait 0.5;
            }

            if ( self _meth_8347() )
            {
                var_19 = _func_0A5( 12, 24 );
                var_20 = undefined;

                if ( isdefined( var_0 ) )
                {
                    var_20 = var_0;

                    if ( isdefined( self._id_94CD ) )
                        var_20 = self._id_94CD;
                }

                if ( isdefined( var_20 ) )
                {
                    if ( _id_5575( var_20._id_0165 ) && var_13.type == "trigger_on_vehicle" )
                    {
                        if ( var_20._id_A2C8._id_9EDD == var_13._id_9EDD )
                        {
                            var_19 = 99999;
                            childthread bot_vehicle_turret_watch_for_contested( var_13 );
                        }
                    }

                    if ( var_20._id_0165 == "useHoldBuildObjective" && isdefined( var_20._id_1B39 ) )
                    {
                        var_21 = "attackers";

                        if ( _id_1A2C() )
                            var_21 = "defenders";

                        var_22 = _id_4206( var_20, var_21 );

                        if ( var_21 == "defenders" )
                            var_22 = common_scripts\utility::_id_0F6F( var_22, common_scripts\utility::random( var_20._id_1B39._id_1D2B ) );

                        childthread maps\mp\bots\_bots_util::_id_1B2A( var_22 );
                        childthread _id_1AAC();
                    }
                    else if ( var_13.type == "emplaced" )
                    {
                        var_23 = var_13 _meth_85A4();
                        var_24 = var_13 _meth_85A3();
                        var_25 = var_13 _meth_84BC();
                        var_26 = var_13 _meth_84BB();
                        var_27 = _func_201( self.origin );
                        var_22 = [];

                        for ( var_28 = 0; var_28 < var_27.size; var_28++ )
                        {
                            var_16 = var_27[var_28];
                            var_29 = var_16.origin - var_13.origin;
                            var_30 = vectortoangles( var_29 );
                            var_31 = _func_0DD( var_30[0] - var_13.angles[0] );

                            if ( var_31 > 0 && var_31 > var_25 )
                                continue;

                            if ( var_31 < 0 && -1 * var_31 > var_26 )
                                continue;

                            var_32 = _func_0DD( var_30[1] - var_13.angles[1] );

                            if ( var_32 > 0 && var_32 > var_24 )
                                continue;

                            if ( var_32 < 0 && -1 * var_32 > var_23 )
                                continue;

                            var_22[var_22.size] = var_16;
                        }

                        childthread maps\mp\bots\_bots_util::_id_1B2A( var_22 );
                        childthread _id_1AAC();
                    }
                }

                childthread bot_force_exit_turret_on_damage( var_13 );

                if ( is_capture_objective( var_20._id_0165 ) )
                    childthread bot_force_exit_turret_enemy_in_capture_zone( var_13 );

                if ( _id_5575( var_20._id_0165 ) )
                    childthread bot_force_exit_turret_for_hedgehog( var_13 );

                childthread bot_force_exit_turret_on_destroyed( var_13 );
                var_14 = common_scripts\utility::_id_A71A( var_19, "new_objective", "force_turret_exit" );

                while ( maps\mp\bots\_bots_util::_id_1A1C() && ( !isdefined( var_14 ) || var_14 != "force_turret_exit" ) )
                    waitframe();

                if ( self _meth_8347() )
                    self _meth_8380( "use", 1.0 );

                self notify( "exited_turret" );
            }

            self _meth_8358();

            if ( _func_1EF( self ) )
            {
                common_scripts\utility::_id_0601();

                if ( isdefined( var_13 ) )
                    var_13 disableplayeruse( self );
            }
        }
        else if ( var_14 != "script_goal_changed" )
            self _meth_8358();

        self._id_9EF3 = undefined;
    }
}

bot_vehicle_turret_watch_for_contested( var_0 )
{
    self endon( "exited_turret" );
    var_0 endon( "death" );
    var_1 = var_0._id_9EDD._id_A2C8;

    if ( !isdefined( var_1 ) || !isdefined( var_1._id_0112 ) )
        return;

    for (;;)
    {
        if ( var_1._id_0112._id_5024 == "contested" )
        {
            if ( !isdefined( self._id_0088 ) || !self _meth_8371( self._id_0088 ) )
            {
                var_2 = vectornormalize( anglestoforward( self.angles ) * ( 1, 1, 0 ) );
                var_3 = [];

                foreach ( var_5 in var_1._id_1B49 )
                {
                    var_6 = vectornormalize( ( var_5.origin - self.origin ) * ( 1, 1, 0 ) );
                    var_7 = vectordot( var_2, var_6 );

                    if ( var_7 <= 0 )
                        var_3[var_3.size] = var_5;
                }

                if ( var_3.size > 0 )
                    self _meth_836F( common_scripts\utility::random( var_3 ).origin + ( 0, 0, 55 ), 2, "script_search" );

                wait 2;
            }
        }

        waitframe();
    }
}

bot_force_exit_turret_on_damage( var_0 )
{
    self endon( "exited_turret" );
    var_0 endon( "death" );

    if ( var_0.type == "trigger_on_vehicle" || var_0.type == "stationary_trigger" )
        return;

    var_1 = anglestoforward( var_0.angles );

    for (;;)
    {
        self waittill( "damage", var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11 );

        if ( isdefined( var_6 ) && _func_17B( var_6 ) )
            continue;

        var_4 = vectornormalize( var_4 );

        if ( vectordot( var_1, var_4 ) >= 0.0 )
            break;
    }

    self notify( "force_turret_exit" );
}

bot_force_exit_turret_enemy_in_capture_zone( var_0 )
{
    self endon( "exited_turret" );
    var_0 endon( "death" );

    if ( var_0.type == "trigger_on_vehicle" || var_0.type == "stationary_trigger" )
        return;

    var_1 = anglestoforward( var_0.angles );
    var_2 = 1000;

    for (;;)
    {
        var_3 = undefined;

        foreach ( var_5 in level._id_79AE._id_08DB )
        {
            if ( is_capture_objective( var_5._id_0165 ) && self istouching( var_5._id_1FBA._id_9D65 ) )
                var_3 = var_5._id_1FBA;
        }

        var_7 = 0;

        if ( isdefined( var_3 ) )
        {
            foreach ( var_9 in var_3._id_9AC3[self.team] )
            {
                if ( isdefined( var_9.player ) && !var_9.player _meth_8347() )
                    var_7 = 1;
            }

            if ( !var_7 )
            {
                if ( _id_1FAE( var_3._id_9D65 ) )
                {
                    wait( _func_0A5( 0.5, 2.0 ) );
                    break;
                }
            }
        }

        wait 0.2;
    }

    self notify( "force_turret_exit" );
}

bot_force_exit_turret_for_hedgehog( var_0 )
{
    self endon( "exited_turret" );
    var_0 endon( "death" );

    if ( var_0.type != "trigger_on_vehicle" )
        return;

    var_1 = var_0._id_9EDD._id_A2C8;

    if ( !isdefined( var_1 ) )
        return;

    var_1 endon( "death" );
    var_2 = 3000;
    var_3 = undefined;

    for (;;)
    {
        waitframe();

        if ( _id_96F0( var_1._id_0112 ) )
        {
            var_4 = var_1._id_0112._id_17DA._id_4C28;

            if ( defensive_structure_is_usable( var_4 ) )
            {
                if ( var_1._id_0112 _id_04FF::_id_3844( game["attackers"] ) <= 1 )
                {
                    if ( !maps\mp\bots\_bots_util::_id_1A1C() )
                        break;

                    if ( !isdefined( var_3 ) )
                        var_3 = gettime();
                    else if ( gettime() - var_3 > var_2 )
                        break;

                    continue;
                }
            }
        }

        var_3 = undefined;
    }

    self notify( "force_turret_exit" );
}

bot_force_exit_turret_on_destroyed( var_0 )
{
    self endon( "exited_turret" );
    var_0 endon( "death" );
    var_0 waittill( "turret_destroyed" );
    self notify( "force_turret_exit" );
}

_id_9F2F( var_0 )
{
    return var_0.type == "emplaced" && common_scripts\utility::_id_562E( var_0._id_1B3A ) || var_0.classname == "trigger_use_touch" && common_scripts\utility::_id_562E( var_0._id_9EDD._id_1B3A );
}

_id_7A97( var_0 )
{
    self endon( "done_seeking_turret" );
    var_1 = common_scripts\utility::_id_40B0( self.origin, var_0._id_1B49 );
    var_2 = int( _func_0AF( 6, var_1.size ) );
    var_3 = _func_0A4( 0, var_2 - 1 );

    for (;;)
    {
        self _meth_8356( var_1[var_3].origin, 0, "tactical" );
        wait 0.5;
    }
}

_id_6357( var_0 )
{
    self endon( "done_seeking_turret" );

    for (;;)
    {
        if ( !isdefined( var_0 ) )
            return;

        if ( !var_0 _meth_8562() )
        {
            self notify( "turret_invalid" );
            break;
        }

        var_1 = self _meth_84D1( 1 );

        if ( isdefined( var_1 ) && var_1 == var_0 )
        {
            self notify( "touching_turret" );
            break;
        }

        waitframe();
    }
}

_id_9F2E( var_0 )
{
    if ( isdefined( var_0._id_1D4F ) && common_scripts\utility::_id_562E( var_0._id_1D4F._id_54F5 ) )
        return 1;

    return 0;
}

_id_1D2C( var_0 )
{
    var_1 = var_0._id_68FB;

    if ( _func_1EF( self ) )
    {
        common_scripts\utility::_id_0615();
        var_1._id_1F89 enableplayeruse( self );
        waitframe();
    }

    while ( _func_0AE( _func_0DD( var_0._id_480A - self getplayerangles()[1] ) ) > 10 )
        waitframe();

    _id_7CC5();
    self _meth_8354( "prone" );
    wait 0.5;
    _id_A720();

    if ( !isdefined( var_1._id_1D4F ) || _id_9F2E( var_1 ) )
    {
        self _meth_8354( "none" );
        self._id_1B2F = undefined;
        return;
    }

    childthread maps\mp\bots\_bots_gametype_common::_id_67FA();
    var_2 = var_1._id_1D4F._id_A23F / 1000.0 + 1.0;
    self _meth_8380( "use", var_2 );
    var_3 = maps\mp\bots\_bots_util::_id_1B16( var_2, "use_interrupted" );

    if ( _func_1EF( self ) )
    {
        common_scripts\utility::_id_0601();

        if ( isdefined( var_1._id_1F89 ) )
            var_1._id_1F89 disableplayeruse( self );
    }

    self _meth_8354( "none" );
    self._id_1B2F = undefined;

    if ( var_1 _meth_8562() )
    {
        self._id_9EF3 = var_1;
        self notify( "built_turret" );
    }
}

_id_1D2D( var_0 )
{
    var_1 = var_0._id_68FB;

    if ( !isdefined( var_1 ) )
        return 1;

    if ( !isdefined( var_1._id_1D4F ) )
        return 1;

    if ( _id_9F2E( var_1 ) )
        return 1;

    if ( maps\mp\bots\_bots_util::_id_1A1C() )
        return 1;

    var_2 = _id_412E();

    if ( !isdefined( var_2 ) || var_2._id_695A != var_0._id_6C13 )
        return 1;

    return 0;
}

turret_valid_for_objective( var_0, var_1 )
{
    if ( !isdefined( var_0._id_8251 ) )
        return 0;

    var_2 = strtok( var_0._id_8251, "|" );
    var_3 = 1;

    foreach ( var_5 in var_2 )
    {
        if ( !common_scripts\utility::_id_0F79( level._id_696E, var_5 ) )
            var_3 = 0;
    }

    if ( !var_3 )
        return 0;

    if ( !common_scripts\utility::_id_0F79( var_2, var_1._id_695A ) )
        return 0;

    return 1;
}

turret_find_turret_node( var_0 )
{
    if ( var_0.classname != "trigger_use_touch" && !isdefined( var_0._id_010D ) )
    {
        var_1 = _func_0B9( var_0.origin, 60, 0 );

        foreach ( var_3 in var_1 )
        {
            if ( var_3.type == "Turret" )
            {
                var_0._id_010D = var_3;
                var_3._id_9EDD = var_0;
                break;
            }
        }

        if ( !isdefined( var_0._id_010D ) || var_0._id_010D.type != "Turret" || var_0._id_010D _meth_8389() )
            return 0;
    }

    return 1;
}

_id_3B83( var_0 )
{
    var_0._id_1B39._id_08E5 = [];
    var_1 = level._id_79C2._id_9F96;

    foreach ( var_3 in var_1 )
    {
        if ( !isdefined( var_3 ) )
            continue;

        if ( !turret_find_turret_node( var_3 ) )
            continue;

        if ( !turret_valid_for_objective( var_3, var_0 ) )
            continue;

        if ( isdefined( var_3._id_817E ) )
        {
            if ( !common_scripts\utility::_id_0F79( level._id_696E, var_3._id_817E ) )
                continue;
        }

        var_3._id_2C7F = 0;
        var_3._id_119B = 0;

        if ( var_3.classname == "trigger_use_touch" )
        {
            if ( var_3._id_6DB2 == game["defenders"] )
                var_3._id_2C7F = 1;
            else if ( var_3._id_6DB2 == game["attackers"] )
                var_3._id_119B = 1;

            if ( isdefined( var_3._id_9EDD._id_A2C8 ) )
                var_3.type = "trigger_on_vehicle";
            else
                var_3.type = "stationary_trigger";

            var_3._id_9EDD._id_1B3A = undefined;
        }
        else
        {
            var_4 = _func_366( var_3._id_010D );

            if ( common_scripts\utility::_id_562E( level._id_A27E["defenders"][var_4] ) )
                var_3._id_2C7F = 1;
            else if ( common_scripts\utility::_id_562E( level._id_A27E["attackers"][var_4] ) )
            {
                if ( isdefined( var_3._id_8260 ) && var_3._id_8260 == "bot_defender_team_only" )
                    continue;

                var_3._id_119B = 1;
            }
            else
                continue;

            var_3.type = "emplaced";
            var_3._id_1B3A = undefined;
        }

        var_0._id_1B39._id_08E5[var_0._id_1B39._id_08E5.size] = var_3;
    }
}

bot_can_use_defensive_structures()
{
    if ( common_scripts\utility::_id_562E( self._id_66E4 ) )
        return 0;

    if ( maps\mp\bots\_bots_strategy::_id_1A14( "use_defensive_structure" ) || self _meth_835F() == "tactical" )
        return 0;

    if ( maps\mp\bots\_bots_util::_id_1A1C() || maps\mp\bots\_bots_util::_id_1A36() )
        return 0;

    return 1;
}

defensive_structure_is_usable( var_0 )
{
    if ( defensive_structure_is_in_use( var_0 ) )
        return 0;

    if ( bomb_is_planted_on_defensive_structure( var_0 ) )
        return 0;

    if ( defensive_structure_is_disabled( var_0 ) )
        return 0;

    return 1;
}

bot_defensive_structure_think( var_0 )
{
    if ( !isdefined( self.next_defensive_structure_check_time ) )
        self.next_defensive_structure_check_time = gettime() + _func_0A4( 2000, 5000 );

    if ( gettime() < self.next_defensive_structure_check_time )
        return;

    self.next_defensive_structure_check_time = gettime() + _func_0A4( 2000, 5000 );

    if ( !isdefined( var_0._id_1B39.activedefensivestructures ) || var_0._id_1B39.activedefensivestructures.size == 0 )
        return 0;

    if ( !bot_can_use_defensive_structures() )
        return;

    var_1 = [];

    for ( var_2 = 0; var_2 < var_0._id_1B39.activedefensivestructures.size; var_2++ )
    {
        var_3 = var_0._id_1B39.activedefensivestructures[var_2];

        if ( !defensive_structure_is_usable( var_3 ) )
            continue;

        if ( !bot_team_should_use_defensive_structure( var_3 ) )
            continue;

        var_1[var_1.size] = var_3;
    }

    if ( var_1.size == 0 )
        return;

    var_4 = common_scripts\utility::_id_40B0( self.origin, var_1 );
    var_5 = 512;
    var_6 = distance( self.origin, var_4[0].origin );

    if ( var_6 > var_5 )
        return;

    var_7 = 40;

    if ( _id_6922( var_0, 20000 ) )
        var_7 = var_7 + 20;

    if ( randomint( 100 ) >= var_7 )
        return;

    var_8 = var_4[0];
    bot_use_defensive_structure( var_8, var_0 );
}

bot_use_defensive_structure( var_0, var_1 )
{
    if ( !isdefined( var_0._id_671A ) )
        get_defensive_structure_nodes( var_0 );

    var_2 = [];

    foreach ( var_4 in var_0._id_671A )
    {
        if ( !var_4 _meth_8389() )
            var_2[var_2.size] = var_4;
    }

    var_6 = common_scripts\utility::random( var_2 );
    var_7 = spawnstruct();
    var_7._id_68FB = var_0;
    var_7._id_087F = ::build_defensive_structure;
    var_7._id_8B3E = ::build_defensive_structure_should_abort;
    var_8 = var_1._id_695A;

    if ( common_scripts\utility::_id_562E( var_1._id_651B ) )
        var_8 = var_1._id_6E78;

    var_7._id_6C13 = var_8;
    maps\mp\bots\_bots_strategy::_id_1A85( "use_defensive_structure", var_6.origin, 10, var_7 );
}

defensive_structure_is_in_use( var_0 )
{
    return common_scripts\utility::_id_562E( var_0._id_9D65._id_A240._id_54F5 );
}

bomb_is_planted_on_defensive_structure( var_0 )
{
    return common_scripts\utility::_id_562E( var_0._id_18C6 );
}

defensive_structure_is_disabled( var_0 )
{
    return common_scripts\utility::_id_562E( var_0._id_9D65._id_9D9F );
}

bot_team_should_use_defensive_structure( var_0 )
{
    if ( var_0._id_172D == self.team )
    {
        if ( !var_0._id_2599 )
            return 1;
    }
    else if ( var_0._id_2599 )
        return 1;

    return 0;
}

build_defensive_structure( var_0 )
{
    var_1 = var_0._id_68FB;
    var_2 = 0;

    if ( self _meth_837D( "strategyLevel" ) == 1 )
        var_2 = 40;
    else if ( self _meth_837D( "strategyLevel" ) >= 2 )
        var_2 = 80;

    _id_7CC5();
    var_3 = 0;

    if ( randomint( 100 ) < var_2 )
    {
        var_3 = 1;
        self _meth_8354( "prone" );
        wait 0.5;
    }

    _id_A720();

    if ( defensive_structure_is_in_use( var_1 ) || bomb_is_planted_on_defensive_structure( var_1 ) || !bot_team_should_use_defensive_structure( var_1 ) )
    {
        if ( var_3 )
            self _meth_8354( "none" );

        self._id_1B2F = undefined;
        return;
    }

    if ( !isdefined( var_1._id_9D65 ) )
        return;

    var_4 = var_1._id_9D65._id_A240._id_A23F / 1000.0 + 1.0;
    self _meth_8380( "use", var_4 );
    var_5 = maps\mp\bots\_bots_util::_id_1B16( var_4 );

    if ( var_3 )
        self _meth_8354( "none" );

    self._id_1B2F = undefined;
}

build_defensive_structure_should_abort( var_0 )
{
    var_1 = var_0._id_68FB;

    if ( !isdefined( var_1 ) )
        return 1;

    if ( bomb_is_planted_on_defensive_structure( var_1 ) )
        return 1;

    if ( defensive_structure_is_disabled( var_1 ) )
        return 1;

    if ( !bot_team_should_use_defensive_structure( var_1 ) )
        return 1;

    if ( maps\mp\bots\_bots_util::_id_1A1C() )
        return 1;

    var_2 = _id_412E();

    if ( !isdefined( var_2 ) || var_2._id_695A != var_0._id_6C13 )
        return 1;

    return 0;
}

get_defensive_structure_nodes( var_0 )
{
    var_1 = 0;

    if ( common_scripts\utility::_id_562E( var_0._id_9D65._id_9D9F ) )
    {
        var_1 = 1;
        var_0._id_9D65 common_scripts\utility::_id_9DA3();
    }

    var_2 = _func_1F3( var_0._id_9D65, 1 );
    var_0._id_671A = [];

    foreach ( var_4 in var_2 )
    {
        var_5 = _func_366( var_4 );

        if ( !var_4 _meth_8389() && common_scripts\utility::_id_562E( level._id_A27E["defenders"][var_5] ) )
            var_0._id_671A[var_0._id_671A.size] = var_4;
    }

    if ( var_1 )
        var_0._id_9D65 common_scripts\utility::_id_9D9F();
}

find_defensive_structures_associated_with_objective( var_0 )
{
    var_0._id_1B39.activedefensivestructures = [];
    var_1 = [];

    if ( isdefined( level._id_79C2._id_4C32 ) )
        var_1 = common_scripts\utility::_id_0F73( var_1, level._id_79C2._id_4C32 );

    if ( isdefined( level._id_79C2._id_159A ) )
        var_1 = common_scripts\utility::_id_0F73( var_1, level._id_79C2._id_159A );

    foreach ( var_3 in var_1 )
    {
        if ( !isdefined( var_3._id_9D65 ) )
            continue;

        get_defensive_structure_nodes( var_3 );

        if ( var_3._id_671A.size == 0 )
            continue;

        var_4 = 1;

        foreach ( var_6 in var_3._id_671A )
        {
            var_7 = _func_366( var_6 );

            if ( !common_scripts\utility::_id_562E( level._id_A27E["both"][var_7] ) )
            {
                var_4 = 0;
                break;
            }
        }

        if ( !var_4 )
            continue;

        var_0._id_1B39.activedefensivestructures[var_0._id_1B39.activedefensivestructures.size] = var_3;
    }
}

_id_87A5( var_0 )
{
    level endon( "game_ended" );
    wait 0.5;

    for ( var_1 = _id_412E(); !isdefined( var_1 ); var_1 = _id_412E() )
        waitframe();

    if ( var_0 != var_1 )
        return;

    level notify( "calculate_buildables" );
    thread _id_3B86( var_0 );
    thread _id_3B83( var_0 );
    thread find_defensive_structures_associated_with_objective( var_0 );
}

bot_use_raid_trigger( var_0 )
{
    if ( !isdefined( self._id_671B ) || !common_scripts\utility::_id_0F79( var_0._id_671A, self._id_671B ) )
    {
        var_1 = common_scripts\utility::_id_40B0( self.origin, var_0._id_671A );
        var_2 = int( _func_0AF( var_1.size, 8 ) );
        var_3 = randomint( var_2 );
        self._id_671B = var_1[var_3];
    }

    var_4 = self._id_6903 == "careful";

    if ( var_4 )
    {
        var_5 = maps\mp\gametypes\_gamelogic::_id_46E5() / 1000.0;

        if ( var_5 > 0 && var_5 < 20 )
            var_4 = 0;
    }

    if ( var_4 )
    {
        if ( distancesquared( self.origin, self._id_671B.origin ) > 40000 )
        {
            if ( !maps\mp\bots\_bots_util::_id_1A28() || !common_scripts\utility::_id_5646( self._id_19A7, self._id_671B.origin ) )
                maps\mp\bots\_bots_strategy::_id_196A( self._id_671B.origin, 200 );
        }
        else
        {
            if ( maps\mp\bots\_bots_util::_id_1A2D() )
                maps\mp\bots\_bots_strategy::_id_19A3();

            if ( !self _meth_8367() || distancesquared( self _meth_835C(), self._id_671B.origin ) > 4 )
                self _meth_8356( self._id_671B.origin, 0, "objective" );
        }
    }
    else
    {
        if ( maps\mp\bots\_bots_util::_id_1A2D() )
            maps\mp\bots\_bots_strategy::_id_19A3();

        if ( !self _meth_8367() || distancesquared( self _meth_835C(), self._id_671B.origin ) > 4 )
            self _meth_8356( self._id_671B.origin, 0, "critical" );
    }

    if ( _func_211( self.origin, self._id_671B.origin ) < 256 )
    {
        _id_7CC5();
        var_6 = common_scripts\utility::random( [ "stand", "crouch", "prone" ] );
        self _meth_8354( var_6 );

        while ( self _meth_8178() != var_6 )
            waitframe();

        _id_A720();
        self _meth_8356( self.origin, 0, "critical" );

        while ( isdefined( var_0 ) && var_0 _meth_8562() )
        {
            self _meth_8380( "use", 0.6 );
            wait 0.5;
        }

        self _meth_8358();
        self _meth_8354( "none" );
    }
}

_id_7CC5()
{
    if ( _id_04D1::_id_2956() )
    {
        self switchtoweapon( "none" );
        self._id_1B2F = 1;
    }
}

_id_A720()
{
    while ( _id_04D1::_id_2956() )
        waitframe();
}

_id_7DCC()
{
    foreach ( var_1 in level.players )
    {
        if ( isbot( var_1 ) && isalive( var_1 ) )
        {
            if ( var_1 maps\mp\bots\_bots_util::_id_1A2D() )
                var_1 maps\mp\bots\_bots_strategy::_id_19A3();
        }
    }
}

_id_1977()
{
    self notify( "new_objective" );
    self _meth_8358();
    self _meth_8354( "none" );
    maps\mp\bots\_bots_strategy::_id_19A3();
    self._id_291F = undefined;
    self _meth_837B( undefined );
    self _meth_8353( "no_enemy_search", 0 );
    self _meth_8353( "can_approach_bad_place_goals", 0 );
    self _meth_8353( "dont_path_to_enemy", 0 );
    self _meth_8353( "force_sprint", 0 );
    self._id_3026 = undefined;
    self._id_1F1E = undefined;
    self._id_9EF3 = undefined;
    self._id_66E4 = undefined;
    self._id_2C6E = undefined;
    self._id_6903 = undefined;
    self._id_671B = undefined;
    self.objectivetarget = undefined;
    self._id_66B5 = undefined;
    self._id_1F4A = undefined;
    self._id_5B63 = undefined;
    self._id_94CD = undefined;
    self._id_76D1 = undefined;
    self._id_1B2F = undefined;
    self._id_A877 = undefined;
    self.objectivecounter = undefined;

    if ( self _meth_8347() )
        self _meth_8380( "use", 0.5 );
}

_id_196D( var_0 )
{
    if ( _id_1A2C() )
    {
        var_1 = gettime() - _id_4259( var_0 );

        if ( var_1 < 20000 )
        {
            self._id_A877 = 1;
            self _meth_837B( "beeline" );
            self _meth_8353( "force_sprint", 1 );
        }
        else if ( var_1 > 30000 && common_scripts\utility::_id_562E( self._id_A877 ) )
        {
            self _meth_837B( undefined );
            self _meth_8353( "force_sprint", 0 );
            self._id_A877 = undefined;
        }
    }
}

_id_1AEF()
{
    if ( isdefined( level._id_79C2._id_694A ) && self._id_5BE2 < level._id_79C2._id_694A )
        return 1;

    return 0;
}

_id_6922( var_0, var_1 )
{
    var_2 = gettime() - _id_4259( var_0 );

    if ( var_2 < var_1 )
        return 1;

    return 0;
}

_id_4259( var_0 )
{
    if ( var_0._id_695A == "bridge_2" )
        var_0 = common_scripts\utility::_id_46B5( "bridge_1", "targetname" );

    if ( isdefined( var_0._id_A4BF ) && isdefined( var_0._id_A4BF[self.team] ) )
        return var_0._id_A4BF[self.team];

    return var_0._id_6974;
}

_id_1B09( var_0, var_1, var_2 )
{
    if ( self _meth_837D( "allowGrenades" ) == 0 )
        return;

    if ( self _meth_8126() || self _meth_8689() )
        return;

    var_3 = gettime();

    if ( var_3 - self._id_5B29 <= 500 )
        return;

    if ( var_3 == level._id_5B19 )
        return;

    if ( self istouching( var_0 ) )
        return;

    if ( randomint( 100 ) > 50 )
        return;

    var_4 = _id_19EF( var_2 );

    if ( !isdefined( var_4 ) )
        return;

    var_5 = self _meth_838A();

    if ( !isdefined( var_5 ) )
        return;

    if ( maps\mp\bots\_bots_util::_id_1A1C() )
        return;

    level._id_5B19 = var_3;
    self._id_5B29 = var_3;
    var_6 = common_scripts\utility::array_randomize( var_1 );
    var_7 = 0;

    foreach ( var_9 in var_6 )
    {
        if ( _func_1F4( var_5, var_9, 1 ) && distancesquared( self.origin, var_9.origin ) > 122500 )
        {
            if ( _func_07F( self geteye(), var_9.origin + ( 0, 0, 60 ), 0, self ) )
            {
                if ( var_2 == "captureObjective" )
                    var_10 = var_9.origin;
                else
                {
                    var_11 = self _meth_837D( "strategyLevel" );
                    var_10 = var_9.origin + ( 3 - var_11 ) * ( _func_0A5( -33, 33 ), _func_0A5( -33, 33 ), 0 );
                }

                self _meth_8369( var_10, var_4, 1 );

                while ( self _meth_8126() || self _meth_8689() )
                    waitframe();

                self._id_5B29 = 0;
                break;
            }

            var_7++;

            if ( var_7 >= 4 )
                break;
        }
    }
}

_id_19EF( var_0 )
{
    var_1[0] = [ "lethal", self _meth_834A() ];
    var_1[1] = [ "tactical", self getoffhandsecondaryclass() ];
    var_1 = common_scripts\utility::array_randomize( var_1 );

    foreach ( var_3 in var_1 )
    {
        var_4 = var_3[0];
        var_5 = var_3[1];

        if ( isdefined( var_5 ) && var_5 != "none" )
        {
            if ( _id_1964( var_5, var_0 ) )
            {
                var_6 = self getweaponammostock( var_5 );

                if ( var_6 > 0 )
                    return var_4;
            }
        }
    }
}

_id_1A26()
{
    var_0 = _id_412E();

    if ( isdefined( var_0 ) && var_0._id_0165 == "bombObjective" )
    {
        if ( _id_193E() )
            return !_id_1A25();
    }

    return _id_1A25();
}

_id_1A2F()
{
    return !_id_1A26();
}

_id_193E()
{
    var_0 = _id_412E();

    if ( isdefined( var_0 ) && common_scripts\utility::_id_562E( var_0._id_18F9 ) )
        return 1;

    return 0;
}

_id_1964( var_0, var_1 )
{
    if ( _id_1A2F() )
    {
        if ( _id_560D( var_0 ) )
            return 0;
    }
    else if ( var_1 == "useHoldBuildObjective" || var_1 == "bombObjective" || _id_5575( var_1 ) )
    {
        if ( !_id_560D( var_0 ) )
            return 0;
    }

    return 1;
}

_id_560D( var_0 )
{
    if ( var_0 == "smoke_grenade_mp" || var_0 == "smoke_grenade_axis_mp" || var_0 == "smoke_grenade_expeditionary_mp" || var_0 == "smoke_grenade_axis_expeditionary_mp" )
        return 1;

    return 0;
}

_id_1A25()
{
    return self.team == game["attackers"];
}

_id_1A2C()
{
    return self.team == game["defenders"];
}

_id_1AA4( var_0, var_1 )
{
    self._id_291F = var_0;
    var_2["nearest_node_to_center"] = _func_0BA( var_0.origin );

    if ( !isdefined( var_2["nearest_node_to_center"] ) )
    {
        var_3 = common_scripts\utility::_id_40B0( var_0.origin, _func_0B8( var_0.origin, 256, 0 ) );

        if ( var_3.size > 0 )
            var_2["nearest_node_to_center"] = var_3[0];
    }

    maps\mp\bots\_bots_strategy::_id_1AA6( var_0.origin, var_1, var_2 );
}

_id_1AA5( var_0, var_1, var_2, var_3, var_4 )
{
    self._id_291F = var_0;
    maps\mp\bots\_bots_strategy::_id_1AA7( var_1, var_3, var_2, var_4 );
}

_id_1A35( var_0 )
{
    if ( !maps\mp\bots\_bots_util::_id_1A33() )
        return 0;

    return self._id_291F == var_0;
}

_id_1AAC()
{
    self notify( "bot_raid_bot_entrance_update" );
    self endon( "bot_raid_bot_entrance_update" );
    self notify( "bot_monitor_watch_entrances" );
    self endon( "bot_monitor_watch_entrances" );
    self endon( "bot_watch_nodes_stop" );

    while ( !isdefined( self._id_A8C9 ) )
        waitframe();

    var_0 = self _meth_838A();

    for ( var_1 = 0; var_1 < self._id_A8C9.size; var_1++ )
    {
        if ( !_func_1F4( var_0, self._id_A8C9[var_1], 1 ) )
        {
            maps\mp\bots\_bots_util::_id_A8C8( self._id_A8C9[var_1] );
            self._id_A8C9[var_1] = self._id_A8C9[self._id_A8C9.size - 1];
            self._id_A8C9[self._id_A8C9.size - 1] = undefined;
            var_1--;
        }
    }

    var_2 = "toward_enemy_spawns";
    var_3 = _id_412E();

    if ( isdefined( var_3 ) && var_3._id_0165 == "useHoldBuildObjective" )
    {
        if ( _id_1A2C() )
            var_2 = "prioritize_objective_center";
        else
            var_2 = "";
    }

    if ( var_2 == "prioritize_objective_center" )
    {
        var_4 = maps\mp\_utility::getaverageorigin( var_3._id_1B39._id_1D2B );
        var_5 = vectornormalize( var_4 - self.origin );

        foreach ( var_7 in self._id_A8C9 )
        {
            var_8 = vectornormalize( var_7.origin - self.origin );
            var_9 = vectordot( var_5, var_8 );

            if ( var_9 < 0 )
            {
                var_7._id_A8C7[self._id_37CD] = 0;
                continue;
            }

            if ( common_scripts\utility::_id_0F79( var_3._id_1B39._id_1D2B, var_7 ) )
            {
                var_7._id_A8C7[self._id_37CD] = 1.0;
                continue;
            }

            var_7._id_A8C7[self._id_37CD] = 0.2;
        }
    }
    else if ( var_2 == "toward_enemy_spawns" )
    {
        var_11 = self.team;
        var_12 = maps\mp\_utility::getotherteam( var_11 );
        var_13[var_11] = _id_0502::_id_3B80( _id_0502::_id_447F( var_11 ) ).origin;
        self._id_6EC1[var_11] = _func_203( self.origin, var_13[var_11], 999999 );
        var_13[var_12] = _id_0502::_id_3B80( _id_0502::_id_447F( var_12 ) ).origin;
        self._id_6EC1[var_12] = _func_203( self.origin, var_13[var_12], 999999 );

        if ( self._id_6EC1[var_11] < 0 || self._id_6EC1[var_12] < 0 )
            return;

        foreach ( var_7 in self._id_A8C9 )
        {
            if ( !isdefined( var_7._id_3025 ) )
                var_7._id_3025 = [];

            if ( !isdefined( var_7._id_3025[var_11] ) )
                var_7._id_3025[var_11] = _func_203( var_7.origin, var_13[var_11], 999999 );

            if ( !isdefined( var_7._id_3025[var_12] ) )
                var_7._id_3025[var_12] = _func_203( var_7.origin, var_13[var_12], 999999 );

            var_7._id_A8C7[self._id_37CD] = var_7._id_A8C6[self._id_37CD];

            if ( var_7._id_3025[var_11] >= 0 && var_7._id_3025[var_12] >= 0 )
            {
                var_15 = var_7._id_3025[var_11] < self._id_6EC1[var_11];
                var_16 = var_7._id_3025[var_12] < self._id_6EC1[var_12];

                if ( var_15 && !var_16 )
                    var_7._id_A8C7[self._id_37CD] = var_7._id_A8C7[self._id_37CD] * 0.01;
            }
        }
    }
}

_id_1E46()
{
    level endon( "game_ended" );
    wait 1.0;

    while ( !isdefined( _id_412E() ) )
        waitframe();

    if ( !isdefined( level._id_696E ) )
        return;

    level._id_19E8 = 1;

    for (;;)
    {
        var_0 = gettime();
        var_1 = level._id_1920;
        _id_1E45();

        if ( _id_191F( var_1, level._id_1920 ) )
        {
            var_2 = _id_412E();

            if ( isdefined( var_2 ) )
            {
                if ( isdefined( var_2._id_1B39 ) && isdefined( var_2._id_1B39._id_A268 ) )
                {
                    level._id_664A["attackers"] = 1;
                    level._id_664A["defenders"] = 1;
                    _id_7DCC();
                }

                if ( _id_5575( var_2._id_0165 ) )
                {
                    waittillframeend;

                    if ( var_2.currentcheckpoint > 0 && isdefined( var_2._id_1B39 ) )
                    {
                        if ( isdefined( var_2._id_1B39._id_08E7 ) || isdefined( var_2._id_1B39._id_08E5 ) || isdefined( var_2._id_1B39.activedefensivestructures ) )
                            thread _id_87A5( var_2 );
                    }
                }
            }
        }

        level common_scripts\utility::_id_A70A( "raid_spawns_changed", "raid_boundaries_changed" );
        waittillframeend;
    }
}

_id_191F( var_0, var_1 )
{
    if ( !isdefined( var_0 ) && isdefined( var_1 ) )
        return 1;

    var_2 = [ "attackers", "defenders" ];

    foreach ( var_4 in var_2 )
    {
        if ( !common_scripts\utility::_id_0F78( var_0[var_4], var_1[var_4] ) )
            return 1;
    }

    return 0;
}

_id_1E45()
{
    level._id_A27E["both"] = [];
    _id_1E4A( "attackers" );
    _id_1E4A( "defenders" );
    var_0 = _func_0B7();

    foreach ( var_2 in var_0 )
    {
        var_3 = _func_366( var_2 );

        if ( isdefined( level._id_A27E["attackers"][var_3] ) && isdefined( level._id_A27E["defenders"][var_3] ) )
            level._id_A27E["both"][var_3] = 1;

        var_4 = 1;

        if ( var_2.type == "Begin" && ( var_2._id_001E == "bot_plant_bomb" || var_2._id_001E == "bot_use_object" ) )
            var_4 = 0;

        if ( var_4 )
        {
            _func_39D( var_2, game["attackers"], 0 );
            _func_39D( var_2, game["defenders"], 0 );
        }

        var_2._id_3025 = undefined;
    }

    foreach ( var_7 in [ "attackers", "defenders" ] )
    {
        foreach ( var_3, var_9 in level._id_1920[var_7] )
        {
            var_2 = _func_39A( var_3 );
            _func_39D( var_2, game[var_7], 1 );
        }
    }
}

_id_1E4A( var_0 )
{
    level._id_1920[var_0] = [];
    level._id_A27E[var_0] = [];
    var_1 = _id_0502::_id_447F( game[var_0] );
    var_2 = _func_0B9( var_1[0].origin, 256, 0 );
    var_3 = var_2[0];
    level._id_54F9[var_0] = [];
    var_4 = [];

    foreach ( var_6 in level._id_1B69 )
    {
        if ( var_6._id_931A == "active" )
        {
            var_7 = _func_1F3( var_6._id_9D65, 1 );

            if ( var_6.team == maps\mp\_utility::getotherteam( game[var_0] ) )
            {
                foreach ( var_9 in var_7 )
                    level._id_54F9[var_0][_func_366( var_9 )] = 1;
            }
        }
        else if ( var_6._id_931A == "incoming" )
        {
            var_7 = _func_1F3( var_6._id_9D65, 1 );

            if ( var_6.team == maps\mp\_utility::getotherteam( game[var_0] ) )
            {
                foreach ( var_9 in var_7 )
                    var_4[_func_366( var_9 )] = 1;
            }
        }
    }

    level._id_A27E[var_0][_func_366( var_3 )] = 1;
    var_14 = [ var_3 ];

    while ( var_14.size > 0 )
    {
        var_15 = var_14[var_14.size - 1];
        var_14[var_14.size - 1] = undefined;
        var_16 = _func_204( var_15 );

        foreach ( var_18 in var_16 )
        {
            var_19 = _func_366( var_18 );
            var_20 = isdefined( level._id_A27E[var_0][var_19] );

            if ( !var_20 )
            {
                var_21 = isdefined( level._id_54F9[var_0][var_19] );

                if ( !var_21 )
                {
                    var_22 = isdefined( var_4[var_19] );

                    if ( !var_22 )
                    {
                        level._id_A27E[var_0][var_19] = 1;
                        var_14[var_14.size] = var_18;
                    }
                }
                else
                    level._id_1920[var_0][var_19] = 1;
            }
        }
    }
}

_id_412E()
{
    var_0 = undefined;

    foreach ( var_2 in level._id_79AE._id_08DB )
    {
        if ( isdefined( var_2._id_94CE ) )
            var_0 = var_2;
    }

    if ( !isdefined( var_0 ) )
    {
        foreach ( var_2 in level._id_79AE._id_08DB )
        {
            if ( !common_scripts\utility::_id_562E( var_2._id_651B ) )
                var_0 = var_2;
        }
    }

    return var_0;
}
