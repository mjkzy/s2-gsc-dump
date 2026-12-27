// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    if ( animscripts\shg_asm\asm_interface::_id_105A() )
        return;

    self endon( "killanimscript" );
    animscripts\shg_asm\soldier\common\shared::_id_21A4();
    _id_51CE();

    if ( isdefined( self.team ) )
        _id_02A8::_id_2A56( "thrt_movement", self.team == "allies" );

    if ( isdefined( self.team ) )
        _id_02A8::_id_2A56( "thrt_acquired", self.team == "allies" );

    _id_3977();
}

_id_51CE()
{
    var_0 = gettime();
    animscripts\shg_asm\blackboard::_id_177A( 0, "bullets_fired_counter", 0 );
    animscripts\shg_asm\blackboard::_id_177A( 0, "grenade_throw_vec", undefined );
    animscripts\shg_asm\blackboard::_id_177A( 0, "next_twitch_time", var_0 + 10000 );
    animscripts\shg_asm\blackboard::_id_177A( 0, "custom_shoot_at_pos", "none" );
    animscripts\shg_asm\blackboard::_id_177A( 0, "custom_shoot_at_precise", 0 );
    animscripts\shg_asm\blackboard::_id_177A( 0, "custom_shoot_at_shot", 0 );
    animscripts\shg_asm\blackboard::_id_177A( 0, "hold_ground_against_enemy_time_ms", _func_0A4( 1000, 3000 ) );
    animscripts\shg_asm\blackboard::_id_177A( 0, "ignore_volume_change_time_ms", _func_0A4( 0, 1000 ) );
    animscripts\shg_asm\blackboard::_id_177A( 0, "exposed_aim_start_time", var_0 );
}

_id_0085()
{
    _id_0293::_id_9400();
    var_0 = isdefined( self._id_010D ) && self._id_00DE && ( issubstr( self._id_015D, "cover" ) || issubstr( self._id_015D, "corner" ) );
    animscripts\shg_asm\asm_interface::_id_103B();

    if ( var_0 )
        self._id_00DE = 1;
}

_id_4186( var_0, var_1, var_2 )
{
    var_3 = "exposed";

    if ( animscripts\shg_asm\soldier\common\shared::_id_563E() || animscripts\shg_asm\soldier\common\shared::_id_557F() || animscripts\shg_asm\soldier\common\shared::_id_55B8() || self._id_018C != "none" )
        return [ var_3, var_1, var_2 ];

    var_4 = animscripts\shg_asm\asm_interface::_id_104B();

    if ( animscripts\shg_asm\asm_interface::_id_105C( var_4 ) )
    {
        var_3 = animscripts\shg_asm\soldier\common\shared::_id_4142();
        return [ var_3, self._id_0794._id_7587, var_2 ];
    }

    if ( isdefined( var_0 ) && isdefined( self._id_0088 ) )
    {
        var_5 = animscripts\shg_asm\soldier\common\shared::_id_4249( var_0 );

        if ( animscripts\shg_asm\soldier\common\shared::_id_5555( var_5 ) )
        {
            var_6 = vectortoangles( self._id_0088.origin - var_0.origin );
            var_7 = _func_0DD( var_6[1] - var_0.angles[1] );

            if ( _func_0AE( var_7 ) < 90 )
            {
                if ( var_1 != "stand" )
                    var_2 = gettime();

                return [ "exposed", "stand", var_2 ];
            }
        }
    }

    var_8 = self _meth_81C9( "stand" );
    var_9 = self _meth_81C9( "crouch" );

    if ( var_8 && isdefined( var_0 ) && self _meth_815E() && !var_0 _meth_8039( "stand" ) )
        var_8 = 0;

    if ( var_9 && isdefined( var_0 ) && self _meth_815E() && !var_0 _meth_8039( "crouch" ) )
        var_9 = 0;

    if ( !var_8 && !var_9 )
        var_8 = 1;

    if ( var_9 && var_8 )
    {
        if ( animscripts\shg_asm\soldier\common\shared::_id_553B() )
        {
            if ( var_1 != "crouch" )
                var_2 = gettime();

            return [ "exposed_crouch", "crouch", var_2 ];
        }

        if ( self._id_0AB2._id_3604 && gettime() - var_2 > 8000 && isdefined( self._id_0088 ) && !self _meth_81BA( self._id_0088, 3 ) )
        {
            var_10 = "exposed_crouch";
            var_11 = "exposed";

            if ( self._id_0794._id_7587 == "stand" )
            {
                var_10 = "exposed";
                var_11 = "exposed_crouch";
            }

            var_12 = animscripts\shg_asm\asm_interface::_id_1053( var_10, var_11 );

            if ( animscripts\shg_asm\soldier\common\shared::_id_1F0C( var_0, var_3, var_12, self._id_00EA, self._id_0154, self._id_0080, self._id_01BA, 1 ) )
            {
                var_2 = gettime();
                var_1 = "crouch";

                if ( var_11 == "exposed" )
                    var_1 = "stand";
            }
        }

        if ( var_1 == "stand" )
            var_9 = 0;
        else if ( var_1 == "crouch" )
            var_8 = 0;
    }

    if ( var_9 )
        var_3 = "exposed_crouch";
    else if ( var_8 )
        var_3 = "exposed";

    return [ var_3, var_1, var_2 ];
}

_id_3979()
{
    if ( !isdefined( self._id_7AA4 ) )
        self._id_7AA4 = 0;

    if ( self._id_0098 )
        return 0;

    if ( !self._id_0AB2._id_3611 )
        return 0;

    if ( !isdefined( self._id_0088 ) )
    {
        self._id_7AA4 = 0;
        return 0;
    }

    if ( gettime() < self._id_01A9 )
    {
        self._id_7AA4 = 0;
        return 0;
    }

    if ( !self _meth_81BA( self._id_0088, 2 ) )
    {
        if ( self._id_0057 == "ambush" || self._id_0057 == "ambush_nodes_only" )
        {
            self._id_7AA4 = 0;
            return 0;
        }
    }

    if ( isdefined( self._id_76CD ) && self._id_76CD != self._id_0088 )
    {
        self._id_7AA4 = 0;
        self._id_76CD = undefined;
        return 0;
    }

    self._id_76CD = self._id_0088;

    if ( self _meth_81B9( self._id_0088 ) && self _meth_81B8() )
    {
        self._id_7AA4 = 0;
        return 0;
    }

    switch ( self._id_7AA4 )
    {
        case 0:
            if ( self _meth_81F2( 32 ) )
                return 1;

            break;
        case 1:
            if ( self _meth_81F2( 64 ) )
            {
                self._id_7AA4 = 0;
                return 1;
            }

            break;
        case 2:
            if ( self _meth_81F2( 96 ) )
            {
                self._id_7AA4 = 0;
                return 1;
            }

            break;
        case 3:
            var_0 = self _meth_81A6();

            if ( isdefined( var_0 ) && self _meth_815B( self._id_0088.origin ) )
            {
                if ( animscripts\shg_asm\soldier\common\shared::_id_7AA3( 0 ) )
                {
                    self._id_7AA4 = 0;
                    return 1;
                }
            }

            break;
        case 4:
            if ( !self _meth_81B9( self._id_0088 ) || !self _meth_81B8() )
                self _meth_81F7();

            break;
        default:
            if ( self._id_7AA4 > 15 )
                self._id_7AA4 = 0;

            break;
    }

    self._id_7AA4++;
    return 0;
}

_id_2203( var_0, var_1 )
{
    var_2 = self.angles;

    if ( isdefined( self._id_0088 ) )
    {
        var_3 = self _meth_81BD( self._id_0088 );
        var_2 = vectortoangles( var_3 - self.origin );
    }
    else if ( self._id_015D == "move" )
        var_2 = vectortoangles( self._id_00F1 );

    var_4 = [ var_0 + "_to_exposed_crouch_" + 2, var_0 + "_to_exposed_crouch_" + 4, var_0 + "_to_exposed_crouch_" + 6, var_0 + "_to_exposed_" + 2, var_0 + "_to_exposed_" + 4, var_0 + "_to_exposed_" + 6 ];

    if ( isdefined( var_1 ) )
    {
        var_5 = _func_0DD( var_2[1] - var_1.angles[1] );

        if ( _func_0AE( var_5 ) < 80 )
        {
            if ( var_0 == "corner_stand_left" || var_0 == "corner_stand_right" )
                return var_0 + "_b";
            else if ( _func_0AE( var_5 ) < 60 && ( var_0 == "corner_stand_left_lean" || var_0 == "corner_stand_right_lean" ) )
                var_4 = [ var_0 + "_to_exposed_4", var_0 + "_to_exposed_6", var_0 + "_to_exposed_7", var_0 + "_to_exposed_9" ];
            else if ( animscripts\shg_asm\soldier\common\shared::_id_55D6( var_1, "over" ) && !animscripts\shg_asm\soldier\common\shared::_id_55B8() && animscripts\shg_asm\soldier\common\shared::_id_1F17( var_0 ) )
                var_4 = [ var_0 + "_to_exposed_7", var_0 + "_to_exposed_8", var_0 + "_to_exposed_9" ];
        }
    }

    var_6 = animscripts\shg_asm\soldier\common\shared::_id_21FF( var_4, var_2, self.angles );
    return var_6;
}

_id_30A3( var_0, var_1 )
{
    var_0 = animscripts\shg_asm\asm_interface::_id_1077( var_0, [ "_lean", "_aim" ] );
    var_2 = _id_2203( var_0, var_1 );
    animscripts\shg_asm\asm_interface::_id_103D( var_2, [ ::_id_6A89, var_1, var_0, var_2 ] );
    animscripts\shg_asm\asm_interface::_id_106A( var_2 );
    animscripts\shg_asm\asm_interface::_id_107D( var_2 );

    if ( animscripts\shg_asm\asm_interface::_id_1035( "face_enemy" ) )
    {
        animscripts\shg_asm\asm_interface::_id_107A( "face_enemy" );

        if ( isdefined( self._id_0088 ) )
            childthread animscripts\shg_asm\soldier\common\shared::_id_5C7B( self._id_0088, 0.8, 0, var_1 );
    }
    else if ( isdefined( var_1 ) && issubstr( var_2, "_to_exposed_" ) )
    {
        var_3 = animscripts\shg_asm\asm_interface::_id_1048();
        self _meth_818D( "none" );
        self _meth_818E( "face angle", self.angles[1] );

        if ( isdefined( self._id_0088 ) )
        {
            var_4 = vectortoangles( self._id_0088.origin - self.origin );
            childthread animscripts\shg_asm\soldier\common\shared::_id_5C7C( var_3, var_1.origin, var_4 );
        }
    }

    animscripts\shg_asm\asm_interface::_id_1080( var_2 );

    if ( animscripts\shg_asm\soldier\common\shared::_id_55B8() )
    {
        var_0 = animscripts\shg_asm\asm_interface::_id_104B();
        var_5 = "exposed";

        if ( var_0 != var_5 )
        {
            animscripts\shg_asm\asm_interface::_id_1043( var_5 );
            animscripts\shg_asm\asm_interface::_id_107D( var_5 );
        }
    }
}

_id_3977()
{
    var_0 = gettime();

    if ( !common_scripts\utility::_id_562E( self._id_8241 ) )
        childthread animscripts\shg_asm\soldier\common\shared::_id_60DE();

    animscripts\shg_asm\asm_interface::_id_1078();
    animscripts\shg_asm\soldier\common\shared::_id_21A4();
    var_1 = 0;
    var_2 = _func_0A4( 2000, 6000 );
    var_3 = _id_42CD();
    var_4 = var_0;
    var_5 = _id_4185();

    if ( self._id_0794._id_64B0 != "stop" )
    {
        var_6 = animscripts\shg_asm\asm_interface::_id_104B();

        if ( var_6 == "smoke_walk" )
        {
            var_7 = animscripts\shg_asm\soldier\move::_id_21FE( [ "smoke_walk_to_exposed_2" ] );
            animscripts\shg_asm\asm_interface::_id_106A( var_7 );
            animscripts\shg_asm\asm_interface::_id_107D( var_7 );
        }
        else if ( var_6 == "burn_walk" )
        {
            var_7 = animscripts\shg_asm\soldier\move::_id_21FE( [ "burn_walk_to_exposed_2" ] );
            animscripts\shg_asm\asm_interface::_id_106A( var_7 );
            animscripts\shg_asm\asm_interface::_id_107D( var_7 );
        }
        else if ( animscripts\shg_asm\soldier\common\shared::_id_559F() )
        {
            var_7 = "exposed";
            animscripts\shg_asm\asm_interface::_id_106A( var_7 );
            animscripts\shg_asm\asm_interface::_id_107D( var_7 );
        }
        else if ( animscripts\shg_asm\soldier\common\shared::_id_5616( var_6 ) )
        {
            var_8 = "cover_crouch";

            if ( isdefined( var_5 ) && var_5.type == "Cover Stand" )
                var_8 = "cover_stand";

            animscripts\shg_asm\soldier\move::_id_30E7( var_8 );
            var_6 = animscripts\shg_asm\asm_interface::_id_104B();
            _id_30A3( var_6, var_5 );
        }
        else
        {
            var_9 = animscripts\shg_asm\blackboard::_id_1772( "arrivals_enabled" );

            if ( !var_9 || self._id_013A == "cover_arrival" && self._id_0794._id_64B0 == "stop" )
                animscripts\shg_asm\soldier\cover_arrival::_id_2F0D();
            else
                animscripts\shg_asm\soldier\cover_arrival::_id_3976();
        }
    }
    else
    {
        var_6 = animscripts\shg_asm\asm_interface::_id_104B();

        if ( animscripts\shg_asm\soldier\common\shared::_id_5555( var_6 ) )
        {
            _id_30A3( var_6, var_5 );
            var_1 = 1;
        }

        if ( !var_1 )
        {
            [var_11, var_3, var_4] = _id_4186( var_5, var_3, var_4 );
            _id_2206( var_5, var_11 );
        }
        else
            var_3 = self._id_0794._id_7587;
    }

    var_12 = undefined;

    if ( isdefined( var_5 ) && isdefined( var_5.target ) && var_5.type == "Exposed" )
    {
        var_13 = _func_18E( var_5.target, "targetname" );

        if ( isdefined( var_13 ) && isdefined( var_13._id_0165 ) && var_13._id_0165 == "improvised_cover" )
            var_12 = var_13;
    }

    childthread animscripts\shg_asm\soldier\common\shared::_id_AA1E();
    var_14 = 1;

    for (;;)
    {
        if ( !var_14 )
            wait( self._id_0AB2._id_3978 );
        else
            var_14 = 0;

        if ( animscripts\shg_asm\soldier\common\shared::_id_557A() )
            continue;

        var_15 = gettime() == var_0;
        var_16 = animscripts\shg_asm\soldier\common\shared::_id_563E();
        animscripts\shg_asm\soldier\common\shared::_id_6A84();

        if ( isdefined( var_12 ) && !var_12._id_3D74 && isdefined( self._id_0088 ) && distancesquared( var_5.origin, self.origin ) <= 16 && animscripts\shg_asm\soldier\common\shared::_id_981F( var_5.origin, self._id_0088.origin, var_5.angles, self._id_00EA, self._id_0154, self._id_0080, self._id_01BA ) )
        {
            self._id_26FC = var_12;
            self _meth_8195( _id_02C7::_id_0A7B, _id_02C7::_id_0A7C, "improvised_cover" );
            continue;
        }

        if ( !var_15 && !var_16 )
        {
            if ( animscripts\shg_asm\soldier\common\shared::_id_8B50() )
            {
                if ( animscripts\shg_asm\soldier\common\shared::_id_2594() )
                    continue;
            }

            if ( _id_3979() )
                continue;

            if ( _id_8B65( var_5, var_0 ) )
            {
                if ( animscripts\shg_asm\soldier\common\shared::_id_8424() )
                    continue;
            }
        }

        [var_11, var_3, var_4] = _id_4186( var_5, var_3, var_4 );

        if ( var_1 )
            _id_2194( var_0, var_2 );

        var_18 = _id_4398( var_5 );

        if ( var_18 != 0 )
        {
            var_6 = animscripts\shg_asm\asm_interface::_id_104B();
            _id_30B2( var_6, var_11, var_18, [ animscripts\shg_asm\soldier\common\shared::_id_6A84, "angle_deltas" ] );
            _id_2206( var_5, var_11 );
            continue;
        }

        animscripts\shg_asm\soldier\common\shared::_id_8F04();

        if ( _id_8B44() )
        {
            animscripts\shg_asm\blackboard::_id_177C( "next_smoke_blindfire_time", gettime() + animscripts\shg_asm\soldier\common\shared::_id_4335() );
            var_19 = "exposed_smoke_blindfire";
            animscripts\shg_asm\asm_interface::_id_103D( var_19, [ animscripts\shg_asm\soldier\common\shared::_id_6A82, var_5, var_11, 1 ] );
            animscripts\shg_asm\asm_interface::_id_106A( var_19 );
            animscripts\shg_asm\asm_interface::_id_1080( var_19 );
            continue;
        }

        if ( animscripts\shg_asm\soldier\common\shared::_id_1F2A( 15 ) )
            animscripts\shg_asm\soldier\common\shared::_id_859B( 1 );
        else if ( !( animscripts\shg_asm\blackboard::_id_1776( "custom_shoot_at_precise" ) && common_scripts\utility::_id_562E( animscripts\shg_asm\blackboard::_id_1772( "custom_shoot_at_precise" ) ) ) )
            animscripts\shg_asm\blackboard::_id_177C( "custom_shoot_at_pos", "none" );

        animscripts\shg_asm\soldier\common\shared::_id_2134();

        if ( animscripts\shg_asm\soldier\common\shared::_id_8B84( var_16 ) )
        {
            if ( !var_16 && animscripts\shg_asm\soldier\common\shared::_id_30F0() )
                continue;
        }
        else if ( var_16 && animscripts\shg_asm\soldier\common\shared::_id_30EF() )
        {
            animscripts\shg_asm\soldier\common\shared::_id_309B();
            continue;
        }

        if ( animscripts\shg_asm\soldier\common\shared::_id_A9AC() )
        {
            if ( animscripts\shg_asm\soldier\common\shared::_id_55B8() )
            {
                animscripts\shg_asm\soldier\common\shared::_id_309B();
                continue;
            }

            var_20 = var_11 + "_reload";

            if ( self.team == "allies" || _id_8B59( var_5 ) )
                var_20 = var_11 + "_idle_reload";

            animscripts\shg_asm\asm_interface::_id_103D( var_20, [ animscripts\shg_asm\soldier\common\shared::_id_6A94, var_5, var_11 ] );
            animscripts\shg_asm\asm_interface::_id_106A( var_20 );
            animscripts\shg_asm\asm_interface::_id_1080( var_20 );
            continue;
        }

        var_21 = var_11 + "_grenade";

        if ( animscripts\shg_asm\soldier\common\shared::_id_216D() )
        {
            if ( animscripts\shg_asm\soldier\common\shared::_id_30F1( var_21, var_5, var_11 ) )
                continue;
        }

        _id_2206( var_5, var_11 );
    }
}

_id_8B44()
{
    if ( !isdefined( self._id_0088 ) )
        return 0;

    if ( gettime() < animscripts\shg_asm\blackboard::_id_1772( "next_smoke_blindfire_time" ) )
        return 0;

    if ( self._id_01D0 == "none" )
        return 0;

    if ( !isdefined( self._id_1075 ) )
        return 0;

    if ( !animscripts\shg_asm\soldier\common\shared::_id_55B8() && !animscripts\shg_asm\soldier\common\shared::_id_560C() )
        return 0;

    var_0 = animscripts\shg_asm\blackboard::_id_1772( "is_shooting_through_smoke" );
    var_1 = animscripts\shg_asm\blackboard::_id_1772( "smoke_ent_shooting_through" );

    if ( var_0 && isdefined( var_1 ) )
    {
        if ( var_1._id_23D1 - gettime() < animscripts\shg_asm\soldier\common\shared::_id_4384() )
            return 1;
    }

    return 0;
}

_id_8B59( var_0 )
{
    var_1 = 1500;
    var_2 = 4000;

    if ( self._id_01D0 == "none" )
        return 1;

    if ( isdefined( self.grenade ) )
        return 1;

    if ( self._id_00B6 )
        return 1;

    if ( animscripts\shg_asm\soldier\common\shared::_id_55F1() )
        return 1;

    var_3 = animscripts\shg_asm\blackboard::_id_1772( "aim_at_target" );

    if ( isdefined( var_3 ) )
        return 0;

    if ( self._id_000E != "combat" && self._id_000E != "alert" )
        return 1;

    if ( animscripts\shg_asm\soldier\common\shared::_id_5576( var_0 ) )
        return 1;

    var_4 = animscripts\shg_asm\asm_interface::_id_104B();
    var_5 = animscripts\shg_asm\blackboard::_id_1772( "exposed_aim_start_time" );

    if ( !self._id_00CA && animscripts\shg_asm\soldier\common\shared::_id_552F( var_4 ) && gettime() - var_5 < var_2 )
        return 0;

    if ( animscripts\shg_asm\soldier\common\shared::_id_4B2B() )
        return 0;

    if ( !animscripts\shg_asm\soldier\common\shared::_id_562A() )
        return 1;

    var_6 = _func_385( self._id_01D0 );

    if ( animscripts\shg_asm\soldier\common\shared::_id_4159() > max( var_6[2], var_1 ) )
        return 1;

    return 0;
}

_id_8B65( var_0, var_1 )
{
    if ( animscripts\shg_asm\soldier\common\shared::_id_8B66() )
        return 1;

    if ( !isdefined( self._id_0088 ) )
        return 0;

    if ( self._id_0098 || self._id_007E )
        return 0;

    if ( animscripts\shg_asm\soldier\common\shared::_id_563E() )
        return 0;

    var_2 = animscripts\shg_asm\blackboard::_id_1772( "hold_ground_against_enemy_time_ms" );

    if ( gettime() - var_1 < var_2 )
    {
        if ( isdefined( self._id_0088 ) && animscripts\shg_asm\soldier\common\shared::_id_4159() < 512 && self _meth_81B9( self._id_0088 ) )
            return 0;
    }

    var_3 = 6;

    if ( isdefined( var_0 ) && self _meth_815D( var_0 ) )
        var_3 = 10;

    if ( !self _meth_81BA( self._id_0088, var_3 ) )
        return 1;

    return 0;
}

_id_2206( var_0, var_1 )
{
    var_2 = animscripts\shg_asm\asm_interface::_id_104B();

    if ( _id_8B59( var_0 ) )
    {
        var_3 = var_1 + "_twitch";

        if ( !isdefined( self._id_0088 ) )
        {
            if ( var_2 == var_3 )
                return;

            if ( _id_8B82() )
            {
                animscripts\shg_asm\asm_interface::_id_103D( var_3, [ animscripts\shg_asm\soldier\common\shared::_id_6A84 ] );
                animscripts\shg_asm\asm_interface::_id_106A( var_3 );
                animscripts\shg_asm\asm_interface::_id_107D( var_3 );
                animscripts\shg_asm\blackboard::_id_177C( "next_twitch_time", gettime() + 10000 );
                return;
            }
        }

        var_4 = var_1 + "_idle";

        if ( isdefined( self._id_0088 ) && !animscripts\shg_asm\soldier\common\shared::_id_5576( var_0 ) && animscripts\shg_asm\blackboard::_id_1772( "twitch_enabled" ) && !animscripts\shg_asm\soldier\common\shared::_id_55F1() )
            var_4 = var_1 + "_aim_twitch";

        if ( var_2 != var_4 )
        {
            animscripts\shg_asm\asm_interface::_id_106A( var_4 );
            animscripts\shg_asm\asm_interface::_id_107D( var_4 );
            _id_0293::_id_7499( "idle" );
            return;
        }
    }
    else
    {
        var_5 = var_1;

        if ( var_2 != var_5 )
        {
            animscripts\shg_asm\blackboard::_id_177C( "exposed_aim_start_time", gettime() );
            animscripts\shg_asm\asm_interface::_id_106A( var_5 );
            animscripts\shg_asm\asm_interface::_id_107D( var_5 );
            _id_0293::_id_7499( "aim" );
        }
    }
}

_id_4398( var_0 )
{
    var_1 = 0;
    var_2 = animscripts\shg_asm\blackboard::_id_1772( "aim_at_target" );
    var_3 = 6;

    if ( self._id_0098 )
        var_3 = 2;

    if ( animscripts\shg_asm\soldier\common\shared::_id_562A( var_3 ) || isdefined( var_2 ) )
    {
        var_4 = animscripts\shg_asm\soldier\common\aim_and_fire::_id_4327();
        var_5 = animscripts\shg_asm\soldier\common\aim_and_fire::_id_4326( 1 );

        if ( isdefined( var_4 ) && isdefined( var_5 ) )
        {
            var_6 = vectortoangles( var_5 - var_4 );
            var_1 = _func_0DD( var_6[1] - self.angles[1] );

            if ( var_1 > self._id_00EA && var_1 < self._id_0154 )
                return 0;

            if ( isdefined( var_0 ) )
            {
                var_7 = animscripts\shg_asm\soldier\common\shared::_id_4249( var_0 );

                if ( !animscripts\shg_asm\soldier\common\shared::_id_5615( var_7 ) && !animscripts\shg_asm\soldier\common\shared::_id_55D6( var_0, "over" ) )
                {
                    var_8 = _func_0AE( self.angles[1] + var_1 - var_0.angles[1] );

                    if ( var_8 < 45 )
                        return 0;
                }
            }
        }
    }
    else if ( isdefined( var_0 ) && self _meth_815D( var_0 ) )
    {
        var_7 = animscripts\shg_asm\soldier\common\shared::_id_4249( var_0 );

        if ( animscripts\shg_asm\soldier\common\shared::_id_5615( var_7 ) )
        {
            var_1 = _func_0DD( var_0.angles[1] - self.angles[1] );

            if ( _func_0AE( var_1 ) < 45 )
                return 0;
        }
    }

    return var_1;
}

_id_8B82()
{
    var_0 = 1024;
    var_1 = 256;

    if ( gettime() < animscripts\shg_asm\blackboard::_id_1772( "next_twitch_time" ) )
        return 0;

    if ( !animscripts\shg_asm\blackboard::_id_1772( "twitch_enabled" ) )
        return 0;

    if ( animscripts\shg_asm\soldier\common\shared::_id_563E() )
        return 0;

    if ( animscripts\shg_asm\soldier\common\shared::_id_55F1() )
        return 0;

    return 1;
}

_id_6A89( var_0, var_1, var_2 )
{
    if ( !animscripts\shg_asm\soldier\common\shared::_id_552F( var_1 ) && issubstr( var_2, "_to_exposed_" ) )
        self _meth_818D( "angle_deltas" );
    else
        self _meth_818D( "gravity" );

    if ( animscripts\shg_asm\soldier\common\shared::_id_55B8() )
        self _meth_818E( "face angle", self.angles[1] );
    else if ( isdefined( var_0 ) )
        self _meth_818E( "face angle", var_0.angles[1] + animscripts\shg_asm\soldier\common\shared::_id_4062( var_1 )[1] );

    if ( isdefined( var_0 ) && isdefined( self._id_010D ) && var_0 == self._id_010D && self._id_015D == "combat" )
        self._id_00DE = 1;
}

_id_2194( var_0, var_1 )
{
    if ( self._id_00DE && gettime() - var_0 > var_1 )
    {
        var_2 = animscripts\shg_asm\soldier\common\shared::_id_4248( 0 );

        if ( !isdefined( var_2 ) || !animscripts\shg_asm\soldier\common\shared::_id_5615( var_2 ) )
            self._id_00DE = 0;
    }
}

_id_42CD()
{
    var_0 = "stand";
    var_1 = 65;

    if ( animscripts\shg_asm\soldier\common\shared::_id_55FE() )
        var_1 = 80;

    if ( isdefined( self._id_0088 ) && animscripts\shg_asm\soldier\common\shared::_id_4159() < 384 || self._id_002F || isdefined( self.grenade ) )
        var_0 = self._id_0794._id_7587;
    else if ( self _meth_81C9( "crouch" ) && !animscripts\shg_asm\soldier\common\shared::_id_55B8() && randomint( 100 ) < var_1 )
        var_0 = "crouch";

    if ( animscripts\shg_asm\soldier\common\shared::_id_553B() )
        var_0 = "crouch";

    return var_0;
}

_id_4185()
{
    var_0 = undefined;

    if ( isdefined( self._id_010D ) && distancesquared( self._id_010D.origin, self.origin ) < 2500 )
        var_0 = self._id_010D;
    else if ( isdefined( self._id_0139 ) && distancesquared( self._id_0139.origin, self.origin ) < 2500 )
        var_0 = self._id_0139;

    return var_0;
}

_id_30B2( var_0, var_1, var_2, var_3 )
{
    var_4 = animscripts\shg_asm\soldier\common\shared::_id_40D1( var_0, var_1, var_2 );
    animscripts\shg_asm\asm_interface::_id_103D( var_4, var_3 );
    animscripts\shg_asm\asm_interface::_id_106A( var_4 );
    animscripts\shg_asm\asm_interface::_id_1080( var_4 );
}
