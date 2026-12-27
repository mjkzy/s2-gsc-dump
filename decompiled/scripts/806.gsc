// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_8414()
{
    var_0 = undefined;
    var_1 = 0;

    if ( isdefined( self._id_0E4E ) )
        return;

    if ( !isdefined( level._id_A2CC ) )
        return;

    if ( !isdefined( level._id_A2CC[self.classname] ) )
        return;

    var_2 = level._id_A2CC[self.classname].size;

    for ( var_3 = 0; var_3 < var_2; var_3++ )
    {
        var_0 = _id_0324::_id_0E2D( self, var_3 );

        if ( isdefined( var_0._id_7E6C ) && isdefined( var_0._id_7E6C["aim_5"] ) )
        {
            self._id_0E50 = _func_2C3( var_0._id_7E6C["aim_4"] );
            self._id_0E51 = _func_2C3( var_0._id_7E6C["aim_6"] );
            self._id_0E52 = _func_2C3( var_0._id_7E6C["aim_8"] );
            self._id_0E4F = _func_2C3( var_0._id_7E6C["aim_2"] );
            break;
        }
    }

    for ( var_3 = 0; var_3 < var_2; var_3++ )
    {
        var_0 = _id_0324::_id_0E2D( self, var_3 );

        if ( isdefined( var_0._id_5042 ) )
        {
            if ( _func_0C0( var_0._id_5042 ) )
                self._id_0E4E = _func_2C3( var_0._id_5042[0] );
            else
                self._id_0E4E = _func_2C3( var_0._id_5042 );

            break;
        }
    }
}

_id_51FD( var_0 )
{
    var_0 common_scripts\utility::_id_3799( "lrear_window_open" );
    var_0 common_scripts\utility::_id_3799( "rrear_window_open" );
    var_0 common_scripts\utility::_id_3799( "rear_window_open" );
}

_id_7E72()
{
    self endon( "change_seat" );
    waittillframeend;
    waittillframeend;
    waittillframeend;
    waittillframeend;
    waittillframeend;

    if ( !isdefined( self ) )
        return 0;

    if ( !isdefined( self._id_A390 ) )
        return 0;

    if ( !isdefined( self._id_7E7F ) )
        return 0;

    _id_10F9();
    var_0 = _id_4301();

    if ( !_id_5852() || !_id_4B51( self, var_0 ) )
    {
        _id_7E70( self._id_7E7F, var_0 );
        return undefined;
    }

    thread _id_7E73( self._id_7E7F, var_0 );
    return 1;
}

_id_4B51( var_0, var_1 )
{
    if ( !isdefined( var_0 _id_42FE( "aim_5" ) ) )
        return 0;

    return 1;
}

_id_5852()
{
    var_0 = 10000.0;

    if ( isdefined( self._id_01D0 ) )
    {
        var_1 = undefined;

        if ( _func_0C1( self ) )
            var_1 = self _meth_81B3();
        else if ( self _meth_8445( "TAG_FLASH" ) != -1 )
            var_1 = self gettagorigin( "TAG_FLASH" );
        else
            return 0;

        var_2 = self gettagorigin( "TAG_EYE" );

        if ( _func_211( var_1, var_2 ) < var_0 )
            return 1;
    }

    return 0;
}

_id_363B()
{
    self endon( "death" );
    self waittill( "unload" );

    if ( isdefined( self ) && isalive( self ) )
        _id_7E71();
}

_id_10F9()
{
    thread _id_363B();
    self._id_00B3 = 0;
    _id_0321::_id_2F5E();
    self._id_3D41 = 1;
    self._id_2F73 = 1;
}

_id_7E71()
{
    self._id_00B3 = 1;
    _id_0321::_id_3646();
    self._id_0016 = 1;
    self._id_3D41 = 0;
    self._id_2F73 = undefined;
}

_id_407D()
{
    var_0 = 1;
    var_1 = _id_0324::_id_0E2D( self._id_7E7F, self._id_A390 );

    if ( var_0 == 0 )
        return self._id_7E7F gettagorigin( var_1._id_8C6E );
    else if ( var_0 == 1 )
    {
        var_2 = var_1._id_7E6B;
        var_3 = _func_112( var_2, self.angles );
        var_3 = var_3 + self.origin;
        return var_3;
    }
}

_id_7657()
{
    var_0 = 300;
    var_1 = "project_tag_flash_behind_npc_with_preset_distance";
    var_2 = self gettagorigin( "TAG_FLASH" );
    var_3 = anglestoforward( self _meth_8181( "TAG_FLASH" ) ) * -1;

    if ( var_1 == "use_tag_flash" )
    {
        var_4 = 100.0;

        if ( distancesquared( level.player geteye(), var_2 ) > var_4 * var_4 )
        {
            return self gettagorigin( "TAG_FLASH" );
            return;
        }
    }
    else if ( var_1 == "project_tag_flash_behind_npc_onto_shoulder_plane" )
    {
        var_5 = "j_shoulder_ri";
        var_6 = self _meth_8181( var_5 );
        var_7 = self gettagorigin( var_5 );
        var_8 = -1 * anglestoright( var_6 );
        var_9 = vectordot( var_7 - var_2, var_8 ) / vectordot( var_3, var_8 );
        var_10 = var_2 + var_3 * var_9;
        return var_10;
    }
    else if ( var_1 == "project_tag_flash_behind_npc_with_preset_distance" )
    {
        var_11 = 40.0;
        var_12 = "j_shoulder_ri";
        var_13 = self gettagorigin( var_12 );
        var_14 = var_13 - var_2;
        var_9 = vectordot( var_14, var_3 );
        var_15 = var_3 * var_9 + var_3 * var_11;
        var_10 = var_2 + var_15;
        return var_10;
    }
}

_id_7E70( var_0, var_1 )
{
    self endon( "death" );
    self endon( "jumpedout" );
    self endon( "jumping_out" );
    self endon( "change_seat" );

    for (;;)
    {
        thread _id_713F( 1 );
        self waittill( "damage" );

        if ( isalive( self ) && self._id_0016 )
        {
            var_2 = _id_0324::_id_0E2D( self._id_7E7F, self._id_A390 );
            _id_0324::_id_713C( "combat", self, self._id_7E7F, var_2 );
        }
    }
}

_id_7E73( var_0, var_1 )
{
    self endon( "death" );
    self endon( "jumpedout" );
    self endon( "jumping_out" );
    self endon( "change_seat" );
    var_0 endon( "death" );

    for (;;)
    {
        thread _id_7140( var_0, var_1, 1 );
        self waittill( "damage" );

        if ( isalive( self ) && self._id_0016 )
        {
            self._id_55A3 = 1;
            var_2 = _id_0324::_id_0E2D( var_0, self._id_A390 );
            _id_0324::_id_713C( "combat", self, var_0, var_2 );
        }
    }
}

_id_7140( var_0, var_1, var_2 )
{
    if ( var_2 )
        self endon( "damage" );

    self endon( "death" );
    self endon( "jumpedout" );
    self endon( "jumping_out" );
    self endon( "change_seat" );
    var_0 endon( "death" );

    for (;;)
    {
        thread _id_713F( var_2 );
        var_3 = _id_3B81( var_1 );
        _id_70E3( var_0, var_1, var_3, var_2 );
    }
}

_id_A8D5( var_0, var_1, var_2 )
{
    self notify( "watch_play_combat_state" );
    self endon( "watch_play_combat_state" );

    if ( var_2 )
        self endon( "damage" );

    var_3 = _id_3B81( var_1 );
    self notify( "combat" );
    _id_70E3( var_0, var_1, var_3, var_2 );
}

_id_0DD3( var_0, var_1, var_2 )
{
    var_3 = var_0;

    if ( var_0 < var_1 )
        var_0 = 360 + var_0;
    else if ( var_0 > var_2 )
        var_0 = -360 + var_0;

    if ( var_0 < var_1 )
        return var_3;
    else if ( var_0 > var_2 )
        return var_3;
    else
        return var_0;
}

_id_4292( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = _id_407D();
    var_6 = var_0 geteye() - var_5;
    var_7 = vectornormalize( var_6 );
    var_8 = _func_234( var_7, self.angles );
    var_9 = ( 1, 0, 0 );
    [var_11, var_12] = _id_43E5( var_8, var_9 );
    var_13 = _id_0DD3( var_12, var_1, var_2 );
    var_14 = _id_0DD3( var_11, var_3, var_4 );
    return [ var_14, var_13, var_11, var_12 ];
}

_id_3427()
{
    var_0 = self.team;

    if ( !isdefined( var_0 ) )
        var_0 = self._id_82B2;

    if ( isdefined( var_0 ) && var_0 == "axis" )
        return level.player;
    else if ( _func_0C1( self ) )
        return self._id_0088;
    else
    {
        if ( isdefined( self._id_0088 ) )
            return self._id_0088;

        var_0 = self.team;

        if ( !isdefined( var_0 ) )
            var_0 = self._id_82B2;

        if ( !isdefined( var_0 ) )
            var_0 = "allies";

        if ( !isdefined( level._id_7A34 ) )
            level._id_7A34 = [];

        if ( !isdefined( level._id_7A34[var_0] ) )
        {
            var_1 = _func_0CB( self.team );

            if ( var_1.size > 0 )
                level._id_7A34[var_0] = var_1[0];
        }

        if ( isdefined( level._id_7A34[var_0] ) )
            return level._id_7A34[var_0]._id_0088;
        else
            return undefined;
    }
}

_id_3B81( var_0 )
{
    self endon( "death" );
    self endon( "jumpedout" );
    self endon( "jumping_out" );
    self endon( "change_seat" );
    var_1 = undefined;
    var_2 = 0;
    var_3 = _id_3427();
    var_4 = _id_4089( "all" );
    var_5 = 0.1;

    for (;;)
    {
        if ( isdefined( self._id_7E7F ) && self._id_7E7F _id_4B2F() )
        {
            wait( var_5 );
            continue;
        }

        var_3 = _id_3427();

        if ( isdefined( var_3 ) && ( !isdefined( self._id_00CA ) || !self._id_00CA ) && !_id_564D( self._id_7E7F ) )
        {
            if ( getdvarint( "rider_aiming_debug", 0 ) == 2 )
                break;

            foreach ( var_1, var_7 in var_4 )
            {
                [var_9, var_10] = _id_4292( var_3, var_7._id_78A0, var_7._id_5ADE, var_7._id_9FD5, var_7._id_2990 );

                if ( var_10 >= var_7._id_78A0 && var_10 <= var_7._id_5ADE && _func_211( var_3.origin, self geteye() ) < self._id_008B * self._id_008B )
                {
                    var_2 = 1;
                    break;
                }
            }
        }

        if ( var_2 )
            break;

        wait( var_5 );
    }

    _id_8406( var_1 );
    return var_3;
}

_id_43E5( var_0, var_1 )
{
    var_0 = vectornormalize( var_0 );
    var_2 = _func_1E3( var_0[0], var_0[1] );
    var_3 = clamp( var_0[2], -1.0, 1.0 );
    var_4 = _func_0A9( var_3 );
    var_1 = vectornormalize( var_1 );
    var_5 = _func_1E3( var_1[0], var_1[1] );
    var_3 = clamp( var_1[2], -1.0, 1.0 );
    var_6 = _func_0A9( var_3 );
    var_7 = var_1 - var_0;
    var_8 = _func_1E3( var_7[0], var_7[1] );
    var_3 = clamp( var_7[2], -1.0, 1.0 );
    var_9 = _func_0A9( var_3 );
    return [ var_6 - var_4, var_5 - var_2 ];
}

_id_43BD()
{
    var_0 = _id_0324::_id_0E2D( self._id_7E7F, self._id_A390 );
    return var_0._id_A2E4;
}

_id_4301()
{
    var_0 = _id_0324::_id_0E2D( self._id_7E7F, self._id_A390 );
    return var_0._id_8C6E;
}

_id_42FE( var_0, var_1 )
{
    var_2 = _id_0324::_id_0E2D( self._id_7E7F, self._id_A390 );

    if ( isdefined( var_1 ) && var_1 == "main" )
        var_3 = 0;
    else if ( isdefined( var_1 ) )
        var_2 = var_2._id_7E6C[var_1];
    else if ( isdefined( self._id_7E7D ) )
        var_2 = var_2._id_7E6C[self._id_7E7D];

    if ( isdefined( var_2._id_7E6C ) && isdefined( var_2._id_7E6C[var_0] ) )
        return var_2._id_7E6C[var_0];
    else
        return undefined;
}

_id_42FD( var_0 )
{
    var_1 = _id_42FB( "aim_4", var_0 );
    var_2 = _id_42FB( "aim_6", var_0 );
    var_3 = _id_42FB( "aim_5", var_0 );
    var_4 = var_3[1];

    if ( var_1 < var_4 )
        var_1 = 360 + var_1;

    if ( var_2 > var_4 )
        var_2 = -360 + var_2;

    return [ var_2, var_4, var_1 ];
}

_id_42FC()
{
    var_0 = _id_42FB( "aim_8" );
    var_1 = _id_42FB( "aim_2" );
    var_2 = _id_42FB( "aim_5" );
    var_3 = var_2[0];

    if ( var_0 > var_1 )
    {
        var_4 = var_1;
        var_1 = var_0;
        var_0 = var_4;
    }

    return [ var_0, var_3, var_1 ];
}

_id_42FB( var_0, var_1 )
{
    var_2 = _id_0324::_id_0E2D( self._id_7E7F, self._id_A390 );

    if ( isdefined( var_1 ) && var_1 == "main" )
        var_3 = 0;
    else if ( isdefined( var_1 ) )
        var_2 = var_2._id_7E6C[var_1];
    else if ( isdefined( self._id_7E7D ) )
        var_2 = var_2._id_7E6C[self._id_7E7D];

    if ( !isdefined( var_2 ) )
        return undefined;

    if ( isdefined( var_2._id_7E6A ) && isdefined( var_2._id_7E6A[var_0] ) )
        return var_2._id_7E6A[var_0];
    else
    {
        _id_1E47( self._id_7E7F, self._id_A390 );
        return var_2._id_7E6A[var_0];
    }
}

#using_animtree("generic_human");

_id_713F( var_0 )
{
    if ( var_0 )
        self endon( "damage" );

    self endon( "stop_idle_loop" );
    self endon( "death" );
    self endon( "jumpedout" );
    self endon( "jumping_out" );
    self endon( "change_seat" );
    var_1 = undefined;
    var_2 = undefined;
    var_3 = undefined;
    var_4 = undefined;
    var_5 = self._id_7E7F;
    var_5 endon( "death" );
    var_6 = _id_0324::_id_0E2D( var_5, self._id_A390 );

    if ( isdefined( var_6._id_7E6C ) )
        var_1 = var_6._id_7E6C["idle"];

    var_2 = var_6._id_5042;

    if ( _func_0C0( var_2 ) && var_2.size == 0 )
        var_2 = undefined;

    if ( _func_0C0( var_1 ) && var_1.size == 0 )
        var_1 = undefined;

    if ( !isdefined( var_2 ) )
        return;

    var_4 = _func_2C3( %root );
    var_7 = self._id_059B;

    for (;;)
    {
        var_8 = isdefined( _id_3427() ) && ( !isdefined( self._id_00CA ) || !self._id_00CA ) && !_id_564D( var_5 );

        if ( isdefined( var_1 ) && ( var_8 && var_5 _id_419F() != "casual" || var_5 _id_419F() == "combat" ) )
            var_3 = var_1;
        else
            var_3 = var_2;

        if ( !_id_55FF( var_4, var_3 ) || _id_55F4( var_7 ) )
            thread _id_713E( var_5, var_3, var_6._id_8C6E, var_0 );

        var_4 = var_3;
        var_7 = self._id_059B;
        waitframe();
    }
}

_id_55F4( var_0 )
{
    var_1 = self._id_059B;

    if ( !isdefined( var_0 ) )
        var_0 = 0;

    if ( !isdefined( var_1 ) )
        var_1 = 0;

    if ( var_0 != 0 && var_1 == 0 )
        return 1;
    else
        return 0;
}

_id_55FF( var_0, var_1 )
{
    if ( _func_0C0( var_0 ) )
    {
        if ( _func_0C0( var_1 ) )
            return var_0[0] == var_1[0];
        else
            return var_0[0] == var_1;
    }
    else if ( _func_0C0( var_1 ) )
        return var_0 == var_1[0];
    else
        return var_0 == var_1;
}

_id_713E( var_0, var_1, var_2, var_3 )
{
    self endon( "stop_idle_loop" );
    self endon( "death" );
    self endon( "jumpedout" );
    self endon( "jumping_out" );
    self endon( "change_seat" );
    var_0 endon( "death" );

    if ( var_3 )
        self endon( "damage" );

    self notify( "play_idle_anim_looping_kill_duplicates" );
    self endon( "play_idle_anim_looping_kill_duplicates" );
    var_4 = _func_0A5( 0.0, 1.0 );

    for (;;)
    {
        self notify( "newanim" );
        var_0 _id_0324::_id_0ECC( self, var_2, var_1, undefined, undefined, undefined, 0.4, var_4 );
        var_4 = undefined;
    }
}

_id_4B2F()
{
    if ( isdefined( self._id_7E79 ) && self._id_7E79 != "none" )
        return 1;
    else
        return 0;
}

_id_419F()
{
    if ( isdefined( self._id_7E79 ) )
        return self._id_7E79;
    else
        return "none";
}

_id_3E04()
{
    self._id_7E79 = "casual";
}

_id_3E05()
{
    self._id_7E79 = "combat";
}

_id_93CC()
{
    self._id_7E79 = undefined;
}

_id_70E3( var_0, var_1, var_2, var_3 )
{
    var_0 endon( "death" );
    self endon( "death" );
    self endon( "jumpedout" );
    self endon( "jumping_out" );
    self endon( "change_seat" );

    if ( var_3 )
        self endon( "damage" );

    self notify( "stop_idle_loop" );
    self notify( "newanim" );
    thread _id_6BF9( var_0, var_1 );

    if ( isdefined( _id_42FE( "popout" ) ) && ( !isdefined( self._id_55A3 ) || !self._id_55A3 ) )
    {
        if ( 0 )
            var_0 thread _id_0324::_id_0ECC( self, var_1, _id_42FE( "popout" ) );
        else
            var_0 _id_0324::_id_0ECC( self, var_1, _id_42FE( "popout" ) );
    }

    var_4 = _id_42FE( "reload" );

    if ( isdefined( var_2 ) )
    {
        self._id_55A3 = 1;

        for (;;)
        {
            _id_70AE( var_1, var_2 );

            if ( _id_8B4C() )
                break;

            if ( isdefined( var_4 ) )
            {
                if ( animscripts\shg_asm\soldier\common\shared::_id_A9AC() )
                {
                    var_0 _id_0324::_id_0ECC( self, var_1, var_4 );
                    animscripts\shg_asm\soldier\common\shared::_id_7B7F();
                    return;
                }
            }

            var_5 = _id_40D0( var_2, self._id_7E7D );

            if ( isdefined( var_5 ) )
            {
                var_6 = undefined;

                if ( _id_4079() == "main" )
                    var_6 = _id_42FE( "enterAlt" );
                else
                    var_6 = _id_42FE( "exitAlt" );

                _id_8406( var_5 );

                if ( isdefined( var_6 ) )
                    var_0 _id_0324::_id_0ECC( self, var_1, var_6 );

                continue;
            }

            break;
        }

        self._id_55A3 = 0;
    }

    if ( 0 )
        thread _id_1794( var_0, 0.5 );

    if ( _id_0327::_id_2152( self._id_0ED7 ) )
        _id_0327::_id_9E0C( self._id_0ED7 );

    if ( isdefined( _id_42FE( "popin" ) ) )
        var_0 _id_0324::_id_0ECC( self, var_1, _id_42FE( "popin" ) );
}

_id_1794( var_0, var_1, var_2 )
{
    var_0 endon( "death" );
    self endon( "death" );
    self endon( "jumpedout" );
    self endon( "jumping_out" );
    self endon( "change_seat" );
    self endon( "stop_idle_loop" );
    var_3 = var_1 * 20.0;
    var_4 = self _meth_814B( var_0._id_0E50 ) / var_3;
    var_5 = self _meth_814B( var_0._id_0E51 ) / var_3;
    var_6 = self _meth_814B( var_0._id_0E52 ) / var_3;
    var_7 = self _meth_814B( var_0._id_0E4F ) / var_3;
    var_8 = undefined;

    if ( isdefined( var_2 ) )
        var_8 = self _meth_814B( var_2 ) / var_3;

    var_9 = gettime() + var_1 * 1000.0;

    while ( gettime() < var_9 )
    {
        var_10 = self _meth_814B( var_0._id_0E50 );
        var_11 = self _meth_814B( var_0._id_0E51 );
        var_12 = self _meth_814B( var_0._id_0E52 );
        var_13 = self _meth_814B( var_0._id_0E4F );

        if ( var_10 - var_4 >= 0 )
            self _meth_8147( var_0._id_0E50, var_10 - var_4, 0.05 );

        if ( var_11 - var_5 >= 0 )
            self _meth_8147( var_0._id_0E51, var_11 - var_5, 0.05 );

        if ( var_12 - var_6 >= 0 )
            self _meth_8147( var_0._id_0E52, var_12 - var_6, 0.05 );

        if ( var_13 - var_7 >= 0 )
            self _meth_8147( var_0._id_0E4F, var_13 - var_7, 0.05 );

        if ( isdefined( var_2 ) )
        {
            var_14 = self _meth_814B( var_2 );

            if ( var_14 - var_8 >= 0 )
                self _meth_8147( var_2, var_14 - var_8, 0.05 );
        }

        waitframe();
    }

    self _meth_813D( var_0._id_0E50, 0.0 );
    self _meth_813D( var_0._id_0E51, 0.0 );
    self _meth_813D( var_0._id_0E52, 0.0 );
    self _meth_813D( var_0._id_0E4F, 0.0 );

    if ( isdefined( var_2 ) )
        self _meth_813D( var_2, 0.0 );
}

_id_295F( var_0 )
{
    self endon( "killanimscript" );
    self endon( "death" );
    self endon( "jumpedout" );
    self endon( "jumping_out" );
    self endon( "change_seat" );

    for (;;)
    {
        self waittill( var_0, var_1 );

        if ( isdefined( var_1 ) )
            animscripts\notetracks::_id_4AD9( var_1, var_0 );
    }
}

_id_8B4C()
{
    return !isdefined( self._id_0ED7 ) || isdefined( self._id_00CA ) && self._id_00CA || _id_564D( self._id_7E7F ) || self._id_7E7F _id_4B2F();
}

_id_295D()
{
    self endon( "killanimscript" );
    self endon( "death" );
    self endon( "jumpedout" );
    self endon( "jumping_out" );
    self endon( "change_seat" );
    self endon( "damage" );

    if ( !isdefined( self._id_7E7F ) )
    {
        self notify( "kill_aim_anim" );
        self waittill( "killanimscript" );
    }

    var_0 = _id_42FE( "aim_5" );
    var_1 = self._id_7E7F._id_0E50;
    var_2 = self._id_7E7F._id_0E51;
    var_3 = self._id_7E7F._id_0E52;
    var_4 = self._id_7E7F._id_0E4F;
    var_5 = _id_42FE( "aim_4" );
    var_6 = _id_42FE( "aim_6" );
    var_7 = _id_42FE( "aim_8" );
    var_8 = _id_42FE( "aim_2" );
    self _meth_818D( "animcustom_no_code_rot" );
    self _meth_8146( _func_2C3( var_0 ), 1.0, 0.0 );
    self _meth_813E( var_0, 1.0, 0.5, 1 );
    var_9 = "combat_aim";
    thread _id_295F( var_9 );
    [var_11, var_12, var_13] = _id_42FD();
    [var_15, var_16, var_17] = _id_42FC();

    if ( isdefined( self._id_00CA ) && self._id_00CA || _id_564D( self._id_7E7F ) )
    {
        self notify( "kill_aim_anim" );
        self waittill( "killanimscript" );
    }

    var_18 = 0;
    var_19 = 0;
    var_20 = 0;
    var_21 = 0;
    var_22 = 0;
    var_23 = gettime() + 500.0;
    var_24 = [];

    foreach ( var_26 in [ "fire_1", "fire_2", "fire_3", "fire_4", "fire_5" ] )
    {
        if ( isdefined( _id_42FE( var_26 ) ) )
            var_24[var_24.size] = var_26;
    }

    if ( isdefined( _id_42FE( "reload" ) ) )
        self._id_8B16 = 1;

    for (;;)
    {
        var_28 = 0;
        var_29 = 0;
        var_30 = 0;
        var_31 = 0;

        if ( _id_8B4C() )
        {
            self notify( "kill_aim_anim" );
            self waittill( "killanimscript" );
        }

        if ( animscripts\shg_asm\soldier\common\shared::_id_A9AC() )
        {
            self notify( "kill_aim_anim" );
            self waittill( "killanimscript" );
        }

        if ( isdefined( self._id_0ED7 ) )
        {
            [var_33, var_34] = _id_4292( self._id_0ED7, var_11, var_13, var_15, var_17 );

            if ( _func_211( self._id_0ED7.origin, self geteye() ) > self._id_008B * self._id_008B )
                self notify( "kill_aim_anim" );
            else if ( getdvarint( "rider_aiming_debug", 0 ) <= 2 )
            {
                if ( gettime() > var_23 )
                {
                    if ( var_34 < var_11 || var_34 > var_13 )
                        self notify( "kill_aim_anim" );
                }
            }

            if ( _id_0327::_id_2152( self._id_0ED7 ) )
            {
                _id_0327::_id_9E0C( self._id_0ED7 );
                self notify( "kill_aim_anim" );
            }

            if ( var_13 == var_11 )
                var_29 = 1.0;
            else if ( var_34 < var_12 )
                var_29 = ( var_12 - var_34 ) / ( var_12 - var_11 );
            else if ( var_34 >= var_12 )
                var_28 = ( var_34 - var_12 ) / ( var_13 - var_12 );

            if ( var_17 == var_15 )
                var_31 = 1.0;
            else if ( var_33 < var_16 )
                var_30 = ( var_16 - var_33 ) / ( var_16 - var_15 );
            else if ( var_33 >= var_16 )
                var_31 = ( var_33 - var_16 ) / ( var_17 - var_16 );
        }

        var_35 = var_18 - var_19;
        var_35 = clamp( var_35, -0.1, 0.1 );
        var_18 = var_19 + var_35;
        var_19 = var_18;
        var_28 = clamp( var_28, 0.001, 1 );
        var_29 = clamp( var_29, 0.001, 1 );
        var_30 = clamp( var_30, 0.001, 1 );
        var_31 = clamp( var_31, 0.001, 1 );
        _id_A094( var_1, var_5, var_28, var_23 );
        _id_A094( var_2, var_6, var_29, var_23 );
        _id_A094( var_3, var_7, var_30, var_23 );
        _id_A094( var_4, var_8, var_31, var_23 );

        if ( isdefined( var_22 ) && var_22 > 0 )
            var_22 = var_22 - 0.05;
        else if ( gettime() > var_23 )
        {
            var_36 = var_24[randomint( var_24.size )];
            var_37 = _id_42FE( var_36 );

            if ( isdefined( var_37 ) )
            {
                var_22 = _func_065( var_37 );
                var_22 = var_22 + _func_0A5( 0, 1 );
                self _meth_8107( var_9, var_37, 1, 0, 1 );
            }

            var_38 = _id_43BF( var_36 );

            if ( isdefined( var_38 ) )
                self._id_7E7F _meth_810D( var_9, var_38, 1, 0, 1 );
        }

        waitframe();
    }
}

_id_295E()
{
    self._id_8B16 = undefined;
}

_id_6BF9( var_0, var_1 )
{
    var_2 = undefined;
    var_3 = _id_43BD();

    if ( !isdefined( var_3 ) )
        return;

    if ( var_1 == "tag_guy0" )
        var_2 = "lrear_window_open";
    else if ( var_1 == "tag_guy1" )
        var_2 = "rrear_window_open";
    else if ( var_1 == "tag_guy2" )
        var_2 = "rear_window_open";

    if ( isdefined( var_2 ) )
    {
        if ( !var_0 common_scripts\utility::_id_3794( var_2 ) )
        {
            var_0 _meth_8146( var_3, 1, 0, 1 );
            var_0 common_scripts\utility::_id_379A( var_2 );
        }
    }
}

_id_A094( var_0, var_1, var_2, var_3 )
{
    var_4 = 1.0;

    if ( isdefined( var_3 ) && gettime() < var_3 )
        var_4 = 1.0 - ( var_3 - gettime() ) / 500.0;

    self _meth_8147( var_0, var_2 * var_4, 0.05 );
    self _meth_8147( var_1, 1.0 * var_4, 0.05, 1 );
    self _meth_8111( var_1, 1.0 );
}

_id_70AE( var_0, var_1 )
{
    thread _id_67F8( var_1 );
    self._id_0ED6 = var_0;
    self._id_0ED7 = var_1;
    self _meth_8195( ::_id_295D, ::_id_295E );
    waitframe();
    self waittill( "kill_aim_anim" );
    self notify( "killanimscript" );
}

_id_67FB( var_0 )
{
    self endon( "kill_aim_anim" );
    var_0 waittill( "death" );
    wait 0.2;
    self notify( "kill_aim_anim" );
}

_id_67F8( var_0 )
{
    self endon( "death" );
    self endon( "kill_aim_anim" );

    if ( !isdefined( var_0 ) )
        self notify( "kill_aim_anim" );

    thread _id_67FB( var_0 );
}

#using_animtree("vehicles");

_id_23A1()
{
    self waittill( "death_finished" );
    self _meth_813D( %root, 0 );
}

_id_43BF( var_0 )
{
    var_1 = _id_0324::_id_0E2D( self._id_7E7F, self._id_A390 );

    if ( !isdefined( var_1._id_A39D ) )
        return undefined;

    return var_1._id_A39D[var_0];
}

_id_40D0( var_0, var_1 )
{
    var_2 = undefined;
    var_3 = _id_4089( "all" );

    foreach ( var_9, var_5 in var_3 )
    {
        if ( isdefined( var_1 ) && var_9 == var_1 )
            continue;

        [var_7, var_8] = _id_4292( var_0, var_5._id_78A0, var_5._id_5ADE, var_5._id_9FD5, var_5._id_2990 );

        if ( var_8 >= var_5._id_78A0 && var_8 <= var_5._id_5ADE && _func_211( var_0.origin, self geteye() ) < self._id_008B * self._id_008B )
        {
            var_2 = var_9;
            break;
        }
    }

    return var_2;
}

_id_4079()
{
    if ( !isdefined( self._id_7E7D ) )
        return "main";

    return self._id_7E7D;
}

_id_8406( var_0 )
{
    if ( var_0 == "main" )
        self._id_7E7D = undefined;
    else
        self._id_7E7D = var_0;
}

_id_4089( var_0 )
{
    var_1 = [];

    if ( var_0 == "all" || var_0 == "main" )
    {
        var_2 = spawnstruct();
        var_2._id_1DED = _id_42FB( "aim_5", "main" );
        var_2._id_5ADD = _id_42FB( "aim_4", "main" );
        var_2._id_789F = _id_42FB( "aim_6", "main" );
        var_2._id_9FD5 = _id_42FB( "aim_8", "main" );
        var_2._id_2990 = _id_42FB( "aim_2", "main" );
        [var_2._id_78A0, var_2._id_6160, var_2._id_5ADE] = _id_42FD( "main" );
        var_1["main"] = var_2;
    }

    foreach ( var_5 in [ "alt_1", "alt_2", "alt_3", "alt_4", "alt_5", "alt_6", "alt_7", "alt_8", "alt91" ] )
    {
        if ( isdefined( level._id_A2CC[self._id_7E7F.classname][self._id_A390]._id_7E6C[var_5] ) )
        {
            if ( var_0 == "all" || var_5 == var_0 )
            {
                var_2 = spawnstruct();
                var_2._id_1DED = _id_42FB( "aim_5", var_5 );
                var_2._id_5ADD = _id_42FB( "aim_4", var_5 );
                var_2._id_789F = _id_42FB( "aim_6", var_5 );
                var_2._id_9FD5 = _id_42FB( "aim_8", var_5 );
                var_2._id_2990 = _id_42FB( "aim_2", var_5 );
                [var_2._id_78A0, var_2._id_6160, var_2._id_5ADE] = _id_42FD( var_5 );
                var_1[var_5] = var_2;
            }
        }
    }

    return var_1;
}

_id_1E47( var_0, var_1 )
{
    var_2 = [];

    if ( !isdefined( var_1 ) )
        return;

    if ( !isdefined( var_0 ) )
        return;

    thread _id_8761( var_0, var_1, "aim_4", 1 );
    thread _id_8761( var_0, var_1, "aim_6", 1 );
    thread _id_8761( var_0, var_1, "aim_8", 0 );
    thread _id_8761( var_0, var_1, "aim_2", 0 );
    thread _id_875E( var_0, var_1 );

    foreach ( var_4 in [ "alt_1", "alt_2", "alt_3", "alt_4", "alt_5", "alt_6", "alt_7", "alt_8", "alt91" ] )
    {
        if ( isdefined( level._id_A2CC[var_0.classname][var_1]._id_7E6C[var_4] ) )
        {
            var_2[var_2.size] = var_4;
            thread _id_8762( var_0, var_1, "aim_4", 1, var_4 );
            thread _id_8762( var_0, var_1, "aim_6", 1, var_4 );
            thread _id_8762( var_0, var_1, "aim_8", 0, var_4 );
            thread _id_8762( var_0, var_1, "aim_2", 0, var_4 );
            thread _id_875F( var_0, var_1, var_4 );
        }
    }

    for (;;)
    {
        waittillframeend;
        waittillframeend;

        if ( isdefined( level._id_A2CC[var_0.classname][var_1]._id_7E6A ) && isdefined( level._id_A2CC[var_0.classname][var_1]._id_7E6A["aim_4"] ) && isdefined( level._id_A2CC[var_0.classname][var_1]._id_7E6A["aim_6"] ) && isdefined( level._id_A2CC[var_0.classname][var_1]._id_7E6A["aim_8"] ) && isdefined( level._id_A2CC[var_0.classname][var_1]._id_7E6A["aim_2"] ) && isdefined( level._id_A2CC[var_0.classname][var_1]._id_7E6A["aim_5"] ) )
            return;

        waitframe();
    }
}

_id_875E( var_0, var_1 )
{
    return _id_875F( var_0, var_1, undefined );
}

_id_875F( var_0, var_1, var_2 )
{
    var_3 = _id_42FE( "aim_5", var_2 );
    [var_5, var_6] = _id_8760( var_3, var_3 );

    if ( isdefined( var_2 ) && var_2 != "main" )
    {
        level._id_A2CC[var_0.classname][var_1]._id_7E6C[var_2]._id_7E6A["aim_5"] = var_5;
        level._id_A2CC[var_0.classname][var_1]._id_7E6C[var_2]._id_7E6B = var_6;
    }
    else
    {
        level._id_A2CC[var_0.classname][var_1]._id_7E6A["aim_5"] = var_5;
        level._id_A2CC[var_0.classname][var_1]._id_7E6B = var_6;
    }
}

_id_8761( var_0, var_1, var_2, var_3 )
{
    return _id_8762( var_0, var_1, var_2, var_3, undefined );
}

_id_8762( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = _id_42FE( "aim_5", var_4 );
    var_6 = _id_42FE( var_2, var_4 );
    var_7 = _func_2C3( var_6 );

    if ( isdefined( var_4 ) && var_4 != "main" )
    {
        var_8 = _id_8760( var_5, _id_42FE( var_2, var_4 ), var_7, var_3 );
        level._id_A2CC[var_0.classname][var_1]._id_7E6C[var_4]._id_7E6A[var_2] = var_8;
        level._id_A2CC[var_0.classname][var_1]._id_7E6C[var_4]._id_6E74 = level._id_A2CC[var_0.classname][var_1];
    }
    else
    {
        var_8 = _id_8760( var_5, _id_42FE( var_2, undefined ), var_7, var_3 );
        level._id_A2CC[var_0.classname][var_1]._id_7E6A[var_2] = var_8;
    }
}

_id_8760( var_0, var_1, var_2, var_3 )
{
    var_4 = 1;
    var_5 = _id_0324::_id_5FA5( 0 );
    var_5 _meth_805C();
    var_5 _meth_813E( var_0, 1, 0, 0 );
    var_5 _meth_8111( var_0, 0 );
    var_6 = var_5.angles;
    var_7 = _func_233( var_6 );

    if ( var_1 == var_0 )
    {
        waitframe();
        var_8 = var_5 _meth_8181( "TAG_FLASH" );
        var_9 = _func_110( var_8, var_7 );
        var_10 = var_5 _id_7657();
        var_11 = var_10 - var_5.origin;
        var_12 = _func_234( var_11, var_5.angles );

        if ( getdvarint( "rider_aiming_debug" ) == 0 )
            var_5 delete();

        var_9 = ( _func_0DD( var_9[0] ), _func_0DD( var_9[1] ), _func_0DD( var_9[2] ) );
        return [ var_9, var_12 ];
    }
    else
    {
        var_13 = 0.025;
        var_14 = [];
        var_15 = 0;
        var_16 = 1.0;

        if ( !isdefined( var_1 ) || !isdefined( var_2 ) )
        {
            var_14["0"] = 0;
            var_14["1"] = 0;
        }
        else
        {
            var_5 _meth_8147( var_2, 1.0, 0 );
            var_5 _meth_813F( var_1, 1.0, 0 );
            var_5 _meth_8111( var_1, 1.0 );

            while ( var_16 >= 0.0 )
            {
                var_5 _meth_8147( var_2, var_16, 0 );
                waitframe();
                var_8 = var_5 _meth_8181( "TAG_FLASH" );
                var_17 = _func_110( var_8, var_7 );

                if ( var_3 )
                    var_14[_id_0321::_id_945F( _func_0DD( var_17[1] ) )] = var_16;
                else
                    var_14[_id_0321::_id_945F( _func_0DD( var_17[0] ) )] = var_16;

                var_16 = 1.0 - var_15 * var_13;
                var_15++;

                if ( var_4 )
                    break;
            }
        }
    }

    if ( getdvarint( "rider_aiming_debug" ) == 0 )
        var_5 delete();

    var_18 = _func_0AD( getfirstarraykey( var_14 ) );
    return var_18;
}

_id_564D( var_0 )
{
    var_1 = 0;

    if ( !isdefined( var_0 ) )
        var_1 = 1;

    if ( isdefined( var_0._id_00CA ) )
        var_1 = var_0._id_00CA;
    else if ( isdefined( var_0._id_81DD ) )
        var_1 = var_0._id_81DD;

    return var_1;
}
