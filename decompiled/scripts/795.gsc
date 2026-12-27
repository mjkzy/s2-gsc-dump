// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_43E4()
{
    return "TAG_AIM";
}

_id_30FB( var_0, var_1, var_2 )
{
    level.player._id_9F2D = 1;
    level.player._id_9F2C = self;
    self._id_9EED = "mount";

    if ( !isdefined( var_1 ) )
        var_1 = 0;

    if ( !isdefined( var_2 ) )
        var_2 = 0;

    var_0 notify( "cancel_thread_make_turret_unusable_by_ai" );

    if ( var_2 == 0 )
    {
        if ( _id_02D9::_id_564E( var_0 ) )
        {
            while ( level.player _id_032E::_id_55B4() )
                waitframe();

            var_3 = _id_02D9::_id_43A6();

            if ( isdefined( var_3 ) )
            {
                _id_0331::_id_A3A7( var_3 );
                _id_0331::_id_A2D0( undefined, 1 );
                level.player._id_AA7F _meth_8055( var_0, "TAG_PLAYER" );
            }
            else
            {

            }
        }
        else
            _id_9EE3( var_1 );
    }

    level.player _meth_8057();
    level.player notify( "killthread_PlayerLinkToDelta_Delayed" );

    if ( var_0 _id_5630( "mount" ) )
        var_0._id_9EED = "undefined";

    var_0 _meth_8093( level.player );
    var_0 thread _id_7276();
    var_0 thread _id_9F27();
    thread _id_A677( var_0 );
}

_id_9EE3( var_0 )
{
    var_1 = 0.2;
    var_2 = undefined;
    var_3 = undefined;
    var_4 = 0;
    var_5 = undefined;
    var_6 = undefined;

    if ( !isdefined( var_0 ) )
        var_0 = 0;

    level.player _id_02FA::_id_898C( 0, undefined, undefined, undefined, undefined, undefined, 0 );
    var_7 = _id_0321::_id_8F82( "player_world_arms" );
    var_7 _meth_805C();
    level.player._id_AA7F = var_7;

    if ( var_0 )
        [var_2, var_3] = _id_43AA( "plant_and_enter", self.classname );
    else
        [var_2, var_3] = _id_43AA( "enter", self.classname );

    var_4 = self _meth_8562();

    if ( isdefined( var_2 ) )
    {
        [var_5, var_6] = _id_9EE9( self, 1 );
        _id_9EE8( [ var_5, var_6 ], [ var_7, self ], [ var_2, var_3 ] );
    }

    self._id_6C59 = self _meth_85E7();

    if ( isdefined( var_3 ) )
        thread _id_031A::_id_85BA( var_3 );
    else
        self _meth_85A9( 0 );

    if ( level.player _meth_8178() == "prone" )
    {
        level.player._id_9F4C = 1;
        self _meth_80B3();
        level.player _meth_8179( "stand" );
        wait 0.2;
    }

    if ( isdefined( var_2 ) )
        var_6 _id_0331::_id_30C2( var_7, var_1, var_2, 0 );

    if ( self _meth_8562() == 0 && var_4 )
        self makeusable();

    self _meth_8132();
    self _meth_805B();

    if ( isdefined( var_2 ) )
    {
        _id_9F70( self );
        self _meth_8604();
        var_11 = _id_9EEC( [ var_5, var_6 ], [ var_7, self ], [ var_2, var_3 ] );
        var_7 _meth_8055( self, "TAG_AIM" );
        self _meth_8605();

        if ( isdefined( var_5 ) )
            var_5 delete();

        if ( isdefined( var_6 ) )
            var_6 delete();
    }

    level.player _id_02FA::_id_898A();

    if ( 1 )
        var_7 _meth_805C();

    [var_13, var_14] = _id_43AA( "idle", self.classname );

    if ( isdefined( var_13 ) )
        thread _id_9EEA( [ var_7, self ], [ var_13, var_14 ], "TAG_AIM" );

    thread _id_9F38();
    level.player _meth_8057();
}

_id_9F38()
{
    var_0 = undefined;
    self endon( "death" );
    level.player endon( "death" );
    var_1 = level.player._id_AA7F;
    childthread _id_2166( level.player._id_9F4C );

    for (;;)
    {
        var_2 = common_scripts\utility::_id_A715( "turret_hold_button_x", "turret_pickup_turret", "turret_tap_button_y", "turret_tap_button_x_exit", "turret_press_r", "turret_tap_button_b", "turret_hold_button_y", "turret_released_button_y", "turret_press_l" );

        if ( isdefined( self ) && ( isdefined( level.player._id_9EE4 ) && !level.player._id_9EE4 == 0 && !level.player _meth_85E8() ) )
            continue;

        level.player notify( "cancel_reload" );

        if ( var_2 == "turret_hold_button_y" )
        {
            if ( _id_031C::_id_5634( self ) )
            {
                self._id_9EED = "pickup";
                self notify( "turret_pickup_turret" );
            }
            else
                continue;
        }
        else
        {
            self._id_9EED = "dismount";
            thread _id_2FA5();
        }

        level.player._id_9F29 = undefined;

        if ( isdefined( level.player _meth_8193() ) )
            level.player _meth_85E9();

        level.player _id_02FA::_id_898C( 0, undefined, undefined, undefined, undefined, undefined, 0 );
        var_1 _meth_805B();
        level.player _meth_807A( var_1, "TAG_PLAYER" );
        self notify( "turret_player_dismount" );
        [var_4, var_5] = _id_43AA( "exit", self.classname );

        if ( isdefined( var_4 ) )
            var_0 = _id_9EEB( [ var_1, self ], [ var_4, var_5 ], "TAG_AIM" );

        _id_9F6D( self );
        level.player _meth_848C();
        _id_0331::_id_75C0();
        _id_0331::_id_4877();
        self._id_9EED = "undefined";
        self notify( "turret_monitor_dismount_finished" );

        if ( isdefined( self._id_3487 ) )
            self _meth_85A9( self._id_3487 );

        level.player._id_9F4C = 0;
        return;
        waitframe();
    }
}

_id_2FA5()
{
    self endon( "endon" );
    self _meth_8133();
    self _meth_80B3();

    for (;;)
    {
        if ( !level.player _meth_8341() )
            break;

        waitframe();
    }

    self _meth_8132();
    self makeusable();
}

_id_A677( var_0 )
{
    self notify( "wait_till_player_dismounted" );
    self endon( "wait_till_player_dismounted" );

    for (;;)
    {
        if ( !isalive( var_0 ) )
            break;

        var_1 = var_0 _meth_80E2();

        if ( !isdefined( var_1 ) || var_1 != level.player )
            break;

        waitframe();
    }

    waitframe();
    level.player notify( "killthread_PlayerLinkToDelta_Delayed" );
    level.player._id_9F2D = undefined;
    level.player._id_9F2C = undefined;
}

_id_7276()
{
    self endon( "death" );
    self endon( "turret_player_dismount" );
    level.player endon( "death" );

    for (;;)
    {
        [var_1, var_2] = common_scripts\utility::_id_A70E( self, "turret_fire", self, "turretownerchange", self, "turret_deactivate" );

        if ( var_1 == "turret_fire" )
        {
            var_3 = level.player._id_AA7F;

            if ( !isdefined( var_3 ) )
                return;

            thread _id_3BD1( var_3, self );
        }

        _id_A76A( "reload" );
        var_4 = self _meth_80E2();

        if ( !isdefined( var_4 ) || var_4 != level.player )
            return;
    }
}

_id_3BD1( var_0, var_1 )
{
    var_2 = 0;
    self notify( "kill_fire_then_idle_if_non_looping_anim" );
    self endon( "death" );
    self endon( "turret_player_dismount" );
    level.player endon( "death" );

    if ( 1 )
        var_0 _meth_805C();

    [var_4, var_5] = _id_43AA( "fire", self.classname );

    if ( isdefined( var_4 ) || isdefined( var_5 ) )
    {
        if ( isdefined( var_5 ) && self _meth_8526( var_5 ) || isdefined( var_4 ) && var_0 _meth_8526( var_4 ) )
        {
            if ( isdefined( var_5 ) && self _meth_814B( var_5 ) > 0.0 || isdefined( var_4 ) && var_0 _meth_814B( var_4 ) > 0.0 )
                return;

            thread _id_9EEA( [ var_0, self ], [ var_4, var_5 ], "TAG_AIM", 0.0 );

            while ( level.player _meth_8342() && isdefined( self _meth_80E2() ) && level.player getweaponammoclip( self._id_01D1 ) > 0 )
                waitframe();

            self waittillmatch( "looping anim", "end" );
            [var_7, var_8] = _id_43AA( "fire_loop_end", self.classname );

            if ( !isdefined( var_7 ) && isdefined( var_4 ) )
                var_0 _meth_813D( var_4, 0.0 );

            if ( !isdefined( var_8 ) && isdefined( var_5 ) )
                self _meth_813D( var_5, 0.0 );

            self endon( "kill_fire_then_idle_if_non_looping_anim" );

            if ( ( isdefined( var_7 ) || isdefined( var_8 ) ) && ( !isdefined( self._id_9EED ) || self._id_9EED != "reload" ) )
                _id_9EEB( [ var_0, self ], [ var_7, var_8 ], "TAG_AIM", 0.0 );
        }
        else
        {
            self endon( "kill_fire_then_idle_if_non_looping_anim" );
            _id_9EEB( [ var_0, self ], [ var_4, var_5 ], "TAG_AIM", 0.0 );
        }

        [var_10, var_11] = _id_43AA( "idle", self.classname );

        if ( isdefined( var_10 ) && ( !isdefined( self._id_9EED ) || self._id_9EED != "reload" ) )
            thread _id_9EEA( [ var_0, self ], [ var_10, var_11 ], "TAG_AIM", 0.0 );
    }
}

_id_9F27()
{
    self endon( "death" );

    if ( !_id_031A::_id_9EE5( self ) )
        return;

    if ( !self _meth_80D8() )
        return;

    if ( 0 )
    {

    }

    if ( !level.player _meth_85E8() )
        level.player._id_9EE4 = 1;
    else
        level.player._id_9EE4 = 0;

    level.player _meth_80EB();
    level.player _meth_82E1( "turret_reload_release_x", "-useReload" );

    for (;;)
    {
        [var_1, var_2] = common_scripts\utility::_id_A70E( level.player, "turret_reload_release_x", self, "turretownerchange", self, "turret_deactivate", self, "turret_player_dismount" );

        if ( var_1 == "turret_reload_release_x" && !_id_5630( "dismount" ) )
        {
            if ( ( _id_031A::_id_46F2() > 0 || self _meth_80D9() ) && _id_031A::_id_46F1() != _func_1A3( self._id_01D1 ) )
            {
                thread _id_730D( level.player );
                _id_A76A( "reload" );
            }
        }

        var_3 = self _meth_80E2();

        if ( !isdefined( var_3 ) || var_3 != level.player || _id_5630( "dismount" ) )
        {
            if ( level.player._id_9EE4 == 0 )
                level.player _meth_80EC();

            level.player._id_9EE4 = undefined;
            return;
        }
    }
}

_id_9F26()
{
    if ( !isdefined( self ) )
        return;

    var_0 = _id_031C::_id_439F( self.classname );

    if ( !isdefined( var_0 ) )
        return;

    if ( !isdefined( var_0._id_0B68 ) && !isdefined( var_0._id_0B69 ) && !isdefined( var_0._id_0B6A ) && !isdefined( var_0._id_0B6B ) && !isdefined( var_0._id_0B5D ) )
        return;

    var_1 = getdvarfloat( "2413" );
    var_2 = getdvarfloat( "1931" );
    var_3 = getdvarfloat( "4063" );
    var_4 = getdvarfloat( "1550" );
    var_5 = getdvarfloat( "4113" );

    for (;;)
    {
        var_6 = common_scripts\utility::_id_A715( "turretownerchange", "death" );

        if ( var_6 == "death" )
            return;

        var_7 = self _meth_80E2();

        if ( !isdefined( var_7 ) || !isplayer( var_7 ) )
            continue;

        if ( isdefined( var_0._id_0B68 ) )
            _func_0C8( "2413", var_0._id_0B68 );

        if ( isdefined( var_0._id_0B69 ) )
            _func_0C8( "1931", var_0._id_0B69 );

        if ( isdefined( var_0._id_0B6A ) )
            _func_0C8( "4063", var_0._id_0B6A );

        if ( isdefined( var_0._id_0B6B ) )
            _func_0C8( "1550", var_0._id_0B6B );

        if ( isdefined( var_0._id_0B5D ) )
            _func_0C8( "4113", var_0._id_0B5D );

        for (;;)
        {
            var_6 = common_scripts\utility::_id_A715( "turretownerchange", "death" );

            if ( isdefined( var_0._id_0B68 ) )
                _func_0C8( "2413", var_1 );

            if ( isdefined( var_0._id_0B69 ) )
                _func_0C8( "1931", var_2 );

            if ( isdefined( var_0._id_0B6A ) )
                _func_0C8( "4063", var_3 );

            if ( isdefined( var_0._id_0B6B ) )
                _func_0C8( "1550", var_4 );

            if ( isdefined( var_0._id_0B5D ) )
                _func_0C8( "4113", var_5 );

            if ( var_6 == "death" )
                return;

            break;
            waitframe();
        }
    }
}

_id_43AA( var_0, var_1 )
{
    var_2 = undefined;
    var_3 = undefined;
    var_4 = _id_031C::_id_439F( var_1 );

    switch ( var_0 )
    {
        case "enter":
            var_2 = _id_031A::_id_40A2( var_4._id_726C );
            var_3 = _id_031A::_id_40A3( var_4._id_9F0B );
            break;
        case "idle":
            var_2 = _id_031A::_id_40A2( var_4._id_72A6 );
            var_3 = _id_031A::_id_40A3( var_4._id_9F2B );
            break;
        case "exit":
            var_2 = _id_031A::_id_40A2( var_4._id_7270 );
            var_3 = _id_031A::_id_40A3( var_4._id_9F10 );
            break;
        case "pickup":
            var_2 = _id_031A::_id_40A2( var_4._id_72FC );
            var_3 = _id_031A::_id_40A3( var_4._id_9F42 );
            break;
        case "plant":
            var_2 = _id_031A::_id_40A2( var_4._id_72FE );
            var_3 = _id_031A::_id_40A3( var_4._id_9F44 );
            break;
        case "plant_and_enter":
            var_2 = _id_031A::_id_40A2( var_4._id_72FD );
            var_3 = _id_031A::_id_40A3( var_4._id_9F43 );
            break;
        case "fire":
            var_2 = _id_031A::_id_40A2( var_4._id_7275 );
            var_3 = _id_031A::_id_40A3( var_4._id_9F13 );
            break;
        case "fire_loop_end":
            var_2 = _id_031A::_id_40A2( var_4._id_7277 );
            var_3 = _id_031A::_id_40A3( var_4._id_9F14 );
            break;
        case "reload":
            var_2 = _id_031A::_id_40A2( var_4._id_730E );
            var_3 = _id_031A::_id_40A3( var_4._id_9F4E );
    }

    return [ var_2, var_3 ];
}

_id_43AB( var_0, var_1 )
{
    var_2 = _id_031C::_id_439F( var_0.classname );

    if ( !isdefined( var_1 ) )
        var_1 = 0;

    if ( var_1 && !isdefined( var_2._id_646B ) )
        return undefined;

    if ( isdefined( var_2._id_3A0D ) && var_2._id_3A0D != "" )
    {
        var_3 = var_2._id_3A0D;

        if ( getdvarint( "turret_mp_weapon_plant" ) && ( _id_028D::_id_43DC( var_3 ) == "SCRIPTED_ALTSWITCH" || _id_028D::_id_43DC( var_3 ) == "NATIVE_DPAD_LEFT" ) )
            var_3 = _id_0334::_id_40D7( var_3 );

        return var_3;
    }
    else
        return undefined;
}

_id_43AC( var_0 )
{
    var_1 = _id_031C::_id_439F( var_0.classname );

    if ( isdefined( var_1._id_3A0E ) && var_1._id_3A0E != "" )
        return var_1._id_3A0E;
    else
        return undefined;
}

_id_9F70( var_0, var_1 )
{
    var_0 endon( "death" );
    self endon( "death" );
    var_2 = _id_031C::_id_439F( var_0.classname );

    if ( isdefined( var_2 ) && isdefined( var_2._id_A4B2 ) )
    {
        if ( isdefined( var_1 ) && _func_066( var_1, "vm_swap" ) )
        {
            var_3 = _func_067( var_1, "vm_swap" );

            if ( isdefined( var_3 ) && isdefined( var_3[0] ) )
            {
                var_4 = _func_065( var_1 ) * var_3[0];
                wait( var_4 );
            }
        }

        if ( getdvarint( "turret_mantle_plant" ) || getdvarint( "turret_prone_plant" ) || getdvarint( "turret_clip_plant" ) )
        {
            if ( isdefined( var_2._id_5FD1 ) && isdefined( var_2._id_5FD2 ) && var_0.model == var_2._id_5FD2 )
                var_0 setmodel( var_2._id_5FD1 );
            else if ( var_0.model == var_0._id_6289 )
                var_0 setmodel( var_2._id_A4B2 );
        }
        else
            var_0 setmodel( var_2._id_A4B2 );
    }
}

_id_9F6D( var_0, var_1, var_2 )
{
    var_0 endon( "death" );
    self endon( "death" );

    if ( !isdefined( var_2 ) )
        var_2 = "";

    var_3 = _id_031C::_id_439F( var_0.classname );

    if ( isdefined( var_3 ) && isdefined( var_3._id_A4B2 ) && isdefined( var_0._id_6289 ) )
    {
        if ( var_2 != "force_immediate_swap" )
        {
            if ( isdefined( var_1 ) && _func_066( var_1, "vm_swap" ) )
            {
                var_4 = _func_067( var_1, "vm_swap" );

                if ( isdefined( var_4 ) && isdefined( var_4[0] ) )
                {
                    var_5 = _func_065( var_1 ) * var_4[0];
                    wait( var_5 );
                }
            }
            else if ( var_2 == "abort_if_no_notetrack" )
                return;
        }

        if ( getdvarint( "turret_mantle_plant" ) || getdvarint( "turret_prone_plant" ) || getdvarint( "turret_clip_plant" ) )
        {
            if ( isdefined( var_3._id_5FD1 ) && isdefined( var_3._id_5FD2 ) && var_0.model == var_3._id_5FD1 )
                var_0 setmodel( var_3._id_5FD2 );
            else
                var_0 setmodel( var_0._id_6289 );
        }
        else
            var_0 setmodel( var_0._id_6289 );
    }
}

_id_49B9( var_0 )
{
    self endon( "death" );
    level.player endon( "kill_thread_handle_cancel_reload" );
    level.player waittill( "cancel_reload" );
    thread _id_3BA2( var_0 );
}

_id_3BA2( var_0 )
{
    level.player notify( "kill_thread_handle_cancel_reload" );

    if ( _id_5630( "reload" ) )
        self._id_9EED = "undefined";

    level.player._id_55F5 = 0;
    self _meth_8175();

    if ( isdefined( var_0 ) )
        self _meth_85A6( 0 );
}

_id_730D( var_0 )
{
    level.player endon( "cancel_reload" );
    level.player._id_9F29 = undefined;
    var_1 = level.player._id_AA7F;
    var_2 = _id_031C::_id_439F( self.classname );
    [var_4, var_5] = _id_43AA( "reload", self.classname );
    thread _id_49B9( var_4 );
    self _meth_8158();
    self._id_9EED = "reload";
    self notify( "turret_reload" );
    level.player._id_55F5 = 1;

    if ( isdefined( var_4 ) && isdefined( var_1 ) )
    {
        self _meth_85A6( 1 );
        level.player _meth_85E9();
        level.player _id_02FA::_id_898C( 0, undefined, 1, undefined, undefined, undefined, 0 );
        _id_9EE7( [ var_1 ], [ var_4 ], "TAG_AIM" );
        level.player _meth_807B( var_1, "TAG_PLAYER", 0.0 );
        var_1 _meth_805B();
        _id_9EEB( [ var_1, self ], [ var_4, var_5 ], "TAG_AIM" );
        var_1 _meth_805C();
        level.player _id_02FA::_id_898A();
        level.player _meth_8057();
        self _meth_8093( level.player );
        self _meth_85A6( 0 );
        [var_7, var_8] = _id_43AA( "idle", self.classname );

        if ( 1 )
            var_1 _meth_805C();

        if ( isdefined( var_7 ) )
            thread _id_9EEA( [ var_1, self ], [ var_7, var_8 ], "TAG_AIM" );
    }
    else
    {
        _func_18C( "Reloading Turret" );
        wait 2;
    }

    _id_031A::_id_30E0();
    _id_3BA2( var_4 );
}

_id_7CAC( var_0 )
{
    var_0 common_scripts\utility::_id_0617();
}

_id_9EEB( var_0, var_1, var_2, var_3 )
{
    var_4 = _id_0331::_id_A2D6( var_0, var_1, var_2, var_3 );
}

_id_9EE9( var_0, var_1 )
{
    if ( !isdefined( var_1 ) )
        var_1 = 1;

    var_2 = undefined;
    var_3 = undefined;
    var_4 = _id_031C::_id_439F( var_0.classname );

    if ( isdefined( var_4 ) && isdefined( var_4._id_60AB ) )
        var_2 = var_4._id_60AB;
    else
    {

    }

    if ( !isdefined( var_2 ) )
        var_2 = self.model;

    var_3 = "TAG_TURRET";
    var_5 = "TAG_AIM";
    var_6 = "TAG_AIM";
    var_7 = undefined;
    var_8 = undefined;
    var_9 = undefined;
    var_10 = undefined;

    if ( 1 )
    {
        var_8 = spawn( "script_model", ( 0, 0, 0 ) );
        var_8 setmodel( var_2 );
        var_7 = var_8 gettagorigin( var_6 ) - var_8 gettagorigin( var_3 );

        if ( var_1 && self _meth_85E5() != 0 )
        {
            var_11 = spawn( "script_model", var_0.origin );
            var_11 setmodel( var_0.model );
            var_11.angles = var_0.angles;
            [var_9, var_10] = _id_02FA::_id_9890( var_8, var_5, var_11, var_5 );
            var_11 delete();
        }
        else
            [var_9, var_10] = _id_02FA::_id_9890( var_8, var_5, var_0, var_5 );
    }

    if ( !isdefined( var_2 ) || var_0.model == var_2 )
    {
        var_14 = common_scripts\utility::_id_8FFC();
        var_14.origin = var_9;
        var_14.angles = var_10;
        var_8 delete();
        return [ var_14, var_14 ];
    }
    else
    {
        var_15 = undefined;
        var_15 = common_scripts\utility::_id_8FFC();
        var_15.origin = var_0.origin + var_7;
        var_15.angles = var_8.angles;
        var_16 = common_scripts\utility::_id_8FFC();
        var_16.origin = var_9;
        var_16.angles = var_10;
        var_8 delete();
        return [ var_15, var_16 ];
    }
}

_id_9EE8( var_0, var_1, var_2 )
{
    return _id_9EE6( var_0, var_1, var_2, "anim_first_frame" );
}

_id_9EEC( var_0, var_1, var_2 )
{
    return _id_9EE6( var_0, var_1, var_2, "anim_single" );
}

_id_9EE6( var_0, var_1, var_2, var_3 )
{
    var_4 = undefined;
    var_5 = var_1[0];
    var_6 = var_2[0];
    var_7 = var_1[1];
    var_8 = var_2[1];
    var_9 = "vm_usa_m1919_post_turret";
    var_10 = "TAG_TURRET";
    var_11 = "TAG_AIM";

    if ( var_7.model == var_9 )
    {
        var_12 = var_0[0];

        if ( var_3 == "anim_first_frame" )
            var_12 _id_9EE7( [ var_5 ], [ var_6 ] );
        else if ( var_3 == "anim_single" )
            var_4 = var_12 _id_9EEB( [ var_5, var_7 ], [ var_6, var_8 ] );
    }
    else
    {
        var_13 = var_0[0];
        var_14 = var_0[1];

        if ( var_3 == "anim_first_frame" )
            var_14 _id_9EE7( [ var_5 ], [ var_6 ] );
        else if ( var_3 == "anim_single" )
        {
            var_13 thread _id_9EEB( [ var_7 ], [ var_8 ] );
            var_4 = var_14 _id_9EEB( [ var_5 ], [ var_6 ] );
        }
    }

    return var_4;
}

_id_9EE7( var_0, var_1, var_2 )
{
    var_3 = _id_0331::_id_A2D4( var_0, var_1, var_2 );
}

_id_9EEA( var_0, var_1, var_2, var_3 )
{
    var_4 = _id_0331::_id_A2D5( var_0, var_1, var_2, var_3 );
}

_id_2168()
{
    self endon( "death" );
    level.player endon( "death" );
    self endon( "turret_monitor_dismount_finished" );

    for (;;)
    {
        if ( level.player _meth_8341() )
        {
            waitframe();
            continue;
        }

        break;
    }

    var_0 = 0;
    var_1 = getdvarint( "5107" ) - 50;

    for (;;)
    {
        if ( level.player _meth_8341() )
            var_0++;
        else
            var_0 = 0;

        if ( var_0 * 0.05 > var_1 / 1000 && self _meth_8562() )
        {
            self notify( "turret_hold_button_x" );
            return;
        }

        waitframe();
    }
}

_id_2166( var_0 )
{
    self endon( "death" );
    level.player endon( "death" );
    self endon( "turret_monitor_dismount_finished" );
    var_1 = 0;

    for (;;)
    {
        if ( level.player _id_02FA::_id_7DC0() )
            self notify( "turret_tap_button_b" );
        else if ( level.player _meth_8344() )
            self notify( "turret_press_r" );
        else if ( level.player _meth_83C1() )
            self notify( "turret_press_l" );
        else if ( level.player _meth_83E4() )
            self notify( "turret_press_a" );
        else if ( level.player _id_02FA::_id_7DC9() )
            self notify( "turret_released_button_y" );
        else if ( level.player _id_02FA::_id_956F() )
            self notify( "turret_hold_button_y" );

        waitframe();
    }
}

_id_2167()
{
    self endon( "death" );
    level.player endon( "death" );
    self endon( "turret_monitor_dismount_finished" );
    var_0 = 0;

    for (;;)
    {
        if ( level.player _meth_84F1() )
            self notify( "turret_hold_button_b" );

        waitframe();
    }
}

_id_3099()
{
    var_0 = 0.2;
    var_1 = undefined;
    var_2 = self.classname;

    if ( !isdefined( var_1 ) )
        var_1 = _id_0321::_id_8F82( "player_world_arms", self.origin, self.angles );
    else
        var_1 = level.player._id_AA7F;

    level.player _id_02FA::_id_898C( undefined, undefined, undefined, undefined, undefined, undefined, 0 );
    [var_4, var_5] = _id_43AA( "plant", var_2 );
    _id_0331::_id_30C2( var_1, var_0, var_4, 1, "TAG_AIM" );
    _id_0331::_id_A2D6( [ var_1, self ], [ var_4, var_5 ], "TAG_AIM" );
    level.player _meth_8057();
    level.player _id_02FA::_id_898A();
    level.player _id_0331::_id_4877();
    var_1 delete();
}

_id_A76A( var_0 )
{
    waittillframeend;

    for (;;)
    {
        if ( _id_5630( var_0 ) )
        {
            waitframe();
            continue;
        }

        break;
    }
}

_id_5630( var_0 )
{
    return isdefined( self._id_9EED ) && self._id_9EED == var_0;
}

_id_727D( var_0, var_1 )
{
    var_2 = undefined;
    var_0._id_50D1 = 1;
    var_3 = level.player _meth_85E8();
    level.player _meth_80EB();
    level.player _id_02FA::_id_898C( 0, undefined, undefined, undefined, undefined, undefined, 0 );
    var_4 = _func_0AE( var_0 _meth_85A3() );
    var_5 = _func_0AE( var_0 _meth_85A4() );
    var_6 = _func_0AE( var_0 _meth_84BB() );
    var_7 = _func_0AE( var_0 _meth_84BC() );
    var_8 = _func_0DD( var_0 _meth_85E7() );
    var_9 = _func_0DD( var_0 _meth_85E6() );

    if ( var_8 != 0 || var_9 != 0 )
    {
        var_2 = common_scripts\utility::_id_8FFC();
        var_2.origin = var_0.origin;
        var_10 = ( var_8, var_9, 0 );
        var_11 = _func_110( var_0.angles, var_10 );
        var_2.angles = var_11;
        var_2 _meth_8055( var_0 );

        if ( var_8 != 0 )
        {
            if ( var_8 > 0 )
                var_6 = var_6 - _func_0AE( var_8 );
            else
                var_7 = var_7 - _func_0AE( var_8 );
        }

        if ( var_9 != 0 )
        {
            if ( var_9 > 0 )
                var_5 = var_5 - _func_0AE( var_9 );
            else
                var_4 = var_4 - _func_0AE( var_9 );
        }

        level.player _meth_8077( var_2, "TAG_ORIGIN", 1.0, var_5, var_4, var_6, var_7 );
    }
    else
        level.player _meth_8077( var_0, "TAG_TURRET", 1.0, var_5, var_4, var_6, var_7 );

    level.player _meth_867D( var_0 );
    var_12 = max( _func_0AE( var_0 _meth_85E4() ), _func_0AE( var_0 _meth_85E5() ) );
    var_13 = var_12 / 180.0;
    level.player _meth_8096( var_13, 0, 0, 0, 0, 0, 0 );
    wait( var_13 );
    waitframe();
    waitframe();
    waitframe();

    if ( var_3 )
        level.player _meth_80EC();

    level.player _meth_808C();
    level.player _meth_8057();

    if ( isdefined( var_1 ) )
    {
        level.player _meth_808C();
        level.player _meth_807B( var_1, "TAG_PLAYER", 0.05 );
    }

    var_14 = var_0 gettagorigin( "TAG_PLAYER" ) - ( 0, 0, 60 ) - ( 0, 0, 1 );
    var_0 _meth_8001( var_14 );
    level.player _meth_85E9();
    level.player _meth_80D1();

    if ( isdefined( var_2 ) )
        var_2 delete();

    var_0._id_50D1 = 0;
}
