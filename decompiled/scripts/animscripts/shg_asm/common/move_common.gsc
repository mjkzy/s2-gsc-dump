// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_5195()
{
    animscripts\shg_asm\blackboard::_id_177A( 0, "is_moving", 0 );
    animscripts\shg_asm\blackboard::_id_177A( 0, "is_exiting", 0 );
    animscripts\shg_asm\blackboard::_id_177A( 0, "is_turning", 0 );
    animscripts\shg_asm\blackboard::_id_177A( 0, "turn_started", 0 );
}

_id_9E9A()
{
    for (;;)
    {
        animscripts\shg_asm\blackboard::_id_177C( "turn_started", 0 );
        self waittill( "path_changed", var_0, var_1 );
        var_2 = animscripts\shg_asm\blackboard::_id_1772( "turns_enabled" );

        if ( !var_2 )
            continue;

        if ( self._id_0794._id_64B0 == "stop" )
            continue;

        if ( isdefined( var_0 ) && var_0 )
        {
            var_3 = self _meth_8577();

            if ( var_3 > 0 && var_3 < 128 )
                continue;
        }

        if ( self._id_0F48 == "soldier" )
        {
            if ( animscripts\shg_asm\soldier\common\shared::_id_55A5() )
                continue;

            if ( animscripts\shg_asm\soldier\common\shared::_id_559F() )
                continue;

            var_4 = animscripts\shg_asm\asm_interface::_id_104B();

            if ( animscripts\shg_asm\asm_interface::_id_1056( var_4 ) )
            {
                var_5 = animscripts\shg_asm\asm_interface::_id_104C();

                if ( animscripts\shg_asm\soldier\common\shared::_id_5545( var_5 ) )
                    continue;

                var_6 = animscripts\shg_asm\asm_interface::_id_104F();

                if ( animscripts\shg_asm\soldier\common\shared::_id_5545( var_6 ) )
                    continue;
            }
        }

        var_7 = self _meth_865F( 24 );

        if ( var_7 != "none" )
            continue;

        animscripts\shg_asm\blackboard::_id_177C( "turn_started", 1 );
        var_4 = animscripts\shg_asm\asm_interface::_id_104B();
        var_8 = animscripts\shg_asm\soldier\common\shared::_id_42CC( "run" );
        var_9 = [ "run_forward", "run_forward_flourish" ];

        if ( var_8 == "walk" )
            var_9 = [ "walk_forward", "walk_forward_flourish" ];

        if ( var_4 != var_9[0] && var_4 != var_9[1] )
        {
            _id_77BB( var_9[0] );
            animscripts\shg_asm\asm_interface::_id_107D( var_9[0] );
        }

        var_10 = vectortoangles( var_1 );
        var_11 = _func_0DD( var_10[1] - self.angles[1] );

        if ( _func_0AE( var_11 ) <= _func_0AA( self._id_005B ) )
            continue;

        var_12 = _id_2209( var_8, var_1 );

        if ( !isdefined( var_12 ) )
            continue;

        _id_20C1( var_12, var_1 );
        _id_77BC( var_12 );
        animscripts\shg_asm\asm_interface::_id_107D( var_12 );
        animscripts\shg_asm\blackboard::_id_177C( "turn_started", 0 );
        animscripts\shg_asm\asm_interface::_id_1080( var_12 );

        if ( isdefined( self._id_76EA ) )
        {
            self._id_01B8 = self._id_76EA;
            self._id_76EA = undefined;
        }

        _id_6AB0();
        childthread _id_9E86();
    }
}

_id_6A8C()
{
    self _meth_818D( "gravity", 0 );
    self _meth_818E( "face angle", self.angles[1] );
}

_id_64B2()
{
    var_0 = animscripts\shg_asm\soldier\common\shared::_id_55F1();

    for (;;)
    {
        wait( self._id_0AB2._id_64B3 );

        if ( self _meth_81CD() )
        {
            var_1 = "burn_walk";
            var_2 = animscripts\shg_asm\asm_interface::_id_104B();

            if ( var_2 != var_1 )
            {
                _id_3DEA( var_1 );
                animscripts\shg_asm\asm_interface::_id_107D( var_1 );
            }

            continue;
        }

        var_2 = animscripts\shg_asm\asm_interface::_id_104B();

        if ( animscripts\shg_asm\asm_interface::_id_1056( var_2 ) )
            continue;

        if ( animscripts\shg_asm\blackboard::_id_1772( "turn_started" ) )
            continue;

        if ( animscripts\shg_asm\blackboard::_id_1776( "arrival_node" ) )
        {
            var_3 = animscripts\shg_asm\blackboard::_id_1772( "arrival_node" );

            if ( isdefined( var_3 ) )
                continue;
        }

        if ( animscripts\shg_asm\blackboard::_id_1772( "is_moving" ) )
        {
            var_4 = _id_40F4();
            var_5 = animscripts\shg_asm\soldier\common\shared::_id_4284() < var_4;
            var_1 = animscripts\shg_asm\soldier\common\shared::_id_4233( var_5 );

            if ( var_2 == "walk_combat_forward" && var_2 == var_1 )
            {
                var_6 = distancesquared( self._id_00AD, self.origin );
                var_7 = _func_0DD( vectortoangles( self._id_00F1 )[1] - self.angles[1] );

                if ( _func_0AE( var_7 ) > 105 && var_6 > 576 )
                {
                    _id_309F( var_2 );
                    animscripts\shg_asm\soldier\combat::_id_30B2( var_2, "exposed", var_7, [ ::_id_6A8C ] );
                    _id_309E( var_1 );
                    continue;
                }
            }

            if ( var_1 != var_2 )
            {
                if ( animscripts\shg_asm\soldier\common\shared::_id_5548( var_2 ) && ( !animscripts\shg_asm\soldier\common\shared::_id_5545( var_1 ) || var_1 == "walk_forward" ) && !animscripts\shg_asm\soldier\common\shared::_id_55A5() )
                {
                    var_8 = vectortoangles( self._id_00F1 );
                    var_9 = _func_0DD( self.angles[1] - var_8[1] );
                    var_10 = animscripts\shg_asm\soldier\common\shared::_id_411A( var_9 );

                    if ( !issubstr( var_2, var_10 ) )
                    {
                        var_11 = "exposed";
                        self _meth_818E( "face angle", self.angles[1] );
                        animscripts\shg_asm\asm_interface::_id_106A( var_11 );
                        animscripts\shg_asm\asm_interface::_id_107D( var_11 );
                        _id_30B0( 1 );
                        _id_6AB0();
                        continue;
                    }
                }

                var_2 = animscripts\shg_asm\asm_interface::_id_104B();

                if ( var_2 != var_1 )
                {
                    _id_77BB( var_1 );
                    animscripts\shg_asm\asm_interface::_id_107D( var_1 );
                }
            }
        }
    }
}

_id_6AAF( var_0 )
{
    self notify( "on_transition_to_move" );
    self endon( "on_transition_to_move" );

    if ( var_0 == "burn_walk" )
        animscripts\shg_asm\asm_interface::_id_103F( var_0, [ animscripts\shg_asm\soldier\common\shared::_id_3B9E, 1 ], 1 );

    if ( animscripts\shg_asm\asm_interface::_id_105E() )
    {
        var_1 = animscripts\shg_asm\asm_interface::_id_105D( "code_move", 0 );

        if ( isdefined( var_1 ) && !var_1 )
        {
            self _meth_818D( "gravity", 0 );
            self _meth_818E( "face angle", self.angles[1] );
            animscripts\shg_asm\asm_interface::_id_1079( "code_move", "finish" );
        }
    }

    if ( self._id_0F48 == "soldier" && animscripts\shg_asm\soldier\common\shared::_id_5545( var_0 ) )
    {
        animscripts\shg_asm\blackboard::_id_177C( "is_strafing", 1 );
        _id_6A85();
        self._id_01B8 = 0.125;
        _id_0293::_id_7499( "aim" );
    }
    else
    {
        self._id_01B8 = self._id_2BBD;
        self _meth_818E( "face motion" );
        self _meth_818D( "none", 0 );
        _id_0293::_id_7499( "run" );
    }

    if ( self._id_0794._id_64B0 == "walk" )
        self._id_005B = 0.848;
    else
        self._id_005B = 0.707;

    animscripts\shg_asm\blackboard::_id_177C( "is_moving", 1 );
}

_id_6A9C( var_0 )
{
    var_1 = animscripts\shg_asm\asm_interface::_id_104F();

    if ( var_1 == var_0 )
    {
        animscripts\shg_asm\blackboard::_id_177C( "is_moving", 0 );

        if ( self._id_0F48 == "soldier" )
            animscripts\shg_asm\blackboard::_id_177C( "is_strafing", 0 );
    }
    else
    {

    }
}

_id_411B( var_0 )
{
    var_1 = 0;

    switch ( var_0 )
    {
        case "run_combat_forward":
        case "walk_combat_forward":
            var_1 = 0;
            break;
        case "run_combat_left":
        case "walk_combat_left":
            var_1 = 90;
            break;
        case "run_combat_right":
        case "walk_combat_right":
            var_1 = -90;
            break;
        case "run_combat_backward":
        case "walk_combat_backward":
            var_1 = 180;
            break;
        default:
    }

    return var_1;
}

_id_6A85()
{
    self _meth_818D( "none", 0 );
    self _meth_818E( "face enemy or motion" );
}

_id_6A98( var_0 )
{
    animscripts\shg_asm\blackboard::_id_177C( "is_turning", 1 );
    self _meth_818D( "zonly_physics", 0 );
    self _meth_818E( "face angle", self.angles[1] );
    animscripts\shg_asm\asm_interface::_id_107A( "code_move" );
    self _meth_818D( "none", 0 );
    self _meth_818E( "face motion" );
}

_id_6A9D( var_0 )
{
    animscripts\shg_asm\blackboard::_id_177C( "is_turning", 0 );
}

_id_6A87( var_0, var_1 )
{
    if ( self._id_015D == "move" )
        animscripts\shg_asm\blackboard::_id_177C( "is_exiting", 1 );

    self _meth_818D( "zonly_physics", 0 );

    if ( self._id_0F48 == "soldier" && animscripts\shg_asm\blackboard::_id_1772( "in_smoke_behavior" ) )
        self _meth_818E( "face current" );
    else
        self _meth_818E( "face angle", var_0[1] );

    animscripts\shg_asm\asm_interface::_id_107A( "code_move" );
    self _meth_818D( "none", 0 );

    if ( isdefined( var_1 ) )
        self _meth_818E( "face point", var_1 );
    else
        self _meth_818E( "face motion" );
}

_id_6A9B()
{
    if ( self._id_015D == "move" )
        animscripts\shg_asm\blackboard::_id_177C( "is_exiting", 0 );

    self _meth_818D( "none", 0 );
    self _meth_818E( "face motion" );
}

_id_2209( var_0, var_1 )
{
    var_2 = undefined;

    if ( !animscripts\shg_asm\blackboard::_id_1772( "foot_left" ) && animscripts\shg_asm\asm_interface::_id_1076( var_0 + "_turn_180_r" ) )
        var_2 = [ var_0 + "_turn_left_45_r", var_0 + "_turn_left_90_r", var_0 + "_turn_left_135_r", var_0 + "_turn_right_45_r", var_0 + "_turn_right_90_r", var_0 + "_turn_right_135_r", var_0 + "_turn_180_r" ];
    else
        var_2 = [ var_0 + "_turn_left_45", var_0 + "_turn_left_90", var_0 + "_turn_left_135", var_0 + "_turn_right_45", var_0 + "_turn_right_90", var_0 + "_turn_right_135", var_0 + "_turn_180" ];

    var_3 = 0;

    if ( animscripts\shg_asm\blackboard::_id_1776( "turn_use_angles" ) )
        var_3 = animscripts\shg_asm\blackboard::_id_1772( "turn_use_angles" );

    var_4 = _id_42BC( 100, self.origin, self.angles );
    var_5 = 0;

    if ( animscripts\shg_asm\soldier\common\shared::_id_55F1() )
        var_5 = 1;

    var_6 = animscripts\shg_asm\soldier\common\shared::_id_2200( var_2, var_4, self.origin, self.angles, var_3, var_1, var_5 );
    return var_6;
}

_id_6AB0()
{
    var_0 = animscripts\shg_asm\asm_interface::_id_104B();
    waittillframeend;
    _id_6AAF( var_0 );
    animscripts\shg_asm\asm_interface::_id_103F( var_0, [ ::_id_6A9C, var_0 ] );
}

_id_42BC( var_0, var_1, var_2 )
{
    var_3 = self _meth_857D( var_0 );

    if ( _func_0AE( self._id_0191 ) > 0 )
    {
        var_4 = _func_111( ( 0, 0, 0 ), ( 0, self._id_0191, 0 ), var_1, var_2, var_3, ( 0, 0, 0 ) )["origin"];
        var_3 = self _meth_81AB( var_4 );
    }

    return var_3;
}

_id_8B6C( var_0 )
{
    if ( self._id_0794._id_64B0 != "stop" )
        return 0;

    if ( !_id_0290::_id_0AA3( "exits" ) )
        return 0;

    var_1 = isdefined( self._id_2F83 ) && self._id_2F83;

    if ( var_1 )
        return 0;

    if ( isdefined( var_0 ) )
    {
        if ( var_0 == "stairs_up" || var_0 == "stairs_down" )
        {
            var_2 = vectortoangles( self._id_00F1 );
            var_3 = self.angles[1] - var_2[1];

            if ( var_3 < 60 )
                return 0;
        }
    }

    return 1;
}

_id_2202( var_0, var_1, var_2, var_3 )
{
    if ( !isdefined( var_3 ) )
        var_3 = _id_42BC( 100, var_1, var_2 );

    var_4 = animscripts\shg_asm\soldier\common\shared::_id_2200( var_0, var_3, var_1, var_2 );
    return var_4;
}

_id_30B0( var_0, var_1 )
{
    var_2 = undefined;
    var_3 = animscripts\shg_asm\asm_interface::_id_104B();

    if ( self._id_0F48 == "soldier" && animscripts\shg_asm\soldier\common\shared::_id_55A5() )
    {
        if ( animscripts\shg_asm\soldier\common\shared::_id_5555( var_3 ) )
        {
            var_4 = animscripts\shg_asm\soldier\common\shared::_id_40F2();
            animscripts\shg_asm\soldier\combat::_id_30A3( var_3, var_4 );
        }

        var_3 = animscripts\shg_asm\asm_interface::_id_104B();

        if ( self._id_0794._id_7587 == "stand" )
        {
            if ( animscripts\shg_asm\soldier\move::_id_55A4() )
                var_2 = animscripts\shg_asm\soldier\move::_id_21FE( [ "exposed_to_smoke_walk_2", "exposed_to_smoke_walk_4", "exposed_to_smoke_walk_6", "exposed_to_smoke_walk_8" ] );
            else
                var_2 = animscripts\shg_asm\soldier\move::_id_21FE( [ "exposed_to_burn_walk_2", "exposed_to_burn_walk_4", "exposed_to_burn_walk_6", "exposed_to_burn_walk_8" ] );
        }
        else if ( animscripts\shg_asm\soldier\move::_id_55A4() )
            var_2 = animscripts\shg_asm\soldier\move::_id_21FE( [ "exposed_crouch_to_smoke_walk_2", "exposed_crouch_to_smoke_walk_4", "exposed_crouch_to_smoke_walk_6", "exposed_crouch_to_smoke_walk_8" ] );
        else
            var_2 = animscripts\shg_asm\soldier\move::_id_21FE( [ "exposed_crouch_to_burn_walk_2", "exposed_crouch_to_burn_walk_4", "exposed_crouch_to_burn_walk_6", "exposed_crouch_to_burn_walk_8" ] );

        if ( issubstr( var_2, "burn_walk" ) )
            animscripts\shg_asm\asm_interface::_id_103F( var_2, [ animscripts\shg_asm\soldier\common\shared::_id_3B9E, 0 ], 1 );

        _id_77BA( var_2, self.angles, var_1 );
        animscripts\shg_asm\asm_interface::_id_1080( var_2 );
        return 1;
    }

    var_5 = animscripts\shg_asm\soldier\common\shared::_id_42C6( var_3 );
    var_6 = self.origin;
    var_7 = self.angles;
    var_2 = _id_2202( var_5, var_6, var_7, var_1 );

    if ( isdefined( var_2 ) )
    {
        if ( self._id_0F48 == "soldier" && isdefined( self.team ) && !issubstr( var_2, "exposed" ) )
        {
            thread _id_02A8::_id_2A56( "react_leave_cover", self.team != "allies" );
            thread _id_02A8::_id_2A56( "thrt_breaking", self.team != "allies" );
            thread _id_02A8::_id_2A56( "act_moving", self.team == "allies" );
            thread _id_02A8::_id_2A56( "act_advancing", self.team == "allies" );
        }

        _id_77BA( var_2, var_7, var_1 );

        if ( var_0 )
        {
            animscripts\shg_asm\asm_interface::_id_1080( var_2 );
            childthread _id_9E86();
        }

        return 1;
    }

    return 0;
}

_id_77BB( var_0 )
{
    animscripts\shg_asm\asm_interface::_id_1041( var_0, [ ::_id_6AAF, var_0 ] );
    animscripts\shg_asm\asm_interface::_id_103F( var_0, [ ::_id_6A9C, var_0 ] );
    animscripts\shg_asm\asm_interface::_id_106A( var_0 );
}

_id_3DEA( var_0 )
{
    animscripts\shg_asm\asm_interface::_id_1041( var_0, [ ::_id_6AAF, var_0 ] );
    animscripts\shg_asm\asm_interface::_id_103F( var_0, [ ::_id_6A9C, var_0 ] );
    animscripts\shg_asm\asm_interface::_id_1043( var_0 );
}

_id_77BC( var_0 )
{
    animscripts\shg_asm\asm_interface::_id_103D( var_0, [ ::_id_6A98, var_0 ] );
    animscripts\shg_asm\asm_interface::_id_103F( var_0, [ ::_id_6A9D, var_0 ] );
    animscripts\shg_asm\asm_interface::_id_106A( var_0 );
}

_id_77BA( var_0, var_1, var_2 )
{
    animscripts\shg_asm\asm_interface::_id_103D( var_0, [ ::_id_6A87, var_1, var_2 ] );
    animscripts\shg_asm\asm_interface::_id_106A( var_0 );
}

_id_9E86( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = 0.05;

    wait( var_0 );
    var_1 = anglestoforward( self.angles );
    var_2 = vectordot( var_1, self._id_00F1 );

    if ( _func_0AE( var_2 ) < 0.707 )
        self notify( "path_changed", 0, self._id_00F1 );
}

_id_40F4()
{
    if ( isdefined( self.grenade ) )
        return 48;

    if ( common_scripts\utility::_id_562E( self._id_293D ) )
        return 32;

    var_0 = animscripts\shg_asm\asm_interface::_id_104B();

    if ( ( animscripts\shg_asm\soldier\common\shared::_id_5615( var_0 ) || animscripts\shg_asm\soldier\common\shared::_id_559F() ) && ( isdefined( self._id_0088 ) && self _meth_81BA( self._id_0088, 0.5 ) ) && ( !isdefined( self._id_010D ) || self._id_010D.type != "Turret" && animscripts\shg_asm\soldier\common\shared::_id_5615( animscripts\shg_asm\soldier\common\shared::_id_4249( self._id_010D ) ) ) )
        return 128;

    return 80;
}

_id_20C1( var_0, var_1 )
{
    if ( self._id_0F48 == "dog" )
        _id_319D( var_0, var_1 );
}

_id_319D( var_0, var_1 )
{
    var_2 = animscripts\shg_asm\asm_interface::_id_1046( var_0 );
    var_3 = _func_0DD( var_1[1] - self.angles[1] );
    var_4 = _func_067( var_2, "code_move" );
    var_5 = 1;

    if ( var_4.size > 0 )
        var_5 = var_4[0];

    var_6 = _func_084( var_2, 0, var_5 );
    var_7 = _func_065( var_2 ) * var_5;
    var_8 = _func_0AE( var_3 - var_6 ) / var_7 / 1000;

    if ( var_8 < 0.01 )
        var_8 = 0.01;

    self._id_76EA = self._id_01B8;
    self._id_01B8 = var_8;
}

_id_8F01( var_0, var_1 )
{
    var_2 = animscripts\shg_asm\asm_interface::_id_1046( var_0 );
    var_3 = _func_0DD( var_1[1] - self.angles[1] );
    var_4 = _func_067( var_2, "code_move" );
    var_5 = 1;

    if ( var_4.size > 0 )
        var_5 = var_4[0];

    var_6 = _func_084( var_2, 0, var_5 );
    var_7 = _func_065( var_2 ) * var_5;
    var_8 = _func_0AE( var_3 - var_6 ) / var_7 / 1000;

    if ( var_8 < 0.01 )
        var_8 = 0.01;

    self._id_76EA = self._id_01B8;
    self._id_01B8 = var_8;
}

_id_309F( var_0, var_1, var_2 )
{
    var_3 = var_0 + "_stop";
    animscripts\shg_asm\asm_interface::_id_106A( var_3 );
    animscripts\shg_asm\asm_interface::_id_107D( var_3 );
    self _meth_818D( "gravity", 0 );
    self _meth_818E( "face angle", self.angles[1] );

    if ( isdefined( var_1 ) )
    {
        var_4 = animscripts\shg_asm\asm_interface::_id_1048();
        self _meth_818D( "none", 0 );
        var_5 = self.angles;

        if ( ( var_2 == "corner_stand_left" || var_2 == "corner_stand_right" ) && var_0 == "walk_combat_forward" && _func_0AE( _func_0DD( self.angles[1] - var_1.angles[1] ) ) < 45 )
            var_5 = var_1.angles + animscripts\shg_asm\soldier\common\shared::_id_4062( var_2 );

        var_6 = self _meth_8137( var_1.origin, 1 );

        if ( !isdefined( var_6 ) )
            var_6 = var_1.origin;

        childthread animscripts\shg_asm\soldier\common\shared::_id_5C7C( var_4, var_6, var_5 );
    }

    animscripts\shg_asm\asm_interface::_id_1080( var_3 );
}

_id_309E( var_0 )
{
    var_1 = var_0 + "_start";
    animscripts\shg_asm\asm_interface::_id_106A( var_1 );
    animscripts\shg_asm\asm_interface::_id_107D( var_1 );
    _id_6AAF( var_0 );
    animscripts\shg_asm\asm_interface::_id_1080( var_1 );
}
