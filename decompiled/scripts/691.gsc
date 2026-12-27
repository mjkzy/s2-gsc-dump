// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    precachestring( &"AAR_VALIDATE_SAVE_GAME" );
    precachestring( &"AAR_VALIDATE_SAVE_GAME_FORCE_UNLOCK" );
    var_0 = [];
    var_0 = _id_2819( "THE_BEST_OF_THE_BEST" );
    var_0 _id_09C5( "transport_ship", 0, undefined, 1, undefined, 2 );
    var_0 _id_09C5( "normandy", 0, "LEVEL_1", 0, undefined, 2 );
    var_0 _id_09C5( "cobra", 0, "LEVEL_2", 0, undefined, 2 );
    var_0 _id_09C5( "marigny", 0, "LEVEL_3", 0, undefined, 2 );
    var_0 _id_09C5( "train", 0, "LEVEL_4", 0, undefined, 2 );
    var_0 _id_09C5( "paris", 0, "LEVEL_5", 0, undefined, 2 );
    var_0 _id_09C5( "aachen", 1, undefined, 1, undefined, 0 );
    var_0 _id_09C5( "aachen_b", 0, "LEVEL_6", 0, undefined, 2 );
    var_0 _id_09C5( "hurtgen", 0, "LEVEL_7", 0, undefined, 2 );
    var_0 _id_09C5( "hill", 0, "LEVEL_8", 0, undefined, 2 );
    var_0 _id_09C5( "bulge", 0, "LEVEL_9", 0, undefined, 2 );
    var_0 _id_09C5( "taken", 0, "LEVEL_10", 0, undefined, 2 );
    var_0 _id_09C5( "taken_tent", 0, undefined, 1, undefined, 0 );
    var_0 _id_09C5( "remagen", 0, undefined, 1, undefined, 0 );
    var_0 _id_09C5( "labor_camp", 0, "LEVEL_11", 0, undefined, 0 );

    if ( isdefined( level._id_36D9 ) )
    {
        [[ level._id_36D9 ]]();
        level._id_36D9 = undefined;
    }

    level._id_6258 = var_0;
    setdvarifuninitialized( "UI_PlayAARVO", 0 );
}

_id_2B44()
{
    wait 10;

    while ( getdvarint( "test_next_mission" ) < 1 && getdvarint( "debug_complete_level" ) < 1 )
        wait 3;

    _id_0682();

    if ( getdvarint( "debug_complete_level" ) )
        setdvar( "debug_complete_level", 0 );
}

_id_0682()
{
    if ( _id_0321::_id_5567() || isdefined( level._id_47CB ) && level._id_47CB )
    {
        _id_02C6::_id_39B8( 1, "black" );
        _func_0C8( "1541", "0" );

        if ( isdefined( level._id_66C8 ) )
            _func_053( "", 0, level._id_66C8 );
        else
            _func_053( "", 0 );

        {

        }
    }
    else
    {
        level notify( "nextmission" );

        if ( level.player getcurrentweapon() == "medkit_sp" || level.player getcurrentweapon() == "medkit_quick_sp" )
            level.player notify( "nextmission_interrupt" );

        level._id_66C7 = 1;
        level.player _meth_80E6();
        var_0 = undefined;
        _func_0C8( "1541", "1" );
        setdvar( "ui_showPopup", "0" );
        setdvar( "ui_popupString", "" );
        _func_054( level._id_015D );
        game["previous_map"] = level._id_015D;
        var_0 = level._id_6258 _id_4554( level._id_015D );

        if ( level._id_015D == "sp_intro" && !getdvarint( "1593" ) )
        {
            for ( var_1 = var_0 + 1; var_1 < level._id_6258._id_5CC3.size - 1; var_1++ )
            {
                if ( level._id_6258._id_5CC3[var_1].name == "sp_intro" )
                {
                    var_0 = var_1;
                    break;
                }
            }
        }

        setdvar( "1593", "0" );
        _id_02BA::_id_1379( "aa_main_" + level._id_015D );

        if ( !isdefined( var_0 ) )
        {
            _func_055( level._id_015D );
            return;
        }

        _id_368D( level._id_6258 _id_44D4( var_0 ) );

        if ( level._id_015D != "remagen" )
        {
            var_2 = !level._id_6258 _id_8C90( var_0 );
            _id_0321::_id_5CB1( 0, var_2 );
        }

        level._id_6258 _id_86BA( var_0 );
        var_3 = level.player _meth_820D( "gameskill" );
        _id_02E7::_id_7BA7( level._id_2F09[int( var_3 )], 0 );
        _id_02FB::_id_5CAF( level._id_015D );
        var_4 = _id_A16B();
        _id_02DC::_id_8059();
        _func_02B();
        _id_2145();

        if ( level._id_015D == "labor_camp" )
        {
            _func_055( "", 0 );
            return;
        }

        var_5 = var_0 + 1;

        if ( _id_0321::_id_0F44() )
        {
            if ( !getdvarint( "arcademode_full" ) )
            {
                _func_0C8( "1541", "0" );
                _func_055( level._id_015D );
                return;
            }
        }

        if ( level._id_6258 _id_8C90( var_0 ) )
        {
            if ( isdefined( level._id_6258 _id_44D4( var_0 ) ) )
            {
                _func_053( level._id_6258 _id_4555( var_5 ), level._id_6258 _id_452E( var_0 ), level._id_6258 _id_44D4( var_0 ) );
                return;
            }

            _func_053( level._id_6258 _id_4555( var_5 ), level._id_6258 _id_452E( var_0 ) );
            return;
            return;
        }

        var_6 = 1;
        level.player _meth_820F( "progression_endoflevelsave", var_6 );
        validate_save_game();
        _func_055( level._id_6258 _id_4555( var_5 ), level._id_6258 _id_452E( var_0 ) );
    }
}

validate_save_game()
{
    wait 0.1;
    var_0 = 0;

    for (;;)
    {
        if ( _func_3B3( level._id_015D ) )
            break;
        else
        {
            waitframe();
            var_1 = _id_0321::_id_5CB1( 1, 1 );
            var_0++;
            var_2 = 0.0;

            while ( !var_1 )
            {
                wait 0.1;
                var_1 = _id_0321::_id_5CB1( 1, 1 );
                var_2 = var_2 + 0.1;

                if ( var_2 > 5.0 )
                    break;
            }

            if ( var_0 > 3 )
                break;
            else
            {

            }

            wait 0.1;
        }

        waitframe();
    }
}

_id_0644( var_0, var_1 )
{
    if ( isdefined( var_0 ) && var_0 )
    {
        if ( !isdefined( var_1 ) )
            var_1 = 2;

        _id_368D( var_1 );
    }

    _func_053( "", 0 );
    return;
}

_id_A16B()
{
    var_0 = int( _id_46EA() * 100 );

    if ( getdvarint( "3224" ) == 0 )
        level.player _meth_820F( "percentCompleteSP", var_0 );

    return var_0;
}

_id_46EA()
{
    var_0 = max( _id_46A1(), _id_46A5() );
    var_1 = 0.5;
    var_2 = _id_46A2();
    var_3 = 0.25;
    var_4 = _id_46A6();
    var_5 = 0.1;
    var_6 = _id_46A3();
    var_7 = 0.15;
    var_8 = 0.0;
    var_8 = var_8 + var_1 * var_0;
    var_8 = var_8 + var_3 * var_2;
    var_8 = var_8 + var_5 * var_4;
    var_8 = var_8 + var_7 * var_6;
    return var_8;
}

_id_46A4( var_0 )
{
    var_1 = level.player _meth_820E( "missionHighestDifficulty" );
    var_2 = 0;
    var_3 = [];
    var_4 = 0;

    for ( var_5 = 0; var_5 < level._id_6258._id_5CC3.size; var_5++ )
    {
        if ( int( var_1[var_5] ) >= var_0 )
            var_2++;
    }

    var_6 = var_2 / ( level._id_6258._id_5CC3.size - 2 ) * 100;
    return var_6;
}

_id_46A1()
{
    var_0 = 1;
    return _id_46A4( var_0 );
}

_id_46A5()
{
    var_0 = 2;
    return _id_46A4( var_0 );
}

_id_46A2()
{
    var_0 = 3;
    return _id_46A4( var_0 );
}

_id_46A6()
{
    var_0 = 4;
    return _id_46A4( var_0 );
}

_id_46A3()
{
    var_0 = level.player _meth_820E( "mementosTotal" ) / level._id_6105._id_9AB4 * 100;
    return var_0;
}

_id_4553( var_0 )
{
    return int( level.player _meth_820E( "missionHighestDifficulty" )[var_0] );
}

_id_468B( var_0 )
{
    return int( level.player _meth_820E( "missionSOHighestDifficulty" )[var_0] );
}

_id_86BA( var_0 )
{
    var_1 = level.player _meth_820E( "missionHighestDifficulty" );
    var_2 = "";

    for ( var_3 = 0; var_3 < var_1.size; var_3++ )
    {
        if ( var_3 != var_0 )
        {
            var_2 = var_2 + var_1[var_3];
            continue;
        }

        if ( level._id_3FD4 + 1 > int( var_1[var_0] ) )
        {
            var_2 = var_2 + ( level._id_3FD4 + 1 );
            continue;
        }

        var_2 = var_2 + var_1[var_3];
    }

    var_4 = "";
    var_5 = 0;
    var_6 = 0;

    for ( var_7 = 0; var_7 < var_2.size; var_7++ )
    {
        if ( var_5 || int( var_2[var_7] ) == 0 && !level._id_6258 _id_8C90( var_7 ) )
        {
            var_4 = var_4 + "0";
            var_5 = 1;
            continue;
        }

        var_4 = var_4 + var_2[var_7];
        var_6++;
    }

    _id_06D2( var_6 );
    _id_06D5( var_4 );
}

_id_06D2( var_0 )
{
    if ( getdvar( "3224" ) == "1" )
        return;

    level.player _meth_820F( "highestMission", var_0 );
}

_id_06D5( var_0 )
{
    if ( getdvar( "3224" ) == "1" )
        return;

    level.player _meth_820F( "missionHighestDifficulty", var_0 );
}

_id_4556( var_0 )
{
    var_1 = level.player _meth_820E( "missionHighestDifficulty" );
    return int( var_1[var_0] );
}

_id_458E( var_0 )
{
    if ( var_0 < 9 )
        return "mis_0" + ( var_0 + 1 );
    else
        return "mis_" + ( var_0 + 1 );
}

_id_456C()
{
    var_0 = level.player _meth_820E( "missionHighestDifficulty" );
    var_1 = 4;

    for ( var_2 = 0; var_2 < self._id_5CC3.size; var_2++ )
    {
        if ( int( var_0[var_2] ) < var_1 )
            var_1 = int( var_0[var_2] );
    }

    return var_1;
}

_id_2819( var_0 )
{
    var_1 = spawnstruct();
    var_1._id_5CC3 = [];
    var_1._id_76A6 = [];
    var_1._id_4B18 = var_0;
    return var_1;
}

_id_09C5( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    var_7 = self._id_5CC3.size;
    self._id_5CC3[var_7] = spawnstruct();
    self._id_5CC3[var_7].name = var_0;
    self._id_5CC3[var_7]._id_59E0 = var_1;
    self._id_5CC3[var_7]._id_086D = var_2;
    self._id_5CC3[var_7]._id_8C90 = var_3;
    self._id_5CC3[var_7]._id_A41A = var_4;

    if ( isdefined( var_5 ) )
        self._id_5CC3[var_7]._id_39BE = var_5;
}

_id_09E5( var_0 )
{
    var_1 = self._id_76A6.size;
    self._id_76A6[var_1] = var_0;
}

_id_4554( var_0 )
{
    foreach ( var_3, var_2 in self._id_5CC3 )
    {
        if ( var_2.name == var_0 )
            return var_3;
    }

    return undefined;
}

_id_4555( var_0 )
{
    return self._id_5CC3[var_0].name;
}

_id_452E( var_0 )
{
    return self._id_5CC3[var_0]._id_59E0;
}

_id_43F9( var_0 )
{
    return self._id_5CC3[var_0]._id_086D;
}

_id_4557( var_0 )
{
    return self._id_5CC3[var_0]._id_A41A;
}

_id_44D4( var_0 )
{
    if ( !isdefined( self._id_5CC3[var_0]._id_39BE ) )
        return undefined;

    return self._id_5CC3[var_0]._id_39BE;
}

_id_4B74( var_0 )
{
    if ( isdefined( self._id_5CC3[var_0]._id_A41A ) )
        return 1;
    else
        return 0;
}

_id_4B4E( var_0 )
{
    if ( isdefined( self._id_5CC3[var_0]._id_086D ) )
        return 1;
    else
        return 0;
}

_id_2184( var_0 )
{
    for ( var_1 = 0; var_1 < self._id_5CC3.size; var_1++ )
    {
        if ( var_1 == var_0 )
            continue;

        if ( !_id_4B74( var_1 ) )
            continue;

        if ( self._id_5CC3[var_1]._id_A41A == self._id_5CC3[var_0]._id_A41A )
        {
            if ( _id_4553( var_1 ) < 4 )
                return 0;
        }
    }

    return 1;
}

_id_2145()
{
    var_0 = 0;
    var_1 = 0;

    if ( _id_46A6() >= 100 )
    {
        _id_0321::_id_476F( "VETERAN" );
        var_0 = 1;
        level.player _meth_820F( "specialUnlocks", 0, "1" );
    }

    if ( _id_46A2() >= 100 || var_0 )
        var_1 = 1;

    if ( _id_46A1() >= 100 || _id_46A5() >= 100 || var_1 )
    {

    }
}

_id_8C90( var_0 )
{
    if ( !isdefined( self._id_5CC3[var_0]._id_8C90 ) )
        return 0;

    return self._id_5CC3[var_0]._id_8C90;
}

_id_4504()
{
    return self._id_4B18;
}

_id_4B79()
{
    if ( isdefined( self._id_4B18 ) )
        return 1;
    else
        return 0;
}

_id_45A6()
{
    for ( var_0 = 0; var_0 < self._id_5CC3.size; var_0++ )
    {
        if ( !_id_4556( var_0 ) )
            return var_0;
    }

    return 0;
}

_id_3DE3()
{
    var_0 = level.player _meth_820E( "missionHighestDifficulty" );
    var_1 = "";

    for ( var_2 = 0; var_2 < var_0.size; var_2++ )
    {
        if ( var_2 < 20 )
        {
            var_1 = var_1 + 2;
            continue;
        }

        var_1 = var_1 + 0;
    }

    level.player _meth_820F( "missionHighestDifficulty", var_1 );
    level.player _meth_820F( "highestMission", 20 );
}

_id_23D7()
{
    level.player _meth_820F( "missionHighestDifficulty", "00000000000000000000000000000000000000000000000000" );
    level.player _meth_820F( "highestMission", 1 );
}

_id_2840()
{
    _func_053( "airplane", 0 );
}

_id_368D( var_0 )
{
    if ( !isdefined( var_0 ) || var_0 == 0 )
        return;

    _id_0363::_id_8D74( "finish_mission_fade", var_0 );
    var_1 = _id_02C6::_id_2787( "black", 0, level.player );
    var_1.sort = 100;
    var_1 fadeovertime( var_0 );
    var_1.alpha = 1;
    wait( var_0 );
}
