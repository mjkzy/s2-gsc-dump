// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_5198()
{
    var_0 = gettime();
    animscripts\shg_asm\blackboard::_id_177A( 0, "bullets_fired_counter", 0 );
    animscripts\shg_asm\blackboard::_id_177A( 0, "next_cover_look_time", var_0 + 8000 );
    animscripts\shg_asm\blackboard::_id_177A( 0, "next_twitch_time", var_0 + 10000 );
    animscripts\shg_asm\blackboard::_id_177A( 0, "cover_aim_start_time", var_0 );
    animscripts\shg_asm\blackboard::_id_177A( 0, "custom_shoot_at_pos", "none" );
    animscripts\shg_asm\blackboard::_id_177A( 0, "custom_shoot_at_precise", 0 );
    animscripts\shg_asm\blackboard::_id_177A( 0, "custom_shoot_at_shot", 0 );
    animscripts\shg_asm\blackboard::_id_177A( 0, "ignore_volume_change_time_ms", _func_0A4( 0, 1000 ) );
    animscripts\shg_asm\blackboard::_id_177A( 0, "grenade_throw_vec", undefined );

    if ( animscripts\shg_asm\soldier\common\shared::_id_55B8() )
        animscripts\shg_asm\blackboard::_id_177A( 0, "sideway_step_count", 0 );
}

_id_26FB()
{
    _id_0293::_id_9400();
    var_0 = isdefined( self._id_010D ) && self._id_00DE && self._id_015D == "combat";
    animscripts\shg_asm\soldier\common\shared::_id_8516( 0, "cover_script" );
    self._id_0B67._id_26F9 = undefined;
    animscripts\shg_asm\asm_interface::_id_103B();

    if ( var_0 )
        self._id_00DE = 1;

    self _meth_8587();
}

_id_2207( var_0, var_1 )
{
    var_2 = [ "exposed_crouch_to_" + var_0 + "_2", "exposed_crouch_to_" + var_0 + "_4", "exposed_crouch_to_" + var_0 + "_6", "exposed_crouch_to_" + var_0 + "_7", "exposed_crouch_to_" + var_0 + "_8", "exposed_crouch_to_" + var_0 + "_9", "exposed_to_" + var_0 + "_2", "exposed_to_" + var_0 + "_4", "exposed_to_" + var_0 + "_6", "exposed_to_" + var_0 + "_7", "exposed_to_" + var_0 + "_8", "exposed_to_" + var_0 + "_9" ];
    var_3 = var_1.angles + animscripts\shg_asm\soldier\common\shared::_id_4062( var_0 );
    var_4 = animscripts\shg_asm\soldier\common\shared::_id_21FF( var_2, var_3, self.angles );
    return var_4;
}

_id_30B1( var_0, var_1, var_2 )
{
    if ( var_2 == var_1 )
        return;

    if ( issubstr( var_1, "turret" ) )
        animscripts\shg_asm\asm_interface::_id_1043( var_1 );
    else
    {
        if ( animscripts\shg_asm\soldier\common\shared::_id_563E() )
        {
            animscripts\shg_asm\soldier\common\shared::_id_30EF();
            var_2 = animscripts\shg_asm\asm_interface::_id_104B();
        }
        else if ( animscripts\shg_asm\soldier\common\shared::_id_55B8() )
        {
            var_2 = animscripts\shg_asm\asm_interface::_id_104B();
            var_3 = "exposed";

            if ( var_2 != var_3 )
            {
                animscripts\shg_asm\asm_interface::_id_1043( var_3 );
                animscripts\shg_asm\asm_interface::_id_107D( var_3 );
                var_2 = var_3;
            }
        }

        if ( var_2 == var_1 )
            return;

        [var_5, var_6, var_7, var_8] = animscripts\shg_asm\soldier\common\shared::_id_4073( var_1 );

        if ( ( var_2 == "exposed" || var_2 == "exposed_idle" ) && animscripts\shg_asm\soldier\common\shared::_id_1F17( var_1 ) && isdefined( self._id_0088 ) && !animscripts\shg_asm\soldier\common\shared::_id_55B8() && !animscripts\shg_asm\soldier\common\shared::_id_5608() && distancesquared( self.origin, var_0.origin ) < 4 && animscripts\shg_asm\soldier\common\shared::_id_981F( var_0.origin, self._id_0088.origin, var_0.angles, var_5, var_6, var_7, var_8 ) )
        {
            var_9 = [ "exposed_to_" + var_1 + "_aim_7", "exposed_to_" + var_1 + "_aim_8", "exposed_to_" + var_1 + "_aim_9", "exposed_to_" + var_1 + "_lean_7", "exposed_to_" + var_1 + "_lean_8", "exposed_to_" + var_1 + "_lean_9" ];
            var_10 = animscripts\shg_asm\soldier\common\shared::_id_21FF( var_9, var_0.angles, self.angles );
            animscripts\shg_asm\asm_interface::_id_106A( var_10 );
            animscripts\shg_asm\asm_interface::_id_107D( var_10 );
            animscripts\shg_asm\soldier\common\shared::_id_309B();
            self._id_00DE = 1;
            self _meth_818D( "gravity" );
            self _meth_818E( "face angle", self.angles[1] );
            var_11 = animscripts\shg_asm\asm_interface::_id_1052();
            var_12 = var_0.angles + animscripts\shg_asm\soldier\common\shared::_id_4062( var_1 );
            childthread animscripts\shg_asm\soldier\common\shared::_id_5C7A( var_12, var_11 );
            animscripts\shg_asm\asm_interface::_id_1080( var_10 );
            return;
        }

        if ( animscripts\shg_asm\soldier\common\shared::_id_5615( var_1 ) || var_1 == "prone" )
        {
            animscripts\shg_asm\asm_interface::_id_106A( var_1 );

            if ( var_1 == "prone" )
            {
                animscripts\shg_asm\asm_interface::_id_1082( var_1 );
                var_13 = animscripts\shg_asm\asm_interface::_id_1052();
                childthread animscripts\shg_asm\soldier\common\shared::_id_5C9E( var_0, var_1, var_13, 0 );
            }

            animscripts\shg_asm\asm_interface::_id_107D( var_1 );
            return;
        }

        if ( animscripts\shg_asm\soldier\common\shared::_id_30A0( var_0, var_1 ) )
            return;

        var_14 = distancesquared( self.origin, var_0.origin );

        if ( var_14 > animscripts\shg_asm\soldier\common\shared::_id_41DD() )
        {
            self._id_00DE = 0;
            wait 0.2;
        }

        var_15 = _id_2207( var_1, var_0 );

        if ( animscripts\shg_asm\asm_interface::_id_1076( var_15 ) )
        {
            animscripts\shg_asm\asm_interface::_id_106A( var_15 );
            animscripts\shg_asm\asm_interface::_id_107D( var_15 );
            self _meth_818D( "angle_deltas" );
            self _meth_818E( "face angle", self.angles[1] );
            var_16 = self._id_00DE;
            self._id_00DE = 1;
            self._id_0B67._id_26F9 = undefined;
            self _meth_818D( "none" );
            self _meth_818E( "face angle", self.angles[1] );
            var_17 = animscripts\shg_asm\asm_interface::_id_1048();
            childthread animscripts\shg_asm\soldier\common\shared::_id_5C80( var_17, var_1, var_0 );
            animscripts\shg_asm\asm_interface::_id_1080( var_15 );
            self._id_00DE = var_16;
            return;
        }

        animscripts\shg_asm\soldier\cover_arrival::_id_2F0D( var_0 );
    }
}

_id_26FD()
{
    self endon( "node_relinquished" );
    var_0 = gettime();
    _id_5198();

    if ( !common_scripts\utility::_id_562E( self._id_8241 ) )
        childthread animscripts\shg_asm\soldier\common\shared::_id_60DE();

    animscripts\shg_asm\asm_interface::_id_1078();

    if ( animscripts\shg_asm\soldier\common\shared::_id_55F1() )
        return;

    animscripts\shg_asm\soldier\common\shared::_id_2191();
    var_1 = animscripts\shg_asm\soldier\common\shared::_id_40F2();

    if ( !isdefined( var_1 ) )
        return;

    var_2 = animscripts\shg_asm\soldier\common\shared::_id_4249( var_1 );
    var_3 = animscripts\shg_asm\asm_interface::_id_104B();

    if ( animscripts\shg_asm\soldier\common\shared::_id_5555( var_3 ) )
    {
        var_2 = _id_30A2( var_1, var_2 );
        var_3 = animscripts\shg_asm\asm_interface::_id_104B();
    }

    var_3 = animscripts\shg_asm\asm_interface::_id_1077( var_3, [ "_lean", "_aim" ] );
    _id_8535( var_2 );
    var_3 = animscripts\shg_asm\asm_interface::_id_104B();
    var_3 = animscripts\shg_asm\asm_interface::_id_1077( var_3 );

    if ( animscripts\shg_asm\asm_interface::_id_1037( 100 ) || animscripts\shg_asm\asm_interface::_id_105C( var_3 ) )
    {
        var_3 = animscripts\shg_asm\asm_interface::_id_104B();

        if ( var_3 != var_2 )
        {
            animscripts\shg_asm\asm_interface::_id_1043( var_2, 0 );
            animscripts\shg_asm\asm_interface::_id_107D( var_2 );
        }
    }
    else if ( animscripts\shg_asm\soldier\common\shared::_id_5616( var_3 ) )
    {
        var_4 = "cover_crouch";

        if ( var_2 == "cover_stand" )
            var_4 = var_2;

        animscripts\shg_asm\soldier\move::_id_30E7( var_4 );
        var_3 = animscripts\shg_asm\asm_interface::_id_104B();

        if ( var_3 != var_2 )
        {
            animscripts\shg_asm\asm_interface::_id_106A( var_2 );
            animscripts\shg_asm\asm_interface::_id_107D( var_2 );
        }
    }
    else if ( animscripts\shg_asm\soldier\common\shared::_id_5615( var_3 ) || self._id_0794._id_64B0 != "stop" || var_3 == "prone" && var_2 != "prone" )
    {
        if ( self._id_0794._id_64B0 != "stop" )
        {
            animscripts\shg_asm\asm_interface::_id_1043( "exposed" );
            animscripts\shg_asm\asm_interface::_id_107D( "exposed" );
        }
        else if ( var_3 == "prone" )
        {
            var_5 = "exposed_crouch";
            animscripts\shg_asm\asm_interface::_id_106A( var_5 );
            animscripts\shg_asm\asm_interface::_id_107D( var_5 );
        }

        var_3 = animscripts\shg_asm\asm_interface::_id_104B();
        _id_30B1( var_1, var_2, var_3 );
    }
    else if ( animscripts\shg_asm\soldier\common\shared::_id_5555( var_3 ) || issubstr( var_3, "prone" ) )
    {
        if ( var_3 != var_2 )
        {
            animscripts\shg_asm\asm_interface::_id_106A( var_2 );
            animscripts\shg_asm\asm_interface::_id_1082( var_2 );
            self _meth_818E( "face angle", self.angles[1] );
            animscripts\shg_asm\asm_interface::_id_107D( var_2 );
        }
    }

    _id_0293::_id_7499( "cover" );
    _id_8517();
    childthread animscripts\shg_asm\soldier\common\shared::_id_AA1E();

    if ( isdefined( self.team ) && self.team == "allies" && !common_scripts\utility::_id_562E( self._id_8242 ) )
        childthread _id_5EC7();

    var_6 = 1;

    for (;;)
    {
        if ( !var_6 )
            wait( self._id_0AB2._id_26FE );
        else
            var_6 = 0;

        if ( animscripts\shg_asm\soldier\common\shared::_id_557A() )
            continue;

        var_7 = gettime() == var_0;
        var_1 = animscripts\shg_asm\soldier\common\shared::_id_40F2();

        if ( !isdefined( var_1 ) )
            return;

        var_2 = animscripts\shg_asm\soldier\common\shared::_id_4249( var_1 );
        var_2 = _id_30A2( var_1, var_2 );

        if ( !var_7 && _id_8B65() )
        {
            if ( animscripts\shg_asm\soldier\common\shared::_id_30E6() )
                continue;

            if ( animscripts\shg_asm\soldier\common\shared::_id_8424() )
                continue;

            if ( animscripts\shg_asm\soldier\common\shared::_id_7AA3( 0 ) )
                continue;
        }

        if ( var_7 )
            animscripts\shg_asm\soldier\common\shared::_id_6AAD( var_1, var_2 );

        if ( !var_7 && _id_9E15() )
            continue;

        if ( !_id_5553() )
            animscripts\shg_asm\soldier\common\shared::_id_2134();

        var_8 = 0;
        animscripts\shg_asm\soldier\common\shared::_id_8F04();

        if ( animscripts\shg_asm\soldier\common\shared::_id_1F2A( 5 ) )
            animscripts\shg_asm\soldier\common\shared::_id_859B( 0 );
        else if ( animscripts\shg_asm\soldier\common\shared::_id_4B2B() && animscripts\shg_asm\soldier\common\shared::_id_9A8C() )
        {
            var_9 = animscripts\shg_asm\soldier\common\shared::_id_416D();

            if ( _id_5554() && ( !isdefined( var_9 ) || !animscripts\shg_asm\soldier\common\shared::_id_1F28( var_9 ) ) )
                var_8 = 1;

            animscripts\shg_asm\blackboard::_id_177C( "custom_shoot_at_pos", "none" );
            animscripts\shg_asm\blackboard::_id_177C( "custom_shoot_at_shot", 0 );
        }

        var_10 = var_2 + "_grenade";
        var_3 = animscripts\shg_asm\asm_interface::_id_104B();

        if ( !animscripts\shg_asm\soldier\common\shared::_id_5615( var_3 ) && !animscripts\shg_asm\soldier\common\shared::_id_552F( var_3 ) && animscripts\shg_asm\soldier\common\shared::_id_216D() )
        {
            if ( animscripts\shg_asm\soldier\common\shared::_id_30F1( var_10, var_1, var_2 ) )
                continue;
        }

        if ( var_2 == "prone" )
        {
            var_3 = animscripts\shg_asm\asm_interface::_id_104B();
            var_11 = var_2;
            var_12 = var_2 + "_twitch";

            if ( !animscripts\shg_asm\soldier\common\shared::_id_562A( 4 ) && ( var_3 == var_12 || _id_8B82() ) )
                var_11 = var_12;

            if ( var_3 != var_11 )
            {
                animscripts\shg_asm\asm_interface::_id_106A( var_11 );
                animscripts\shg_asm\asm_interface::_id_107D( var_11 );
                animscripts\shg_asm\blackboard::_id_177C( "next_twitch_time", gettime() + 10000 );
            }

            continue;
        }

        var_3 = animscripts\shg_asm\asm_interface::_id_104B();

        if ( animscripts\shg_asm\soldier\common\shared::_id_55B8() && var_3 == var_2 + "_aim" )
        {
            if ( animscripts\shg_asm\soldier\common\shared::_id_A9AC() )
            {
                var_13 = "aim_reload";
                var_14 = _id_30A1( var_13, var_1, var_2, [ animscripts\shg_asm\soldier\common\shared::_id_6A94, var_1, var_2, 1 ] );

                if ( !var_14 )
                {

                }

                continue;
            }

            if ( _id_9E0F( var_1, var_2 ) )
                continue;
        }

        var_15 = animscripts\shg_asm\asm_interface::_id_104F();

        if ( animscripts\shg_asm\soldier\common\shared::_id_5558() )
        {
            if ( animscripts\shg_asm\soldier\common\shared::_id_5615( var_2 ) )
                continue;

            if ( !var_8 && ( issubstr( var_15, "_a" ) || issubstr( var_15, "_b" ) || issubstr( var_15, "_to_exposed_8" ) ) )
            {
                if ( !animscripts\shg_asm\soldier\common\shared::_id_561F() && isdefined( self._id_0088 ) && self _meth_81BA( self._id_0088, 2 ) && !_id_5553() && !animscripts\shg_asm\soldier\common\shared::_id_A9AC() && !animscripts\shg_asm\soldier\common\shared::_id_553B() )
                {
                    var_16 = 0.7;

                    if ( animscripts\shg_asm\soldier\common\shared::_id_55B8() )
                        var_16 = 1.0;

                    var_17 = self._id_00EA;
                    var_18 = self._id_0154;
                    var_19 = self._id_01BA;
                    var_20 = self._id_0080;
                    var_21 = 0;

                    if ( animscripts\shg_asm\soldier\common\shared::_id_981F( self.origin, self._id_0088.origin, self.angles, var_17 * var_16, var_18 * var_16, var_20, var_19 ) )
                        continue;

                    if ( animscripts\shg_asm\soldier\common\shared::_id_981F( self.origin, self._id_0088.origin, self.angles, var_17, var_18, var_20, var_19 ) )
                    {
                        var_21 = 1;
                        continue;
                    }

                    if ( issubstr( var_15, "_to_a" ) )
                        var_15 = var_2 + "_a";
                    else if ( issubstr( var_15, "_to_b" ) )
                        var_15 = var_2 + "_b";

                    var_22 = [ var_15 + "_to_a", var_15 + "_to_b" ];

                    for ( var_23 = 0; var_23 < var_22.size; var_23++ )
                    {
                        var_24 = var_22[var_23];

                        if ( !animscripts\shg_asm\asm_interface::_id_1076( var_24 ) )
                            continue;

                        var_25 = animscripts\shg_asm\asm_interface::_id_1046( var_24 );

                        if ( animscripts\shg_asm\soldier\common\shared::_id_1F0C( var_1, var_2, var_25, var_17, var_18, var_20, var_19 ) )
                        {
                            animscripts\shg_asm\asm_interface::_id_106A( var_24 );
                            animscripts\shg_asm\asm_interface::_id_107D( var_24 );
                            animscripts\shg_asm\blackboard::_id_177C( "cover_aim_start_time", gettime() );
                            self _meth_818D( "gravity" );
                            self _meth_818E( "face angle", self.angles[1] );
                            var_21 = 1;
                            animscripts\shg_asm\asm_interface::_id_1080( var_24 );
                            break;
                        }
                    }

                    if ( var_21 )
                        continue;
                }
            }
            else if ( !isdefined( self._id_0088 ) || !animscripts\shg_asm\soldier\common\shared::_id_981F( self.origin, self._id_0088.origin, self.angles, self._id_00EA, self._id_0154, self._id_0080, self._id_01BA ) )
                var_8 = 1;

            if ( gettime() - var_0 < 2000 && _id_5554() )
                var_8 = 1;
        }

        if ( var_8 || _id_8B5C( var_1 ) )
        {
            var_3 = animscripts\shg_asm\asm_interface::_id_104B();

            if ( animscripts\shg_asm\soldier\common\shared::_id_5615( var_3 ) )
                _id_30B1( var_1, var_2, var_3 );
            else if ( var_3 != var_2 )
                _id_47EF( var_1, var_2 );

            animscripts\shg_asm\blackboard::_id_177C( "bullets_fired_counter", 0 );

            if ( animscripts\shg_asm\soldier\common\shared::_id_8B71() )
            {
                var_13 = "reload";
                var_14 = _id_30A1( var_13, var_1, var_2, [ animscripts\shg_asm\soldier\common\shared::_id_6A94, var_1, var_2 ] );

                if ( !var_14 )
                {

                }

                continue;
            }

            if ( _id_8B43( var_1, var_2 ) )
            {
                var_14 = _id_30A1( "blindfire", var_1, var_2, [ animscripts\shg_asm\soldier\common\shared::_id_6A82, var_1, var_2 ] );

                if ( isdefined( var_14 ) && var_14 )
                {
                    var_13 = "reload";
                    var_14 = _id_30A1( var_13, var_1, var_2, [ animscripts\shg_asm\soldier\common\shared::_id_6A94, var_1, var_2 ] );
                    continue;
                }
            }

            var_3 = animscripts\shg_asm\asm_interface::_id_104B();
            var_12 = var_2 + "_" + "twitch";

            if ( var_3 == var_12 || _id_8B82() )
            {
                var_26 = 0.3;

                if ( var_3 != var_12 )
                {
                    var_14 = _id_30A1( "twitch", var_1, var_2, [ animscripts\shg_asm\soldier\common\shared::_id_6A8F, var_1, var_2 ], 1, "stop_hide_cover_action" );

                    if ( isdefined( var_14 ) && var_14 )
                    {
                        animscripts\shg_asm\blackboard::_id_177C( "next_twitch_time", gettime() + 10000 );
                        wait( var_26 );
                        continue;
                    }
                }
                else
                    wait( var_26 );
            }

            if ( _id_8B5F( var_1, var_2 ) )
            {
                var_27 = animscripts\shg_asm\soldier\common\shared::_id_A9AA();
                var_28 = var_2 + "_look";
                animscripts\shg_asm\asm_interface::_id_106A( var_28 );
                animscripts\shg_asm\asm_interface::_id_1082( var_28 );
                animscripts\shg_asm\soldier\common\shared::_id_6A8F( var_1, var_2 );
                animscripts\shg_asm\asm_interface::_id_107D( var_28 );
                animscripts\shg_asm\blackboard::_id_177C( "next_cover_look_time", gettime() + 8000 );
                var_29 = _func_0A5( var_27[0], var_27[1] );
                var_30 = 0;
                var_31 = 0.1;

                while ( var_30 < var_29 )
                {
                    wait( var_31 );
                    var_30 = var_30 + var_31;

                    if ( !_id_8B5F() )
                        break;
                }

                animscripts\shg_asm\asm_interface::_id_106A( var_2 );
                animscripts\shg_asm\asm_interface::_id_107D( var_2 );
                continue;
            }

            _id_47EF( var_1, var_2 );
            continue;
        }

        if ( _id_8B7E( var_1 ) )
        {
            if ( _id_8B6A( var_1, var_2 ) )
            {
                var_14 = _id_30A1( "peek", var_1, var_2, [ animscripts\shg_asm\soldier\common\shared::_id_6A8F, var_1, var_2 ] );

                if ( isdefined( var_14 ) && var_14 )
                {
                    animscripts\shg_asm\blackboard::_id_177C( "next_cover_look_time", gettime() + 8000 );
                    continue;
                }
            }

            var_9 = animscripts\shg_asm\soldier\common\shared::_id_416D();

            if ( isdefined( var_9 ) && isdefined( var_1 ) && animscripts\shg_asm\soldier\common\shared::_id_A9B3() && !animscripts\shg_asm\soldier\common\shared::_id_5558() )
            {
                var_32 = [ var_2 + "_lean", var_2 + "_aim" ];
                var_33 = 0;

                for ( var_23 = 0; var_23 < var_32.size; var_23++ )
                {
                    var_34 = var_32[var_23];

                    if ( animscripts\shg_asm\asm_interface::_id_1076( var_34 ) )
                    {
                        var_35 = animscripts\shg_asm\soldier\common\shared::_id_428C( var_34 );

                        if ( ( animscripts\shg_asm\soldier\common\shared::_id_55B8() || animscripts\shg_asm\soldier\common\shared::_id_55FE() ) && var_35 != "over" )
                            continue;

                        if ( !animscripts\shg_asm\soldier\common\shared::_id_55D6( var_1, var_35 ) )
                            continue;

                        var_36 = animscripts\shg_asm\asm_interface::_id_1053( var_2, var_34 );
                        [var_17, var_18, var_20, var_19] = animscripts\shg_asm\soldier\common\shared::_id_4073( var_34 );

                        if ( animscripts\shg_asm\soldier\common\shared::_id_5537( var_1 ) )
                            var_20 = -15;

                        if ( animscripts\shg_asm\soldier\common\shared::_id_55B8() && var_35 == "over" )
                        {
                            var_17 = -60;
                            var_18 = 60;
                        }

                        if ( animscripts\shg_asm\soldier\common\shared::_id_1F0C( var_1, var_2, var_36, var_17, var_18, var_20, var_19 ) )
                        {
                            animscripts\shg_asm\asm_interface::_id_1041( var_34, [ animscripts\shg_asm\soldier\common\shared::_id_6AAD, var_1, var_2, undefined, "gravity", 1 ] );
                            animscripts\shg_asm\asm_interface::_id_106A( var_34 );
                            animscripts\shg_asm\asm_interface::_id_107D( var_34 );
                            animscripts\shg_asm\blackboard::_id_177C( "cover_aim_start_time", gettime() );
                            var_33 = 1;
                            _id_0293::_id_7499( "aim" );
                            break;
                        }
                    }
                }

                if ( var_33 )
                    continue;

                var_22 = [ var_2 + "_a", var_2 + "_b", var_2 + "_to_exposed_8" ];
                var_38 = 0;

                for ( var_23 = 0; var_23 < var_22.size; var_23++ )
                {
                    var_24 = var_22[var_23];

                    if ( animscripts\shg_asm\asm_interface::_id_1076( var_24 ) )
                    {
                        var_35 = animscripts\shg_asm\soldier\common\shared::_id_428C( var_24 );

                        if ( !animscripts\shg_asm\soldier\common\shared::_id_55D6( var_1, var_35 ) )
                            continue;

                        if ( animscripts\shg_asm\soldier\common\shared::_id_55B8() && var_35 == "over" )
                            continue;

                        var_25 = animscripts\shg_asm\asm_interface::_id_1046( var_24 );
                        [var_17, var_18, var_20, var_19] = animscripts\shg_asm\soldier\common\shared::_id_4073( "exposed" );

                        if ( animscripts\shg_asm\soldier\common\shared::_id_1F0C( var_1, var_2, var_25, var_17, var_18, var_20, var_19 ) )
                        {
                            animscripts\shg_asm\asm_interface::_id_103D( var_24, [ animscripts\shg_asm\soldier\common\shared::_id_6AAD, var_1, var_2, undefined, "gravity", 1 ] );
                            animscripts\shg_asm\asm_interface::_id_106A( var_24 );
                            animscripts\shg_asm\asm_interface::_id_107D( var_24 );
                            animscripts\shg_asm\blackboard::_id_177C( "cover_aim_start_time", gettime() );
                            var_38 = 1;
                            animscripts\shg_asm\asm_interface::_id_1080( var_24 );
                            _id_0293::_id_7499( "aim" );
                            break;
                        }
                    }
                }

                if ( var_38 )
                    continue;
            }
        }
    }
}

_id_47EF( var_0, var_1 )
{
    var_2 = animscripts\shg_asm\asm_interface::_id_104B();
    self._id_0B67._id_26F9 = undefined;

    if ( var_2 != var_1 && !issubstr( var_2, "twitch" ) )
    {
        animscripts\shg_asm\asm_interface::_id_1041( var_1, [ animscripts\shg_asm\soldier\common\shared::_id_6AAD, var_0, var_1, var_1 ] );
        animscripts\shg_asm\asm_interface::_id_106A( var_1 );
        animscripts\shg_asm\asm_interface::_id_1082( var_1 );
        var_3 = animscripts\shg_asm\asm_interface::_id_1048();
        childthread animscripts\shg_asm\soldier\common\shared::_id_5C80( var_3, var_1, var_0 );
        animscripts\shg_asm\asm_interface::_id_107D( var_1 );
        _id_0293::_id_7499( "cover" );
        animscripts\shg_asm\blackboard::_id_177C( "next_twitch_time", gettime() + 10000 );
    }
}

_id_8B7E( var_0 )
{
    var_1 = animscripts\shg_asm\asm_interface::_id_104B();

    if ( animscripts\shg_asm\soldier\common\shared::_id_552F( var_1 ) )
        return 0;

    var_2 = animscripts\shg_asm\blackboard::_id_1772( "aim_at_target" );

    if ( isdefined( var_2 ) )
        return 1;

    if ( self._id_000E != "combat" && self._id_000E != "alert" )
        return 0;

    if ( self._id_015D == "move" )
        return 0;

    if ( animscripts\shg_asm\soldier\common\shared::_id_554B( var_0 ) )
        return 0;

    var_3 = animscripts\shg_asm\soldier\common\shared::_id_416D();

    if ( isdefined( var_3 ) && animscripts\shg_asm\soldier\common\shared::_id_4159() > 512 )
    {
        if ( animscripts\shg_asm\soldier\common\shared::_id_561F() )
            return 0;
    }

    return 1;
}

_id_8B65()
{
    if ( animscripts\shg_asm\soldier\common\shared::_id_8B66() )
        return 1;

    if ( !isdefined( self._id_0088 ) )
        return 0;

    if ( self._id_0098 || self._id_007E )
        return 0;

    if ( animscripts\shg_asm\soldier\common\shared::_id_553B() )
        return 0;

    if ( animscripts\shg_asm\soldier\common\shared::_id_5591() )
        return 0;

    var_0 = 8;

    if ( animscripts\shg_asm\soldier\common\shared::_id_55B8() || animscripts\shg_asm\soldier\common\shared::_id_55FE() )
        var_0 = var_0 * 3;

    if ( !animscripts\shg_asm\soldier\common\shared::_id_561F() && !animscripts\shg_asm\soldier\common\shared::_id_5570() )
        return 1;

    var_1 = animscripts\shg_asm\soldier\common\shared::_id_4159();

    if ( var_1 > self._id_008C && var_1 < self._id_008A && self _meth_81BA( self._id_0088, var_0 ) )
        return 0;

    var_2 = animscripts\shg_asm\blackboard::_id_1772( "look_for_better_cover_time" );

    if ( gettime() < var_2 )
        return 0;

    return 1;
}

_id_8B5C( var_0 )
{
    if ( self._id_01D0 == "none" )
        return 1;

    if ( animscripts\shg_asm\soldier\common\shared::_id_554B( var_0 ) )
        return 1;

    if ( animscripts\shg_asm\soldier\common\shared::_id_553B() )
        return 1;

    var_1 = animscripts\shg_asm\blackboard::_id_1772( "force_suppressive_fire" );

    if ( var_1 )
        return 0;

    var_2 = animscripts\shg_asm\blackboard::_id_1772( "aim_at_target" );

    if ( isdefined( var_2 ) )
        return 0;

    var_3 = animscripts\shg_asm\asm_interface::_id_104B();

    if ( animscripts\shg_asm\soldier\common\shared::_id_55B8() )
    {
        if ( animscripts\shg_asm\soldier\common\shared::_id_5615( var_3 ) )
            return 1;

        return 0;
    }

    if ( animscripts\shg_asm\soldier\common\shared::_id_A9AC() )
        return 1;

    var_4 = animscripts\shg_asm\soldier\common\shared::_id_416D();

    if ( isdefined( var_4 ) && animscripts\shg_asm\soldier\common\shared::_id_4159() > 256 )
    {
        if ( animscripts\shg_asm\soldier\common\shared::_id_552F( var_3 ) )
        {
            if ( !_id_5554() )
                return 0;

            if ( _id_5553() )
                return 1;

            if ( !animscripts\shg_asm\soldier\common\shared::_id_5615( var_3 ) && !animscripts\shg_asm\soldier\common\shared::_id_2EE1( 3 ) )
                return 1;
        }

        if ( animscripts\shg_asm\soldier\common\shared::_id_561F() )
            return 1;

        if ( !animscripts\shg_asm\soldier\common\shared::_id_5570() )
            return 1;
    }

    var_5 = animscripts\shg_asm\soldier\common\shared::_id_428E();
    var_6 = animscripts\shg_asm\soldier\common\shared::_id_43D5( self._id_01D0 );
    var_7 = var_5 * var_6;
    var_8 = animscripts\shg_asm\blackboard::_id_1772( "bullets_fired_counter" );

    if ( var_8 > var_7 )
        return 1;

    if ( animscripts\shg_asm\soldier\common\shared::_id_562A( 4 ) )
        return 0;

    if ( !isdefined( var_4 ) || !self _meth_81BA( var_4, 6 ) )
        return 1;

    if ( isdefined( var_4 ) && animscripts\shg_asm\soldier\common\shared::_id_552F( var_3 ) && _id_5554() && !animscripts\shg_asm\soldier\common\shared::_id_1F28( var_4 ) )
        return 1;

    return 0;
}

_id_8B6A( var_0, var_1 )
{
    if ( gettime() < animscripts\shg_asm\blackboard::_id_1772( "next_cover_look_time" ) )
        return 0;

    if ( !animscripts\shg_asm\blackboard::_id_1772( "peek_enabled" ) )
        return 0;

    if ( isdefined( var_0 ) )
    {
        var_2 = animscripts\shg_asm\soldier\common\shared::_id_428C( var_1 );

        if ( !animscripts\shg_asm\soldier\common\shared::_id_55D6( var_0, var_2 ) )
            return 0;
    }

    if ( isdefined( var_0 ) && common_scripts\utility::_id_562E( var_0._id_824B ) )
        return 0;

    if ( !isdefined( self._id_0088 ) )
        return 0;

    if ( self _meth_81BA( self._id_0088, 4 ) )
        return 0;

    var_3 = animscripts\shg_asm\soldier\common\shared::_id_4159();

    if ( var_3 < 256 )
        return 0;

    if ( animscripts\shg_asm\soldier\common\shared::_id_55B8() )
        return 0;

    return 1;
}

_id_9E15()
{
    if ( animscripts\shg_asm\soldier\common\shared::_id_55B8() )
        return 0;

    var_0 = animscripts\shg_asm\blackboard::_id_1772( "dangerous_node_cooldown_time" );

    if ( gettime() >= var_0 && self _meth_8160() )
    {
        if ( animscripts\shg_asm\soldier\common\shared::_id_8424() )
        {
            var_0 = gettime() + 12000;
            animscripts\shg_asm\blackboard::_id_177C( "dangerous_node_cooldown_time", var_0 );
            return 1;
        }
    }

    return 0;
}

_id_8B82()
{
    if ( !animscripts\shg_asm\blackboard::_id_1772( "twitch_enabled" ) )
        return 0;

    if ( gettime() < animscripts\shg_asm\blackboard::_id_1772( "next_twitch_time" ) )
        return 0;

    return 1;
}

_id_8B5F( var_0, var_1 )
{
    if ( self._id_01D0 == "none" )
        return 0;

    if ( !animscripts\shg_asm\blackboard::_id_1772( "peek_enabled" ) )
        return 0;

    if ( isdefined( var_0 ) && common_scripts\utility::_id_562E( var_0._id_824B ) )
        return 0;

    if ( gettime() < animscripts\shg_asm\blackboard::_id_1772( "next_cover_look_time" ) )
        return 0;

    if ( isdefined( var_0 ) )
    {
        var_2 = animscripts\shg_asm\soldier\common\shared::_id_428C( var_1 );

        if ( !animscripts\shg_asm\soldier\common\shared::_id_55D6( var_0, var_2 ) )
            return 0;
    }

    if ( animscripts\shg_asm\soldier\common\shared::_id_553B() )
        return 0;

    if ( animscripts\shg_asm\soldier\common\shared::_id_562A( 8 ) )
        return 0;

    if ( isdefined( self._id_0088 ) && gettime() - self _meth_81BC( self._id_0088 ) < 8000 )
        return 0;

    if ( animscripts\shg_asm\soldier\common\shared::_id_561F() )
        return 0;

    if ( animscripts\shg_asm\soldier\common\shared::_id_554B( var_0 ) )
        return 0;

    return 1;
}

_id_8B43( var_0, var_1 )
{
    if ( animscripts\shg_asm\soldier\common\shared::_id_55B8() || animscripts\shg_asm\soldier\common\shared::_id_55FE() )
        return 0;

    var_2 = animscripts\shg_asm\blackboard::_id_1772( "next_blindfire_time" );

    if ( gettime() <= var_2 )
        return 0;

    var_3 = animscripts\shg_asm\soldier\common\shared::_id_43D3( self._id_01D0 );

    if ( var_3 != "smg" )
        return 0;

    if ( !animscripts\shg_asm\soldier\common\shared::_id_561F() )
        return 0;

    if ( animscripts\shg_asm\soldier\common\shared::_id_5591() )
        return 0;

    if ( animscripts\shg_asm\soldier\common\shared::_id_554B( var_0 ) )
        return 0;

    var_4 = [ var_1 + "_lean", var_1 + "_aim" ];

    for ( var_5 = 0; var_5 < var_4.size; var_5++ )
    {
        var_6 = var_4[var_5];

        if ( !animscripts\shg_asm\asm_interface::_id_1076( var_6 ) )
            continue;

        var_7 = animscripts\shg_asm\asm_interface::_id_1053( var_1, var_6 );
        [var_9, var_10, var_11, var_12] = animscripts\shg_asm\soldier\common\shared::_id_4073( var_6 );

        if ( animscripts\shg_asm\soldier\common\shared::_id_1F0C( var_0, var_1, var_7, var_9, var_10, var_11, var_12 ) )
            return 1;
    }

    return 0;
}

_id_30A1( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( isdefined( var_5 ) )
        self endon( var_5 );

    var_6 = var_2 + "_" + var_0;

    if ( !animscripts\shg_asm\asm_interface::_id_1076( var_6 ) )
        return 0;

    animscripts\shg_asm\asm_interface::_id_1041( var_6, [ animscripts\shg_asm\soldier\common\shared::_id_6AAD, var_1, var_2 ] );

    if ( isdefined( var_3 ) )
        animscripts\shg_asm\asm_interface::_id_103D( var_6, var_3 );

    animscripts\shg_asm\asm_interface::_id_106A( var_6 );

    if ( isdefined( var_4 ) && var_4 )
        animscripts\shg_asm\asm_interface::_id_107D( var_6 );
    else
        animscripts\shg_asm\asm_interface::_id_1080( var_6 );

    return 1;
}

_id_8517()
{
    var_0 = undefined;

    if ( isdefined( self._id_0088 ) )
    {
        var_1 = _func_0E1( self.origin, self._id_0088.origin );

        if ( var_1 < self._id_008C )
            var_0 = _func_0A4( 5000, 10000 );
        else if ( var_1 > self._id_008A && var_1 < self._id_00AE )
            var_0 = _func_0A4( 2000, 5000 );
        else
            var_0 = _func_0A4( 10000, 15000 );
    }
    else
        var_0 = _func_0A4( 5000, 15000 );

    if ( animscripts\shg_asm\soldier\common\shared::_id_5608() )
        var_0 = var_0 / 3;

    animscripts\shg_asm\blackboard::_id_177C( "look_for_better_cover_time", gettime() + var_0 );
}

_id_5553()
{
    var_0 = animscripts\shg_asm\blackboard::_id_1772( "cover_aim_start_time" );
    var_1 = gettime();
    var_2 = var_1 - var_0;

    if ( var_2 > 6000 )
        return 1;

    return 0;
}

_id_5554()
{
    var_0 = animscripts\shg_asm\blackboard::_id_1772( "cover_aim_start_time" );
    var_1 = gettime();
    var_2 = var_1 - var_0;

    if ( var_2 > 2000 )
        return 1;

    return 0;
}

_id_1F19( var_0 )
{
    switch ( var_0 )
    {
        case "corner_stand_right_twitch":
        case "corner_stand_left_twitch":
        case "corner_crouch_right_twitch":
        case "corner_crouch_left_twitch":
        case "cover_stand_twitch":
        case "cover_crouch_twitch":
        case "cover_stand":
        case "cover_crouch":
        case "corner_crouch_right":
        case "corner_stand_right":
        case "corner_crouch_left":
        case "corner_stand_left":
            return 1;
    }

    return 0;
}

_id_8B60()
{
    var_0 = animscripts\shg_asm\asm_interface::_id_104B();

    if ( !_id_1F19( var_0 ) )
        return 0;

    if ( distancesquared( self.origin, level.player.origin ) > 16384 )
        return 0;

    if ( !common_scripts\utility::within_fov( level.player.origin, level.player.angles, self.origin, _func_0A7( 35 ) ) )
        return 0;

    return 1;
}

_id_5EC7()
{
    if ( !1 )
        return;

    var_0 = 0.1;
    var_1 = undefined;

    for (;;)
    {
        wait( var_0 );

        if ( !_id_8B60() )
        {
            animscripts\shg_asm\soldier\common\shared::_id_8516( 0, "cover_script" );
            continue;
        }

        if ( !isdefined( var_1 ) )
            var_1 = _func_0A5( 1, 4 );
        else
            var_1 = max( var_1 - var_0, 0 );

        if ( var_1 <= 0 )
        {
            animscripts\shg_asm\soldier\common\shared::_id_8516( 0, "cover_script" );
            wait( _func_0A5( 4, 8 ) );
            var_1 = undefined;
            continue;
        }

        animscripts\shg_asm\soldier\common\shared::_id_8516( 1, "cover_script" );
    }
}

_id_30A2( var_0, var_1 )
{
    if ( var_0.type != "Cover Multi" )
        return var_1;

    var_2 = animscripts\shg_asm\asm_interface::_id_104B();
    var_3 = animscripts\shg_asm\asm_interface::_id_1077( var_2 );

    if ( animscripts\shg_asm\soldier\common\shared::_id_5558() )
    {
        if ( animscripts\shg_asm\soldier\common\shared::_id_5555( var_3 ) )
            return var_3;

        return var_1;
    }

    if ( var_3 == var_1 )
        return var_1;

    if ( var_2 != var_3 )
        _id_47EF( var_0, var_3 );

    animscripts\shg_asm\asm_interface::_id_106A( var_1 );
    animscripts\shg_asm\asm_interface::_id_1082( var_1 );
    self _meth_818E( "face angle", self.angles[1] );
    self _meth_818D( "angle_deltas" );
    animscripts\shg_asm\asm_interface::_id_107D( var_1 );
    animscripts\shg_asm\soldier\common\shared::_id_6AAD( var_0, var_1 );
    return var_1;
}

_id_9E0F( var_0, var_1 )
{
    var_2 = animscripts\shg_asm\soldier\common\shared::_id_416D();

    if ( !isdefined( var_2 ) )
        return 0;

    var_3 = vectortoangles( var_2.origin - var_0.origin );
    var_4 = var_3[1] - var_0.angles[1];
    var_5 = animscripts\shg_asm\blackboard::_id_1772( "sideway_step_count" );
    var_6 = 0;

    if ( var_4 > self._id_0154 )
        var_6 = 1;
    else if ( var_4 < self._id_00EA )
        var_6 = -1;

    var_7 = undefined;

    if ( var_5 < var_6 )
    {
        var_7 = var_1 + "_aim_step_right";
        var_5++;
    }
    else if ( var_5 > var_6 )
    {
        var_7 = var_1 + "_aim_step_left";
        var_5--;
    }

    if ( !isdefined( var_7 ) )
        return 0;

    if ( !animscripts\shg_asm\asm_interface::_id_1076( var_7 ) )
        return 0;

    animscripts\shg_asm\asm_interface::_id_106A( var_7 );
    animscripts\shg_asm\asm_interface::_id_107D( var_7 );
    animscripts\shg_asm\blackboard::_id_177C( "sideway_step_count", var_5 );
    self._id_00DE = 1;
    self _meth_818D( "gravity" );
    self _meth_818E( "face angle", self.angles[1] );
    animscripts\shg_asm\asm_interface::_id_1080( var_7 );
    return 1;
}

_id_8535( var_0 )
{
    if ( !animscripts\shg_asm\soldier\common\shared::_id_55B8() && !animscripts\shg_asm\soldier\common\shared::_id_55FE() )
        return;

    switch ( var_0 )
    {
        case "cover_crouch_right":
        case "cover_crouch_left":
        case "cover_stand":
        case "cover_crouch":
            self _meth_8586( 300, 60 );
    }
}
