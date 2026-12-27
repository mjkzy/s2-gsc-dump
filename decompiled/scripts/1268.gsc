// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_767F()
{
    var_0 = getentarray( "boundary_trigger", "targetname" );
    var_1 = getdvarint( "trailer_disable_boundaries", 0 ) > 0;

    if ( var_1 )
    {
        foreach ( var_3 in var_0 )
        {
            var_3 common_scripts\utility::_id_9D9F();

            if ( isdefined( var_3.target ) )
            {
                var_4 = getentarray( var_3.target, "targetname" );

                foreach ( var_6 in var_4 )
                {
                    if ( var_6._id_0165 == "visuals" || var_6._id_0165 == "visuals_retreat" )
                        var_6 delete();
                }
            }
        }
    }
}

init()
{
    level._id_1B69 = [];
    var_0 = getentarray( "boundary_trigger", "targetname" );
    var_1 = getdvarint( "trailer_disable_boundaries", 0 ) > 0;

    if ( var_1 )
    {
        foreach ( var_3 in var_0 )
        {
            var_3 common_scripts\utility::_id_9D9F();
            var_4 = getentarray( var_3.target, "targetname" );

            foreach ( var_6 in var_4 )
            {
                if ( var_6._id_0165 == "visuals" || var_6._id_0165 == "visuals_retreat" )
                    var_6 delete();
            }
        }

        return;
    }

    foreach ( var_3 in var_0 )
    {
        var_10 = var_3._id_0165;

        if ( isdefined( level._id_1B69[var_10] ) )
        {

        }

        var_11 = "free";

        if ( issubstr( var_10, "allies" ) )
        {
            var_11 = "allies";

            if ( game["switchedsides"] )
                var_11 = "axis";
        }
        else if ( issubstr( var_10, "axis" ) )
        {
            var_11 = "axis";

            if ( game["switchedsides"] )
                var_11 = "allies";
        }

        level._id_1B69[var_10] = spawnstruct();
        level._id_1B69[var_10]._id_9D65 = var_3;
        level._id_1B69[var_10]._id_931A = "inactive";
        level._id_1B69[var_10].team = var_11;
        level._id_1B69[var_10]._id_A582 = var_3 _id_529C();
        level._id_1B69[var_10]._id_A583 = var_3 _id_529B();
        level._id_1B69[var_10]._id_A55D = 0;
        level._id_1B69[var_10]._id_A55E = 0;
        _id_A192( var_10 );
        var_3 common_scripts\utility::_id_9D9F();
        var_3 thread _id_1B6A();
    }

    _id_863D( "alwaysOn", "active", 5 );
    level thread _id_A910();
    level thread _id_4AC5();
}

_id_A910()
{
    level endon( "game_ended" );

    for (;;)
    {
        level common_scripts\utility::_id_A70A( "player_spawned", "joined_team", "joined_spectators" );

        foreach ( var_2, var_1 in level._id_1B69 )
            _id_A192( var_2 );
    }
}

deleteboundarytriggers()
{
    foreach ( var_2, var_1 in level._id_1B69 )
    {
        if ( isdefined( var_1._id_9D65 ) )
            var_1._id_9D65 delete();

        if ( isdefined( var_1._id_A582 ) )
        {
            common_scripts\utility::_id_0F71( var_1._id_A582, ::delete );
            var_1._id_A582 = [];
        }

        if ( isdefined( var_1._id_A583 ) )
        {
            common_scripts\utility::_id_0F71( var_1._id_A583, ::delete );
            var_1._id_A583 = [];
        }
    }

    level._id_1B69 = [];

    foreach ( var_4 in level.players )
        var_4._id_1B69 = [];
}

_id_4AC5()
{
    level waittill( "game_ended" );
    deleteboundarytriggers();
}

_id_529C()
{
    var_0 = [];

    if ( !isdefined( self.target ) )
        return undefined;

    var_1 = getentarray( self.target, "targetname" );

    foreach ( var_3 in var_1 )
    {
        if ( var_3._id_0165 == "visuals" )
            var_0[var_0.size] = var_3;
    }

    return var_0;
}

_id_529B()
{
    var_0 = [];

    if ( !isdefined( self.target ) )
        return undefined;

    var_1 = getentarray( self.target, "targetname" );

    foreach ( var_3 in var_1 )
    {
        if ( var_3._id_0165 == "visuals_retreat" )
            var_0[var_0.size] = var_3;
    }

    return var_0;
}

_id_8C2A( var_0, var_1 )
{
    if ( level._id_1B69[var_0]._id_A55D == var_1 )
        return;

    level._id_1B69[var_0]._id_A55D = var_1;
    _id_A192( var_0 );
}

_id_8C13( var_0, var_1 )
{
    if ( level._id_1B69[var_0]._id_A55E == var_1 )
        return;

    level._id_1B69[var_0]._id_A55E = var_1;
    _id_A192( var_0 );
}

_id_A192( var_0 )
{
    var_1 = level._id_1B69[var_0]._id_A55D;

    if ( isdefined( level._id_1B69[var_0]._id_A582 ) )
    {
        if ( var_1 )
        {
            foreach ( var_3 in level.players )
            {
                var_1 = 0;

                if ( isdefined( var_3.team ) && ( var_3.team == "allies" || var_3.team == "axis" ) )
                    var_1 = level._id_1B69[var_0].team != var_3.team;

                if ( var_1 )
                {
                    common_scripts\utility::_id_0F71( level._id_1B69[var_0]._id_A582, ::_meth_8005, var_3 );
                    continue;
                }

                common_scripts\utility::_id_0F71( level._id_1B69[var_0]._id_A582, ::_meth_8006, var_3 );
            }
        }
        else
            common_scripts\utility::_id_0F71( level._id_1B69[var_0]._id_A582, ::_meth_805C );
    }

    var_5 = level._id_1B69[var_0]._id_A55E;

    if ( isdefined( level._id_1B69[var_0]._id_A583 ) )
    {
        if ( var_5 )
        {
            foreach ( var_3 in level.players )
            {
                var_1 = 0;

                if ( isdefined( var_3.team ) && ( var_3.team == "allies" || var_3.team == "axis" ) )
                    var_1 = level._id_1B69[var_0].team != var_3.team;

                if ( var_1 )
                {
                    common_scripts\utility::_id_0F71( level._id_1B69[var_0]._id_A583, ::_meth_8005, var_3 );
                    continue;
                }

                common_scripts\utility::_id_0F71( level._id_1B69[var_0]._id_A583, ::_meth_8006, var_3 );
            }
        }
        else
            common_scripts\utility::_id_0F71( level._id_1B69[var_0]._id_A583, ::_meth_805C );
    }
}

_id_863D( var_0, var_1, var_2 )
{
    if ( isdefined( level._id_1B69[var_0] ) )
    {
        var_3 = level._id_1B69[var_0]._id_931A;
        level._id_1B69[var_0]._id_931A = var_1;

        if ( var_1 == "active" )
            level._id_1B69[var_0].time = int( var_2 * 1000 );
        else if ( var_1 == "incoming" )
        {
            level._id_1B69[var_0].time = gettime() + int( var_2 * 1000 );
            level._id_1B69[var_0].starttime = gettime();
        }

        if ( var_3 == "inactive" && var_1 != "inactive" )
            level._id_1B69[var_0]._id_9D65 common_scripts\utility::_id_9DA3();
        else if ( var_3 != "inactive" && var_1 == "inactive" )
            level._id_1B69[var_0]._id_9D65 common_scripts\utility::_id_9D9F();

        if ( var_3 != "incoming" && var_1 == "incoming" )
            _id_8C13( var_0, 1 );
        else if ( var_3 == "incoming" && var_1 != "incoming" )
            _id_8C13( var_0, 0 );
    }
    else if ( var_0 != "alwaysOn" )
        _func_18B( "setBoundaryTriggerState called with invalid trigger name '" + var_0 + "' and state '" + var_1 + "'." );

    level notify( "raid_boundaries_changed" );
}

_id_8BEF( var_0 )
{
    foreach ( var_3, var_2 in level._id_1B69 )
        _id_8C2A( var_3, common_scripts\utility::_id_0F79( var_0, var_3 ) );
}

_id_7D4E()
{
    foreach ( var_1 in level.players )
        var_1._id_08D0 = undefined;
}

_id_1B6A()
{
    self endon( "death" );
    var_0 = self._id_0165;

    for (;;)
    {
        self waittill( "trigger", var_1 );

        if ( !isplayer( var_1 ) )
            continue;

        if ( !maps\mp\_utility::isreallyalive( var_1 ) )
            continue;

        if ( var_1.team == level._id_1B69[var_0].team && !isdefined( var_1._id_2016 ) )
            continue;

        if ( isdefined( var_1._id_2016 ) && common_scripts\utility::_id_562E( var_1._id_2016.ignoreboundaries ) )
            continue;

        var_2 = level._id_1B69[var_0]._id_931A;

        if ( var_2 == "inactive" )
            continue;

        if ( var_2 == "active" )
        {
            var_1 thread _id_7400( self );

            if ( var_0 != "alwaysOn" )
            {
                _id_0502::_id_9860( var_1, 1, 3, 0 );
                level thread _id_79C3( var_1, 3 );
            }

            continue;
        }

        if ( var_2 == "incoming" )
            var_1 thread _id_7405( self );
    }
}

_id_79C3( var_0, var_1 )
{
    if ( isplayer( var_0 ) || _func_1EF( var_0 ) )
    {
        if ( isdefined( var_1 ) )
        {
            var_0._id_6DEC = 1;
            var_0 setperk( "specialty_radararrow", 1, 0 );
            var_0 _id_7915( var_1 );
            var_0 thread _id_052C::_id_A930();
        }
    }
}

_id_7915( var_0 )
{
    self notify( "painted_again" );
    self endon( "painted_again" );
    self endon( "disconnect" );
    self endon( "death" );
    level endon( "game_ended" );
    wait( var_0 );
    self._id_6DEC = 0;
    self unsetperk( "specialty_radararrow", 1 );
    self notify( "unsetPainted" );
}

_id_73AD( var_0 )
{
    if ( !isdefined( self._id_1B69 ) )
        self._id_1B69 = [];

    self._id_1B69 = common_scripts\utility::_id_0F6F( self._id_1B69, var_0._id_0165 );
}

_id_7444( var_0 )
{
    self._id_1B69 = common_scripts\utility::_id_0F93( self._id_1B69, var_0._id_0165 );
}

_id_7410( var_0 )
{
    if ( !isdefined( self._id_1B69 ) )
        return 0;

    return common_scripts\utility::_id_0F79( self._id_1B69, var_0._id_0165 );
}

_id_7411( var_0 )
{
    if ( !isdefined( self._id_1B69 ) )
        return 0;

    foreach ( var_2 in self._id_1B69 )
    {
        if ( level._id_1B69[var_2]._id_931A == var_0 )
            return 1;
    }

    return 0;
}

_id_43FE()
{
    var_0 = [];

    foreach ( var_3, var_2 in level._id_1B69 )
    {
        if ( var_2._id_931A == "active" )
            var_0[var_0.size] = var_2._id_9D65;
    }

    return var_0;
}

_id_7415( var_0, var_1 )
{
    if ( !isdefined( self._id_1B69 ) )
        return 0;

    foreach ( var_3 in self._id_1B69 )
    {
        if ( level._id_1B69[var_3]._id_931A == var_1 )
            return var_0 == level._id_1B69[var_3]._id_9D65;
    }

    return 0;
}

_id_7443( var_0 )
{
    foreach ( var_2 in self._id_1B69 )
    {
        if ( level._id_1B69[var_2]._id_931A == var_0 )
            self._id_1B69 = common_scripts\utility::_id_0F93( self._id_1B69, var_2 );
    }
}

_id_747F()
{
    var_0 = self._id_08CF;
    var_1 = self._id_50E7;
    var_2 = self._id_2AB1;

    if ( isdefined( self._id_2AB1 ) )
    {
        _id_7480( 1 );
        self _meth_82FF( "ui_raid_boundary_timer", 0 );
        self _meth_82FF( "ui_raid_boundary_type", 2 );
    }
    else if ( !isdefined( var_0 ) && !isdefined( var_1 ) )
    {
        _id_7480( 0 );
        self _meth_82FF( "ui_raid_boundary_timer", 0 );
        self _meth_82FF( "ui_raid_boundary_type", -1 );
    }
    else if ( !isdefined( var_0 ) )
    {
        _id_7480( 1 );
        self _meth_82FF( "ui_raid_boundary_timer", var_1 );
        self _meth_82FF( "ui_raid_boundary_type", 1 );
    }
    else if ( !isdefined( var_1 ) )
    {
        _id_7480( 1 );
        self _meth_82FF( "ui_raid_boundary_timer", var_0 );
        self _meth_82FF( "ui_raid_boundary_type", 0 );
    }
    else if ( var_0 > var_1 )
    {
        _id_7480( 1 );
        self _meth_82FF( "ui_raid_boundary_timer", var_1 );
        self _meth_82FF( "ui_raid_boundary_type", 1 );
    }
    else
    {
        _id_7480( 1 );
        self _meth_82FF( "ui_raid_boundary_timer", var_0 );
        self _meth_82FF( "ui_raid_boundary_type", 0 );
    }
}

_id_7480( var_0 )
{
    if ( !isdefined( self._id_1B67 ) )
        self._id_1B67 = 0;

    if ( self._id_1B67 == var_0 )
        return;

    self._id_1B67 = var_0;

    if ( var_0 )
        thread _id_745B();
    else
        thread _id_73FE();
}

_id_745B()
{
    var_0 = 0.2;

    if ( isdefined( self._id_1B68 ) )
        self notify( "cancelBoundaryOverlayHide" );
    else
    {
        self._id_1B68 = _func_19B( self );
        self._id_1B68.x = 0;
        self._id_1B68.y = 0;
        self._id_1B68.sort = -5;
        self._id_1B68._id_00C6 = "fullscreen";
        self._id_1B68._id_01CA = "fullscreen";
        self._id_1B68 setshader( "overlay_raid_boundary", 640, 480 );
        self._id_1B68.hidewheninmenu = 1;
        self._id_1B68._id_0180 = 0;
        self._id_1B68.alpha = 0;
    }

    self._id_1B68 fadeovertime( var_0 );
    self._id_1B68.alpha = 1;
}

_id_73FE()
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "cancelBoundaryOverlayHide" );
    var_0 = 0.2;

    if ( !isdefined( self._id_1B68 ) )
        return;

    self._id_1B68 fadeovertime( var_0 );
    self._id_1B68.alpha = 0;
    wait( var_0 );
    self._id_1B68 destroy();
}

_id_73D9()
{
    var_0 = 6000;
    var_1 = 6;

    if ( !isdefined( self._id_1B6B ) )
    {
        self._id_1B6B = 0;
        self._id_1B6C = 1;
    }

    if ( self._id_1B6B > gettime() )
        return;

    if ( isdefined( game["music"]["boundary_warning"] ) && _func_344( game["music"]["boundary_warning"] ) )
        _func_351( game["music"]["boundary_warning"], undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, self );

    var_2 = _id_0506::_id_A618( "out_of_bounds" + self._id_1B6C, 0.5, "death", 1, self );

    if ( common_scripts\utility::_id_562E( var_2 ) )
    {
        self._id_1B6B = gettime() + var_0;
        self._id_1B6C++;

        if ( self._id_1B6C > var_1 )
            self._id_1B6C = 1;
    }
}

_id_7400( var_0 )
{
    self endon( "deathSentence" );
    self endon( "death" );
    self endon( "disconnect" );
    self._id_5B69 = gettime();

    if ( _id_7410( var_0 ) )
        return;

    thread _id_73C5();
    var_1 = var_0._id_0165;

    if ( !isdefined( self._id_08D0 ) )
        self._id_08D0 = level._id_1B69[var_1].time;

    var_2 = gettime() + self._id_08D0;

    if ( isdefined( self._id_50E7 ) )
        var_2 = _func_0AF( var_2, self._id_50E7 );

    _id_73AD( var_0 );

    if ( !isdefined( self._id_08CF ) )
        self._id_08CF = var_2;

    _id_747F();
    _id_73D9();

    for (;;)
    {
        waitframe();

        if ( isdefined( self._id_08CF ) && gettime() > self._id_08CF )
        {
            thread _id_2AB1( "boundaryraid_mp" );
            return;
        }
        else if ( gettime() - self._id_5B69 > 100 )
        {
            _id_7443( "active" );
            self._id_08CF = undefined;
            _id_747F();
            return;
        }

        if ( !isdefined( self._id_08D0 ) )
            self._id_08D0 = level._id_1B69[var_1].time;

        if ( _id_7415( var_0, "active" ) )
            self._id_08D0 = self._id_08D0 - 50;
    }
}

_id_7405( var_0 )
{
    self endon( "deathSentence" );
    self endon( "death" );
    self endon( "disconnect" );
    self._id_5BAC = gettime();

    if ( _id_7410( var_0 ) )
        return;

    thread _id_73C5();
    var_1 = var_0._id_0165;
    var_2 = level._id_1B69[var_1].time;
    var_3 = 3000;

    if ( var_2 - gettime() < var_3 )
    {
        if ( !_id_7411( "active" ) )
            return;
    }

    _id_73AD( var_0 );

    if ( !isdefined( self._id_50E7 ) )
        self._id_50E7 = var_2;

    self._id_781A = 0;
    var_4 = gettime();

    if ( gettime() - level._id_1B69[var_1].starttime <= 100 )
        self._id_781A = 1;

    _id_747F();

    for (;;)
    {
        waitframe();

        if ( isdefined( self._id_50E7 ) && gettime() >= self._id_50E7 )
        {
            thread _id_2AB1( "retreatraid_mp" );
            return;
        }
        else if ( gettime() - self._id_5BAC > 100 )
        {
            _id_7443( "incoming" );
            self._id_50E7 = undefined;
            _id_747F();

            if ( self._id_781A == 1 )
            {
                self._id_781A = 0;
                _id_0502::_id_7926( self );
            }

            return;
        }
    }
}

_id_73C5()
{
    self notify( "playerCleanupBoundaryDataOnDeath" );
    self endon( "playerCleanupBoundaryDataOnDeath" );
    self endon( "disconnect" );
    common_scripts\utility::_id_A732( "death", "deathSentence" );
    self._id_08CF = undefined;
    self._id_50E7 = undefined;
    self._id_2AB1 = undefined;
    self._id_1B69 = undefined;
    _id_747F();
}

_id_2AB1( var_0 )
{
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );
    self._id_2AB1 = 1;
    _id_747F();

    if ( isdefined( self _meth_85E2() ) )
    {
        self _meth_80F4();
        self _meth_8059( self.maxhealth * 10, self.origin, self, undefined, "MOD_EXPLOSIVE" );
    }
    else
        thread _id_2AB2( var_0 );
}

_id_2AB2( var_0 )
{
    var_1 = self;
    var_2 = self.origin;
    var_3 = self.angles;
    var_4 = self geteye() + anglestoforward( var_3 ) * 40;
    var_5 = var_2 + anglestoforward( var_3 ) * 70;
    var_6 = bullettrace( var_5 + ( 0, 0, 32 ), var_5 + ( 0, 0, -32 ), 0, undefined );
    var_5 = var_6["position"];
    var_7 = spawn( "script_model", var_5 );
    var_7.origin = var_5;
    var_7.angles = var_3;
    var_7 setmodel( "npc_ger_smi44_bouncing_betty" );
    var_7 _id_0378::_id_8D74( "wpn_bouncingbetty_trigger" );
    maps\mp\gametypes\_hostmigration::_id_A6F5( 0.1 );
    var_7 _id_0378::_id_8D74( "wpn_bouncingbetty_spin" );
    var_7 _meth_82B1( var_4, 0.7, 0, 0.65 );
    var_7 _meth_82C0( ( 0, 750, 32 ), 0.7, 0, 0.65 );
    var_7 thread _id_74DD();
    maps\mp\gametypes\_hostmigration::_id_A6F5( 0.65 );
    var_7 _id_0378::_id_8D74( "wpn_bouncingbetty_exp" );
    var_8 = var_7 gettagorigin( "tag_fx" );
    playfx( level._id_61C8, var_8 );
    maps\mp\gametypes\_hostmigration::_id_A6F5( 0.05 );
    var_7 _meth_8511();

    if ( isdefined( var_1 ) && isalive( var_1 ) )
        var_1 _meth_8059( 750, var_1.origin, var_1, undefined, "MOD_EXPLOSIVE", var_0 );

    maps\mp\gametypes\_hostmigration::_id_A6F5( 1.0 );
    var_7 delete();
}

_id_74DD()
{
    self endon( "death" );
    var_0 = gettime() + 1000;

    while ( gettime() < var_0 )
    {
        waitframe();
        _func_147( level._id_61CF, self, "tag_fx_spin1" );
        _func_147( level._id_61CF, self, "tag_fx_spin3" );
        waitframe();
        _func_147( level._id_61CF, self, "tag_fx_spin2" );
        _func_147( level._id_61CF, self, "tag_fx_spin4" );
    }
}

_id_8BEA( var_0 )
{
    foreach ( var_2 in level._id_1B69 )
    {
        if ( common_scripts\utility::_id_562E( var_2._id_A55D ) )
        {
            foreach ( var_4 in var_2._id_A582 )
                var_4 _meth_8005( var_0 );
        }
    }
}

_id_7D4F( var_0 )
{
    foreach ( var_2 in level._id_1B69 )
    {
        if ( common_scripts\utility::_id_562E( var_2._id_A55D ) )
        {
            if ( var_2.team == var_0.team )
            {
                foreach ( var_4 in var_2._id_A582 )
                    var_4 _meth_8006( var_0 );
            }
            else
            {
                foreach ( var_4 in var_2._id_A582 )
                    var_4 _meth_8005( var_0 );
            }
        }
    }
}

_id_9C77( var_0, var_1 )
{
    level notify( "transitionBoundary" );

    if ( common_scripts\utility::_id_562E( level._id_79C2._id_6980 ) )
        waittillframeend;

    _id_863D( var_0, "incoming", var_1 );
    level._id_79C2._id_6980 = 1;
    level._id_79C2._id_694A = gettime();
    level maps\mp\gametypes\_hostmigration::_id_A74C( "transitionBoundary", var_1 );
    _id_863D( var_0, "active", 5 );
    level._id_79C2._id_6980 = undefined;
}
