// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    if ( animscripts\shg_asm\asm_interface::_id_105A() )
        return;

    self endon( "killanimscript" );

    if ( !common_scripts\utility::_id_562E( self._id_8241 ) )
        childthread animscripts\shg_asm\soldier\common\shared::_id_60DE();

    self _meth_818D( "gravity", 0 );

    if ( self _meth_81CD() )
    {
        self _meth_859C( 0 );
        animscripts\shg_asm\asm_interface::_id_106F( 1.25 );
        var_0 = animscripts\shg_asm\asm_interface::_id_104B();
        var_1 = "exposed_idle";

        if ( self._id_0794._id_7587 != "stand" )
            var_1 = "exposed_crouch_idle";

        if ( var_0 != var_1 )
        {
            animscripts\shg_asm\asm_interface::_id_1043( var_1 );
            animscripts\shg_asm\asm_interface::_id_107D( var_1 );
        }
    }
    else
        animscripts\shg_asm\asm_interface::_id_106F( 1.2 );

    animscripts\shg_asm\asm_interface::_id_1078();
    animscripts\shg_asm\soldier\common\shared::_id_2191();
    animscripts\shg_asm\asm_interface::_id_106E();
    animscripts\shg_asm\soldier\common\shared::_id_21A4();
    animscripts\shg_asm\common\move_common::_id_5195();
    animscripts\shg_asm\blackboard::_id_177A( 0, "is_strafing", 0 );
    animscripts\shg_asm\blackboard::_id_177A( 0, "bullets_fired_counter", 0 );
    animscripts\shg_asm\blackboard::_id_177C( "arrival_node", undefined );
    var_2 = _id_2195();
    var_3 = animscripts\shg_asm\soldier\common\shared::_id_55F1();

    if ( isdefined( self.grenade ) )
        _id_02A8::_id_2A56( "react_grenade", self.team == "allies" );

    if ( !self _meth_81CD() )
    {
        if ( animscripts\shg_asm\soldier\common\shared::_id_563E() && !animscripts\shg_asm\soldier\common\shared::_id_8B84() )
            animscripts\shg_asm\soldier\common\shared::_id_30EF();

        var_4 = animscripts\shg_asm\soldier\common\shared::_id_411F( self._id_010D );

        if ( isdefined( var_4 ) )
        {
            animscripts\shg_asm\blackboard::_id_177C( "arrival_node", self._id_010D );
            self _meth_81E4( self.origin, self._id_010D.angles[1], 0 );
            wait 0.1;
        }

        if ( isdefined( self._id_010D ) && distancesquared( self._id_010D.origin, self.origin ) < 4 && distancesquared( self._id_011F, self._id_010D.origin ) < 4 && self._id_0794._id_64B0 == "stop" )
        {
            self _meth_81C2( self._id_010D.origin, self.angles );
            self _meth_823D();
            return;
        }
    }

    var_0 = animscripts\shg_asm\asm_interface::_id_104B();

    if ( animscripts\shg_asm\soldier\common\shared::_id_5555( var_0 ) && animscripts\shg_asm\soldier\common\shared::_id_552F( var_0 ) )
    {
        var_1 = "exposed";

        if ( var_0 == "corner_crouch_right_lean" || var_0 == "corner_crouch_left_lean" )
            var_1 = "exposed_crouch";

        animscripts\shg_asm\asm_interface::_id_106A( var_1 );
        animscripts\shg_asm\asm_interface::_id_1082( var_1 );
        self _meth_818D( "gravity", 0 );
        self _meth_818E( "face angle", self.angles[1] );
        animscripts\shg_asm\asm_interface::_id_107D( var_1 );
    }

    var_5 = 1;

    while ( var_5 )
    {
        var_5 = 0;
        var_6 = undefined;
        var_0 = animscripts\shg_asm\asm_interface::_id_104B();

        if ( isdefined( self._id_010D ) && animscripts\shg_asm\soldier\common\shared::_id_5555( var_0 ) )
        {
            var_0 = animscripts\shg_asm\asm_interface::_id_1077( var_0 );
            var_7 = distancesquared( self.origin, self._id_010D.origin );

            if ( self._id_0794._id_64B0 == "stop" && animscripts\shg_asm\soldier\common\shared::_id_5555( var_0 ) && var_7 > 225 && var_7 < 65536 && animscripts\shg_asm\soldier\common\shared::_id_5555( animscripts\shg_asm\soldier\common\shared::_id_4249( self._id_010D ) ) )
            {
                var_8 = self.angles + animscripts\shg_asm\soldier\common\shared::_id_4062( var_0 );
                var_9 = anglestoforward( var_8 );
                var_10 = vectornormalize( self._id_010D.origin - self.origin );
                var_11 = vectordot( var_9, var_10 );

                if ( _func_0AE( var_11 ) < 0.1 )
                {
                    if ( self _meth_81BF( self._id_010D.origin ) )
                        var_6 = self._id_010D;
                }
            }

            if ( isdefined( var_6 ) )
            {
                var_12 = vectornormalize( var_6.origin - self.origin );
                var_13 = anglestoforward( var_6.angles );
                var_14 = "shuffle_right";

                if ( var_13[0] * var_12[1] - var_13[1] * var_12[0] > 0 )
                    var_14 = "shuffle_left";

                animscripts\shg_asm\asm_interface::_id_1041( var_14, [ ::_id_6A96 ] );
                animscripts\shg_asm\asm_interface::_id_103D( var_14, [ ::_id_6A95 ] );
                animscripts\shg_asm\asm_interface::_id_103F( var_14, [ animscripts\shg_asm\common\move_common::_id_6A9C, var_14 ] );
                animscripts\shg_asm\asm_interface::_id_106A( var_14 );
                animscripts\shg_asm\asm_interface::_id_107D( var_14 );
                var_5 = _id_8C2E( var_6 );
            }
        }
    }

    var_0 = animscripts\shg_asm\asm_interface::_id_104B();

    if ( animscripts\shg_asm\soldier\common\shared::_id_5616( var_0 ) )
        _id_30E7( "cover_crouch" );

    var_15 = animscripts\shg_asm\soldier\common\shared::_id_40F2();

    if ( isdefined( var_15 ) && self _meth_815D( var_15 ) )
    {
        var_16 = animscripts\shg_asm\soldier\common\shared::_id_4249( var_15 );

        if ( issubstr( var_16, "turret" ) )
        {
            var_0 = animscripts\shg_asm\asm_interface::_id_104B();

            if ( var_0 != var_16 )
            {
                animscripts\shg_asm\asm_interface::_id_1043( var_16 );
                animscripts\shg_asm\asm_interface::_id_107D( var_16 );
            }
        }
    }

    var_17 = 0;
    var_18 = animscripts\shg_asm\soldier\traverse::_id_5535( self._id_013A );
    var_0 = animscripts\shg_asm\asm_interface::_id_104B();
    var_19 = undefined;

    if ( var_3 )
        var_19 = 16;
    else
        var_19 = animscripts\shg_asm\common\move_common::_id_40F4();

    var_20 = !var_18 && animscripts\shg_asm\soldier\common\shared::_id_4284() < var_19 && ( !animscripts\shg_asm\soldier\common\shared::_id_5555( var_0 ) || !self _meth_81F1() );
    var_21 = animscripts\shg_asm\soldier\common\shared::_id_4233( var_20 );

    if ( var_0 != var_21 )
    {
        if ( !var_20 && animscripts\shg_asm\soldier\common\shared::_id_5548( var_21 ) )
        {
            if ( animscripts\shg_asm\soldier\common\shared::_id_5555( var_0 ) )
            {
                var_15 = animscripts\shg_asm\soldier\common\shared::_id_40F2();
                animscripts\shg_asm\soldier\combat::_id_30A3( var_0, var_15 );
            }

            _id_21A1( var_0, var_21 );
            animscripts\shg_asm\common\move_common::_id_309E( var_21 );
        }
        else if ( var_2 || self _meth_81CD() || !var_18 && !var_20 && !animscripts\shg_asm\soldier\common\shared::_id_5545( var_21 ) && animscripts\shg_asm\common\move_common::_id_8B6C( var_21 ) )
            var_17 = animscripts\shg_asm\common\move_common::_id_30B0( 1 );
    }

    var_0 = animscripts\shg_asm\asm_interface::_id_104B();

    if ( animscripts\shg_asm\asm_interface::_id_105C( var_0 ) )
    {
        if ( self._id_0794._id_64B0 == "run" )
        {
            var_22 = "run_forward";
            animscripts\shg_asm\asm_interface::_id_1043( var_22 );
            animscripts\shg_asm\asm_interface::_id_107D( var_22 );
            animscripts\shg_asm\common\move_common::_id_6AB0();
        }
        else if ( self._id_0794._id_64B0 == "walk" )
        {
            var_23 = "walk_forward";
            animscripts\shg_asm\asm_interface::_id_1043( var_23 );
            animscripts\shg_asm\asm_interface::_id_107D( var_23 );
            animscripts\shg_asm\common\move_common::_id_6AB0();
        }
    }
    else
    {
        [var_25, var_26] = animscripts\shg_asm\asm_interface::_id_104D( var_0 );

        if ( isdefined( var_26 ) && var_26 != "stop" )
        {
            animscripts\shg_asm\common\move_common::_id_6AB0();
            childthread animscripts\shg_asm\common\move_common::_id_9E86();
        }
    }

    var_27 = animscripts\shg_asm\soldier\common\shared::_id_4233( var_20 );
    var_0 = animscripts\shg_asm\asm_interface::_id_104B();

    if ( var_0 != var_27 )
    {
        if ( animscripts\shg_asm\soldier\common\shared::_id_5545( var_27 ) )
        {
            if ( animscripts\shg_asm\soldier\common\shared::_id_5555( var_0 ) )
            {
                var_15 = animscripts\shg_asm\soldier\common\shared::_id_40F2();
                animscripts\shg_asm\soldier\combat::_id_30A3( var_0, var_15 );
                var_0 = animscripts\shg_asm\asm_interface::_id_104B();
            }

            _id_21A1( var_0, var_27 );
            var_0 = animscripts\shg_asm\asm_interface::_id_104B();

            if ( ( animscripts\shg_asm\soldier\common\shared::_id_5615( var_0 ) || var_0 == "prone" ) && var_0 != "exposed" )
            {
                var_28 = "exposed";
                animscripts\shg_asm\asm_interface::_id_106A( var_28 );
                animscripts\shg_asm\asm_interface::_id_107D( var_28 );
            }
        }

        var_29 = var_20 || var_18 || !_id_0290::_id_0AA3( "exits" ) || self _meth_81CD();

        if ( var_29 )
            animscripts\shg_asm\common\move_common::_id_3DEA( var_27 );
        else
            animscripts\shg_asm\common\move_common::_id_77BB( var_27 );

        animscripts\shg_asm\asm_interface::_id_107D( var_27 );
    }

    childthread animscripts\shg_asm\common\move_common::_id_64B2();
    childthread _id_0FCA();
    childthread animscripts\shg_asm\common\move_common::_id_9E9A();
    childthread animscripts\shg_asm\soldier\common\shared::_id_AA1E();
    childthread _id_8CF1();

    if ( !common_scripts\utility::_id_562E( self._id_8241 ) )
        childthread _id_2595();
}

_id_0085()
{
    self _meth_859C( 1 );
    animscripts\shg_asm\asm_interface::_id_106E();
    _id_0293::_id_9400();
    animscripts\shg_asm\asm_interface::_id_103B();
}

_id_6A96()
{
    self _meth_818D( "zonly_physics", 0 );
    self _meth_818E( "face angle", self.angles[1] );
}

_id_6A95()
{
    animscripts\shg_asm\blackboard::_id_177C( "is_moving", 1 );
    self _meth_818D( "none", 0 );
    var_0 = vectortoangles( self._id_00F1 );
    self _meth_818E( "face angle", var_0[1] );
}

_id_30E7( var_0 )
{
    animscripts\shg_asm\asm_interface::_id_106A( var_0 );
    animscripts\shg_asm\asm_interface::_id_1082( var_0 );
    self _meth_818D( "zonly_physics" );
    self _meth_818E( "face angle", self.angles[1] );
    animscripts\shg_asm\asm_interface::_id_107D( var_0 );
}

_id_8C2E( var_0 )
{
    var_1 = animscripts\shg_asm\asm_interface::_id_104B();
    var_2 = animscripts\shg_asm\soldier\common\shared::_id_4249( var_0 );
    var_3 = 32;
    var_4 = animscripts\shg_asm\asm_interface::_id_1053( var_1, var_2 );

    if ( isdefined( var_4 ) )
        var_3 = length( _func_083( var_4, 0, 1 ) );

    var_5 = 1;

    for (;;)
    {
        if ( !var_5 )
            wait( self._id_0AB2._id_0FCB );
        else
            var_5 = 0;

        if ( self._id_0794._id_64B0 == "stop" )
            return 1;

        if ( !isdefined( var_0 ) || !isdefined( self._id_010D ) || var_0 != self._id_010D )
        {
            _id_30E7( "cover_crouch" );
            return 1;
        }

        if ( animscripts\shg_asm\soldier\common\shared::_id_55F1() )
            continue;

        var_6 = animscripts\shg_asm\soldier\common\shared::_id_4284();

        if ( var_6 == 0 || var_6 > var_3 )
            continue;

        break;
    }

    animscripts\shg_asm\blackboard::_id_177C( "arrival_node", self._id_010D );
    self _meth_81E4( self.origin, self._id_010D.angles[1], 0 );
    waitframe();
    return 0;
}

_id_0FCA()
{
    var_0 = 1;
    var_1 = 160;
    var_2 = undefined;
    var_3 = "exposed";
    var_4 = undefined;
    var_5 = 1;

    for (;;)
    {
        if ( !var_5 )
            wait( self._id_0AB2._id_0FCB );
        else
            var_5 = 0;

        var_2 = _id_0321::_id_41AF();

        if ( self _meth_81CD() )
        {
            var_6 = animscripts\shg_asm\soldier\common\shared::_id_4284();

            if ( var_6 < 16 )
                break;
        }
        else
        {
            if ( _id_55A4() )
            {
                var_7 = _id_21FE( [ "smoke_walk_to_exposed_2" ] );
                var_8 = animscripts\shg_asm\asm_interface::_id_1046( var_7 );
                var_9 = length( _func_083( var_8, 0, 1 ) ) + 8;
                var_6 = animscripts\shg_asm\soldier\common\shared::_id_4284();

                if ( var_6 > var_9 )
                    continue;

                if ( isdefined( var_2 ) && isdefined( self._id_011F ) && distancesquared( var_2.origin, self._id_011F ) > 4 )
                {
                    var_2 = spawnstruct();
                    var_2.origin = self._id_011F;
                    var_2.angles = self.angles;
                }

                break;
            }

            if ( self._id_0794._id_64B0 == "stop" )
                continue;

            if ( !isdefined( var_2 ) )
                continue;

            if ( isdefined( var_2.type ) && var_2.type == "End" )
                continue;

            if ( !animscripts\shg_asm\soldier\common\shared::_id_55F1() && isdefined( var_2.target ) && ( !isdefined( var_2.type ) || var_2.type == "Path" ) )
            {
                if ( !isdefined( var_2.script_delay ) || var_2.script_delay == 0 )
                    continue;
            }

            if ( !isdefined( var_2.origin ) )
                continue;

            if ( isdefined( self._id_011F ) && _func_211( var_2.origin, self._id_011F ) > 225 )
                continue;

            var_10 = animscripts\shg_asm\blackboard::_id_1772( "arrivals_enabled" );

            if ( !var_10 )
                continue;

            if ( self._id_002F )
                continue;

            var_6 = animscripts\shg_asm\soldier\common\shared::_id_4284();

            if ( animscripts\shg_asm\soldier\common\shared::_id_559F() )
            {
                if ( self _meth_8406() )
                    continue;

                if ( var_6 == 0 || var_6 > 24 )
                    continue;

                break;
            }

            if ( !animscripts\shg_asm\soldier\common\shared::_id_5615( var_3 ) && animscripts\shg_asm\soldier\common\shared::_id_55F1() )
                continue;

            if ( var_6 == 0 || var_6 > var_1 )
                continue;

            var_11 = self _meth_8577();

            if ( var_6 - var_11 > 4 )
                continue;

            if ( !animscripts\shg_asm\soldier\common\shared::_id_559F() && var_6 > 4 )
            {
                var_12 = vectornormalize( var_2.origin - self.origin );
                var_4 = vectortoangles( var_12 );
                var_13 = _func_0DD( var_4[1] - self.angles[1] );

                if ( _func_0AE( var_13 ) > 90 )
                    continue;

                var_14 = _func_080( self.origin + ( 0, 0, 30 ), var_2.origin + ( 0, 0, 30 ) );

                if ( distance( var_14, var_2.origin ) > 32 )
                    continue;
            }

            var_15 = animscripts\shg_asm\soldier\common\shared::_id_40B4( var_2 );
            var_3 = animscripts\shg_asm\soldier\common\shared::_id_4249( var_2 );
            var_4 = animscripts\shg_asm\soldier\common\shared::_id_40B3( var_2, var_3 );
            [var_17, var_18] = animscripts\shg_asm\soldier\common\shared::_id_2201( var_15, var_2.origin, var_4 );

            if ( var_6 > distance( var_18, var_2.origin ) * 1.2 )
                continue;

            if ( animscripts\shg_asm\soldier\common\shared::_id_55F1() && !animscripts\shg_asm\asm_interface::_id_102C( var_17 ) )
                continue;

            break;
        }
    }

    var_19 = animscripts\shg_asm\asm_interface::_id_104B();

    if ( var_19 == "burn_walk" && !self._id_0068 )
        self _meth_805A( self.origin, self._id_0063, undefined, "MOD_BURNED_OVER_TIME" );
    else
    {
        if ( isdefined( self.team ) )
            thread _id_02A8::_id_2A56( "react_cover", self.team != "allies" );

        animscripts\shg_asm\blackboard::_id_177C( "arrival_node", var_2 );

        if ( animscripts\shg_asm\soldier\common\shared::_id_55A5() )
            self _meth_81E4( self.origin, self.angles[1], 0 );
        else
        {
            if ( isdefined( var_2 ) && isdefined( var_4 ) )
            {
                self _meth_81E4( self.origin, var_4[1], 0 );
                return;
            }

            self _meth_81E4( self.origin, self.angles[1], 0 );
        }
    }
}

_id_2595()
{
    var_0 = 0.2;

    for (;;)
    {
        wait( var_0 );

        if ( self _meth_8406() && isdefined( self._id_0088 ) && animscripts\shg_asm\soldier\common\shared::_id_5570( distance( self._id_00AD, self._id_0088.origin ) ) )
            continue;

        if ( animscripts\shg_asm\soldier\common\shared::_id_8B50() )
            animscripts\shg_asm\soldier\common\shared::_id_2594();
    }
}

_id_21A1( var_0, var_1 )
{
    if ( animscripts\shg_asm\soldier\common\shared::_id_5615( var_0 ) )
    {
        var_2 = animscripts\shg_asm\soldier\common\shared::_id_4119( var_1 );
        var_3 = _func_0DD( self.angles[1] - vectortoangles( self._id_00F1 )[1] );
        var_4 = _func_0DD( var_2 - var_3 );

        if ( _func_0AE( var_4 ) > 60 )
        {
            animscripts\shg_asm\soldier\combat::_id_30B2( var_0, "exposed", var_4, [ animscripts\shg_asm\common\move_common::_id_6A8C ] );
            var_0 = animscripts\shg_asm\asm_interface::_id_104B();
        }
    }
}

_id_2195()
{
    if ( self _meth_81CD() )
        return 0;

    if ( animscripts\shg_asm\blackboard::_id_1772( "in_smoke_behavior" ) || animscripts\shg_asm\blackboard::_id_1772( "force_smoke_behavior" ) )
        return 1;

    if ( isdefined( self._id_0183 ) )
    {
        animscripts\shg_asm\blackboard::_id_177C( "in_smoke_behavior", 1 );
        animscripts\shg_asm\blackboard::_id_177C( "next_smoke_blindfire_time", gettime() + animscripts\shg_asm\soldier\common\shared::_id_4335() );
        var_0 = level.player _meth_820E( "ach_chainSmoker" );

        if ( var_0 < 50 )
        {
            level.player _meth_820F( "ach_chainSmoker", var_0 + 1 );

            if ( var_0 + 1 >= 50 )
                _id_0321::_id_476F( "CHAIN_SMOKE" );
        }

        return 1;
    }

    return 0;
}

_id_3BA9( var_0 )
{
    animscripts\shg_asm\blackboard::_id_177C( "in_smoke_behavior", 0 );
}

_id_8CF1()
{
    for (;;)
    {
        _id_2195();
        waitframe();
    }
}

_id_55A4()
{
    if ( self _meth_81CD() )
        return 0;

    return isdefined( self._id_0183 ) || animscripts\shg_asm\blackboard::_id_1772( "force_smoke_behavior" );
}

_id_21FE( var_0 )
{
    if ( var_0.size == 1 )
        return var_0[0];

    var_1 = ( 1, 0, 0 );

    if ( _id_55A4() )
    {
        if ( isdefined( self._id_0088 ) )
            var_1 = self._id_0088.origin - self.origin;
    }
    else if ( isdefined( self._id_0063 ) )
        var_1 = self._id_0063.origin - self.origin;
    else
        var_1 = level.player.origin - self.origin;

    var_1 = ( var_1[0], var_1[1], 0.0 );
    var_1 = vectornormalize( var_1 );
    var_2 = vectortoangles( var_1 );
    var_3 = animscripts\shg_asm\soldier\common\shared::_id_21FF( var_0, var_2, self.angles );
    return var_3;
}
