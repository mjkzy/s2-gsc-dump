// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_527F()
{
    _id_0293::_id_09CC( "player_world_body", "gun_raise", ::_id_677E );
    _id_0293::_id_09CC( "player_world_body", "gun_drop", ::_id_677C );
    _id_0293::_id_09CC( "player_world_body", "gun_hide", ::_id_677D );
    _id_0293::_id_09CC( "player_world_body", "gun_show", ::_id_677F );
    _id_0293::_id_09CC( "player_world_body", "vehicle_camerashake_off", ::_id_678B );
    _id_0293::_id_09CC( "player_world_body", "vehicle_camerashake_on", ::_id_678C );
    _id_522B();
    _id_523F();
}

_id_522B()
{

}

_id_523F()
{

}

_id_8963()
{
    var_0 = [];
    var_1 = 0;
    var_2 = _id_42A4();
    var_3 = getarraykeys( var_2 );

    foreach ( var_5 in var_3 )
    {
        var_6 = "TAG_MAG_" + var_5;

        if ( self _meth_8445( var_6 ) == -1 )
            continue;
        else
            var_1 = 1;

        var_0[var_5] = self gettagorigin( var_6 );
    }

    if ( !var_1 )
    {
        var_8 = ( 0, 0, 60 );
        var_0[7] = self _meth_8216( 1.0, 1.0, -1.0 ) + var_8;
        var_0[9] = self _meth_8216( 1.0, -1.0, -1.0 ) + var_8;
        var_0[1] = self _meth_8216( -1.0, 1.0, -1.0 ) + var_8;
        var_0[3] = self _meth_8216( -1.0, -1.0, -1.0 ) + var_8;
        var_0[4] = ( var_0[7] + var_0[1] ) * 0.5;
        var_0[6] = ( var_0[9] + var_0[3] ) * 0.5;
        var_0[3] = ( var_0[1] + var_0[3] ) * 0.5;
        var_0[8] = ( var_0[7] + var_0[9] ) * 0.5;
    }

    self._id_5F67 = [];

    foreach ( var_5 in var_3 )
    {
        self._id_5F67[var_5] = spawn( "script_origin", ( 0, 0, 0 ) );
        self._id_5F67[var_5].origin = var_0[var_5];
        self._id_5F67[var_5].angles = self.angles;
        self._id_5F67[var_5].targetname = "mag_target";
        self._id_5F67[var_5] _meth_8055( self );
        self._id_5F67[var_5]._id_5DBA = self;
        self._id_5F67[var_5]._id_7594 = var_5;
    }

    thread _id_A654();
    thread _id_A666( self._id_5F67 );
}

_id_A654()
{
    self endon( "death" );
    var_0 = undefined;
    var_1 = 0;
    var_2 = 0;
    var_3 = undefined;
    var_4 = undefined;

    for (;;)
    {
        switch ( var_1 )
        {
            case 0:
                if ( level.player _id_02FA::_id_7DC8() )
                {
                    var_3 = _id_40B6();

                    if ( var_3 > 0 )
                    {
                        level.player._id_5F5D = self;
                        var_1 = 1;
                    }
                }

                if ( isdefined( level.player._id_3401 ) && level.player._id_3401 == self )
                    var_1 = 5;

                break;
            case 1:
                _id_30C4( level.player, var_3 );

                if ( isdefined( level.player._id_3401 ) && level.player._id_3401 == self )
                {
                    _id_30CF();
                    var_1 = 5;
                }
                else
                {
                    thread _id_30C8( level.player );
                    var_1 = 2;
                }

                break;
            case 2:
                [var_3, var_4] = _id_217D();

                if ( var_3 == -1 || isdefined( level.player._id_5F5F ) )
                    var_1 = 4;
                else if ( var_3 > 0 )
                {
                    if ( _id_556F( self._id_5F68, var_3 ) )
                        var_1 = 8;
                    else
                        var_1 = 3;
                }

                if ( level.player _id_02D9::_id_5631() )
                    var_1 = 9;
                else if ( isdefined( level.player._id_3401 ) && level.player._id_3401 == self )
                {
                    _id_30CF();
                    var_1 = 5;
                }

                break;
            case 3:
                [var_7, var_8, var_9] = _id_30C9( var_3, var_4, 0.5 );

                if ( isdefined( level.player._id_3401 ) && level.player._id_3401 == self )
                {
                    _id_30CF();
                    var_1 = 5;
                }
                else if ( isdefined( var_7 ) )
                {
                    var_1 = var_7;

                    if ( var_7 == 6 )
                    {
                        var_3 = var_9;
                        var_4 = var_8;
                    }
                }
                else
                {
                    thread _id_30C8( level.player );
                    var_1 = 2;
                }

                break;
            case 8:
                [var_7, var_8, var_9] = _id_30CC( var_3, var_4, 0.5 );

                if ( isdefined( level.player._id_3401 ) && level.player._id_3401 == self )
                {
                    _id_30CF();
                    var_1 = 5;
                }
                else if ( isdefined( var_7 ) )
                {
                    var_1 = var_7;

                    if ( var_7 == 6 )
                    {
                        var_3 = var_9;
                        var_4 = var_8;
                    }
                }
                else
                {
                    thread _id_30C8( level.player );
                    var_1 = 2;
                }

                break;
            case 4:
                _id_30C6( var_4 );
                var_1 = 0;

                if ( isdefined( level.player._id_3401 ) && level.player._id_3401 == self )
                    var_1 = 5;

                break;
            case 5:
                if ( !isdefined( level.player._id_3401 ) || level.player._id_3401 != self )
                    var_1 = 0;

                break;
            case 6:
                _id_30C5( var_3, var_4 );

                if ( isdefined( level.player._id_3401 ) && level.player._id_3401 == self )
                {
                    _id_30CF();
                    var_1 = 5;
                }
                else
                {
                    thread _id_30C8( level.player );
                    var_1 = 2;
                }

                break;
            case 9:
                _id_30D0();
                var_1 = 0;
                break;
        }

        waitframe();
        var_2 = var_1;
    }
}

_id_40B6()
{
    if ( isdefined( level.player._id_5F5D ) )
        return -1;

    if ( distancesquared( level.player.origin, self.origin ) > 160000.0 )
        return -1;

    if ( level.player _id_02D9::_id_5631() )
        return -1;

    var_0 = -1;
    var_1 = 10000000000000.0;

    foreach ( var_5, var_3 in self._id_5F67 )
    {
        var_4 = _func_211( level.player.origin, _id_425E( var_3 ) );

        if ( var_4 < 4900 && var_4 < var_1 )
        {
            if ( level.player _id_55E5( var_3.origin ) )
            {
                var_0 = var_5;
                var_1 = var_4;
            }
        }
    }

    return var_0;
}

_id_A666( var_0 )
{
    self waittill( "death" );

    if ( isdefined( self ) && isdefined( self._id_5F68 ) || isdefined( level.player._id_5F68 ) )
    {
        _id_30C6( undefined );

        if ( isdefined( self._id_2A84 ) && self._id_2A84 )
        {
            var_1 = _func_080( level.player geteye(), level.player.origin, self );

            if ( level.player.origin[2] < var_1[2] )
                level.player setorigin( var_1 );

            if ( !level.player _meth_8563() )
                level.player _meth_805A();
        }
    }

    foreach ( var_3 in var_0 )
    {
        if ( isdefined( var_0 ) )
            var_3 delete();
    }
}

_id_217D()
{
    var_0 = _id_42A2();

    if ( level.player _id_02FA::_id_7DC0() )
        return [ -1, undefined ];

    var_1 = level.player _meth_82F9();

    if ( _func_0AE( var_1[0] ) < 0.2 && _func_0AE( var_1[1] ) < 0.2 )
        return [ 0, undefined ];

    var_2 = _func_112( ( var_1[0], -1.0 * var_1[1], 0.0 ), level.player.angles );
    var_2 = vectornormalize( var_2 );
    var_3 = self.origin - level.player.origin;
    var_3 = vectornormalize( ( var_3[0], var_3[1], 0.0 ) );
    var_4 = vectortoangles( var_3 );
    var_5 = _func_234( var_2, var_4 );

    foreach ( var_10, var_7 in var_0._id_A5AF )
    {
        var_8 = _func_117( getsubstr( var_10, 0, 1 ) );
        var_9 = int( getsubstr( var_10, 1, 999 ) );

        if ( var_8 == "r" )
        {
            if ( var_5[1] < -0.2 )
                return [ var_9, var_10 ];
        }

        if ( var_8 == "l" )
        {
            if ( var_5[1] > 0.2 )
                return [ var_9, var_10 ];
        }

        if ( var_8 == "u" )
        {
            if ( var_5[0] > 0.2 )
                return [ var_9, var_10 ];
        }

        if ( var_8 == "d" )
        {
            if ( var_5[0] < -0.2 )
                return [ var_9, var_10 ];
        }
    }

    return [ 0, undefined ];
}

_id_40E0( var_0, var_1 )
{
    var_2 = _id_42A2();

    if ( !isdefined( var_2._id_A5A4 ) )
        return 0;

    var_1._id_839C = var_2._id_A5A4[var_0];
    var_1._id_839D = var_0;

    if ( !isdefined( var_1._id_839C ) )
    {
        var_3 = getsubstr( var_0, 0, 1 );

        foreach ( var_7, var_5 in var_2._id_A5A4 )
        {
            var_6 = getsubstr( var_7, 0, 1 );

            if ( var_6 == var_3 )
            {
                var_1._id_839D = var_7;
                var_1._id_839C = var_5;
                break;
            }
        }

        if ( !isdefined( var_1._id_839C ) )
            return 0;
    }

    if ( isdefined( var_1._id_839D ) )
    {
        var_1._id_839E = int( getsubstr( var_1._id_839D, 1, 99999 ) );
        return 1;
    }
    else
        return 0;
}

_id_556F( var_0, var_1 )
{
    var_2 = level.player._id_AA83;
    var_3 = var_2 gettagorigin( "TAG_CAMERA" );
    var_4 = self._id_5F67[var_1].origin - self._id_5F67[var_0].origin;

    for ( var_5 = 0; var_5 < 2; var_5++ )
    {
        if ( var_5 == 0 )
            var_6 = var_3;
        else
        {
            var_7 = var_2 _meth_8181( "TAG_CAMERA" );
            var_8 = -1.0 * anglestoup( var_7 );
            var_6 = var_3 + var_8 * 50.0;
        }

        var_9 = var_6 + var_4;
        var_10 = bullettrace( var_6, var_9, 1, level.player, 0, 0, 0, 1, 0, 0, 0 );

        if ( isdefined( var_10["entity"] ) && _func_0C1( var_10["entity"] ) )
            return 1;
    }

    return 0;
}

_id_558E( var_0 )
{
    var_1 = level.player geteye();
    var_2 = anglestoforward( level.player _meth_8566() );
    var_3 = var_2;

    for ( var_4 = 0; var_4 < 2; var_4++ )
    {
        if ( var_4 == 0 )
            var_5 = var_0.origin;
        else
            var_5 = var_0 geteye();

        var_6 = var_5 + var_3 * 50.0;
        var_0 _meth_816D();
        var_7 = bullettrace( var_5, var_6, 1, level.player, 0, 0, 0, 1, 0, 0, 0 );
        var_0 _meth_816E();

        if ( isdefined( var_7["entity"] ) && _func_0C1( var_7["entity"] ) )
            return 1;
    }

    return 0;
}

_id_3717()
{
    var_0 = 20.0;
    self endon( "death" );
    level.player endon( "death" );
    self endon( "kill_enemy_charge_hit_handling" );
    var_1 = self._id_7E77;

    for (;;)
    {
        var_2 = anglestoforward( level.player._id_AA83 _meth_8181( "TAG_CAMERA" ) );
        var_3[0] = "TAG_CAMERA";
        var_3[1] = "TAG_ORIGIN";
        var_3[2] = "j_spinelower";

        foreach ( var_5 in var_3 )
        {
            var_6 = level.player._id_AA83 gettagorigin( var_5 ) + var_2 * 30;

            foreach ( var_10, var_8 in var_1 )
            {
                if ( isdefined( var_8 ) )
                {
                    if ( distancesquared( var_8.origin, var_6 ) < var_0 * var_0 )
                    {
                        var_9 = bullettrace( level.player geteye(), var_8 geteye(), 1, level.player, 0, 0, 1, 1, 1, 0, 0 );

                        if ( isdefined( var_9["entity"] ) && var_9["entity"] == var_8 )
                        {
                            var_1[var_10] = undefined;
                            thread _id_711B( var_8, level.player._id_AA83, anim._id_32D4._id_0EAB["mag_climb_dash_kill_npc"] );
                        }
                    }
                }
            }
        }

        waitframe();
    }
}

_id_1F37( var_0, var_1, var_2, var_3 )
{
    self notify( "kill_duplicate_cancel_mag_move_handler" );
    self endon( "kill_duplicate_cancel_mag_move_handler" );
    self endon( "death" );

    if ( !isdefined( var_3 ) )
        return;

    var_4 = gettime() + var_3 * 1000;

    for (;;)
    {
        if ( gettime() < var_4 && ( level.player _id_02FA::_id_7DC7() || level.player _id_02FA::_id_7DC1() ) && _id_40E0( var_1, var_2 ) )
        {
            self notify( "executed_cancel_mag_move_handler" );
            var_2._id_2DA1 = 6;
            return;
        }

        if ( level.player _id_02FA::_id_7DC0() )
        {
            self notify( "executed_cancel_mag_move_handler" );
            var_2._id_2DA1 = 4;
            return;
        }

        if ( level.player _id_02D9::_id_5631() )
        {
            self notify( "executed_cancel_mag_move_handler" );
            var_2._id_2DA1 = 6;
            return;
        }

        waitframe();
    }
}

_id_30C8( var_0 )
{
    var_1 = _id_42A2();
    var_2 = _id_4207();
    thread _id_0331::_id_A2D5( [ level.player._id_AA83 ], [ var_1._id_A5A8 ], var_2._id_5F64, 0, self._id_0E28 );
}

_id_30C5( var_0, var_1 )
{
    thread _id_3717();
    var_2 = _id_42A2();
    _id_30CA( var_0, var_2._id_A5A4[var_1] );
    _id_30CB( var_0, var_2._id_A5A4[var_1] );
    self notify( "kill_enemy_charge_hit_handling" );
}

_id_30C9( var_0, var_1, var_2 )
{
    var_3 = spawnstruct();
    childthread _id_1F37( var_0, var_1, var_3, var_2 );

    if ( !isdefined( var_3._id_2DA1 ) )
    {
        var_4 = _id_42A2();
        _id_30CA( var_0, var_4._id_A5AF[var_1] );
        _id_30CB( var_0, var_4._id_A5AF[var_1] );
    }

    if ( isdefined( var_3._id_839D ) )
        return [ var_3._id_2DA1, var_3._id_839D, var_3._id_839E ];
    else
        return [ var_3._id_2DA1, undefined, undefined ];
}

_id_30CA( var_0, var_1 )
{
    self endon( "player_mount" );
    self endon( "executed_cancel_mag_move_handler" );
    var_2 = _id_42A2();
    var_3 = _id_4207();
    level.player _id_02FA::_id_898C( 0 );
    level.player _meth_8096( 0.35, 0.175, 0.175, 0, 0, 0, 0 );
    level.player._id_AA83._id_5F69 = var_0;
    _id_0331::_id_A2D6( [ level.player._id_AA83 ], [ var_1 ], var_3._id_5F64, 0, self._id_0E28 );
    _id_5F6B();
    _id_5F6C( var_0 );
}

_id_30CB( var_0, var_1 )
{
    if ( !_func_066( var_1, "gun_raise" ) )
        var_2 = level.player _id_37F3( var_0, level.player._id_5F5D );
    else
        var_2 = level.player getcurrentweapon();

    _id_5DA8( var_2, level.player._id_AA83, 0.0 );
}

_id_30CC( var_0, var_1, var_2 )
{
    var_3 = level.player getcurrentweapon();
    var_4 = spawnstruct();
    childthread _id_1F37( var_0, var_1, var_4, var_2 );

    if ( !isdefined( var_4._id_2DA1 ) )
    {
        var_5 = _id_42A2();
        _id_30CD( var_0, var_1 );
        _id_30CE( var_3 );
    }

    if ( isdefined( var_4._id_839D ) )
        return [ var_4._id_2DA1, var_4._id_839D, var_4._id_839E ];
    else
        return [ var_4._id_2DA1, undefined, undefined ];
}

_id_30CD( var_0, var_1 )
{
    self endon( "player_mount" );
    self endon( "executed_cancel_mag_move_handler" );
    var_2 = level.player getcurrentweapon();
    level.player _id_02FA::_id_898C( 0 );
    level.player _meth_8096( 0.35, 0.175, 0.175, 0, 0, 0, 0 );
    wait 0.35;
    level.player _meth_8036( 0.8, 0.1 );
    wait 0.5;
    level.player _meth_8036( 1.0, 0.1 );
    _id_5DA8( var_2, level.player._id_AA83, 0.0 );
    wait 0.5;
    return 1;
}

_id_30CE( var_0 )
{
    level.player _meth_8036( 1.0, 0.1 );
    _id_5DA8( var_0, level.player._id_AA83, 0.0 );
    level.player _id_02FA::_id_898A();
}

_id_30C6( var_0 )
{
    var_1 = _id_42A2();
    var_2 = _id_4207();

    if ( isdefined( var_1._id_A5A6 ) )
        var_3 = _id_0331::_id_A2D6( [ level.player._id_AA83, self ], [ var_1._id_A5A6, var_1._id_A304 ], var_2._id_5F64, undefined, self._id_0E28 );

    _id_0331::_id_3E4E( level.player._id_AA83, var_1._id_A5A6 );
    _id_30C7();
    level.player _id_02FA::_id_898A();
    _id_0331::_id_4877();
    level._id_67D3 = undefined;
}

_id_30C7()
{
    self notify( "kill_vehicle_anim_loop" );
    level.player notify( "end_head_sway" );
    _id_5F6B();
    var_0 = level.player _meth_83F2();

    if ( isdefined( var_0 ) && var_0 == level.player._id_AA83 )
        level.player _meth_8057();

    _id_48DC( level.player._id_AA83 );
    level.player._id_AA83 delete();
    level.player._id_AA83 = undefined;
    level.player._id_5F5D = undefined;
    level.player _id_7DE6();
    level.player _id_2F2C();

    foreach ( var_2 in self._id_7E77 )
    {
        if ( isdefined( var_2 ) )
            var_2 _meth_81B0();
    }

    self _meth_8644( 72 );
    level.player _meth_83EE( undefined );
}

_id_30D0()
{
    var_0 = level.player._id_AA83;
    _id_677C( var_0 );
    var_1 = _id_42A2();
    var_2 = _id_0331::_id_A2D6( [ var_0 ], [ var_1._id_A5B0 ], var_1._id_5F64, undefined, self._id_0E28 );
    level.player _meth_8322();
    _id_30C7();
    self _meth_8644( 128 );
}

_id_30CF()
{
    _id_30C7();
}

_id_55B4()
{
    return isdefined( level.player._id_AA83 );
}

_id_30C4( var_0, var_1 )
{
    var_2 = undefined;
    self endon( "player_mount" );
    self notify( "kill_wait_interior_move_exit_do_post_dismount" );
    level.player._id_A348 = undefined;
    level.player._id_5F5D = self;
    _id_5F6C( var_1 );
    level.player _id_02FA::_id_898C( 0 );

    if ( !isdefined( level.player._id_AA83 ) )
    {
        var_3 = _id_0321::_id_8F82( "player_world_body" );
        level.player._id_AA83 = var_3;
        var_3.player = level.player;
        var_3._id_7E7E = self;
        var_3._id_5F69 = var_1;
    }

    var_3 = level.player._id_AA83;
    var_4 = _id_42A2();
    var_5 = _id_4207();
    level._id_67D3 = var_5._id_5F60;
    _id_0331::_id_3E55( var_3, var_4._id_A5AE );
    _id_0331::_id_A2D4( [ var_3 ], [ var_4._id_A5AE ], var_5._id_5F64, self._id_0E28 );
    var_3 _meth_805C();

    if ( isdefined( var_5._id_5F64 ) )
        var_3 _meth_8055( self, var_5._id_5F64 );
    else
        var_3 _meth_8055( self );

    level.player _meth_83EE( var_3 );
    level.player _meth_807B( var_3, "TAG_PLAYER", 0.35, 0.175, 0.175 );
    level.player thread _id_741F( 0.35, var_3, "TAG_PLAYER", 1, 30, 30, 20, 20, 1 );
    wait 0.35;
    var_3 _meth_805B();
    var_6 = _id_0331::_id_A2D6( [ var_3, self ], [ var_4._id_A5AE, var_4._id_A378 ], var_5._id_5F64, undefined, self._id_0E28 );
    _id_A2E2( var_3, var_4._id_A378 );

    if ( !_func_066( var_4._id_A5AE, "gun_raise" ) )
        var_2 = level.player _id_37F3( var_1, self );
    else
        var_2 = level.player getcurrentweapon();

    _id_48DC( var_3, var_4._id_A5AE );
    _id_5DA8( var_2, level.player._id_AA83, 0.0 );
    self _meth_8644( 128 );

    foreach ( var_0 in self._id_7E77 )
    {
        if ( isdefined( var_0 ) )
            var_0 _meth_81D3();
    }
}

_id_55FB( var_0, var_1 )
{
    if ( !isdefined( level._id_A36E[var_1.classname][var_0]._id_5F65 ) )
        _id_856C( var_1 );

    return level._id_A36E[var_1.classname][var_0]._id_5F65;
}

_id_37F3( var_0, var_1 )
{
    var_2 = undefined;
    level.player endon( "stop_delay_call" );

    if ( _id_55FB( var_0, var_1 ) )
        var_2 = "iw5_titan45vehiclemagright_sp";
    else
        var_2 = "iw5_titan45vehiclemagleft_sp";

    if ( !isdefined( self._id_5F61 ) )
        self._id_5F61 = self getcurrentweapon();

    if ( isdefined( self._id_5F63 ) )
        self takeweapon( self._id_5F63 );

    self._id_5F63 = var_2;
    thread _id_3614();
    self giveweapon( var_2 );
    self _meth_831B( var_2 );
    _func_0C8( "5559", 0 );
    self _meth_8323();
    self _meth_8326();
    return var_2;
}

_id_741F( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 )
{
    level.player endon( "Kill_PlayerLinkToDelta_delayed" );
    wait( var_0 );
    level.player _meth_8078( var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 );
}

_id_5DA8( var_0, var_1, var_2 )
{
    level.player notify( "Kill_PlayerLinkToDelta_delayed" );

    if ( var_2 > 0 )
    {
        level.player _meth_8078( var_1, "TAG_PLAYER", 1.0, 0, 0, 0, 0 );

        if ( var_0 == "iw5_titan45vehiclemagright_sp" )
            level.player _meth_8096( var_2, var_2 * 0.5, var_2 * 0.5, 140, 60, 45, 45 );
        else
            level.player _meth_8096( var_2, var_2 * 0.5, var_2 * 0.5, 60, 140, 45, 45 );
    }
    else if ( var_0 == "iw5_titan45vehiclemagright_sp" )
        level.player _meth_8078( var_1, "TAG_PLAYER", 1.0, 140, 60, 45, 45 );
    else
        level.player _meth_8078( var_1, "TAG_PLAYER", 1.0, 60, 140, 45, 45 );
}

_id_7DE6()
{
    if ( isdefined( self._id_5F63 ) )
        self takeweapon( self._id_5F63 );

    if ( isdefined( self._id_5F61 ) )
        self switchtoweapon( self._id_5F61 );

    self _meth_8327();
    self._id_5F61 = undefined;
    self._id_5F63 = undefined;
}

_id_4207()
{
    if ( isdefined( level._id_A36F ) )
        return level._id_A36F[self.classname];

    return undefined;
}

_id_5F6C( var_0 )
{
    self._id_5F6A[var_0] = 1;
    self._id_5F68 = var_0;
}

_id_5F6B()
{
    if ( isdefined( self ) && isdefined( self._id_5F68 ) )
    {
        self._id_5F6A[self._id_5F68] = 0;
        self._id_5F68 = undefined;
    }
}

_id_42A2()
{
    if ( !isdefined( self._id_5F68 ) )
        return undefined;

    return _id_42A3( self._id_5F68 );
}

_id_42A3( var_0 )
{
    if ( isdefined( level._id_A36E ) )
        return level._id_A36E[self.classname][var_0];

    return undefined;
}

_id_42A4()
{
    if ( isdefined( level._id_A36E ) )
        return level._id_A36E[self.classname];

    return undefined;
}

_id_425E( var_0 )
{
    var_1 = anglestoup( var_0.angles ) * -70;
    return var_0.origin + var_1;
}

_id_677E( var_0 )
{
    if ( isdefined( var_0._id_5F69 ) )
        level.player _id_37F3( var_0._id_5F69, var_0._id_7E7E );
    else
        level.player _id_7DE6();
}

_id_677C( var_0 )
{
    level.player _meth_8322();
}

_id_677D( var_0 )
{
    level.player _meth_848D();
}

_id_677F( var_0 )
{
    level.player _meth_848C();
}

_id_48DC( var_0, var_1 )
{
    if ( isdefined( var_1 ) )
    {
        if ( !_func_066( var_1, "gun_raise" ) )
            _id_677F( var_0 );
    }
    else
        _id_677F( var_0 );
}

_id_678C( var_0 )
{
    if ( !isdefined( var_0._id_7E7E ) )
        return;

    var_1 = var_0._id_7E7E _id_4207();
    level.player endon( "end_head_sway" );
    thread _id_8B21( var_1._id_5F66 );
}

_id_678B( var_0 )
{
    level.player endon( "end_head_sway" );
}

_id_A2E2( var_0, var_1 )
{
    if ( isdefined( var_1 ) )
    {
        if ( !_func_066( var_1, "vehicle_camerashake_on" ) )
            _id_678C( var_0 );
    }
    else
        _id_678C( var_0 );
}

_id_5F62()
{
    var_0 = 1.0;
    _func_221( level.player.origin, 0.1, 0.1, 0.1, 2, 0.2, 0.2, 0, 15.0, 15.0, 15.0 );
    wait( var_0 );
}

_id_8B21( var_0 )
{
    if ( isdefined( level.player._id_5F5F ) )
        return;

    level.player endon( "death" );
    level.player endon( "end_head_sway" );
    self endon( "death" );

    if ( !isdefined( var_0 ) )
        return;

    for (;;)
    {
        if ( self _meth_8283() > 3.0 )
        {
            var_1 = gettime();
            self [[ var_0 ]]();
            var_2 = gettime();

            if ( var_1 != var_2 )
                waitframe();
        }
        else
            waitframe();
    }
}

_id_555A()
{
    return isdefined( level.player._id_AA84 );
}

_id_3614()
{
    if ( _id_555A() )
        return;

    level.player endon( "kill_custom_melee_thread" );
    var_0 = _id_0321::_id_8F82( "player_world_body" );
    var_0 _meth_8414( 1 );
    level.player._id_AA84 = var_0;
    var_0.player = level.player;
    var_1 = anim._id_32D4._id_0EAB["mag_climb_dash_kill_vm"];
    var_0 _id_0331::_id_A2D4( [ var_0 ], [ var_1 ], undefined, self._id_0E28 );
    var_0 _meth_805C();
    var_2 = level.player._id_AA83;
    level.player _meth_82E1( "mag_melee", "+melee_zoom" );

    for (;;)
    {
        level.player waittill( "mag_melee" );
        var_3 = self._id_AA83 _meth_83F2();
        var_4 = level.player getcurrentweapon();

        if ( !_func_066( var_1, "gun_drop" ) )
            level.player _meth_8322();

        var_0 _meth_8057();
        var_0.angles = _func_110( level.player _meth_8566(), ( 0, 180, 0 ) );
        var_5 = var_2 gettagorigin( "TAG_CAMERA" );
        var_6 = var_0 gettagorigin( "TAG_CAMERA" );
        var_7 = var_0 _meth_8181( "TAG_CAMERA" );
        var_0.origin = var_5 + ( var_0.origin - var_6 );
        var_0 _meth_8055( var_2, "TAG_CAMERA" );
        level.player _meth_8057();
        level.player _meth_807A( var_0, "TAG_PLAYER" );
        var_8 = _id_41B9( var_3._id_7E77 );

        if ( isdefined( var_8 ) )
        {
            thread _id_711B( var_8, var_0, anim._id_32D4._id_0EAB["mag_climb_dash_kill_npc"] );

            if ( 0 )
                thread _id_1D89( var_8, var_3, anim._id_32D4._id_0EAB["mag_climb_dash_kill_npc"] );
        }

        var_0 _meth_805B();
        var_0 _id_0331::_id_A2D6( [ var_0 ], [ var_1 ], undefined, undefined, self._id_0E28 );

        if ( !_func_066( var_1, "gun_raise" ) )
            level.player _meth_8323();

        if ( !_func_066( var_1, "gun_show" ) )
            level.player _meth_848C();

        _id_5DA8( var_4, level.player._id_AA83, 0.0 );
        var_0 _meth_805C();
        var_3 notify( "kill_bump_into_other_ai" );
    }
}

_id_711B( var_0, var_1, var_2 )
{
    var_0 notify( "jumping_out" );
    var_1 _id_0331::_id_A2D6( [ var_0 ], [ var_2 ], undefined, undefined, self._id_0E28 );
    var_0 _meth_805A();
    var_0 _meth_8028();
}

_id_41B9( var_0 )
{
    var_1 = getdvarint( "cg_fov" );
    var_2 = undefined;
    var_3 = 100000000000.0;

    foreach ( var_5 in var_0 )
    {
        if ( !isdefined( var_5 ) )
            continue;

        var_6 = distancesquared( var_5.origin, level.player.origin );
        var_7 = distancesquared( var_5 geteye(), level.player geteye() );

        if ( var_7 < var_6 )
            var_6 = var_7;

        if ( var_6 < 10000.0 && var_6 < var_3 )
        {
            if ( level.player _meth_8214( var_5.origin, var_1, 500 ) || level.player _meth_8214( var_5 geteye(), var_1, 500 ) )
            {
                var_2 = var_5;
                var_3 = var_6;
            }
        }
    }

    return var_2;
}

_id_1D89( var_0, var_1, var_2 )
{
    level.player endon( "kill_custom_melee_thread" );
    var_1 notify( "kill_bump_into_other_ai" );
    var_3 = 25.0;
    var_4[0] = "J_Neck";
    var_4[1] = "J_SpineUpper";
    self endon( "death" );
    var_0 endon( "death" );

    for (;;)
    {
        foreach ( var_12, var_6 in var_1._id_7E77 )
        {
            if ( var_6 == var_0 )
                continue;

            foreach ( var_8 in var_4 )
            {
                var_9 = var_0 gettagorigin( var_8 );
                var_10 = var_6 gettagorigin( var_8 );

                if ( distancesquared( var_9, var_10 ) < var_3 * var_3 )
                    thread _id_711B( var_6, var_0, var_2 );
            }
        }

        waitframe();
    }
}

_id_2F2C()
{
    if ( !_id_555A() )
        return;

    level.player _meth_848C();
    level.player notify( "kill_custom_melee_thread" );

    if ( isdefined( level.player._id_AA84 ) )
        level.player._id_AA84 delete();

    level.player _meth_84A7( "mag_melee", "+melee" );
    level.player _meth_84A7( "mag_melee", "+melee_zoom" );
    level.player _meth_84A7( "mag_melee", "+melee_breath" );
}

_id_55E5( var_0 )
{
    if ( !isdefined( level._id_5F5E ) )
        level._id_5F5E = _func_0A7( 45 );

    var_1 = anglestoforward( level.player getplayerangles() );
    var_1 = ( var_1[0], var_1[1], 0.0 );
    var_1 = vectornormalize( var_1 );
    var_2 = var_0 - level.player geteye();
    var_2 = ( var_2[0], var_2[1], 0.0 );
    var_2 = vectornormalize( var_2 );

    if ( vectordot( var_2, var_1 ) > level._id_5F5E )
        return 1;
    else
        return 0;
}

_id_2BB7()
{
    return [ undefined, undefined ];
}

_id_41FE( var_0, var_1 )
{
    var_2 = var_0 gettagorigin( var_1 );
    var_3 = _func_234( var_2, var_0.angles );
    return var_3;
}

_id_856C( var_0 )
{
    if ( !isdefined( var_0 ) )
        return;

    foreach ( var_3, var_2 in level._id_A36E[var_0.classname] )
    {
        if ( isdefined( level._id_A36E[var_0.classname][var_3]._id_5F65 ) )
            return;

        var_0 thread _id_856D( var_3 );
    }

    for (;;)
    {
        waittillframeend;
        waittillframeend;
        var_4 = 1;

        foreach ( var_3, var_2 in level._id_A36E[var_0.classname] )
        {
            if ( !isdefined( level._id_A36E[var_0.classname][var_3]._id_5F65 ) )
            {
                var_4 = 0;
                break;
            }
        }

        if ( var_4 )
            return;

        waitframe();
    }
}

_id_856D( var_0 )
{
    var_1 = _id_42A3( var_0 );
    var_2 = _id_0321::_id_8F82( "player_world_body" );
    var_2 _meth_805C();

    if ( isdefined( var_1._id_A5A8 ) )
    {
        var_2 _meth_813E( var_1._id_A5A8, 1, 0, 0 );
        var_2 _meth_8111( var_1._id_A5A8, 0 );
    }
    else
    {
        var_2 _meth_813E( var_1._id_A5AE, 1, 0, 0 );
        var_2 _meth_8111( var_1._id_A5AE, 1 );
    }

    waitframe();
    var_3 = var_2 gettagorigin( "J_Mid_LE_0" );
    var_4 = var_2 gettagorigin( "J_Mid_RI_0" );
    var_3 = var_3 - var_2.origin;
    var_4 = var_4 - var_2.origin;

    if ( var_3[2] > var_4[2] )
        var_5 = 1;
    else
        var_5 = 0;

    var_2 delete();
    level._id_A36E[self.classname][var_0]._id_5F65 = var_5;
}
