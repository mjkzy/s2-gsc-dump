// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_5D9C( var_0, var_1, var_2, var_3 )
{
    for ( var_4 = 0; var_4 < var_3 * 20; var_4++ )
        waitframe();
}

_id_9482( var_0, var_1 )
{
    var_2 = var_0._id_9479;
    var_3 = var_1._id_9479;
    self._id_0F6D[var_3] = var_0;
    self._id_0F6D[var_2] = var_1;
    self._id_0F6D[var_2]._id_9479 = var_2;
    self._id_0F6D[var_3]._id_9479 = var_3;
}

_id_A6FE( var_0, var_1 )
{
    waittillframeend;
    var_2 = [];

    if ( level._id_A672 == 1 )
    {
        var_2[0] = _func_0A5( var_0, var_1 );
        level._id_A671 = var_2;
        level._id_08CA = undefined;
        return;
    }

    var_2[0] = var_0;
    var_2[var_2.size] = var_1;

    for ( var_3 = 1; var_3 < level._id_A672 - 1; var_3++ )
        var_2 = _id_A6FF( var_2 );

    level._id_A671 = common_scripts\utility::array_randomize( var_2 );
    level._id_08CA = undefined;
}

_id_A6FF( var_0 )
{
    var_1 = -1;
    var_2 = 0;

    for ( var_3 = 0; var_3 < var_0.size - 1; var_3++ )
    {
        var_4 = var_0[var_3 + 1] - var_0[var_3];

        if ( var_4 <= var_2 )
            continue;

        var_2 = var_4;
        var_1 = var_3;
    }

    var_5 = [];

    for ( var_6 = 0; var_6 < var_0.size; var_6++ )
    {
        if ( var_1 == var_6 - 1 )
            var_5[var_5.size] = _func_0A5( var_0[var_1], var_0[var_1 + 1] );

        var_5[var_5.size] = var_0[var_6];
    }

    return var_5;
}

_id_A750( var_0 )
{
    while ( level._id_2AB3[self._id_814D] > 0 )
        level waittill( "spawner_expired" + self._id_814D );

    if ( var_0 )
        self waittill( "trigger" );

    var_1 = common_scripts\utility::_id_4395();
    common_scripts\utility::flag_set( var_1 );
}

_id_A681()
{
    self endon( "death" );
    self endon( "removed from battleChatter" );

    while ( self._id_57DE )
        waitframe();
}

_id_A662( var_0 )
{
    self endon( "death" );
    var_0 endon( "trigger" );
    self waittill( "trigger" );
    var_0 notify( "trigger" );
}

_id_A660( var_0, var_1 )
{
    var_2 = getentarray( var_0, var_1 );
    var_3 = spawnstruct();
    common_scripts\utility::_id_0FB2( var_2, ::_id_A662, var_3 );
    var_3 waittill( "trigger" );
}

_id_37B0( var_0 )
{
    self endon( "done" );
    var_0 waittill( "trigger" );
    self notify( "done" );
}

_id_A0A2()
{
    self notify( "debug_color_update" );
    self endon( "debug_color_update" );
    var_0 = self._id_A01E;
    self waittill( "death" );
    level._id_2AC7[var_0] = undefined;
    level notify( "updated_color_friendlies" );
}

_id_A0A1( var_0 )
{
    thread _id_A0A2();

    if ( isdefined( self._id_81AD ) )
        level._id_2AC7[var_0] = self._id_81AD;
    else
        level._id_2AC7[var_0] = undefined;

    level notify( "updated_color_friendlies" );
}

_id_78C0( var_0 )
{
    var_1 = gettime();

    for (;;)
    {
        if ( !isdefined( self._id_06A3 ) )
            break;

        self waittill( "finished_radio" );

        if ( gettime() > var_1 + 7500 )
            return;
    }

    self._id_06A3 = 1;
    _id_0321::_id_A643( level._id_5B32, 0.5 );
    level.player _id_0321::_id_71AB( level._id_80D1[var_0] );
    self._id_06A3 = undefined;
    level._id_5B32 = gettime();
    self notify( "finished_radio" );
}

_id_A734( var_0, var_1, var_2 )
{
    var_0 endon( "done" );
    [[ var_1 ]]( var_2 );
    var_0 notify( "done" );
}

_id_4DC3( var_0, var_1 )
{
    if ( !isdefined( var_1 ) )
    {
        wait( var_0 );
        return;
    }

    var_2 = var_0 * 20;

    for ( var_3 = 0; var_3 < var_2; var_3++ )
    {
        if ( [[ var_1 ]]() )
            break;

        waitframe();
    }
}

_id_4DB5( var_0 )
{
    var_1 = gettime();
    wait( var_0 );

    while ( common_scripts\utility::_id_562E( level._id_4D9E ) )
        waitframe();

    if ( isdefined( level._id_4D9F ) && level._id_4D9F >= var_1 )
        thread _id_4DB5( var_0 - ( level._id_4D9F - var_1 ) / 1000 );
    else
    {
        self._id_99ED = 1;
        self notify( "hint_timeout" );
    }
}

_id_4DAA( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    return var_0 + _id_064E( var_1, var_2, var_3, var_4, var_5, var_6 );
}

_id_064E( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_6 = _func_087();

    if ( level.player common_scripts\utility::_id_55E0() )
    {
        if ( isdefined( level._id_0148 ) && level._id_0148 )
        {
            if ( issubstr( var_6, "southpaw" ) || var_5 && issubstr( var_6, "legacy" ) )
                return var_4;
            else
                return var_3;
        }
        else if ( issubstr( var_6, "southpaw" ) || var_5 && issubstr( var_6, "legacy" ) )
            return var_2;
        else
            return var_1;
    }
    else
        return var_0;
}

_id_0650( var_0, var_1 )
{
    var_2 = var_1 + var_0;
    var_3 = level._id_9D88[var_2];
    _id_02C4::_id_4DB9( var_3 );
}

_id_064F( var_0, var_1 )
{
    var_2 = var_1 + var_0;
    var_3 = level._id_9D87[var_2];
    level._id_4D81 = var_3;
}

_id_4DAB( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    level notify( "hint_change_config" );
    level endon( "hint_change_config" );
    var_7 = _id_064E( var_1, var_2, var_3, var_4, var_5, var_6 );
    _id_0650( var_7, var_0 );
    _id_064F( var_7, var_0 );

    while ( common_scripts\utility::_id_562E( level._id_4DA8 ) )
    {
        var_8 = _id_064E( var_1, var_2, var_3, var_4, var_5, var_6 );

        if ( var_8 != var_7 )
        {
            var_7 = var_8;
            _id_0650( var_7, var_0 );
            _id_064F( var_7, var_0 );
        }

        waitframe();
    }
}

_id_4DC2( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 )
{
    var_9 = gettime();

    if ( !isdefined( var_7 ) )
        var_7 = 0;

    if ( !isalive( self ) )
        return;

    if ( isdefined( self._id_28FD ) )
    {
        if ( self._id_28FD == var_0 )
            return;
    }

    common_scripts\utility::_id_37A1( "global_hint_in_use" );

    if ( isdefined( self._id_28FD ) )
    {
        if ( self._id_28FD == var_0 )
            return;
    }

    common_scripts\utility::_id_379A( "global_hint_in_use" );
    self._id_28FD = var_0;
    level._id_4D81 = var_2;
    thread _id_2DB0();
    level endon( "friendlyfire_mission_fail" );
    _id_02C4::_id_4D7D( var_0, var_1 );
    var_10 = 0;

    if ( isdefined( var_5 ) )
        var_10 = 3;
    else if ( isdefined( var_4 ) )
        var_10 = 2;
    else if ( isdefined( var_3 ) )
        var_10 = 1;

    var_11 = spawnstruct();
    var_11._id_99ED = 0;

    if ( isdefined( var_6 ) )
        var_11 thread _id_4DB5( var_6 );

    if ( isdefined( level._id_4D81 ) )
    {
        for (;;)
        {
            if ( common_scripts\utility::_id_562E( level._id_4D9E ) )
            {
                waitframe();
                continue;
            }

            if ( var_10 == 3 )
            {
                if ( [[ level._id_4D81 ]]( var_3, var_4, var_5 ) )
                    break;
            }
            else if ( var_10 == 2 )
            {
                if ( [[ level._id_4D81 ]]( var_3, var_4 ) )
                    break;
            }
            else if ( var_10 == 1 )
            {
                if ( [[ level._id_4D81 ]]( var_3 ) )
                    break;
            }
            else if ( [[ level._id_4D81 ]]() )
                break;

            if ( var_11._id_99ED )
                break;

            if ( var_10 == 3 )
            {
                if ( [[ level._id_4D81 ]]( var_3, var_4, var_5 ) )
                    break;
            }
            else if ( var_10 == 2 )
            {
                if ( [[ level._id_4D81 ]]( var_3, var_4 ) )
                    break;
            }
            else if ( var_10 == 1 )
            {
                if ( [[ level._id_4D81 ]]( var_3 ) )
                    break;
            }
            else if ( [[ level._id_4D81 ]]() )
                break;

            waitframe();
        }
    }
    else if ( isdefined( var_6 ) )
        var_11 waittill( "hint_timeout" );

    _id_0321::_id_A643( var_9, var_7 );
    self._id_28FD = undefined;
    _id_02C4::_id_4D8A( var_0 );
    common_scripts\utility::_id_3796( "global_hint_in_use" );
}

hintdisplaydeterminehintbybinding( var_0 )
{
    var_1 = getarraykeys( var_0 );

    foreach ( var_3 in var_1 )
    {
        var_4 = _func_0D2( var_3 );

        if ( var_4["count"] > 0 )
            return var_0[var_3];
    }

    return var_0[var_1[0]];
}

_id_4DBE( var_0 )
{
    level.player notify( "HintDisplayHandlerEnd" );
    level.player endon( "HintDisplayHandlerEnd" );
    level.player common_scripts\utility::_id_37A1( "global_hint_in_use" );
    level.player common_scripts\utility::_id_379C( "global_hint_in_use" );

    while ( level.player common_scripts\utility::_id_3794( "global_hint_in_use" ) )
    {
        if ( !level.player common_scripts\utility::_id_55E0() && ( isdefined( level._id_4D9B[var_0]["pc"] ) || isdefined( level._id_4D9B[var_0]["pcBindings"] ) ) )
        {
            if ( isdefined( level._id_4D9B[var_0]["pcBindings"] ) )
                var_1 = hintdisplaydeterminehintbybinding( level._id_4D9B[var_0]["pcBindings"] );
            else
                var_1 = level._id_4D9B[var_0]["pc"];

            if ( level._id_9D88[var_0] != var_1 )
            {
                _id_02C4::_id_4DB9( var_1 );
                level._id_9D88[var_0] = var_1;
            }
        }
        else
        {
            var_2 = _func_087();

            if ( issubstr( var_2, "southpaw" ) && isdefined( level._id_4D9B[var_0]["southpaw"] ) )
            {
                if ( level._id_9D88[var_0] != level._id_4D9B[var_0]["southpaw"] )
                {
                    _id_02C4::_id_4DB9( level._id_4D9B[var_0]["southpaw"] );
                    level._id_9D88[var_0] = level._id_4D9B[var_0]["southpaw"];
                }
            }
            else if ( level._id_9D88[var_0] != level._id_4D9B[var_0]["gamepad"] )
            {
                _id_02C4::_id_4DB9( level._id_4D9B[var_0]["gamepad"] );
                level._id_9D88[var_0] = level._id_4D9B[var_0]["gamepad"];
            }
        }

        waitframe();
    }
}

_id_4DBD( var_0 )
{
    if ( !level.player common_scripts\utility::_id_55E0() && isdefined( level._id_4D9B[var_0]["pc"] ) )
        level._id_9D88[var_0] = level._id_4D9B[var_0]["pc"];
    else
    {
        var_1 = _func_087();

        if ( issubstr( var_1, "southpaw" ) && isdefined( level._id_4D9B[var_0]["southpaw"] ) )
            level._id_9D88[var_0] = level._id_4D9B[var_0]["southpaw"];
        else
            level._id_9D88[var_0] = level._id_4D9B[var_0]["gamepad"];
    }

    if ( ( isdefined( level._id_4D9B[var_0]["pc"] ) || isdefined( level._id_4D9B[var_0]["southpaw"] ) ) && ![[ level._id_9D87[var_0] ]]() )
        thread _id_4DBE( var_0 );
    else
        level.player notify( "HintDisplayHandlerEnd" );
}

_id_2DB0()
{
    level endon( "hint_close" );
    level waittill( "friendlyfire_mission_fail" );
    self._id_28FD = undefined;
    common_scripts\utility::_id_3796( "global_hint_in_use" );
    thread _id_02C4::_id_4D8A();
}

_id_8C00( var_0 )
{
    var_0._id_99ED = 0;

    if ( !isalive( self ) )
        return;

    common_scripts\utility::_id_37A1( "global_hint_in_use" );
    common_scripts\utility::_id_379A( "global_hint_in_use" );

    if ( var_0._id_99ED )
        return;

    if ( isdefined( var_0._id_9A01 ) )
        var_0 thread _id_4DB5( var_0._id_9A01 );

    _id_02C4::_id_4D7D( var_0._id_945F, var_0._id_0BB4 );

    for (;;)
    {
        if ( var_0._id_99ED )
            break;

        waitframe();
    }

    _id_02C4::_id_4D8A();
    common_scripts\utility::_id_3796( "global_hint_in_use" );
}

_id_5C8F( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 )
{
    if ( isdefined( self._id_3C52 ) && self._id_3C52 == gettime() )
        wait 0.1;

    var_9 = self gettagorigin( var_1 );
    var_10 = self _meth_8181( var_1 );
    var_0 _id_0321::_id_5C8B( var_9, var_10, var_2, var_3, var_4, var_5, var_6, var_7, var_8 );

    if ( var_8 )
        return;

    var_0 _meth_8077( self, var_1, var_3, var_4, var_5, var_6, var_7, 0 );
}

_id_5C91( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 )
{
    if ( isdefined( self._id_3C52 ) && self._id_3C52 == gettime() )
        wait 0.1;

    var_9 = self gettagorigin( var_1 );
    var_10 = self _meth_8181( var_1 );
    var_0 _id_0321::_id_5C8C( var_9, var_10, var_2, var_3, var_4, var_5, var_6, var_7, 1 );

    if ( var_8 )
        return;

    var_0 _meth_8078( self, var_1, var_3, var_4, var_5, var_6, var_7, 0 );
}

_id_3F19( var_0 )
{
    self endon( "death" );
    var_0 common_scripts\utility::_id_A732( "function_done", "death" );
}

_id_3F1A( var_0 )
{
    _id_3F19( var_0 );

    if ( !isdefined( self ) )
        return 0;

    if ( !_func_0C3( self ) )
        return 1;

    if ( isalive( self ) )
        return 1;

    return 0;
}

_id_3F16( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    self endon( "death" );

    if ( !isdefined( var_0._id_3F12 ) )
        var_0._id_3F12 = [];

    var_0._id_3F12[var_0._id_3F12.size] = self;
    thread _id_3F17( var_0 );
    self._id_6E55 = var_2;
    _id_3F13( var_0 );

    if ( isdefined( var_0 ) && isdefined( var_0._id_3F12 ) )
    {
        self._id_3F15 = 1;
        self notify( "function_stack_func_begun" );
        var_8 = gettime();

        if ( isdefined( var_7 ) )
            var_0 [[ var_1 ]]( var_2, var_3, var_4, var_5, var_6, var_7 );
        else if ( isdefined( var_6 ) )
            var_0 [[ var_1 ]]( var_2, var_3, var_4, var_5, var_6 );
        else if ( isdefined( var_5 ) )
            var_0 [[ var_1 ]]( var_2, var_3, var_4, var_5 );
        else if ( isdefined( var_4 ) )
            var_0 [[ var_1 ]]( var_2, var_3, var_4 );
        else if ( isdefined( var_3 ) )
            var_0 [[ var_1 ]]( var_2, var_3 );
        else if ( isdefined( var_2 ) )
            var_0 [[ var_1 ]]( var_2 );
        else
            var_0 [[ var_1 ]]();

        if ( gettime() == var_8 )
            waittillframeend;

        if ( isdefined( var_0 ) && isdefined( var_0._id_3F12 ) )
        {
            var_0._id_3F12 = common_scripts\utility::_id_0F93( var_0._id_3F12, self );
            var_0 notify( "level_function_stack_ready" );
        }
    }

    if ( isdefined( self ) )
    {
        self._id_3F15 = 0;
        self notify( "function_done" );
    }
}

_id_3F17( var_0 )
{
    self endon( "function_done" );
    self waittill( "death" );

    if ( isdefined( var_0 ) )
    {
        var_0._id_3F12 = common_scripts\utility::_id_0F93( var_0._id_3F12, self );
        var_0 notify( "level_function_stack_ready" );
    }
}

_id_3F13( var_0 )
{
    var_0 endon( "death" );
    self endon( "death" );
    var_0 endon( "clear_function_stack" );

    while ( isdefined( var_0._id_3F12 ) && var_0._id_3F12[0] != self )
        var_0 waittill( "level_function_stack_ready" );
}

_id_A01C( var_0 )
{
    level endon( "player_flashed" );
    wait( var_0 );
    common_scripts\utility::_id_3C7B( "player_flashed" );
}

_id_A65C( var_0 )
{
    self endon( "death" );
    self endon( "sound_death" );
    var_0 waittill( "sounddone" );
    return 1;
}

_id_5283( var_0 )
{
    level._id_5F53 = var_0;

    if ( !isdefined( level._id_A562 ) )
        level._id_A562 = 0;

    return level._id_A562;
}

_id_0FBB( var_0, var_1, var_2 )
{
    _id_0FBC( var_0, var_1, var_2 );
    self._id_05A3 = 0;
    self notify( "_array_wait" );
}

_id_0FBC( var_0, var_1, var_2 )
{
    var_0 endon( var_1 );
    var_0 endon( "death" );

    if ( isdefined( var_2 ) )
        wait( var_2 );
    else
        var_0 waittill( var_1 );
}

_id_38D4( var_0 )
{
    if ( var_0._id_6E87.size == 0 )
        var_0._id_1E82 call [[ var_0._id_3F02 ]]();
    else if ( var_0._id_6E87.size == 1 )
        var_0._id_1E82 call [[ var_0._id_3F02 ]]( var_0._id_6E87[0] );
    else if ( var_0._id_6E87.size == 2 )
        var_0._id_1E82 call [[ var_0._id_3F02 ]]( var_0._id_6E87[0], var_0._id_6E87[1] );
    else if ( var_0._id_6E87.size == 3 )
        var_0._id_1E82 call [[ var_0._id_3F02 ]]( var_0._id_6E87[0], var_0._id_6E87[1], var_0._id_6E87[2] );

    if ( var_0._id_6E87.size == 4 )
        var_0._id_1E82 call [[ var_0._id_3F02 ]]( var_0._id_6E87[0], var_0._id_6E87[1], var_0._id_6E87[2], var_0._id_6E87[3] );

    if ( var_0._id_6E87.size == 5 )
        var_0._id_1E82 call [[ var_0._id_3F02 ]]( var_0._id_6E87[0], var_0._id_6E87[1], var_0._id_6E87[2], var_0._id_6E87[3], var_0._id_6E87[4] );
}

_id_38D5( var_0 )
{
    if ( var_0._id_6E87.size == 0 )
        call [[ var_0._id_3F02 ]]();
    else if ( var_0._id_6E87.size == 1 )
        call [[ var_0._id_3F02 ]]( var_0._id_6E87[0] );
    else if ( var_0._id_6E87.size == 2 )
        call [[ var_0._id_3F02 ]]( var_0._id_6E87[0], var_0._id_6E87[1] );
    else if ( var_0._id_6E87.size == 3 )
        call [[ var_0._id_3F02 ]]( var_0._id_6E87[0], var_0._id_6E87[1], var_0._id_6E87[2] );

    if ( var_0._id_6E87.size == 4 )
        call [[ var_0._id_3F02 ]]( var_0._id_6E87[0], var_0._id_6E87[1], var_0._id_6E87[2], var_0._id_6E87[3] );

    if ( var_0._id_6E87.size == 5 )
        call [[ var_0._id_3F02 ]]( var_0._id_6E87[0], var_0._id_6E87[1], var_0._id_6E87[2], var_0._id_6E87[3], var_0._id_6E87[4] );
}

_id_38D6( var_0, var_1 )
{
    if ( !isdefined( var_0._id_1E82 ) )
        return;

    for ( var_2 = 0; var_2 < var_1.size; var_2++ )
        var_1[var_2]._id_1E82 endon( var_1[var_2]._id_36B6 );

    if ( var_0._id_6E87.size == 0 )
        var_0._id_1E82 [[ var_0._id_3F02 ]]();
    else if ( var_0._id_6E87.size == 1 )
        var_0._id_1E82 [[ var_0._id_3F02 ]]( var_0._id_6E87[0] );
    else if ( var_0._id_6E87.size == 2 )
        var_0._id_1E82 [[ var_0._id_3F02 ]]( var_0._id_6E87[0], var_0._id_6E87[1] );
    else if ( var_0._id_6E87.size == 3 )
        var_0._id_1E82 [[ var_0._id_3F02 ]]( var_0._id_6E87[0], var_0._id_6E87[1], var_0._id_6E87[2] );

    if ( var_0._id_6E87.size == 4 )
        var_0._id_1E82 [[ var_0._id_3F02 ]]( var_0._id_6E87[0], var_0._id_6E87[1], var_0._id_6E87[2], var_0._id_6E87[3] );

    if ( var_0._id_6E87.size == 5 )
        var_0._id_1E82 [[ var_0._id_3F02 ]]( var_0._id_6E87[0], var_0._id_6E87[1], var_0._id_6E87[2], var_0._id_6E87[3], var_0._id_6E87[4] );
}

_id_A73F( var_0, var_1 )
{
    self endon( "all_funcs_ended" );
    self endon( "any_funcs_aborted" );
    _id_38D6( var_0, var_1 );
    self._id_005C--;
    self notify( "func_ended" );
}

_id_A705( var_0, var_1 )
{
    self endon( "all_funcs_ended" );
    self endon( "any_funcs_aborted" );
    _id_38D6( var_0, var_1 );
    self._id_0844--;
    self notify( "abort_func_ended" );
}

_id_3093( var_0 )
{
    self endon( "all_funcs_ended" );

    if ( !var_0.size )
        return;

    var_1 = 0;
    self._id_0844 = var_0.size;
    var_2 = [];
    common_scripts\utility::_id_0F8A( var_0, ::_id_A705, var_2 );

    for (;;)
    {
        if ( self._id_0844 <= var_1 )
            break;

        self waittill( "abort_func_ended" );
    }

    self notify( "any_funcs_aborted" );
}

_id_9C89( var_0 )
{
    if ( isdefined( self._id_3E3E ) )
    {
        var_1 = anglestoforward( var_0.angles );
        var_0.origin = var_0.origin + var_1 * self._id_3E3E;
    }

    if ( isdefined( self._id_7E83 ) )
    {
        var_2 = anglestoright( var_0.angles );
        var_0.origin = var_0.origin + var_2 * self._id_7E83;
    }

    if ( isdefined( self._id_A08C ) )
    {
        var_3 = anglestoup( var_0.angles );
        var_0.origin = var_0.origin + var_3 * self._id_A08C;
    }

    if ( isdefined( self._id_AAE8 ) )
        var_0 addyaw( self._id_AAE8 );

    if ( isdefined( self._id_6FF7 ) )
        var_0 addpitch( self._id_6FF7 );

    if ( isdefined( self._id_7ED3 ) )
        var_0 addroll( self._id_7ED3 );
}

_id_3527( var_0, var_1, var_2, var_3, var_4 )
{
    self notify( "start_dynamic_run_speed" );
    self endon( "death" );
    self endon( "stop_dynamic_run_speed" );
    self endon( "start_dynamic_run_speed" );

    if ( common_scripts\utility::_id_3798( "_stealth_custom_anim" ) )
        common_scripts\utility::_id_37A1( "_stealth_custom_anim" );

    if ( !common_scripts\utility::_id_3798( "dynamic_run_speed_stopped" ) )
    {
        common_scripts\utility::_id_3799( "dynamic_run_speed_stopped" );
        common_scripts\utility::_id_3799( "dynamic_run_speed_stopping" );
    }
    else
    {
        common_scripts\utility::_id_3796( "dynamic_run_speed_stopping" );
        common_scripts\utility::_id_3796( "dynamic_run_speed_stopped" );
    }

    self._id_7F73 = "";
    self._id_6A3E = self._id_64BA;
    thread _id_93C5();
    var_5 = var_0 * var_0;
    var_6 = var_1 * var_1;
    var_7 = var_2 * var_2;
    var_8 = var_3 * var_3;

    for (;;)
    {
        waitframe();
        var_9 = level.players[0];

        foreach ( var_11 in level.players )
        {
            if ( distancesquared( var_9.origin, self.origin ) > distancesquared( var_11.origin, self.origin ) )
                var_9 = var_11;
        }

        var_13 = anglestoforward( self.angles );
        var_14 = vectornormalize( var_9.origin - self.origin );
        var_15 = vectordot( var_13, var_14 );
        var_16 = distancesquared( self.origin, var_9.origin );
        var_17 = var_16;

        if ( isdefined( var_4 ) )
        {
            var_18 = common_scripts\utility::_id_4461( var_9.origin, var_4 );
            var_17 = distancesquared( var_18.origin, var_9.origin );
        }

        var_19 = 0;

        if ( isdefined( self._id_5B48 ) )
            var_19 = [[ level._id_34BB ]]( self._id_5B48, var_1 );
        else if ( isdefined( self._id_5B49 ) )
            var_19 = [[ level._id_34BB ]]( self._id_5B49, var_1 );

        if ( isdefined( self._id_2715 ) && self._id_2715 && !self._id_323F )
            self._id_64BA = 1;

        if ( var_16 < var_6 || var_15 > -0.25 || var_19 )
        {
            _id_3525( "sprint" );
            wait 0.5;
            continue;
        }
        else if ( var_16 < var_5 || var_15 > -0.25 )
        {
            _id_3525( "run" );
            wait 0.5;
            continue;
        }
        else if ( var_17 > var_7 )
        {
            if ( self._id_0794._id_64B0 != "stop" )
            {
                _id_3525( "stop" );
                wait 0.5;
            }

            continue;
        }
        else if ( var_16 > var_8 )
        {
            _id_3525( "jog" );
            wait 0.5;
            continue;
        }
    }
}

_id_93C5()
{
    self endon( "start_dynamic_run_speed" );
    self endon( "death" );
    _id_93C6();

    if ( !self._id_323F )
        self._id_64BA = self._id_6A3E;

    if ( isdefined( level._id_80C5["generic"]["DRS_run"] ) )
    {
        if ( _func_0C0( level._id_80C5["generic"]["DRS_run"] ) )
            _id_0321::_id_84B2( "DRS_run" );
        else
            _id_0321::_id_84B1( "DRS_run" );
    }
    else
        _id_0321::_id_23C9();

    self notify( "stop_loop" );
    common_scripts\utility::_id_3796( "dynamic_run_speed_stopping" );
    common_scripts\utility::_id_3796( "dynamic_run_speed_stopped" );
}

_id_93C6()
{
    self waittill( "stop_dynamic_run_speed" );
}

_id_3525( var_0 )
{
    if ( self._id_7F73 == var_0 )
        return;

    self._id_7F73 = var_0;

    switch ( var_0 )
    {
        case "sprint":
            if ( isdefined( self._id_2715 ) && self._id_2715 && !self._id_323F )
                self._id_64BA = 1;
            else if ( !self._id_323F )
                self._id_64BA = 1.15;

            if ( _func_0C0( level._id_80C5["generic"]["DRS_sprint"] ) )
                _id_0321::_id_84B2( "DRS_sprint" );
            else
                _id_0321::_id_84B1( "DRS_sprint" );

            self notify( "stop_loop" );
            _id_0321::_id_0E86();
            common_scripts\utility::_id_3796( "dynamic_run_speed_stopped" );
            break;
        case "run":
            if ( !self._id_323F )
                self._id_64BA = self._id_6A3E;

            if ( isdefined( level._id_80C5["generic"]["DRS_run"] ) )
            {
                if ( _func_0C0( level._id_80C5["generic"]["DRS_run"] ) )
                    _id_0321::_id_84B2( "DRS_run" );
                else
                    _id_0321::_id_84B1( "DRS_run" );
            }
            else
                _id_0321::_id_23C9();

            self notify( "stop_loop" );
            _id_0321::_id_0E86();
            common_scripts\utility::_id_3796( "dynamic_run_speed_stopped" );
            break;
        case "stop":
            thread _id_3528();
            break;
        case "jog":
            if ( !self._id_323F )
                self._id_64BA = self._id_6A3E;

            if ( isdefined( level._id_80C5["generic"]["DRS_combat_jog"] ) )
            {
                if ( _func_0C0( level._id_80C5["generic"]["DRS_combat_jog"] ) )
                    _id_0321::_id_84B2( "DRS_combat_jog" );
                else
                    _id_0321::_id_84B1( "DRS_combat_jog" );
            }
            else
                _id_0321::_id_23C9();

            self notify( "stop_loop" );
            _id_0321::_id_0E86();
            common_scripts\utility::_id_3796( "dynamic_run_speed_stopped" );
            break;
        case "crouch":
            break;
    }
}

_id_3528()
{
    self endon( "death" );

    if ( common_scripts\utility::_id_3794( "dynamic_run_speed_stopped" ) )
        return;

    if ( common_scripts\utility::_id_3794( "dynamic_run_speed_stopping" ) )
        return;

    self endon( "stop_dynamic_run_speed" );
    common_scripts\utility::_id_379A( "dynamic_run_speed_stopping" );
    common_scripts\utility::_id_379A( "dynamic_run_speed_stopped" );
    self endon( "dynamic_run_speed_stopped" );
    var_0 = "DRS_run_2_stop";
    _id_0293::_id_0E08( self, "gravity", var_0 );
    common_scripts\utility::_id_3796( "dynamic_run_speed_stopping" );

    while ( common_scripts\utility::_id_3794( "dynamic_run_speed_stopped" ) )
    {
        var_1 = "DRS_stop_idle";
        thread _id_0293::_id_0E0D( self, var_1 );

        if ( isdefined( level._id_80C5["generic"]["signal_go"] ) )
            _id_0321::_id_4B0C( "go" );

        wait( _func_0A5( 12, 20 ) );

        if ( common_scripts\utility::_id_3798( "_stealth_stance_handler" ) )
            common_scripts\utility::_id_37A1( "_stealth_stance_handler" );

        self notify( "stop_loop" );

        if ( !common_scripts\utility::_id_3794( "dynamic_run_speed_stopped" ) )
            return;

        if ( isdefined( level._id_3526 ) )
        {
            var_2 = common_scripts\utility::random( level._id_3526 );
            level thread _id_0321::_id_78BA( var_2 );
        }

        if ( isdefined( level._id_80C5["generic"]["signal_go"] ) )
            _id_0321::_id_4B0C( "go" );
    }
}

_id_3F89()
{
    return int( getdvar( "5502" ) );
}

_id_3F8A( var_0 )
{
    _func_0C8( "5502", int( var_0 ) );
}

_id_3F86()
{
    return level.player _meth_83F8();
}

_id_3F87( var_0 )
{
    level.player _meth_83F9( var_0 );
}

_id_64C9()
{
    return self._id_64CC;
}

_id_64CB( var_0 )
{
    self._id_64CC = var_0;
    self _meth_81E1( var_0 );
}

_id_64CA( var_0, var_1, var_2, var_3, var_4 )
{
    var_0 notify( "movespeed_ramp_over_time" );
    var_0 endon( "movespeed_ramp_over_time" );
    var_5 = var_1;
    var_6 = ( var_2 - var_1 ) * 0.05 / var_3;

    for ( var_7 = 0; var_7 < var_3; var_7 = var_7 + 0.05 )
    {
        var_5 = var_5 + var_6;

        if ( _func_0C1( var_0 ) )
            var_0 _id_0321::_id_8530( var_5, undefined, var_4 );
        else
            var_0 _meth_81E1( var_5 );

        waitframe();
    }

    if ( _func_0C1( var_0 ) )
        var_0 _id_0321::_id_8530( var_2, undefined, var_4 );
    else
        var_0 _meth_81E1( var_2 );
}

_id_13A2()
{
    if ( common_scripts\utility::_id_3C83( "autosave_tactical_player_nade" ) )
        return;

    common_scripts\utility::flag_init( "autosave_tactical_player_nade" );
    level._id_13A0 = 0;
    _func_00C( "autosave_player_nade", "+frag" );
    _func_00C( "autosave_player_nade", "-smoke" );
    _func_00C( "autosave_player_nade", "+smoke" );
    common_scripts\utility::_id_0FB2( level.players, ::_id_139E );
}

_id_139E()
{
    for (;;)
    {
        self waittill( "autosave_player_nade" );
        common_scripts\utility::flag_set( "autosave_tactical_player_nade" );
        self waittill( "grenade_fire", var_0 );
        thread _id_139F( var_0 );
    }
}

_id_139F( var_0 )
{
    level._id_13A0++;
    var_0 common_scripts\utility::waittill_notify_or_timeout( "death", 10 );
    level._id_13A0--;
    waittillframeend;

    if ( !level._id_13A0 )
        common_scripts\utility::_id_3C7B( "autosave_tactical_player_nade" );
}

_id_13A1()
{
    level notify( "autosave_tactical_proc" );
    level endon( "autosave_tactical_proc" );
    level thread _id_0321::_id_67F1( "kill_save", 5 );
    level endon( "kill_save" );
    level endon( "autosave_tactical_player_nade" );

    if ( common_scripts\utility::_id_3C77( "autosave_tactical_player_nade" ) )
    {
        common_scripts\utility::_id_3CAD( "autosave_tactical_player_nade", 4 );

        if ( common_scripts\utility::_id_3C77( "autosave_tactical_player_nade" ) )
            return;
    }

    var_0 = _func_0CB( "axis" );

    foreach ( var_2 in var_0 )
    {
        if ( isdefined( var_2._id_0088 ) && isplayer( var_2._id_0088 ) )
            return;
    }

    waittillframeend;
    _id_0321::_id_138D();
}

_id_65B9( var_0, var_1, var_2 )
{
    _id_0321::_id_65BB( var_1 );
    level endon( "stop_music" );
    wait( var_1 );
    thread _id_0321::_id_65B8( var_0, undefined, var_2 );
}

_id_65B5( var_0, var_1, var_2, var_3 )
{
    _id_0321::_id_65BB( var_2 );
    level endon( "stop_music" );
    wait( var_2 );
    thread _id_65B4( var_0, var_1, undefined, var_3 );
}

_id_65B4( var_0, var_1, var_2, var_3 )
{
    if ( isdefined( var_2 ) && var_2 > 0 )
    {
        thread _id_65B5( var_0, var_1, var_2, var_3 );
        return;
    }

    _id_0321::_id_65BB();
    level endon( "stop_music" );
    _id_0321::_id_65BE( var_0, var_3 );
    var_4 = _id_0321::_id_65BD( var_0 );

    if ( !isdefined( var_1 ) )
        var_1 = 1;

    if ( var_1 <= 10 )
        var_4 = var_4 + var_1;

    wait( var_4 );
    _id_0321::_id_65B3( var_0, var_1, var_2, var_3 );
}

_id_32AA( var_0, var_1, var_2 )
{
    self endon( "death" );
    self endon( "stop_sliding" );
    var_3 = self;
    var_4 = undefined;

    for (;;)
    {
        var_5 = var_3 _meth_82F9();
        var_6 = anglestoforward( var_3.angles );
        var_7 = anglestoright( var_3.angles );
        var_5 = ( var_5[1] * var_7[0] + var_5[0] * var_6[0], var_5[1] * var_7[1] + var_5[0] * var_6[1], 0 );
        var_0._id_0182 = var_0._id_0182 + var_5 * var_1;
        waitframe();
        var_0._id_0182 = var_0._id_0182 * ( 1 - var_2 );
    }
}

_id_5A00( var_0, var_1 )
{
    self endon( "death" );

    if ( isdefined( var_0 ) )
        wait( _func_0A3( var_0 ) );

    if ( isdefined( var_1 ) && var_1 && level.player common_scripts\utility::_id_7237( self ) )
        return;

    _func_147( common_scripts\utility::_id_44F5( "flesh_hit" ), self, "tag_eye" );
    self _meth_805A( level.player.origin );
}

_id_A0C9( var_0, var_1 )
{
    self endon( "death" );
    var_2 = 0;

    for (;;)
    {
        if ( self.intensity > 0.0001 && gettime() > 300 )
        {
            if ( !var_2 )
            {
                self _meth_80A0( var_1 );
                var_2 = 1;
            }
        }
        else if ( var_2 )
        {
            self _meth_80A1( var_1 );
            var_2 = 0;
        }

        var_3 = 1 - self.intensity;
        var_3 = var_3 * 1000;

        if ( isdefined( self._id_7F48 ) )
            self.origin = self._id_7F48.origin + ( 0, 0, var_3 );
        else
            self.origin = var_0 geteye() + ( 0, 0, var_3 );

        waitframe();
    }
}

_id_9214( var_0 )
{
    var_1 = spawn( "script_model", self.origin );
    self._id_47E8 = var_1;
    var_1.angles = self.angles;
    var_1 setmodel( var_0 );
    var_1 endon( "death" );
    self waittill( "death" );
    var_1 delete();
}

_id_7744( var_0, var_1, var_2, var_3, var_4 )
{
    waittillframeend;

    if ( !isdefined( self._id_917A ) )
        self._id_917A = 0;

    if ( !isdefined( self._id_366D ) )
        self._id_366D = 1;

    if ( !isdefined( self._id_15E2 ) )
        self._id_15E2 = 0;

    var_5 = self.time * 20;
    var_6 = self._id_366D - self._id_917A;
    self._id_93BE = 0;

    if ( isdefined( var_4 ) )
    {
        for ( var_7 = 0; var_7 <= var_5 && !self._id_93BE; var_7++ )
        {
            var_8 = self._id_15E2 + var_7 * var_6 / var_5;
            var_1 thread [[ var_0 ]]( var_8, var_2, var_3, var_4 );
            waitframe();
        }
    }
    else if ( isdefined( var_3 ) )
    {
        for ( var_7 = 0; var_7 <= var_5 && !self._id_93BE; var_7++ )
        {
            var_8 = self._id_15E2 + var_7 * var_6 / var_5;
            var_1 thread [[ var_0 ]]( var_8, var_2, var_3 );
            waitframe();
        }
    }
    else if ( isdefined( var_2 ) )
    {
        for ( var_7 = 0; var_7 <= var_5 && !self._id_93BE; var_7++ )
        {
            var_8 = self._id_15E2 + var_7 * var_6 / var_5;
            var_1 thread [[ var_0 ]]( var_8, var_2 );
            waitframe();
        }
    }
    else
    {
        for ( var_7 = 0; var_7 <= var_5 && !self._id_93BE; var_7++ )
        {
            var_8 = self._id_15E2 + var_7 * var_6 / var_5;
            var_1 thread [[ var_0 ]]( var_8 );
            waitframe();
        }
    }
}

_id_097D( var_0 )
{
    waittillframeend;

    if ( !isdefined( level._id_9B80 ) )
        level._id_9B80 = [];

    if ( !isdefined( level._id_9B80 ) )
        level._id_9B80[var_0] = [];

    if ( isdefined( self.fx ) )
        level._id_9B80[var_0][self._id_9503]["fx"] = self.fx;

    if ( isdefined( self._id_3F33 ) )
        level._id_9B80[var_0][self._id_9503]["fx_array"] = self._id_3F33;

    if ( isdefined( self.sound ) )
        level._id_9B80[var_0][self._id_9503]["sound"] = self.sound;

    if ( isdefined( self._id_7F47 ) )
        level._id_9B80[var_0][self._id_9503]["rumble"] = self._id_7F47;

    if ( !isdefined( level._id_9B80[var_0]["default"] ) )
        level._id_9B80[var_0]["default"] = level._id_9B80[var_0][self._id_9503];
}

_id_77C4( var_0 )
{
    var_1 = spawnstruct();
    precachemodel( var_0.model );
    var_1._id_9B7A = var_0.model;
    var_1.origin = var_0.origin;
    var_1.angles = var_0.angles;
    var_1._id_0165 = var_0._id_0165;
    var_1.script_exploder = var_0.script_exploder;
    var_1.targetname = var_0.targetname;
    var_1.target = var_0.target;
    var_1._id_0075 = var_0._id_0075;
    var_1._id_8249 = var_0._id_8249;
    var_0 _id_0321::_id_7642( var_0._id_0075 );
    self._id_2E27[self._id_2E27.size] = var_1;
    var_0 notify( "masking_destructible" );
    var_0 delete();
}

_id_2CEF( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 )
{
    self endon( "death" );
    self endon( "stop_delay_thread" );
    wait( var_1 );

    if ( isdefined( var_9 ) )
        thread [[ var_0 ]]( var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 );
    else if ( isdefined( var_8 ) )
        thread [[ var_0 ]]( var_2, var_3, var_4, var_5, var_6, var_7, var_8 );
    else if ( isdefined( var_7 ) )
        thread [[ var_0 ]]( var_2, var_3, var_4, var_5, var_6, var_7 );
    else if ( isdefined( var_6 ) )
        thread [[ var_0 ]]( var_2, var_3, var_4, var_5, var_6 );
    else if ( isdefined( var_5 ) )
        thread [[ var_0 ]]( var_2, var_3, var_4, var_5 );
    else if ( isdefined( var_4 ) )
        thread [[ var_0 ]]( var_2, var_3, var_4 );
    else if ( isdefined( var_3 ) )
        thread [[ var_0 ]]( var_2, var_3 );
    else if ( isdefined( var_2 ) )
        thread [[ var_0 ]]( var_2 );
    else
        thread [[ var_0 ]]();
}

_id_2CC2( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 )
{
    self endon( "death" );
    self endon( "stop_delay_thread" );
    wait( var_1 );

    if ( isdefined( var_9 ) )
        childthread [[ var_0 ]]( var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 );
    else if ( isdefined( var_8 ) )
        childthread [[ var_0 ]]( var_2, var_3, var_4, var_5, var_6, var_7, var_8 );
    else if ( isdefined( var_7 ) )
        childthread [[ var_0 ]]( var_2, var_3, var_4, var_5, var_6, var_7 );
    else if ( isdefined( var_6 ) )
        childthread [[ var_0 ]]( var_2, var_3, var_4, var_5, var_6 );
    else if ( isdefined( var_5 ) )
        childthread [[ var_0 ]]( var_2, var_3, var_4, var_5 );
    else if ( isdefined( var_4 ) )
        childthread [[ var_0 ]]( var_2, var_3, var_4 );
    else if ( isdefined( var_3 ) )
        childthread [[ var_0 ]]( var_2, var_3 );
    else if ( isdefined( var_2 ) )
        childthread [[ var_0 ]]( var_2 );
    else
        childthread [[ var_0 ]]();
}

_id_3CCA( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    self endon( "death" );
    self endon( _id_0321::_id_945F( var_1[0] + "_stop_flagWaitThread" ) );
    common_scripts\utility::_id_3C9F( var_1[0] );
    _id_2CEF( var_0, var_1[1], var_2, var_3, var_4, var_5, var_6, var_7 );
}

_id_A794( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    self endon( "death" );
    self endon( _id_0321::_id_945F( var_1[0] + "_stop_waittillThread" ) );
    self waittill( var_1[0] );
    _id_2CEF( var_0, var_1[1], var_2, var_3, var_4, var_5, var_6, var_7 );
}

_id_098C()
{
    level notify( "kill_add_wait_asserter" );
    level endon( "kill_add_wait_asserter" );

    for ( var_0 = 0; var_0 < 20; var_0++ )
        waittillframeend;
}

_id_A096()
{

}

_id_255C( var_0, var_1, var_2, var_3 )
{
    if ( !var_1.size )
        return undefined;

    if ( isdefined( var_2 ) )
    {
        var_4 = undefined;
        var_5 = getarraykeys( var_1 );

        for ( var_6 = 0; var_6 < var_5.size; var_6++ )
        {
            var_7 = distance( var_1[var_5[var_6]].v["origin"], var_0 );

            if ( [[ var_3 ]]( var_7, var_2 ) )
                continue;

            var_2 = var_7;
            var_4 = var_1[var_5[var_6]];
        }

        return var_4;
    }

    var_5 = getarraykeys( var_1 );
    var_4 = var_1[var_5[0]];
    var_2 = distance( var_4.v["origin"], var_0 );

    for ( var_6 = 1; var_6 < var_5.size; var_6++ )
    {
        var_7 = distance( var_1[var_5[var_6]].v["origin"], var_0 );

        if ( [[ var_3 ]]( var_7, var_2 ) )
            continue;

        var_2 = var_7;
        var_4 = var_1[var_5[var_6]];
    }

    return var_4;
}

_id_A768()
{
    for (;;)
    {
        self waittill( "trigger", var_0 );
        waittillframeend;

        if ( var_0._id_2944 == self )
            return var_0;
    }
}

_id_097F()
{
    self._id_9D83 = [];
    self waittill( "trigger", var_0 );
    var_1 = self._id_9D83;
    self._id_9D83 = undefined;

    foreach ( var_3 in var_1 )
        thread [[ var_3 ]]( var_0 );
}

_id_097A( var_0 )
{
    if ( !isdefined( level._id_80D1[var_0] ) )
        level._id_80D1[var_0] = var_0;
}

_id_0977( var_0 )
{
    if ( !isdefined( level._id_80C5[self._id_0EC4] ) )
        level._id_80C5[self._id_0EC4] = [];

    if ( !isdefined( level.scr_sound[self._id_0EC4] ) )
        level.scr_sound[self._id_0EC4] = [];

    if ( !isdefined( level.scr_sound[self._id_0EC4][var_0] ) )
        level.scr_sound[self._id_0EC4][var_0] = var_0;
}

_id_0978( var_0 )
{
    if ( !isdefined( level.scr_sound["generic"] ) )
        level.scr_sound["generic"] = [];

    if ( !isdefined( level.scr_sound["generic"][var_0] ) )
        level.scr_sound["generic"][var_0] = var_0;
}

_id_691F( var_0 )
{
    if ( !_id_0321::_id_5564() )
        return;

    var_1 = _id_41EA();
    var_2 = var_1;

    if ( isdefined( level._id_7B02 ) )
        var_2 = var_1 - level._id_7B02;

    level._id_7B02 = var_1;
    _func_0F5( "script_objective: objective %d, leveltime %d, deltatime %d", var_0, var_1, var_2 );
}

_id_6252( var_0 )
{
    if ( _id_0321::_id_5564() )
    {
        if ( !isdefined( var_0 ) )
            var_0 = 1;

        var_1 = _id_41EA();
        var_2 = var_1;
        _func_0F5( "script_level: leveltime %d, deltatime %d, success %d", var_2, var_1, var_0 );

        if ( var_0 )
        {
            if ( !isdefined( level._id_730A ) )
                level._id_730A = 0;

            _func_0F5( "script_level_kills: total_kills %d", level._id_730A );

            if ( !isdefined( level._id_7AFB ) )
                level._id_7AFB = 0;

            if ( !isdefined( level._id_7AF7 ) )
                level._id_7AF7 = 0;

            if ( !isdefined( level._id_7AFF ) )
                level._id_7AFF = 0;

            _func_0F5( "script_morale_used_total: medkit_toss_used %d, ammo_toss_used %d, spotting_used %d", level._id_7AFB, level._id_7AF7, level._id_7AFF );
        }
    }
}

_id_41EA()
{
    return _func_0F2() * 0.05;
}

_id_0629( var_0, var_1 )
{
    self endon( "death" );

    for (;;)
    {
        self waittill( "trigger", var_2 );
        common_scripts\utility::flag_set( var_0 );

        if ( !var_1 )
            return;

        while ( var_2 istouching( self ) )
            waitframe();

        common_scripts\utility::_id_3C7B( var_0 );
    }
}

_id_0AC9( var_0, var_1, var_2 )
{
    if ( isdefined( var_0 ) )
        self._id_0651[var_1] = var_0;
    else
        self._id_0651[var_1] = "none";

    return var_2;
}

_id_0AC7( var_0, var_1 )
{
    if ( isdefined( self._id_0651 ) )
    {
        if ( _func_031( self._id_0651[var_0] ) && self._id_0651[var_0] == "none" )
            return var_1;
        else
            return self._id_0651[var_0];
    }

    return var_1;
}

_id_072D()
{
    var_0 = getentarray( "tff_sync_trigger", "targetname" );

    if ( !isdefined( var_0 ) )
        return;

    foreach ( var_2 in var_0 )
        var_2 thread _id_072C();
}

_id_072C()
{
    self waittill( "trigger" );
    _id_0321::_id_9930();
}

_id_5D81( var_0 )
{
    level notify( "limp_walk" );
    level endon( "limp_walk" );
    thread _id_5D82();
    level endon( "stop_limp_walk" );

    if ( !isdefined( var_0 ) )
        var_0 = 5.0;

    if ( !isdefined( level._id_487D ) )
        level._id_487D = spawn( "script_model", ( 0, 0, 0 ) );

    level.player _meth_808B( level._id_487D, 1 );
    level._id_487D.angles = ( 0, 0, 0 );
    var_1 = 0;
    var_2 = 0;
    var_3 = 0.1;

    for (;;)
    {
        var_4 = length( level.player _meth_833D() );
        var_1 = var_1 + var_4 * 0.026 * var_0;

        if ( var_4 == 0 )
            var_1 = var_1 + 1.5;
        else
            var_1 = var_1 + _func_0A5( 0, 2 );

        var_2 = var_2 + var_4 * 0.01 * var_0;

        if ( var_4 == 0 )
            var_2 = var_2 + 1.5;
        else
            var_2 = var_2 + _func_0A5( 0, 2 );

        if ( _func_0A7( var_1 ) > 0 )
            var_1 = var_1 + var_4 * 0.1;

        var_5 = _func_0A6( var_1 ) - 1;
        var_6 = var_5 * 0.46 * var_0;
        var_7 = _func_0A6( var_1 ) * 0.31 * var_0;
        var_8 = _func_0A6( var_2 ) * 0.46 * var_0;
        var_9 = ( var_6, var_8, var_7 );

        if ( !common_scripts\utility::_id_3C83( "player_limping" ) || !common_scripts\utility::_id_3C77( "player_limping" ) )
            level._id_487D _meth_82B8( var_9, var_3, var_3 * 0.5, var_3 * 0.5 );

        waitframe();
    }
}

_id_5D82()
{
    level notify( "limp_walk_ends" );
    level endon( "limp_walk_ends" );
    level waittill( "stop_limp_walk" );
    var_0 = 0.8;
    level._id_487D _meth_82B8( ( 0, 0, 0 ), var_0, var_0 * 0.5, var_0 * 0.5 );
    wait( var_0 );
    level.player _meth_808B( undefined );
}
