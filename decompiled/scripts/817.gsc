// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_5166()
{
    level.player._id_55AD = 0;
    level.player._id_5624 = 0;
}

_id_5280()
{
    _id_0293::_id_09CC( "player_world_body", "vm_swap", ::_id_678D );
    _id_0293::_id_09CC( "player_world_body", "fov_start", ::_id_6778 );
    _id_0293::_id_09CC( "player_world_body", "fov_end", ::_id_6775 );
    _id_0293::_id_09CC( "player_world_body", "fade_out", ::_id_6774 );
    _id_0293::_id_09CC( "player_world_body", "fade_in", ::_id_6773 );
    _id_0293::_id_09D3( "player_world_body", "fov_start", "exit_drive_FOV_start", "mount_jetbike" );
    _id_0293::_id_09D3( "player_world_body", "fov_end", "exit_drive_FOV_end", "mount_jetbike" );
    _id_0293::_id_09D3( "player_world_body", "on_button", "exit_drive_on_button_pressed", "mount_jetbike" );
}

_id_0A04( var_0, var_1 )
{
    wait( var_0 );
    _func_008( var_1 );
}

_id_0983( var_0, var_1, var_2 )
{
    var_3 = common_scripts\utility::_id_8FFC();
    var_4 = undefined;
    var_5 = ( 0, 0, 64 );

    if ( var_0 == "base_vehicle_interact" )
        var_4 = var_1._id_5410;
    else
    {
        if ( var_0 == "additional_turret_interact" )
            var_3 _meth_80CE( &"PLAYER_VEHICLES_TURRETS_USE_TURRET" );
        else
            var_3 _meth_80CE( &"PLAYER_VEHICLES_TURRETS_ENTER_VEHICLE" );

        var_4 = var_1._id_5411[var_2]._id_95A6;

        if ( isdefined( var_1._id_5411[var_2]._id_6A15 ) )
            var_5 = var_1._id_5411[var_2]._id_6A15;

        var_6 = var_1._id_5411[var_2].radius;

        if ( isdefined( var_6 ) )
            var_3 _meth_8644( var_6 );
    }

    if ( !isdefined( var_4 ) )
        var_4 = "TAG_ORIGIN";

    if ( isdefined( var_5 ) )
        var_3 _meth_8055( self, var_4, var_5, ( 0, 0, 0 ) );
    else
        var_3 _meth_8055( self, var_4, ( 0, 0, 0 ), ( 0, 0, 0 ) );

    var_3 makeusable();
    return var_3;
}

draw_use_trigger( var_0, var_1, var_2 )
{
    var_0 endon( "death" );
    var_3 = undefined;

    for (;;)
    {
        var_4 = self gettagorigin( var_1 );
        var_5 = var_0 _meth_85D1();
        var_6 = level.player _meth_851D();

        if ( isdefined( var_6 ) && var_6 == var_0 )
            var_3 = ( 0, 1, 0 );
        else
            var_3 = ( 1, 0, 0 );

        waitframe();
    }
}

_id_563B()
{
    var_0 = getfirstarraykey( self._id_A1F8 );
    var_1 = self._id_A1F8[var_0] _meth_85D1();

    if ( var_1 == 0.0001 )
        return 0;
    else
        return 1;
}

_id_5632()
{
    var_0 = self._id_615C[0] _meth_85D1();

    if ( var_0 == 0.0001 )
        return 0;
    else
        return 1;
}

_id_5FC6( var_0 )
{
    self endon( "death" );

    for (;;)
    {
        var_1 = undefined;

        if ( isdefined( self._id_7E77 ) )
            var_1 = _id_0321::_id_0F9C( self._id_7E77 );

        if ( isdefined( var_1 ) && var_1.size > 0 )
        {
            if ( isdefined( self._id_A1F8 ) && self._id_A1F8.size > 0 && _id_563B() )
            {
                foreach ( var_4, var_3 in self._id_A1F8 )
                {
                    if ( !isdefined( var_3._id_A1EF ) )
                    {
                        var_3._id_A1EF = var_3 _meth_85D1();
                        var_3 _meth_8644( 0.0001 );
                    }
                }
            }

            if ( isdefined( self._id_615C ) && self._id_615C.size > 0 && _id_5632() )
            {
                foreach ( var_4, var_6 in self._id_615C )
                {
                    if ( !isdefined( var_6._id_A1EF ) )
                    {
                        var_6._id_A1EF = var_6 _meth_85D1();
                        var_6 _meth_8644( 0.0001 );
                    }
                }
            }
        }
        else if ( !isdefined( var_1 ) || var_1.size == 0 )
        {
            if ( isdefined( self._id_A1F8 ) && self._id_A1F8.size > 0 && !_id_563B() )
            {
                foreach ( var_4, var_3 in self._id_A1F8 )
                {
                    if ( isdefined( var_3._id_A1EF ) )
                    {
                        var_3 _meth_8644( var_3._id_A1EF );
                        var_3._id_A1EF = undefined;
                    }
                }
            }

            if ( isdefined( self._id_615C ) && self._id_615C.size > 0 && !_id_5632() )
            {
                foreach ( var_4, var_6 in self._id_615C )
                {
                    if ( isdefined( var_6._id_A1EF ) )
                    {
                        var_6 _meth_8644( var_6._id_A1EF );
                        var_6._id_A1EF = undefined;
                    }
                }
            }
        }

        wait 0.2;
    }
}

_id_A2CF( var_0, var_1 )
{
    self endon( "death" );
    var_2 = _id_42AA();
    self._id_A1F8 = [];
    var_3 = undefined;
    var_4 = undefined;

    if ( !isdefined( var_2 ) )
    {
        level._id_A384[self.classname] = [];
        level._id_A384[self.classname][0] = spawnstruct();
        var_2 = level._id_A384[self.classname];
    }

    foreach ( var_12, var_6 in var_2 )
    {
        if ( isdefined( var_6._id_5410 ) && var_6._id_5410 == "turret" )
        {
            if ( isdefined( var_6._id_5411 ) )
            {
                foreach ( var_10, var_8 in var_6._id_5411 )
                {
                    var_9 = _id_0983( "additional_turret_interact", var_6, var_10 );
                    self._id_A1F8[var_12 + "_" + var_10] = var_9;
                }
            }

            continue;
        }
        else if ( self _meth_8562() )
        {
            if ( isdefined( var_6._id_5411 ) )
            {
                foreach ( var_10, var_8 in var_6._id_5411 )
                {
                    var_9 = _id_0983( "additional_vehicle_interact", var_6, var_10 );
                    self._id_A1F8[var_12 + "_" + var_10] = var_9;
                }
            }

            if ( !isdefined( var_3 ) )
                var_3 = var_12;

            self._id_A1F8[var_12] = _id_0983( "base_vehicle_interact", var_6 );
        }
    }

    if ( isdefined( self._id_2F54 ) && self._id_2F54 )
        thread _id_5FC6( self._id_A1F8.size );

    if ( self._id_A1F8.size == 0 )
    {
        self._id_A1F8 = undefined;
        return;
    }

    self _meth_85CF( 0.01 );
    thread _id_A688( self._id_A1F8 );
    thread _id_2E4D();
    var_13 = common_scripts\utility::_id_0F6F( self._id_A1F8, self );

    if ( !isdefined( var_1 ) )
        var_1 = 0;

    var_14 = 0;
    var_15 = undefined;

    if ( var_1 )
    {
        level.player _meth_82E1( "inplace_mount", "-speed_throw" );
        level.player waittill( "inplace_mount" );
        level.player._id_57CA = undefined;
        level.player notify( "player_shooting_from_jeep_end" );
        level.player _meth_84A7( "inplace_mount", "-speed_throw" );
        level.player takeweapon( "m1911_sp_jeep" );
        level.player _meth_845E( 0 );
        level.player _meth_8327();
        level.player giveweapon( level.player._id_58CC, 0, 1 );
        level.player switchtoweapon( level.player._id_58CC );
        level.player _meth_8322();
        thread _id_0A04( 0.1, 1.0 );
        level.player._id_AA7F _meth_805B();
        var_4 = level.player._id_AA7F._id_76D7;
        level.player._id_AA7F._id_76D7 = undefined;
    }
    else
    {
        for (;;)
        {
            var_16 = common_scripts\utility::_id_A70B( var_13, "trigger" );

            if ( !isdefined( level.player._id_3401 ) && !isdefined( level.player._id_AA7F ) )
                break;
        }

        if ( var_16 == self )
        {
            var_14 = 1;
            var_4 = var_3;
        }
        else
        {
            var_4 = common_scripts\utility::_id_0F7E( self._id_A1F8, var_16 );

            if ( _func_031( var_4 ) )
            {
                var_12 = common_scripts\utility::_id_9462( var_4, "_" );
                var_15 = getsubstr( var_4, var_12 + 1, 9999 );
                var_4 = int( var_4 );
            }
        }
    }

    thread _id_4997( level.player );
    _id_A3A7( var_4, var_15 );
    thread _id_A2D0( var_14 );
}

_id_2E4D()
{
    self endon( "death" );

    for (;;)
    {
        waittillframeend;
        var_0 = self _meth_8251();

        if ( isdefined( var_0 ) && var_0 == level.player )
        {
            self notify( "trigger" );
            return;
        }

        if ( isdefined( self._id_A1F8 ) && isdefined( self._id_A1F8[0] ) )
        {
            if ( !self _meth_8562() && self._id_A1F8[0] _meth_8562() )
            {
                foreach ( var_2 in self._id_A1F8 )
                    var_2 _meth_80B3();
            }
            else if ( self _meth_8562() && !self._id_A1F8[0] _meth_8562() )
            {
                foreach ( var_2 in self._id_A1F8 )
                    var_2 makeusable();
            }
        }

        waitframe();
    }
}

_id_A688( var_0 )
{
    self waittill( "death" );

    foreach ( var_2 in var_0 )
    {
        if ( isdefined( var_2 ) )
            var_2 delete();
    }
}

_id_2D12()
{
    if ( isdefined( self._id_A1F8 ) )
    {
        foreach ( var_2, var_1 in self._id_A1F8 )
        {
            self._id_A1F8[var_2] delete();
            self._id_A1F8[var_2] = undefined;
        }

        self._id_A1F8 = undefined;
    }
}

_id_30C2( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = _id_43C6();

    if ( isdefined( var_5 ) && !isdefined( var_4 ) )
        var_4 = var_5._id_2961;

    if ( !isdefined( var_3 ) )
        var_3 = 1;

    if ( isdefined( var_2 ) )
    {
        var_0 _meth_805C();
        var_6 = 1;
        var_7 = _func_065( var_2 );

        if ( var_7 == 0 )
        {

        }

        if ( 0 )
        {
            var_8 = max( var_7 - var_6, var_1 + 0.05 );
            level.player common_scripts\utility::_id_2CBE( var_8, ::_meth_8096, var_6, var_6 * 0.5, var_6 * 0.5, 0, 0, 0, 0 );
        }

        _id_A2D4( [ var_0 ], [ var_2 ], var_4 );

        if ( var_3 )
        {
            if ( isdefined( var_4 ) )
                var_0 _meth_8055( self, var_4 );
            else
                var_0 _meth_8055( self );
        }

        level.player _meth_807B( var_0, "TAG_PLAYER", var_1, var_1 * 0.3, var_1 * 0.3 );
        level.player thread _id_741F( var_1, var_0, "TAG_PLAYER", 1, 20, 20, 10, 10, 1 );

        if ( 1 )
            level.player common_scripts\utility::_id_2CBE( var_1 + 0.05, ::_meth_8096, var_6, var_6 * 0.5, var_6 * 0.5, 0, 0, 0, 0 );

        var_0 common_scripts\utility::_id_2CBE( var_1, ::_meth_805B );
        wait( var_1 );
    }
    else
    {
        var_0 _meth_805C();
        level.player _meth_807B( var_0, "TAG_PLAYER", var_1, var_1 * 0.3, var_1 * 0.3 );
        level.player thread _id_741F( var_1, var_0, "TAG_PLAYER", 1, 20, 20, 10, 10, 1 );

        if ( var_3 )
        {
            if ( isdefined( var_4 ) )
                var_0 _meth_8055( self, var_4 );
            else
                var_0 _meth_8055( self );
        }
    }
}

_id_741F( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 )
{
    self endon( "death" );
    self endon( "killthread_PlayerLinkToDelta_Delayed" );
    wait( var_0 );

    if ( isdefined( var_9 ) )
        self _meth_8078( var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 );
    else if ( isdefined( var_8 ) )
        self _meth_8078( var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 );
    else
        self _meth_8078( var_1, var_2, var_3, var_4, var_5, var_6, var_7 );
}

_id_40CA( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( !_func_0C0( var_3 ) )
        return [ var_3, var_4, var_5 ];

    var_6 = level.player _meth_82F9();

    if ( _func_0AE( var_6[0] ) < 0.2 && _func_0AE( var_6[1] ) < 0.2 )
    {
        var_7 = getfirstarraykey( var_3 );
        var_8 = var_3[var_7];
        var_9 = _id_4280( var_7, var_4 );
        var_10 = _id_4280( var_7, var_5 );
        return [ var_8, var_9, var_10 ];
    }
    else
    {
        var_11 = var_6 * 100;
        var_12 = _func_112( ( var_11[0], -1.0 * var_11[1], 0.0 ), level.player.angles );
        var_13 = self gettagorigin( var_0 );
        return _id_40C7( var_0, var_1, var_12 + var_13, var_3, var_4, var_5, "ANIMATION_LASTFRAME_THATS_CLOSEST_TO_TESTPOS" );
    }
}

_id_40C9( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    if ( !isdefined( var_6 ) )
        var_6 = "ANIMATION_LASTFRAME_THATS_CLOSEST_TO_TESTPOS";

    return _id_40C7( var_0, var_1, var_2, var_3, var_4, var_5, var_6 );
}

_id_40CD( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    return _id_40C7( var_0, var_1, var_2, var_3, var_4, var_5, "ANIMATION_FIRSTFRAME_THATS_CLOSEST_TO_TESTPOS" );
}

_id_A626( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 )
{
    var_9 = self;

    if ( isdefined( var_1 ) && var_1 && isdefined( self._id_615C ) )
        var_9 = _id_02D7::_id_439B( self, var_2 );

    return var_9 _id_40C7( var_0, var_2, var_3, var_4, var_5, var_6, var_7, var_8 );
}

_id_A628( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    var_7 = self;

    if ( isdefined( var_1 ) && var_1 && isdefined( self._id_615C ) )
        var_7 = _id_02D7::_id_439B( self, var_2 );

    return var_7 _id_40C7( var_0, var_2, var_3, var_4, var_5, var_6, "ANIMATION_FIRSTFRAME_THATS_CLOSEST_TO_TESTPOS" );
}

_id_A625( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    var_8 = self;

    if ( isdefined( var_1 ) && var_1 && isdefined( self._id_615C ) )
        var_8 = _id_02D7::_id_439B( self, var_2 );

    return var_8 _id_40C7( var_0, var_2, var_3, var_4, var_5, var_6, var_7 );
}

_id_40C7( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    var_8 = undefined;
    var_9 = undefined;
    var_10 = undefined;
    var_11 = self.origin;
    var_12 = self.angles;

    if ( var_0 != "TAG_ORIGIN" )
    {
        var_11 = self gettagorigin( var_0 );
        var_12 = self _meth_8181( var_0 );
    }

    if ( !_func_0C0( var_3 ) )
        return [ var_3, var_4, var_5 ];

    foreach ( var_17, var_14 in var_3 )
    {
        if ( isdefined( var_14 ) )
        {
            switch ( var_6 )
            {
                case "ANIMATION_FIRSTFRAME_THATS_FARTHEST_FROM_TESTPOS":
                case "ANIMATION_FIRSTFRAME_THATS_CLOSEST_TO_TESTPOS":
                    var_10 = _func_06D( var_11, var_12, var_14 );
                    break;
                case "ANIMATION_LASTFRAME_THATS_CLOSEST_TO_TESTPOS":
                case "ANIMATION_LASTFRAME_THATS_FARTHEST_FROM_TESTPOS":
                    var_15 = _func_06F( var_12, var_14 );
                    var_10 = var_11 + var_15;
                    break;
                default:
            }

            var_16 = _func_211( var_10, var_2 );

            switch ( var_6 )
            {
                case "ANIMATION_FIRSTFRAME_THATS_CLOSEST_TO_TESTPOS":
                case "ANIMATION_LASTFRAME_THATS_CLOSEST_TO_TESTPOS":
                    if ( !isdefined( var_8 ) || var_16 < var_8 )
                    {
                        var_8 = var_16;
                        var_9 = var_17;
                    }

                    break;
                case "ANIMATION_FIRSTFRAME_THATS_FARTHEST_FROM_TESTPOS":
                case "ANIMATION_LASTFRAME_THATS_FARTHEST_FROM_TESTPOS":
                    if ( !isdefined( var_8 ) || var_16 > var_8 )
                    {
                        var_8 = var_16;
                        var_9 = var_17;
                    }

                    break;
                default:
            }
        }
    }

    var_18 = var_3[var_9];
    var_19 = _id_4280( var_9, var_4 );
    var_20 = _id_4280( var_9, var_5 );

    if ( isdefined( var_7 ) )
    {
        var_7._id_3047 = var_8;
        var_7._id_00D4 = var_9;
    }

    return [ var_18, var_19, var_20, var_9 ];
}

_id_4280( var_0, var_1 )
{
    var_2 = undefined;

    if ( _func_0C0( var_1 ) )
    {
        if ( var_1.size == 0 )
            return undefined;

        if ( isdefined( var_1[var_0] ) )
            var_2 = var_1[var_0];
        else
            var_2 = var_1[getfirstarraykey( var_1 )];
    }
    else
        var_2 = var_1;

    return var_2;
}

_id_417D( var_0, var_1 )
{
    var_1._id_A5A2 = undefined;
    var_1._id_0BD5 = [];
    var_1._id_0BD6 = [];
    var_2 = undefined;
    var_3 = _id_42AB( var_0 );
    var_4 = "hijack" + var_0;

    if ( isdefined( var_3._id_A5B9 ) )
    {
        var_1._id_A5A2 = var_3._id_A5B9[var_4];

        if ( isdefined( var_3._id_A38B[var_4] ) )
            var_1._id_A2D3 = var_3._id_A38B[var_4];
        else
            var_1._id_A2D3 = var_3._id_A38B[var_4];

        foreach ( var_6 in self._id_7E77 )
        {
            var_7 = _id_0324::_id_0E2D( self, var_6._id_A390 );

            if ( isdefined( var_7._id_0ABA[var_4] ) )
            {
                var_1._id_0BD5[var_1._id_0BD5.size] = var_6;
                var_1._id_0BD6[var_1._id_0BD6.size] = var_7._id_0ABA[var_4];
            }

            if ( var_6._id_A390 == var_0 )
                var_2 = var_6;
        }
    }
    else if ( isdefined( var_3._id_A5B8 ) )
    {
        var_2 = _id_0324::_id_42FF( var_0 );
        return [ var_2, 1 ];
    }

    if ( isdefined( var_2 ) && var_1._id_0BD5.size == 1 )
    {
        var_1._id_A5A2 = var_3._id_A5B8;
        var_1._id_A2D3 = var_3._id_A38A;
        var_1._id_0BD6[0] = var_3._id_0AB9;
    }

    return [ var_2, var_1._id_0BD5.size ];
}

_id_A2D0( var_0, var_1 )
{
    thread _id_5166();

    if ( !isdefined( var_0 ) )
        var_0 = 0;

    if ( !isdefined( var_1 ) )
        var_1 = 0;

    _id_2D12();
    var_2 = 0;
    var_3 = undefined;
    var_4 = undefined;
    var_5 = undefined;
    var_6 = undefined;
    var_7 = "none";
    var_8 = [];
    var_9 = [];
    var_10 = undefined;
    level.player _id_02FA::_id_898C( 0, undefined, undefined, undefined, undefined, undefined, 0, undefined, 0 );
    var_11 = _id_42A9();
    var_12 = _id_43C6();
    var_13 = 0;

    if ( isdefined( level.player._id_AA7F ) )
    {
        var_14 = level.player._id_AA7F;
        var_14 _meth_805C();
        var_13 = 1;
    }
    else
    {
        if ( isdefined( var_11._id_A5A3 ) )
            var_14 = _id_0321::_id_8F82( var_11._id_A5A3 );
        else
            var_14 = _id_0321::_id_8F82( "player_world_body", level.player.origin, level.player.angles );

        var_14 _meth_805C();
        level.player._id_AA7F = var_14;
    }

    var_15 = self._id_A209;

    if ( _id_02D9::_id_55ED( self, var_15 ) )
        var_3 = _id_02D7::_id_439B( self, var_15 );

    var_16 = 0.5;

    if ( !isdefined( self._id_6289 ) )
        self._id_6289 = self.model;

    if ( isdefined( self._id_66F4 ) )
        level._id_67D3 = var_11._id_3E4C;

    level.player._id_3401 = self;

    if ( var_13 )
    {

    }
    else
        var_14._id_7E7E = self;

    self._id_7FBA[self._id_7FBA.size] = level.player;
    level.player._id_3E14 = var_15;
    var_17 = spawnstruct();
    [var_19, var_20] = _id_417D( var_15, var_17 );

    if ( isdefined( level.player._id_A348 ) )
    {
        var_10 = 2;
        var_4 = var_11._id_A5AA;
        var_5 = var_11._id_A34A;
    }
    else if ( isdefined( level.player._id_20BB ) )
    {
        var_10 = 5;
        var_21 = level.player._id_20BB;
        var_22 = _id_42AB( var_21 );

        if ( isdefined( var_22._id_A5C5 ) )
            var_4 = var_22._id_A5C5[var_15];

        if ( isdefined( var_22._id_A3D1 ) )
            var_5 = var_22._id_A3D1[var_15];

        if ( isdefined( var_22._id_9F68 ) )
            var_6 = var_22._id_9F68[var_15];

        level.player._id_20BB = undefined;
        var_13 = 0;
        var_16 = 0.0;
    }
    else if ( var_0 || var_13 || isdefined( var_12._id_8C86 ) && var_12._id_8C86 )
    {
        var_10 = 3;
        var_16 = 0.0;
    }
    else if ( isdefined( var_19 ) && var_20 >= 2 )
    {
        var_10 = 1;
        var_4 = var_17._id_A5A2;
        var_5 = var_17._id_A2D3;
        var_8 = var_17._id_0BD5;
        var_9 = var_17._id_0BD6;
    }
    else if ( isdefined( var_19 ) && isdefined( var_11._id_A5B8 ) && var_20 == 1 )
    {
        var_10 = 1;

        if ( _func_0C0( var_11._id_A5B8 ) )
            [var_4, var_5, var_24, var_7] = _id_40CD( var_11._id_8C6E, var_15, level.player.origin, var_11._id_A5B8, var_11._id_A38A, _id_4068( var_19, var_15 ) );
        else
            [var_4, var_5, var_24] = [ var_11._id_A5B8, var_11._id_A38A, _id_4068( var_19, var_15 ) ];

        var_8 = [ var_19 ];
        var_9 = [ var_24 ];
    }
    else if ( isdefined( var_11._id_A5BB ) )
    {
        var_10 = 0;

        if ( _func_0C0( var_11._id_A5BB ) )
            [var_4, var_5, var_6, var_7] = _id_40CD( var_11._id_8C6E, var_15, level.player.origin, var_11._id_A5BB, var_11._id_A38C, var_11._id_9F49 );
        else
            [var_4, var_5, var_6] = [ var_11._id_A5BB, var_11._id_A38C, var_11._id_9F49 ];

        if ( isdefined( self.usedposition_player_interacttag_additional_index ) )
        {
            var_28 = var_11._id_5411[self.usedposition_player_interacttag_additional_index];
            var_29 = var_28.override_vm_playermount_anim_index;

            if ( isdefined( var_29 ) )
            {
                if ( var_29 == "skip_anim" )
                    var_10 = 3;
                else
                {
                    var_4 = var_11._id_A5BB[var_29];
                    var_5 = _id_4280( var_29, var_11._id_A38C );
                    var_6 = _id_4280( var_29, var_11._id_9F49 );
                }
            }
        }
    }
    else
        var_10 = 3;

    self notify( "player_mount", var_7 );
    _id_3E55( var_14, var_4 );
    thread _id_21A6( "player_mount_finished" );

    switch ( var_10 )
    {
        case 0:
            if ( isdefined( var_11._id_A5BF ) )
                thread [[ var_11._id_A5BF ]]();

            if ( isdefined( var_5 ) )
                self _meth_813C();

            _id_30C2( var_14, var_16, var_4 );

            if ( isdefined( var_11._id_5410 ) && var_11._id_5410 == "turret" )
                thread _id_031B::_id_9F70( var_3, var_4 );

            if ( isdefined( var_5 ) )
                self _meth_8146( var_5, 1.0 );

            if ( isdefined( var_6 ) && isdefined( var_3 ) )
            {
                var_3 thread _id_031A::_id_85BA( var_6 );
                var_3 _meth_8604();
            }

            self notify( "player_mount_anim_started", var_7 );
            var_2 = _id_A2D6( [ var_14, var_3 ], [ var_4, var_6 ], var_12._id_2961 );

            if ( var_2 && isdefined( var_5 ) )
                self _meth_813D( var_5, 0.2 );

            if ( isdefined( var_6 ) && isdefined( var_3 ) )
                var_3 _meth_8605();

            if ( isdefined( var_11._id_A5BE ) )
                thread [[ var_11._id_A5BE ]]();

            break;
        case 1:
            foreach ( var_31 in var_8 )
                var_31._id_6737 = 0;

            _id_30C2( var_14, var_16, var_4 );
            var_33 = common_scripts\utility::_id_0F73( [ var_14, self ], var_8, 1 );
            var_34 = common_scripts\utility::_id_0F73( [ var_4, var_5 ], var_9, 1 );
            var_2 = _id_A2D6( var_33, var_34, var_12._id_2961 );

            foreach ( var_31 in var_8 )
            {
                if ( isdefined( var_31 ) )
                {
                    var_31 _id_0324::_id_2FB0();
                    var_31 _meth_805A();
                }
            }

            if ( var_2 )
                self._id_A20A[var_15] = 1;

            break;
        case 2:
            _id_30C2( var_14, var_16, var_4 );
            var_2 = _id_A2D6( [ var_14, self ], [ var_4, var_5 ], var_12._id_2961 );
            break;
        case 3:
            if ( isdefined( var_11._id_A5BF ) )
                thread [[ var_11._id_A5BF ]]();

            if ( isdefined( var_11._id_5410 ) && var_11._id_5410 == "turret" )
                thread _id_031B::_id_9F70( var_3 );

            _id_30C2( var_14, var_16 );
            var_2 = 1;

            if ( isdefined( var_11._id_A5BE ) )
                thread [[ var_11._id_A5BE ]]();

            break;
        case 5:
            if ( isdefined( var_11._id_A5BF ) )
                thread [[ var_11._id_A5BF ]]();

            _id_30C2( var_14, var_16, var_4 );
            var_14 _meth_805B();

            if ( isdefined( var_6 ) && isdefined( var_3 ) )
            {
                var_3 thread _id_031A::_id_85BA( var_6 );
                var_3 _meth_8604();
            }

            var_2 = _id_A2D6( [ var_14, self, var_3 ], [ var_4, var_5, var_6 ], var_12._id_2961 );

            if ( isdefined( var_6 ) && isdefined( var_3 ) )
                var_3 _meth_8605();

            if ( isdefined( var_11._id_A5BE ) )
                thread [[ var_11._id_A5BE ]]();

            break;
    }

    self notify( "player_mount_finished", var_7 );
    _id_A3C6( var_14, var_4 );
    self._id_7FBA = common_scripts\utility::_id_0F93( self._id_7FBA, level.player );
    level.player._id_3E14 = undefined;

    if ( var_2 == 0 )
    {
        _id_A2FE();
        return;
    }

    if ( isdefined( var_11._id_113C ) && var_11._id_113C )
    {
        var_14 _meth_805C();
        self attach( level._id_80CD["player_world_body"], "tag_driver" );
    }

    level.player._id_0022 = 0;
    _id_0323::_id_20BD( level.player );
    self _meth_813C();

    if ( isdefined( var_11._id_5410 ) && var_11._id_5410 == "turret" )
    {
        if ( var_1 == 0 )
            _id_031B::_id_30FB( var_3, undefined, 1 );

        var_37 = 0;
        level.player _id_02FA::_id_898A( var_37 );
        level.player._id_3633 = 0;

        if ( 1 )
            var_14 _meth_805C();

        if ( isdefined( var_11._id_A5BA ) )
            thread _id_A2D5( [ var_14 ], [ var_11._id_A5BA ], var_12._id_2961 );

        [var_39, var_40] = _id_031B::_id_43AA( "idle", var_3.classname );

        if ( isdefined( var_40 ) )
            var_3 thread _id_031B::_id_9EEA( [ var_3 ], [ var_40 ], _id_031B::_id_43E4() );

        if ( isdefined( var_11._id_A5B3 ) )
        {
            if ( _func_0C0( var_11._id_A5B3 ) )
                [var_42, var_43, var_44] = _id_40CA( var_11._id_8C6E, var_15, level.player.origin, var_11._id_A5B3, var_11._id_A385, var_11._id_9F46 );
            else
                [var_42, var_43, var_44] = [ var_11._id_A5B3, var_11._id_A385, var_11._id_9F46 ];

            if ( isdefined( var_44 ) )
                var_3 thread _id_031A::_id_85B9( var_44 );
        }

        if ( level.player _meth_85E8() )
        {
            level.player _meth_80EB();
            level._id_9F04 = 0;
        }
        else
            level._id_9F04 = 1;

        thread _id_A376();
        level.player _meth_8057();
        return;
    }

    if ( self _meth_85C3() != "none" )
    {
        level.player _meth_8057();
        level.player notify( "killthread_PlayerLinkToDelta_Delayed" );
    }

    if ( var_0 )
    {
        if ( var_10 == 5 )
        {
            if ( isdefined( var_3 ) )
                var_46 = 0;
            else
                level.player _meth_80F3( self );
        }

        var_47 = var_11._id_A2C5;
        var_48 = var_11._id_A2C6;

        if ( !isdefined( var_47 ) && !isdefined( var_48 ) && isdefined( var_12 ) && isdefined( var_12._id_2961 ) )
        {
            var_47 = self _meth_8181( var_12._id_2961 );
            var_48 = self gettagorigin( var_12._id_2961 );
        }

        if ( !isdefined( var_47 ) && !isdefined( var_48 ) )
        {
            _func_0C8( "1997", "0 0 0" );
            _func_0C8( "2158", "0 0 0" );
            [var_47, var_48] = _id_43B8( var_11, var_12 );
            var_11._id_A2C5 = var_47;
            var_11._id_A2C6 = var_48;
        }

        _func_0C8( "1997", var_47[0] + " " + var_47[1] + " " + var_47[2] );
        _func_0C8( "2158", var_48[0] + " " + var_48[1] + " " + var_48[2] );
    }
    else if ( var_13 )
    {
        level.player _meth_80F3( self );
        _func_0C8( "1997", var_11._id_A2C5[0] + " " + var_11._id_A2C5[1] + " " + var_11._id_A2C5[2] );
        _func_0C8( "2158", var_11._id_A2C6[0] + " " + var_11._id_A2C6[1] + " " + var_11._id_A2C6[2] );
    }
    else
    {
        level.player _meth_80F3( self );
        var_11._id_A2C5 = _func_03C( "1997" );
        var_11._id_A2C7 = _func_03C( "vehCam_origin" );
        var_11._id_A2C6 = _func_03C( "2158" );
    }

    if ( isdefined( var_11._id_0C17 ) && var_11._id_0C17 )
        _id_0321::_id_2FFB( "SCRIPT_SEAT_TO_VEHICLE_INTERIOR", 5.0 );

    if ( self _meth_8564() == "jetbike" )
    {
        self _meth_8448( 1 );
        common_scripts\utility::_id_379A( "jetbike_is_hovering" );
    }
    else if ( self _meth_8564() == "helicopter" )
    {
        if ( isdefined( self._id_4C8E ) )
        {
            level.player._id_4C8E = self._id_4C8E;
            _func_0C8( "3854", self._id_4C8E );
        }
    }

    level.player _meth_834C( 1 );

    if ( isdefined( self _meth_8251() ) )
        self _meth_80B9();

    level.player._id_8060 = getdvarfloat( "2576" );
    _func_0C8( "2576", 0 );

    if ( isdefined( var_11._id_7316 ) )
        thread [[ var_11._id_7316 ]]();

    wait( var_16 );
    thread _id_A376();
}

_id_4068( var_0, var_1 )
{
    var_2 = _id_0324::_id_0E2D( var_0._id_7E7F, var_1 );
    return var_2._id_0AB9;
}

_id_43B8( var_0, var_1 )
{
    var_2 = spawn( "script_model", level.player.origin + ( 0, 0, 100 ) );
    var_2 setmodel( self.model );
    var_2 _meth_805C();
    var_3 = var_2 _meth_8181( "TAG_PLAYER" );
    var_4 = var_2 gettagorigin( "TAG_PLAYER" );
    var_5 = _id_0321::_id_8F82( "player_world_body", var_4, var_3 );
    var_5 _meth_805C();

    if ( isdefined( var_0._id_A5BA ) )
    {
        var_2 thread _id_A2D5( [ var_5 ], [ var_0._id_A5BA ], var_1._id_2961 );
        var_5 _meth_83CC( var_0._id_A5BA, 0.0 );
    }
    else if ( isdefined( var_0._id_A5BB ) )
    {
        var_2 thread _id_A2D6( [ var_5 ], [ var_0._id_A5BB ], var_1._id_2961 );
        var_5 _meth_83CC( var_0._id_A5BB, 0.0 );
        var_5 _meth_8111( var_0._id_A5BB, 1.0 );
    }

    waitframe();
    var_6 = var_5 _meth_8181( "TAG_CAMERA" );
    var_7 = var_5 gettagorigin( "TAG_CAMERA" );
    var_8 = _func_233( var_3 );
    var_9 = _func_110( var_6, var_8 );
    var_9 = ( _func_0DD( var_9[0] ), _func_0DD( var_9[1] ), _func_0DD( var_9[2] ) );
    var_10 = _func_112( var_7 - var_4, var_8 );
    var_11 = var_10 - ( 0, 0, 60 );
    var_2 delete();
    var_5 delete();
    return [ var_9, var_11 ];
}

_id_A34E()
{
    return getdvarint( "scrVeh_allow_inplace_dismount" ) == 1;
}

_id_A376()
{
    self endon( "death" );
    level.player endon( "death" );
    var_0 = _id_42A9();
    var_1 = 0;

    if ( isdefined( var_0._id_0C17 ) )
        var_1 = var_0._id_0C17;

    var_2 = 0;

    if ( isdefined( var_0._id_0C15 ) && _id_A34E() )
        var_2 = var_0._id_0C15;

    var_3 = 0;
    var_4 = _id_02D7::_id_439B( self, _id_A323() );

    if ( isdefined( var_4 ) && var_4.classname != "misc_turret_flak38" )
    {
        var_4 childthread _id_031B::_id_2168();
        var_3 = 1;
        level.player _meth_80D0( &"PLAYER_VEHICLES_TURRETS_DISMOUNT" );
    }

    level.player _meth_82E1( "SecondaryOffhandButtonPressed", "+speed_throw" );

    for (;;)
    {
        if ( var_3 )
            [var_6, var_7] = common_scripts\utility::_id_A70E( level.player, "force_vehicle_dismount", var_4, "turret_hold_button_x" );
        else
            var_6 = level.player common_scripts\utility::_id_A715( "force_vehicle_dismount", "responsive_UseButtonPressed", "SecondaryOffhandButtonPressed", "responsive_dpad_left_released", "player_switch_seats", "change_to_driver_seat", "change_to_turret_seat", "turretownerchange", "disable_vehicle_for_anim" );

        var_8 = undefined;
        var_9 = _id_A323();
        var_4 = _id_02D7::_id_439B( self, var_9 );

        if ( isdefined( var_4 ) )
            var_8 = var_4;
        else
            var_8 = self;

        if ( isdefined( var_6 ) && var_6 == "turretownerchange" && isdefined( level.player _meth_8193() ) && level.player _meth_8193() == var_4 )
            continue;

        if ( isdefined( var_6 ) && level.player._id_3401 == self )
        {
            var_10 = 0;

            if ( var_3 && var_6 == "turret_hold_button_x" )
                var_10 = 1;
            else if ( !var_3 && var_6 == "responsive_UseButtonPressed" )
                var_10 = 1;

            if ( var_10 && var_8 _meth_8562() && ( !isdefined( self._id_0C12 ) || self._id_0C12 == 1 ) || var_6 == "force_vehicle_dismount" )
            {
                if ( !isdefined( level._id_9F04 ) || !level._id_9F04 )
                    level.player _meth_80EC();

                var_11 = self _meth_8564();

                switch ( var_11 )
                {
                    case "offroad":
                        level.player._id_55AD = 1;
                        break;
                    case "tank":
                        level.player._id_5624 = 1;
                        break;
                }

                var_4 = level.player _meth_8193();

                if ( var_6 == "force_vehicle_dismount" )
                {
                    if ( isdefined( var_4 ) )
                        level.player _meth_85E9();

                    var_12 = level.player _meth_8565();

                    if ( isdefined( var_12 ) )
                        level.player _meth_80F4();
                }
                else if ( isdefined( var_4 ) && !level.player _meth_85E8() )
                    continue;

                _id_A3C5( 0 );
                _id_A2CF();
                level.player._id_3633 = 1;
                return;
            }
            else if ( var_1 && var_6 == "responsive_dpad_left_released" )
            {
                _id_A3C5( 2 );
                _id_A2CF();
                return;
            }
            else if ( var_6 == "player_switch_seats" )
            {
                var_13 = _id_7282();

                if ( isdefined( var_13 ) )
                {
                    _id_723E( var_13 );
                    return;
                }
            }
            else if ( var_6 == "change_to_driver_seat" )
            {
                var_13 = 0;

                if ( isdefined( var_13 ) && var_13 != var_9 )
                {
                    _id_723E( var_13 );
                    return;
                }
            }
            else if ( var_6 == "change_to_turret_seat" )
            {
                var_13 = _id_02D7::_id_4191( self.classname );

                if ( isdefined( var_13 ) && var_13 != var_9 )
                {
                    _id_723E( var_13 );
                    return;
                }
            }
            else
            {
                if ( var_2 && _id_A34E() && var_6 == "SecondaryOffhandButtonPressed" )
                {
                    if ( !_id_8B83() )
                    {
                        level.player._id_AA7F._id_76D7 = var_9;
                        _id_A3C5( 4 );
                        level._id_72C6 makeusable();
                        level.player _meth_80D1();
                        _id_A2CF( undefined, 1 );
                        level._id_72C6 _meth_80B3();
                        return;
                    }

                    waitframe();
                    continue;
                }

                if ( var_6 == "scripted_onto_turretmount" )
                {
                    level.player._id_0022 = level.player._id_489A._id_722F;
                    continue;
                }

                if ( var_6 == "disable_vehicle_for_anim" )
                {
                    self notify( "player_dismount" );
                    level.player._id_3401 = undefined;
                    return;
                }
            }
        }
    }
}

_id_A377()
{
    level.player endon( "death" );

    for (;;)
    {
        if ( level.player buttonpressed( "BUTTON_Y" ) )
            level.player notify( "player_switch_seats" );

        waitframe();
    }
}

_id_7282( var_0 )
{
    var_1 = _id_A323();
    var_2 = _id_42AA();

    if ( var_2.size == 1 )
        return;

    var_3 = getarraykeys( var_2 );
    var_4 = common_scripts\utility::_id_0F7E( var_3, var_1 );

    if ( var_4 == var_3.size - 1 )
        return var_3[0];
    else
        return var_3[var_4 + 1];
}

_id_723E( var_0 )
{
    var_1 = undefined;
    level.player notify( "cancel_reload" );
    var_2 = _id_A323();
    level.player._id_20BB = var_2;
    var_3 = _id_42AB( var_2 );

    if ( isdefined( var_3._id_566F ) && var_3._id_566F )
        self _meth_865D( undefined );

    _id_A3A7( var_0 );
    var_4 = level.player _meth_8193();
    var_5 = level.player _meth_8565();

    if ( isdefined( var_4 ) )
        level.player _meth_85E9();
    else if ( isdefined( var_5 ) )
    {
        level.player _meth_80F4();
        var_6 = var_5 _id_42A9();

        if ( isdefined( var_6._id_566F ) && var_6._id_566F )
            var_5 _meth_865D( level.player );
    }

    if ( _id_02D9::_id_55ED( self, var_0 ) )
        var_1 = _id_02D7::_id_439B( self, var_0 );

    if ( isdefined( var_1 ) )
    {
        var_1 _id_10CC();
        thread _id_031B::_id_30FB( var_1 );
    }
    else
        thread _id_A2D0( 1 );
}

_id_762D()
{
    var_0 = level.player _meth_8565();

    if ( isdefined( var_0 ) || _func_279( var_0 ) )
        level.player _meth_80F4();

    level.player._id_3401 = undefined;

    if ( isdefined( level.player._id_8060 ) )
        _func_0C8( "2576", level.player._id_8060 );

    level.player._id_8060 = undefined;

    if ( isdefined( level.player._id_4C8E ) )
        _func_0C8( "3854", level.player._id_4C8E );

    level.player._id_4C8E = undefined;
}

_id_75C0()
{
    if ( isdefined( level.player _meth_83F2() ) )
        level.player _meth_8057();

    if ( isdefined( level.player._id_AA7F ) )
        level.player._id_AA7F delete();

    level._id_67D3 = undefined;
    level.player _id_02FA::_id_898A();
}

_id_A2FE()
{
    level.player notify( "stop_delay_call" );

    if ( isdefined( level.player._id_AA7F ) )
        level.player._id_AA7F notify( "stop_delay_call" );

    level.player _meth_8035( 65, 1.5 );
    _id_762D();
    _id_75C0();
}

_id_A37B( var_0, var_1 )
{
    self _meth_8224( var_0, var_1 );
}

_id_A37C( var_0, var_1 )
{
    level.player endon( "player_shooting_from_jeep_end" );

    for (;;)
    {
        var_2 = var_0 _meth_82F9();
        var_3 = var_2[1] * -5;
        var_4 = self.origin + anglestoforward( self.angles + ( 0, var_3, 0 ) ) * 10000;
        self _meth_8224( var_4, var_1 );
        wait 0.1;
    }
}

_id_A3C5( var_0 )
{
    var_1 = undefined;
    var_2 = undefined;
    var_3 = undefined;
    var_4 = undefined;
    var_5 = 0;
    var_6 = "none";

    if ( isdefined( level.player._id_AA7F._id_7E7E ) && isdefined( level.player._id_AA7F._id_7E7E.model ) && level.player._id_AA7F._id_7E7E.model == "vehicle_usa_tank_sherman_vm_tank_periscope" )
        level.player._id_AA7F._id_7E7E _meth_8414( 0 );

    var_7 = level.player._id_AA7F;
    var_8 = level.player _meth_8193();
    var_9 = self._id_A209;
    var_10 = _id_42A9();
    var_11 = _id_43C6();

    if ( isdefined( var_10._id_566F ) && var_10._id_566F )
        self _meth_865D( undefined );

    level.player notify( "cancel_reload" );
    self notify( "player_dismount" );

    if ( isdefined( var_10._id_113C ) && var_10._id_113C )
        self detach( level._id_80CD["player_world_body"], "tag_driver" );

    if ( var_0 == 2 )
    {
        var_1 = var_10._id_A5A9;
        var_2 = var_10._id_A349;
    }
    else if ( var_0 == 0 )
    {
        if ( isdefined( var_10._id_A5B3 ) )
        {
            if ( isdefined( var_10._id_A5B4 ) && !_id_0328::_id_5650() )
            {
                if ( _func_0C0( var_10._id_A5B4 ) )
                    [var_1, var_2, var_4, var_6] = _id_40CA( var_10._id_8C6E, var_9, level.player.origin, var_10._id_A5B4, var_10._id_A386, var_10._id_9F47 );
                else
                    [var_1, var_2, var_4] = [ var_10._id_A5B4, var_10._id_A386, var_10._id_9F47 ];
            }
            else if ( _func_0C0( var_10._id_A5B3 ) )
                [var_1, var_2, var_4, var_6] = _id_40CA( var_10._id_8C6E, var_9, level.player.origin, var_10._id_A5B3, var_10._id_A385, var_10._id_9F46 );
            else
                [var_1, var_2, var_4] = [ var_10._id_A5B3, var_10._id_A385, var_10._id_9F46 ];
        }
        else
            var_0 = 3;
    }

    _id_762D();

    if ( self.model != self._id_6289 )
        self setmodel( self._id_6289 );

    if ( var_0 != 2 && self _meth_8564() == "helicopter" )
    {
        level.player notify( "force_land_assist_activate" );
        _id_0321::_id_2FFB( "PLAYER_VEHICLES_TURRETS_LAND_ASSIST", 5.0 );
    }

    if ( var_0 != 4 )
        _id_3E4E( var_7, var_1 );

    if ( isdefined( var_8 ) )
    {
        var_16 = 0;

        if ( isdefined( var_1 ) )
        {
            if ( isdefined( var_7 _meth_83F2() ) )
                var_7 _meth_8057();

            _id_A2D4( [ var_7 ], [ var_1 ], var_11._id_2961 );
            var_16 = 1;
        }

        if ( var_16 || var_7 _meth_83F2() == var_8 )
        {
            var_7 _meth_8057();

            if ( isdefined( var_11._id_2961 ) )
                var_7 _meth_8055( self, var_11._id_2961 );
            else
                var_7 _meth_8055( self );
        }

        if ( isdefined( var_1 ) )
        {
            _id_031B::_id_727D( var_8, var_7 );
            self notify( "turret_returned_to_drop_pitch" );
        }
        else
        {
            var_17 = var_8 _meth_80E2();

            if ( isdefined( var_17 ) && var_17 == level.player )
                level.player _meth_85E9();
        }

        thread _id_031B::_id_9F6D( var_8, var_1, "abort_if_no_notetrack" );
    }

    switch ( var_0 )
    {
        case 0:
            var_7 _meth_805B();
            var_18 = level.player _meth_83F2();

            if ( !isdefined( var_18 ) || var_18 != var_7 )
                level.player _meth_807A( var_7, "TAG_PLAYER" );

            if ( isdefined( var_4 ) && isdefined( var_8 ) )
            {
                var_8 thread _id_031A::_id_85BA( var_4 );
                var_8 _meth_8604();
            }

            self notify( "player_dismount_anim_started", var_6 );
            var_5 = _id_A2D6( [ var_7, self, var_8 ], [ var_1, var_2, var_4 ], var_11._id_2961 );

            if ( isdefined( var_4 ) && isdefined( var_8 ) )
                var_8 _meth_8605();

            self notify( "kill_handle_dismount_anim_interrupt" );
            break;
        case 2:
            level.player _id_02FA::_id_898C( 0, undefined, undefined, undefined, undefined, undefined, 0 );
            var_7 _meth_805B();
            level.player _meth_807A( var_7, "TAG_PLAYER" );
            self _meth_8279( self.origin, ( 0, self.angles[1], 0 ), 0, 0, 1 );
            var_5 = _id_A2D6( [ var_7, self ], [ var_1, var_2 ], var_11._id_2961 );
            break;
        case 3:
            var_19 = 0.5;
            level.player common_scripts\utility::_id_A71A( var_19, "killthread_PlayerLinkToDelta_Delayed" );
            var_5 = 1;
            break;
        case 4:
            var_5 = 1;
            break;
    }

    if ( isdefined( var_8 ) )
        thread _id_031B::_id_9F6D( var_8, var_1, "force_immediate_swap" );

    if ( var_0 == 4 )
    {
        var_20 = level.player;
        var_20._id_57CA = 1;
        var_20 notify( "player_shooting_from_jeep_start" );
        var_20 thread _id_9B9C();
        var_20 _meth_8078( var_7, "TAG_PLAYER", 1, 90, 90, 50, 10 );
        var_20 _meth_808C();
        var_20 _meth_848D();
        var_20 _meth_8323();
        waitframe();
        waitframe();
        var_20._id_58CC = var_20 getcurrentweapon();
        var_20 takeweapon( var_20._id_58CC );
        var_20 giveweapon( "m1911_sp_jeep", 0, 1 );
        var_20 _meth_831B( "m1911_sp_jeep" );
        thread _id_A3B0( var_20 );
        var_20 _meth_8326();
        var_20 _meth_848C();
        _id_A398();
        thread _id_A37C( var_20, self _meth_8283() );
        _func_008( 0.4 );
    }
    else
    {
        self notify( "player_dismount_finished", var_6 );
        _id_032E::_id_48DC( var_7, var_1 );
        _id_75C0();

        if ( var_0 == 2 )
        {
            [var_22, var_23] = _id_43C1( level.player );
            level.player _meth_8179( var_22 );
            level.player setorigin( var_23 + ( 0, 0, 5 ) );
            thread _id_A668( var_10._id_75D9 );
        }
        else if ( isdefined( var_10._id_75D9 ) )
            thread [[ var_10._id_75D9 ]]();

        level.player._id_0022 = level.player._id_489A._id_722F;
        _id_A398();
        _id_4877();
    }
}

_id_A3B0( var_0 )
{
    wait 1;
    var_0 _meth_845E( 1 );
}

_id_49D2( var_0, var_1 )
{
    self endon( "kill_handle_dismount_anim_interrupt" );
    self endon( "death" );

    for (;;)
    {
        if ( level.player _id_02FA::_id_7DC1() )
        {
            var_0._id_5425 = 1;
            self notify( "kill_vehicle_anim_loop" );
            break;
        }

        waitframe();
    }
}

_id_A668( var_0 )
{
    self endon( "death" );
    self endon( "kill_wait_interior_move_exit_do_post_dismount" );

    if ( !isdefined( var_0 ) )
        return;

    level.player._id_A348 = self;

    for (;;)
    {
        var_1 = level.player _meth_8551();

        if ( isdefined( var_1 ) )
            break;

        waitframe();
    }

    for (;;)
    {
        var_1 = level.player _meth_8551();

        if ( isdefined( var_1 ) && var_1 != self || !isdefined( var_1 ) )
        {
            if ( self _meth_8564() == "helicopter" )
            {
                level.player notify( "force_land_assist_activate" );
                _id_0321::_id_2FFB( "PLAYER_VEHICLES_TURRETS_LAND_ASSIST", 5.0 );
            }

            thread [[ var_0 ]]();
            level.player._id_A348 = undefined;
            return;
        }

        waitframe();
    }
}

_id_43C1( var_0 )
{
    var_1 = 65;
    var_2 = 45;
    var_3 = 30;
    var_4 = var_0 geteye();
    var_5 = _func_080( var_4, var_4 - ( 0, 0, 500 ), var_0 );
    var_6 = _func_080( var_5, var_5 + ( 0, 0, var_1 ), var_0 );
    var_7 = var_6[2] - var_5[2];

    if ( var_7 >= var_1 )
        return [ "stand", var_5 ];

    if ( var_7 >= var_2 )
        return [ "crouch", var_5 ];

    return [ "prone", var_5 ];
}

_id_4877()
{
    var_0 = level.player geteye();
    var_1 = var_0 - ( 0, 0, 60 );
    var_2 = _func_223( level.player.origin + ( 0, 0, 70 ), level.player.origin, self );

    if ( var_2["fraction"] == 0.0 )
        var_3 = _id_41B6();
    else if ( var_2["fraction"] == 1.0 )
        var_3 = level.player.origin;
    else
        var_3 = var_2["position"];

    if ( isdefined( var_3 ) && var_3[2] > var_1[2] )
        level.player setorigin( var_3, 1 );
}

_id_41B6()
{
    var_0 = undefined;
    var_1 = level.player.angles;
    var_2 = [];
    var_3 = 360 / _func_0AD( 8 );

    for ( var_4 = 0; var_4 < 8; var_4++ )
    {
        var_5 = ( var_1[0], var_1[1] + var_4 * var_3, var_1[2] );
        var_2[var_4] = anglestoforward( var_5 ) * 16.0;
    }

    var_6 = spawnstruct();
    var_7 = _id_4DF7( level.player.origin + ( 0, 0, 60 ), var_2, var_6 );

    foreach ( var_4, var_9 in var_6._id_23DF )
    {
        var_10 = spawnstruct();
        var_7 = _id_4DF7( var_9, var_2, var_10 );

        if ( var_7 )
        {
            var_0 = _func_080( var_9, var_9 - ( 0, 0, 70 ), self );
            break;
        }
    }

    if ( !isdefined( var_0 ) )
    {
        var_4 = var_6._id_8CCF;
        var_9 = var_6._id_4DDE[var_4];
        var_0 = _func_080( var_9, var_9 - ( 0, 0, 70 ), self );
    }

    return var_0;
}

_id_4DF7( var_0, var_1, var_2 )
{
    var_2._id_4DDE = [];
    var_2._id_4DDF = [];
    var_2._id_23DF = [];
    var_2._id_2B7D = -999;
    var_2._id_2B7E = -1;
    var_2._id_8CCE = 999999;
    var_2._id_8CCF = -1;
    var_3 = 1;

    for ( var_4 = 0; var_4 < 8; var_4++ )
    {
        var_5 = var_0 + var_1[var_4];
        var_6 = var_0 + vectornormalize( var_1[var_4] ) * -7.0;
        var_7 = _func_080( var_6, var_5, self );

        if ( !common_scripts\utility::_id_5646( var_7, var_5 ) )
        {
            var_2._id_4DDE[var_4] = var_7;
            var_8 = _func_0E1( var_5, var_7 );
            var_2._id_4DDF[var_4] = var_8;

            if ( var_8 > var_2._id_2B7D )
            {
                var_2._id_2B7D = var_8;
                var_2._id_2B7E = var_4;
            }

            if ( var_8 < var_2._id_8CCE )
            {
                var_2._id_8CCE = var_8;
                var_2._id_8CCF = var_4;
            }

            var_3 = 0;
        }
        else
            var_2._id_23DF[var_4] = var_5;
    }

    return var_3;
}

_id_678D( var_0 )
{
    if ( self.classname == "script_vehicle_corpse" )
        return;

    if ( isdefined( var_0._id_7E7E ) && isdefined( var_0._id_7E7E.model ) && var_0._id_7E7E.model == "vehicle_usa_tank_sherman_vm_tank_periscope" )
        var_0._id_7E7E _meth_8414( 0 );

    var_1 = _id_42A9();

    if ( !isdefined( var_1._id_6293 ) )
    {
        if ( self.model != self._id_6289 )
            self setmodel( self._id_6289 );

        return;
    }

    if ( isdefined( var_0._id_7E7E ) )
        var_0._id_7E7E setmodel( var_1._id_6293 );
    else
        level._id_5968 setmodel( var_1._id_6293 );

    if ( isdefined( var_0._id_7E7E ) && isdefined( var_0._id_7E7E.model ) && var_0._id_7E7E.model == "vehicle_usa_tank_sherman_vm_tank_periscope" )
        var_0._id_7E7E _meth_8414( 1 );
}

_id_6778( var_0 )
{
    if ( isdefined( level._id_67D3 ) )
        level.player _meth_8035( level._id_67D3, 0.5 );
}

_id_6775( var_0 )
{
    level.player _meth_8035( 65, 0.5 );
}

_id_A3C6( var_0, var_1 )
{
    if ( isdefined( var_1 ) )
    {
        if ( !_func_066( var_1, "vm_swap" ) )
            _id_678D( var_0 );
    }
    else
        _id_678D( var_0 );
}

_id_3E55( var_0, var_1 )
{
    if ( isdefined( var_1 ) )
    {
        if ( !_func_066( var_1, "fov_start" ) && !animscripts\notetracks::_id_0EC0( var_1, "fov_" ) )
            _id_6778( var_0 );
    }
    else
        _id_6778( var_0 );
}

_id_3E4E( var_0, var_1 )
{
    if ( isdefined( var_1 ) )
    {
        if ( !_func_066( var_1, "fov_end" ) && !animscripts\notetracks::_id_0EC0( var_1, "fov_reset" ) )
            _id_6775( var_0 );
    }
    else
        _id_6775( var_0 );
}

_id_6773( var_0 )
{
    var_1 = 0.1;

    if ( !isdefined( level.player._id_6772 ) )
    {
        level.player._id_6772 = _func_19B( level.player );
        level.player._id_6772 setshader( "black", 1280, 720 );
        level.player._id_6772._id_00C6 = "fullscreen";
        level.player._id_6772._id_01CA = "fullscreen";
    }

    if ( var_1 > 0 )
    {
        level.player._id_6772.alpha = 1.0;
        level.player._id_6772 fadeovertime( var_1 );
    }

    level.player._id_6772.alpha = 0.0;
    wait( var_1 );
    level.player._id_6772 destroy();
}

_id_6774( var_0 )
{
    var_1 = 0.1;

    if ( !isdefined( level.player._id_6772 ) )
    {
        level.player._id_6772 = _func_19B( level.player );
        level.player._id_6772 setshader( "black", 1280, 720 );
        level.player._id_6772._id_00C6 = "fullscreen";
        level.player._id_6772._id_01CA = "fullscreen";
    }

    if ( var_1 > 0 )
    {
        level.player._id_6772.alpha = 0.0;
        level.player._id_6772 fadeovertime( var_1 );
    }

    level.player._id_6772.alpha = 1.0;
    wait( var_1 );
}

_id_6777( var_0 )
{
    level.player _meth_8035( 50, 1 );
}

_id_6776( var_0 )
{
    level.player _meth_8035( 65, 1 );
}

_id_A2D5( var_0, var_1, var_2, var_3, var_4 )
{
    return _id_A2D7( 0, var_0, var_1, var_2, var_3, var_4 );
}

_id_A2D6( var_0, var_1, var_2, var_3, var_4 )
{
    return _id_A2D7( 1, var_0, var_1, var_2, var_3, var_4 );
}

_id_A2D4( var_0, var_1, var_2, var_3 )
{
    return _id_A2D7( 2, var_0, var_1, var_2, undefined, var_3 );
}

_id_A2D7( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( !isdefined( var_4 ) )
        var_4 = 0.2;

    var_6 = "hack_anim_string_single";

    if ( var_0 == 0 )
        var_6 = "hack_anim_string_loop";

    var_7 = self;

    if ( isdefined( var_5 ) )
        var_7 = var_5;

    var_7 notify( "kill_vehicle_anim_loop" );
    var_8 = undefined;
    var_9 = undefined;
    var_10 = undefined;
    var_11 = [];

    if ( var_1.size == 0 )
        return 1;

    var_12 = [];
    var_13 = [];

    foreach ( var_20, var_15 in var_1 )
    {
        if ( !isdefined( var_15 ) )
            continue;

        var_16 = var_2[var_20];

        if ( isdefined( var_16 ) )
        {
            var_17 = _func_2C2( var_16 );
            var_18 = var_15.model;

            if ( var_15 _id_0323::_id_5845() )
                var_9 = var_15;
            else if ( issubstr( var_15.classname, "misc_turret" ) || isdefined( var_15._id_0EC4 ) && var_15._id_0EC4 == "turret" )
            {
                var_10 = var_15;

                if ( !var_10 _meth_8525() )
                    var_10 _id_10CC();
            }
            else if ( _func_0C1( var_15 ) || isdefined( var_15.headmodel ) )
                var_19 = var_15;
            else if ( _id_565A( var_15 ) )
            {
                var_8 = var_15;
                var_18 = "player_world_body";
            }
            else
                var_18 = var_15.model;

            if ( var_17 )
            {
                var_12[var_12.size] = var_15;
                var_13[var_13.size] = var_16;
            }
            else if ( isdefined( var_15 ) )
            {
                _id_880F( var_0, var_15, var_16, var_18, var_6, var_4 );
                var_11[var_11.size] = var_15;
            }
        }
    }

    if ( isdefined( var_9 ) && !var_9 _id_032A::_id_5651() )
        self _meth_8146( level._id_A30A[self.classname], 1.0, 0.0 );

    var_21 = spawnstruct();
    var_21._id_7E35 = 1;

    if ( var_0 == 0 )
    {
        _id_0DE2( var_12, var_13 );
        var_7 _id_0293::_id_0E1F( var_11, var_6, "kill_vehicle_anim_loop", var_3 );
    }
    else if ( var_0 == 1 )
    {
        thread _id_0DE2( var_12, var_13 );
        thread _id_A2FD( var_9, var_8, var_6, var_21 );
        var_7 _id_0293::_id_0E6E( var_11, var_6, var_3 );
        var_21 notify( "kill_vehicle_destroyed_check" );
    }
    else if ( var_0 == 2 )
    {
        thread _id_0DE2( var_12, var_13, 1 );
        var_7 _id_0293::_id_0E04( var_11, var_6, var_3 );
    }

    foreach ( var_15 in var_11 )
    {
        if ( isdefined( var_15 ) )
        {
            var_15._id_0EC6--;

            if ( var_15._id_0EC6 == 0 )
            {
                if ( var_15._id_0EC5 == "UNDEFINED!!" )
                {
                    var_15._id_0EC4 = undefined;
                    continue;
                }

                var_15._id_0EC4 = var_15._id_0EC5;
            }
        }
    }

    if ( var_21._id_7E35 )
        return 1;
    else
        return 0;
}

_id_565A( var_0 )
{
    var_1 = var_0.model;

    if ( issubstr( var_1, "body" ) || issubstr( var_1, "arms" ) )
        return 1;
    else
        return 0;
}

_id_A2FD( var_0, var_1, var_2, var_3 )
{
    var_3 endon( "kill_vehicle_destroyed_check" );

    if ( !isdefined( var_0 ) && isdefined( var_1 ) )
    {
        var_4 = var_1 _meth_83F2();

        if ( isdefined( var_4 ) && ( var_4 _id_0323::_id_5845() || _func_2C6( var_4.classname, "misc_turret" ) ) )
            var_0 = var_4;
    }

    for (;;)
    {
        if ( _func_279( var_0 ) || isdefined( var_0 ) && var_0.classname == "script_vehicle_corpse" || isdefined( var_1 ) && isdefined( var_1._id_5425 ) && var_1._id_5425 )
        {
            var_1._id_5425 = undefined;
            var_1 _meth_813C();
            var_3._id_7E35 = 0;
            break;
        }

        waitframe();
    }
}

_id_0DE2( var_0, var_1, var_2 )
{
    var_3 = 1.0;

    if ( isdefined( var_2 ) && var_2 )
        var_3 = 0.0;

    foreach ( var_6, var_5 in var_0 )
        var_5 _meth_8140( var_1[var_6], 1.0, 0.2, var_3 );
}

_id_880F( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( !isdefined( var_1._id_0EC5 ) )
    {
        if ( isdefined( var_1._id_0EC4 ) )
            var_1._id_0EC5 = var_1._id_0EC4;
        else
            var_1._id_0EC5 = "UNDEFINED!!";

        var_1._id_0EC6 = 0;
    }

    var_1._id_0EC6++;

    if ( var_0 == 0 )
    {
        level._id_80C5[var_3][var_4] = [];
        level._id_80C5[var_3][var_4][0] = var_2;
    }
    else
        level._id_80C5[var_3][var_4] = var_2;

    level._id_80CB[var_3][var_4] = var_5;
    var_1._id_0EC4 = var_3;
}

_id_2781( var_0 )
{
    if ( !isdefined( var_0 ) )
    {
        var_1 = spawnstruct();
        var_1.origin = self.origin;
        var_1.origin = self.origin;
        return var_1;
    }

    if ( _func_031( var_0 ) )
        var_0 = _id_0321::_id_4417( var_0 );

    var_2 = _func_06D( ( 0, 0, 0 ), ( 0, 0, 0 ), var_0 );
    var_3 = _func_06E( ( 0, 0, 0 ), ( 0, 0, 0 ), var_0 );
    var_4 = _func_111( self.origin, self.angles, var_2, var_3, ( 0, 0, 0 ), ( 0, 0, 0 ) );
    var_1 = spawnstruct();
    var_1.origin = var_4["origin"];
    var_1.angles = var_4["angles"];
    return var_1;
}

_id_43C6()
{
    if ( isdefined( level._id_A31F ) && isdefined( self.classname ) )
        return level._id_A31F[self.classname];

    return undefined;
}

_id_A3A7( var_0, var_1 )
{
    self._id_A20A[var_0] = 1;
    self._id_A209 = var_0;
    self.usedposition_player_interacttag_additional_index = var_1;
}

_id_A323()
{
    return self._id_A209;
}

_id_A398()
{
    self._id_A20A[self._id_A209] = 0;
    self._id_A209 = undefined;
    self.usedposition_player_interacttag_additional_index = undefined;
}

_id_42A9()
{
    if ( !isdefined( self._id_A209 ) )
        return undefined;

    return _id_42AB( self._id_A209 );
}

_id_42AB( var_0 )
{
    if ( isdefined( level._id_A384 ) )
    {
        if ( !isdefined( level._id_A384[self.classname] ) )
            return undefined;
        else
            return level._id_A384[self.classname][var_0];
    }

    return undefined;
}

_id_42AA()
{
    if ( isdefined( level._id_A384 ) )
        return level._id_A384[self.classname];

    return undefined;
}

_id_9B9C()
{
    var_0 = level.player.stats["kills"];
    var_1 = gettime();
    self waittill( "player_shooting_from_jeep_end" );
    var_2 = level.player.stats["kills"] - var_0;
    _func_0F6( self.origin, "script_jeep_shooting: time_shooting %f, kills %d", ( gettime() - var_1 ) / 1000, var_2 );
}

#using_animtree("turret");

_id_10CC()
{
    self _meth_810F( #animtree );
}

#using_animtree("generic_human");

_id_10CB()
{
    self _meth_810F( #animtree );
}

_id_8B83()
{
    return getdvarint( "scrVeh_autoaim_fire" ) == 1;
}

_id_4997( var_0 )
{
    var_1 = self;
    var_1.player = var_0;
    level._id_8ECE = "m1911_sp_jeep";
    level._id_8ED0 = "vm_usa_m1911_base";
    level._id_8ECF = "snowmobile_gun_flash";
    level._id_8ED1 = "snowmobile_gun_shell";
    var_1._id_8ECC = var_1.model;
    var_1._id_8ED4 = 7;
    setdvarifuninitialized( "scrVeh_autoaim_fire", 0 );
    setdvar( "scrVeh_autoaim_fire", 0 );

    while ( !_id_8B83() )
        waitframe();

    var_0 thread _id_33F0( var_1 );
    var_0 thread _id_33EA( var_1, "pullout_anim" );
    var_0 thread _id_33EA( var_1, "fire_anim" );
    var_0 thread _id_33EA( var_1, "reload_anim" );
    var_0 thread _id_33EA( var_1, "putaway_anim" );
    var_0 _id_33EF( var_1 );
}

_id_33F0( var_0 )
{
    var_0 endon( "vehicle_dismount" );
    var_0 endon( "death" );

    for (;;)
    {
        var_1 = _func_0CB( "axis" );
        var_2 = 0.94;
        var_3 = undefined;
        var_4 = _id_0321::_id_85FA( self.origin, 0 );

        foreach ( var_6 in var_1 )
        {
            var_7 = _id_0321::_id_85FA( var_6.origin, 0 );

            if ( distance( var_7, var_4 ) > 1000 )
                continue;

            var_8 = _id_0321::_id_415F( var_4, self.angles, var_7 );

            if ( var_8 > var_2 )
            {
                var_2 = var_8;
                var_3 = var_6;
            }
        }

        self._id_8ECD = var_3;
        wait 0.2;
    }
}

_id_33EF( var_0 )
{
    if ( isdefined( var_0._id_3C6D ) )
        return;

    var_0._id_3C6D = 1;
    thread _id_33E7( var_0 );
}

_id_33E7( var_0 )
{
    var_0 endon( "vehicle_dismount" );
    var_0 endon( "death" );
    var_0 endon( "kill_anims" );
    childthread _id_33EB( var_0 );
}

_id_33EB( var_0 )
{
    thread _id_4998();

    if ( isdefined( level._id_2F55 ) && level._id_2F55 )
        return;

    for (;;)
    {
        var_1 = _id_5607();

        if ( var_1 )
        {
            childthread _id_33EC( var_0 );
            var_0 waittill( "drive_shooting_done" );
        }

        var_0._id_8ED4 = 7;
        waitframe();
    }
}

_id_33EC( var_0 )
{
    wait 0.2;
    var_0 attach( level._id_8ED0, "TAG_HOOD_FX" );
    var_0._id_48CE = 1;
    wait 0.1;
    var_0 notify( "pullout_done" );
    var_0._id_8ED5 = 0.2;

    for (;;)
    {
        if ( var_0._id_8ED5 <= 0.0 )
            break;

        var_1 = _id_5607();

        if ( var_1 && var_0._id_8ED4 > 0 )
        {
            _id_33E9( var_0 );
            self.stats["shots_fired"]++;
            wait 0.15;
            var_0._id_8ED4 = var_0._id_8ED4 - 1;
            var_0._id_8ED5 = 0.2;
        }
        else if ( var_0._id_8ED4 <= 0 )
        {
            wait 0.5;
            var_0._id_8ED4 = 7;
            var_0._id_8ED5 = 0.2;
        }
        else
            var_0._id_8ED5 = var_0._id_8ED5 - 0.05;

        waitframe();
    }

    wait 0.1;
    var_0 detach( level._id_8ED0, "TAG_HOOD_FX" );
    var_0._id_48CE = undefined;
    wait 0.2;
    var_0 notify( "putaway_done" );
    var_0 notify( "drive_shooting_done" );
}

_id_33E6( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_0 endon( var_2 );

    for (;;)
    {
        var_6 = var_0 _meth_828B() * -1.0;
        var_6 = clamp( var_6, -1.0, 1.0 );

        if ( var_6 >= 0.0 )
        {
            var_7 = 0.001;
            var_8 = -0.999 * var_6 + 1.0;
            var_9 = 0.999 * var_6 + 0.001;
        }
        else
        {
            var_7 = -0.999 * var_6 + 0.001;
            var_8 = 0.999 * var_6 + 1.0;
            var_9 = 0.001;
        }

        waitframe();
    }
}

_id_33E9( var_0 )
{
    var_1 = level.player geteye();

    if ( isalive( self._id_8ECD ) )
        var_2 = self._id_8ECD geteye();
    else
    {
        var_3 = level.player _meth_8566();
        var_4 = anglestoforward( var_3 );
        var_2 = var_1 + var_4 * 1500;
    }

    self _meth_809F( "damage_light" );
    _func_1B5( level._id_8ECE, var_1, var_2, self );
}

_id_5607()
{
    return level._id_1384;
}

_id_4998()
{
    level.player _meth_82E1( "startShoot", "+smoke" );
    level.player _meth_82E1( "stopShoot", "-smoke" );

    for (;;)
    {
        level._id_1384 = 0;
        level.player waittill( "startShoot" );
        level._id_1384 = 1;
        level.player waittill( "stopShoot" );
    }
}

_id_33EA( var_0, var_1 )
{
    var_0 endon( "vehicle_dismount" );
    var_0 endon( "death" );

    for (;;)
    {
        var_0 waittill( var_1, var_2 );
        var_3 = getsubstr( var_2, 0, 3 );

        if ( var_3 == "ps_" )
        {
            var_4 = getsubstr( var_2, 3 );
            continue;
        }
    }
}

_id_21A6( var_0 )
{
    self endon( var_0 );
    self waittill( "death", var_1, var_2, var_3 );
    _id_4A96();
}

_id_4A96()
{
    thread _id_5422();
}

_id_5422()
{
    waitframe();
    waitframe();

    if ( _func_0C4( level.player ) || level.player _meth_85F0() || level.player _meth_8563() )
    {
        if ( isdefined( level.player _meth_8565() ) )
        {
            level.player _meth_80F4();
            waitframe();
        }

        if ( isdefined( level.player _meth_8193() ) )
        {
            level.player _meth_85E9();
            waitframe();
        }

        level.player _meth_8057();
        level.player _id_02FA::_id_898A();
        level.player setorigin( level.player.origin + ( 0, 0, 150 ) );
    }
}
