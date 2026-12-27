// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

#using_animtree("generic_human");

_id_6EF7( var_0, var_1, var_2, var_3 )
{
    self endon( "death" );
    self endon( "damage" );
    self endon( "end_patrol" );
    self endon( "dog_attacks_ai" );
    waittillframeend;

    if ( isdefined( self._id_0088 ) )
        return;

    self endon( "enemy" );
    self._id_6F09 = undefined;
    thread _id_A722();
    thread _id_A72F();
    self._id_00AE = 32;
    self _meth_81C6( "stand" );
    self._id_0057 = "no_cover";
    self._id_0013 = 1;

    if ( !isdefined( self._id_8266 ) )
        self._id_8266 = 1;

    if ( isdefined( var_1 ) && var_1 )
        self._id_8266 = 2;
    else if ( isdefined( var_2 ) && var_2 )
        self._id_8266 = 3;

    if ( _id_0290::_id_0AAE() )
    {
        _id_6F10();

        if ( !isdefined( var_3 ) && isdefined( self.animation ) )
            var_3 = _func_2CB( #animtree, self.animation );

        if ( isdefined( var_3 ) )
            _id_0290::_id_0AB8( var_3 );
    }

    if ( isdefined( self._id_8209 ) )
    {
        self._id_6A62 = self._id_64BA;
        self._id_64BA = self._id_8209;
    }

    _id_5DBB();

    if ( isdefined( var_0 ) )
        self.target = var_0;

    var_4 = _id_6F02();
    var_5 = _id_6F01( var_4 );
    var_6 = _id_6F03( var_4 );
    var_7 = common_scripts\utility::random( self [[ var_5 ]]() );

    if ( isdefined( self._id_81A3 ) )
        common_scripts\utility::_id_3C9F( self._id_81A3 );

    var_8 = var_7;
    var_9 = 0;

    if ( self._id_0F48 == "human" && isdefined( self._id_5C11 ) )
    {
        if ( _id_0290::_id_0AAE() && isdefined( var_8 ) && gettime() - self._id_5C11 < 50 && distancesquared( var_8.origin, self.origin ) > self._id_00AE * self._id_00AE )
            var_9 = 1;
    }
    else if ( _id_0290::_id_0AAE() && isdefined( var_8 ) && distancesquared( var_8.origin, self.origin ) > self._id_00AE * self._id_00AE )
        var_9 = 1;

    if ( var_9 && animscripts\shg_asm\asm_interface::_id_104B() != "run_forward" )
        animscripts\shg_asm\asm_interface::_id_1043( "run_forward" );

    _id_6EF9();

    for (;;)
    {
        if ( isdefined( self._id_0723 ) )
            self._id_0723._id_2B41 = "Wait 4 nextgoal";

        while ( isdefined( var_8._id_6EFA ) && var_8._id_6EFA != self )
            waitframe();

        var_7._id_6EFA = undefined;
        var_7 = var_8;
        self notify( "release_node" );
        var_7._id_6EFA = self;
        self._id_5B39 = var_7;
        self [[ var_6 ]]( var_7 );
        childthread _id_6F07( var_7, var_5 );

        if ( isdefined( var_7.radius ) && var_7.radius > 0 )
            self._id_00AE = var_7.radius;
        else
            self._id_00AE = 32;

        if ( isdefined( self._id_0723 ) )
            self._id_0723._id_2B41 = "Patrolling";

        self waittill( "goal" );
        var_7 notify( "trigger", self );

        if ( isdefined( var_7._id_81A0 ) )
            common_scripts\utility::flag_set( var_7._id_81A0 );

        if ( isdefined( var_7._id_8183 ) )
            common_scripts\utility::_id_379A( var_7._id_8183 );

        if ( isdefined( var_7._id_819B ) )
            common_scripts\utility::_id_3C7B( var_7._id_819B );

        if ( isdefined( var_7._id_8158 ) && var_7._id_8158 )
        {
            var_10 = 1024;

            if ( isdefined( var_7._id_8260 ) )
                var_10 = _func_0AD( var_7._id_8260 );

            _id_0321::_id_0A7F( [ self ], var_10 );
        }

        var_11 = var_7 [[ var_5 ]]();

        if ( !var_11.size )
        {
            if ( isdefined( self._id_0723 ) )
                self._id_0723._id_2B41 = "@EndOfPath";

            self notify( "reached_path_end" );
            self notify( "_patrol_reached_path_end" );

            if ( isalive( self._id_6F0A ) )
                self._id_6F0A notify( "master_reached_patrol_end" );
        }

        if ( isdefined( var_7._id_8209 ) )
            self._id_64BA = var_7._id_8209;

        if ( isdefined( var_7._id_81A3 ) )
            common_scripts\utility::_id_3C9F( var_7._id_81A3 );

        var_7 common_scripts\utility::script_delay();

        if ( isdefined( var_7._id_824F ) )
            level notify( var_7._id_824F, var_7, self );

        _id_0294::_id_0E58( var_7 );
        var_7 common_scripts\utility::_id_8155();

        if ( !var_11.size )
            break;

        var_8 = common_scripts\utility::_id_7A45( var_11 );
    }
}

_id_6F13( var_0, var_1 )
{
    if ( isdefined( var_0._id_81A3 ) && !common_scripts\utility::_id_3C77( var_0._id_81A3 ) )
        return 1;

    if ( isdefined( var_0.script_delay ) && var_0.script_delay > 0 )
        return 1;

    if ( isdefined( var_0._id_8154 ) && isdefined( var_0._id_8153 ) )
        return 1;

    if ( isdefined( var_0._id_8155 ) && var_0._id_8155 > 0 )
        return 1;

    if ( isdefined( var_0._id_8157 ) && isdefined( var_0._id_8156 ) )
        return 1;

    var_2 = _id_0294::_id_0E60( var_0 );

    if ( isdefined( var_2 ) && !var_2 _id_0294::_id_0E5C( var_0 ) )
        return 1;

    var_3 = var_0 [[ var_1 ]]();

    if ( isdefined( var_3 ) && var_3.size > 0 )
    {
        foreach ( var_5 in var_3 )
        {
            if ( isdefined( var_5._id_6EFA ) && var_5._id_6EFA != self )
                return 1;
        }
    }
    else if ( isdefined( var_0._id_818A ) && var_0._id_818A > 0 )
        return 1;

    return 0;
}

_id_6F07( var_0, var_1 )
{
    self notify( "patrol_monitor_path_state" );
    self endon( "patrol_monitor_path_state" );
    animscripts\shg_asm\asm_interface::_id_1071( 0 );

    for (;;)
    {
        var_2 = _id_6F13( var_0, var_1 );
        animscripts\shg_asm\asm_interface::_id_1070( var_2 );
        var_3 = self _meth_8652( 2 );

        if ( !isdefined( var_3 ) || var_3.size < 2 )
            animscripts\shg_asm\asm_interface::_id_1071( 1 );

        wait 0.5;
    }
}

_id_6F08()
{
    if ( common_scripts\utility::_id_562E( self._id_6F09 ) )
        return;

    var_0 = 0;

    if ( isdefined( self._id_8266 ) )
    {
        if ( isdefined( self._id_5B39 ) )
            self._id_5B39._id_6EFA = undefined;

        waitframe();
        self notify( "release_node" );
        self notify( "end_patrol" );
        var_0 = 1;
    }
    else if ( !isdefined( self._id_8062 ) )
    {
        self._id_8062 = spawnstruct();

        if ( isdefined( self._id_5B49 ) )
        {
            self._id_8062.origin = self._id_5B49.origin;
            self._id_8062.angles = self._id_5B49.angles;
        }
        else if ( isdefined( self._id_5B48 ) )
        {
            self._id_8062.origin = self._id_5B48.origin;
            self._id_8062.angles = self._id_5B48.angles;
        }
        else if ( isdefined( self._id_5B4A ) )
        {
            self._id_8062.origin = self._id_5B4A;
            self._id_8062.angles = self.angles;
        }
        else
        {
            self._id_8062.origin = self.origin;
            self._id_8062.angles = self.angles;
        }
    }

    self notify( "movemode" );
    self notify( "move_interrupt" );
    self notify( "stop_move_anim_update" );
    self notify( "stop_loop" );
    self._id_00AE = max( self._id_00AE, 100 );

    if ( distancesquared( self.origin, _id_0321::_id_41B0() ) > self._id_00AE * self._id_00AE )
        _id_0321::_id_84C2( self.origin );

    self._id_6F09 = 1;
    return var_0;
}

_id_6F0E()
{
    self notify( "stop_loop" );
    self._id_6F09 = undefined;

    if ( isdefined( self._id_8266 ) )
    {
        if ( isdefined( self._id_5B39 ) )
            self.target = self._id_5B39.targetname;

        thread _id_6EF7();
        return 1;
    }
    else if ( isalive( self._id_6F06 ) )
    {
        thread _id_6F84();
        _id_0321::_id_8474();
        self._id_81D3 = undefined;
        return 1;
    }
    else if ( isdefined( self._id_8062 ) )
    {
        if ( self.type == "dog" )
        {
            _id_0321::_id_8474();
            self._id_81D3 = undefined;
        }

        _id_0321::_id_84BA( self._id_8062 );
        self._id_00AE = 40;
        _id_6F10();
        thread _id_6F04();
        return 1;
    }

    return 0;
}

_id_6F04()
{
    self endon( "death" );
    self endon( "end_patrol" );
    self notify( "patrol_idle_after_returning" );
    self endon( "patrol_idle_after_returning" );
    var_0 = self.origin;
    var_1 = self.angles;
    self waittill( "goal" );

    if ( !isdefined( self._id_81DA ) )
        return;

    while ( distancesquared( self.origin, var_0 ) > 0.001 || distancesquared( self.angles, var_1 ) > 0.001 )
    {
        var_0 = self.origin;
        var_1 = self.angles;
        waitframe();
    }

    self thread [[ level._id_47D3["_idle_call_idle_func"] ]]();
}

_id_6F10()
{
    var_0 = "patrol";

    if ( isdefined( self._id_8266 ) )
    {
        if ( int( self._id_8266 ) > 0 )
        {
            switch ( int( self._id_8266 ) )
            {
                case 2:
                    var_0 = "search";
                    break;
                case 3:
                    var_0 = "casual_unarmed";
                    break;
                case 4:
                    var_0 = undefined;
                    break;
                default:
                    var_0 = "patrol";
                    break;
            }
        }
        else
            var_0 = self._id_8266;
    }

    _id_6F11( var_0 );
}

_id_6F11( var_0 )
{
    if ( common_scripts\utility::_id_562E( self._id_1075._id_2F74 ) )
        return;

    if ( isdefined( var_0 ) && var_0 != "run" )
    {
        _id_0290::_id_0AD3( var_0 );
        _id_0290::_id_0AD4( "walk" );
    }
    else
    {
        _id_0290::_id_0AC3();
        _id_0290::_id_0AD4( "none" );
    }
}

_id_6F01( var_0 )
{
    var_1["ent"][1] = ::_id_4376;
    var_1["ent"][0] = common_scripts\utility::_id_41ED;
    var_1["node"][1] = ::_id_4378;
    var_1["node"][0] = common_scripts\utility::_id_41EE;
    var_1["struct"][1] = ::_id_437A;
    var_1["struct"][0] = common_scripts\utility::_id_41F0;

    if ( !isdefined( var_0 ) )
        var_0 = _id_6F02();

    return var_1[var_0["type"]][var_0["link"]];
}

_id_6F03( var_0 )
{
    var_1["ent"] = ::_id_84BB;
    var_1["node"] = _id_0321::_id_84C0;
    var_1["struct"] = ::_id_84BB;

    if ( !isdefined( var_0 ) )
        var_0 = _id_6F02();

    return var_1[var_0["type"]];
}

_id_6F02()
{
    var_0 = [];

    if ( isdefined( self.target ) )
    {
        var_0["link"] = 1;
        var_1 = _id_4376();
        var_2 = _id_4378();
        var_3 = _id_437A();

        if ( var_1.size )
            var_0["type"] = "ent";
        else if ( var_2.size )
            var_0["type"] = "node";
        else
            var_0["type"] = "struct";
    }
    else
    {
        var_0["link"] = 0;
        var_1 = common_scripts\utility::_id_41ED();
        var_2 = common_scripts\utility::_id_41EE();
        var_3 = common_scripts\utility::_id_41F0();

        if ( var_1.size )
            var_0["type"] = "ent";
        else if ( var_2.size )
            var_0["type"] = "node";
        else
            var_0["type"] = "struct";
    }

    return var_0;
}

_id_6EF9( var_0, var_1 )
{
    if ( !isdefined( var_0 ) && _func_0C3( self ) )
        var_0 = self;

    if ( !isdefined( var_1 ) )
        var_1 = _id_6F01();

    var_2 = [ self ];
    var_3 = [];

    while ( var_2.size > 0 )
    {
        var_4 = var_2[0];

        if ( common_scripts\utility::_id_0F79( var_3, var_4 ) )
        {
            var_2 = common_scripts\utility::_id_0F93( var_2, var_4 );
            continue;
        }

        var_3 = common_scripts\utility::_id_0F6F( var_3, var_4 );
        var_2 = common_scripts\utility::_id_0F93( var_2, var_4 );
        var_5 = self [[ var_1 ]]();
        var_2 = common_scripts\utility::_id_0F73( var_2, var_5 );
        var_2 = common_scripts\utility::_id_0F97( var_2 );
        _id_0294::_id_0E54( var_4 );
    }
}

_id_84BB( var_0 )
{
    var_1 = self _meth_8137( var_0.origin, 1 );

    if ( isdefined( var_1 ) )
        var_0.origin = var_1;

    _id_0321::_id_84BA( var_0 );
}

_id_A723()
{
    self endon( "end_patrol" );

    if ( isdefined( self._id_6F06 ) )
        self._id_6F06 endon( "death" );

    self waittill( "enemy" );
}

_id_A72F()
{
    self endon( "end_patrol" );
    self waittill( "death" );

    if ( !isdefined( self ) )
        return;

    self notify( "release_node" );

    if ( !isdefined( self._id_5B39 ) )
        return;

    if ( isdefined( self._id_5B39._id_6EFA ) && self._id_5B39._id_6EFA == self )
        self._id_5B39._id_6EFA = undefined;
}

_id_A722()
{
    self endon( "death" );
    self endon( "end_patrol" );
    _id_A723();

    if ( common_scripts\utility::_id_3798( "stealth_enabled" ) && common_scripts\utility::_id_3794( "stealth_enabled" ) )
    {
        if ( !isdefined( self._id_0088 ) )
            thread _id_A722();

        return;
    }

    if ( _id_0290::_id_0AAE() )
    {
        _id_0290::_id_0AC3();
        _id_0290::_id_0A78();
        _id_0290::_id_0AD4( "none" );
        animscripts\shg_asm\asm_interface::_id_1071( 0 );
        animscripts\shg_asm\asm_interface::_id_1070( 1 );
        self notify( "anim_notetrack", "finish" );
    }

    self._id_8266 = undefined;

    if ( !common_scripts\utility::_id_562E( self._id_60B9 ) )
    {
        _id_0321::_id_23BB();
        _id_0321::_id_23C9();
        self _meth_81C6( "stand", "crouch", "prone" );
        _id_0290::_id_843A( "cover" );
        _id_0290::_id_0A8E( 1 );

        if ( !_id_0321::_id_4916() )
        {
            self _meth_813C();
            self notify( "stop_animmode" );
        }

        self._id_8244 = undefined;
        self._id_00AE = level._id_2BA0;
    }

    if ( isdefined( self._id_6A38 ) )
        self._id_00D9 = self._id_6A38;

    self._id_64BA = 1;

    if ( !isdefined( self ) )
        return;

    self notify( "release_node" );

    if ( !isdefined( self._id_5B39 ) )
        return;

    self._id_5B39._id_6EFA = undefined;
}

_id_4376()
{
    var_0 = [];

    if ( isdefined( self.target ) )
        var_0 = getentarray( self.target, "targetname" );

    return var_0;
}

_id_4378()
{
    var_0 = [];

    if ( isdefined( self.target ) )
        var_0 = _func_0B6( self.target, "targetname" );

    return var_0;
}

_id_437A()
{
    var_0 = [];

    if ( isdefined( self.target ) )
        var_0 = common_scripts\utility::_id_46B7( self.target, "targetname" );

    return var_0;
}

_id_8BF1( var_0 )
{
    self endon( "release_node" );
}

_id_5DBB()
{
    if ( isdefined( self._id_6F0A ) )
    {
        self._id_6F0A thread _id_6F84();
        return self._id_6F0A;
    }
    else if ( isdefined( self._id_6F06 ) )
    {
        thread _id_6F84();
        return self._id_6F06;
    }

    if ( isdefined( self.script_exploder ) )
    {
        waittillframeend;
        var_0 = getentarray( self.script_exploder, "script_linkname" );

        if ( isdefined( var_0 ) && var_0.size > 0 )
        {
            var_0 = _func_1AC( var_0, self.origin );

            if ( var_0.size > 0 && isdefined( var_0[0] ) )
            {
                if ( self.type == "human" )
                {
                    self._id_6F0A = var_0[0];
                    var_0[0]._id_6F06 = self;
                    self._id_6F0A thread _id_6F84();
                    return self._id_6F0A;
                }
                else
                {
                    self._id_6F06 = var_0[0];
                    var_0[0]._id_6F0A = self;
                    thread _id_6F84();
                    return self._id_6F06;
                }
            }
        }
    }
}

_id_6F84()
{
    _id_0321::_id_8FA3( self );

    if ( isdefined( self._id_0088 ) )
        return;

    thread _id_A722();
    self endon( "death" );
    self endon( "pain_death" );
    self endon( "enemy" );
    self endon( "end_patrol" );
    self endon( "stealth_alert_level_changed" );
    self endon( "stealth_disabled" );
    self endon( "alert_handler" );
    self._id_6F06 endon( "death" );
    _id_0290::_id_0AD3( "patrol" );
    self._id_00AE = 64;
    var_0 = 0.25;

    while ( isalive( self._id_6F06 ) )
    {
        if ( !common_scripts\utility::_id_562E( self._id_6F08 ) )
        {
            var_1 = self._id_6F06.origin + anglestoright( self._id_6F06.angles ) * 30;

            if ( distancesquared( var_1, self.origin ) > self._id_00AE * 0.5 * ( self._id_00AE * 0.5 ) )
                self _meth_81A2( var_1 );
        }

        wait( var_0 );
    }
}
