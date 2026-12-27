// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    var_0 = undefined;

    if ( animscripts\shg_asm\asm_interface::_id_105A() )
        return;

    self endon( "killanimscript" );
    var_1 = animscripts\shg_asm\soldier\common\shared::_id_55F1();

    if ( animscripts\shg_asm\blackboard::_id_1772( "in_smoke_behavior" ) )
        animscripts\shg_asm\soldier\move::_id_3BA9();

    var_2 = animscripts\shg_asm\asm_interface::_id_104B();

    if ( var_2 == "burn_walk" )
    {
        var_0 = animscripts\shg_asm\soldier\move::_id_21FE( [ "burn_walk_to_exposed_2" ] );
        animscripts\shg_asm\asm_interface::_id_103D( var_0, [ ::_id_6A8B ] );
        animscripts\shg_asm\asm_interface::_id_106A( var_0 );
        animscripts\shg_asm\asm_interface::_id_1080( var_0 );
        return;
    }

    if ( var_2 == "smoke_walk" )
    {
        var_0 = animscripts\shg_asm\soldier\move::_id_21FE( [ "smoke_walk_to_exposed_2" ] );
        animscripts\shg_asm\asm_interface::_id_103D( var_0, [ ::_id_6A8B ] );
        animscripts\shg_asm\asm_interface::_id_106A( var_0 );
        animscripts\shg_asm\asm_interface::_id_1080( var_0 );
        return;
    }

    var_3 = animscripts\shg_asm\blackboard::_id_1772( "arrival_node" );

    if ( !isdefined( var_3 ) )
        var_3 = _id_0321::_id_41AF();

    var_4 = animscripts\shg_asm\soldier\common\shared::_id_4249( var_3 );

    if ( !isdefined( var_3 ) )
        return;

    if ( self._id_013A == "cover_arrival" )
    {
        if ( !animscripts\shg_asm\asm_interface::_id_1037( 100 ) )
        {

        }

        return;
    }

    var_2 = animscripts\shg_asm\asm_interface::_id_104B();

    if ( animscripts\shg_asm\soldier\common\shared::_id_5548( var_2 ) )
    {
        animscripts\shg_asm\common\move_common::_id_309F( var_2, var_3, var_4 );
        return;
    }

    if ( _id_55DD( var_3.origin ) )
    {
        var_0 = "run_forward_stop";

        if ( self._id_0794._id_64B0 == "walk" )
            var_0 = "walk_exposed_stop_2";

        animscripts\shg_asm\asm_interface::_id_106A( var_0 );
        animscripts\shg_asm\soldier\common\shared::_id_A650( var_0 );
        return;
    }

    self endon( "abort_approach" );
    childthread _id_917D( var_1, var_3 );

    if ( !var_1 && isdefined( var_3.type ) )
        self _meth_816F( var_3 );

    if ( self._id_0794._id_64B0 == "stop" )
    {
        var_4 = animscripts\shg_asm\soldier\common\shared::_id_4249( var_3 );

        if ( ( animscripts\shg_asm\asm_interface::_id_1036( 100 ) || animscripts\shg_asm\asm_interface::_id_1037( 100 ) ) && distancesquared( self.origin, var_3.origin ) < 4 )
        {
            animscripts\shg_asm\asm_interface::_id_1043( var_4 );
            animscripts\shg_asm\asm_interface::_id_107D( var_4 );
            return;
        }

        if ( animscripts\shg_asm\soldier\common\shared::_id_30A0( var_3, var_4 ) )
            return;

        return;
    }

    var_2 = animscripts\shg_asm\asm_interface::_id_104B();

    if ( !var_1 && ( animscripts\shg_asm\soldier\common\shared::_id_5616( var_2 ) || distancesquared( self.origin, var_3.origin ) < 225 ) )
    {
        if ( self._id_0794._id_64B0 == "walk" && !animscripts\shg_asm\soldier\common\shared::_id_5616( var_2 ) )
        {
            var_0 = "walk_exposed_stop_2";
            animscripts\shg_asm\asm_interface::_id_106A( var_0 );
            animscripts\shg_asm\soldier\common\shared::_id_A650( var_0 );
        }
        else if ( self._id_0794._id_64B0 == "run" )
            _id_3976();

        var_2 = animscripts\shg_asm\asm_interface::_id_104B();

        if ( animscripts\shg_asm\soldier\common\shared::_id_5615( var_2 ) )
        {
            var_4 = animscripts\shg_asm\soldier\common\shared::_id_4249( var_3 );
            animscripts\shg_asm\soldier\common\cover_common::_id_30B1( var_3, var_4, var_2 );
        }
        else if ( animscripts\shg_asm\soldier\common\shared::_id_5616( var_2 ) )
        {
            animscripts\shg_asm\asm_interface::_id_106A( var_4 );
            animscripts\shg_asm\asm_interface::_id_1082( var_4 );
            self _meth_818D( "gravity", 1 );
            self _meth_818E( "face angle", self.angles[1] );
            var_5 = animscripts\shg_asm\asm_interface::_id_1048();
            childthread animscripts\shg_asm\soldier\common\shared::_id_5C80( var_5, var_4, var_3 );
            animscripts\shg_asm\asm_interface::_id_107D( var_4 );
        }
        else
        {
            var_2 = animscripts\shg_asm\asm_interface::_id_104B();

            if ( var_2 != var_4 )
            {
                animscripts\shg_asm\asm_interface::_id_106A( var_4 );
                animscripts\shg_asm\asm_interface::_id_1082( var_4 );
                self _meth_818D( "none", 1 );
                self _meth_818E( "face angle", self.angles[1] );
                var_6 = animscripts\shg_asm\asm_interface::_id_1052();
                var_6 = max( var_6, 0.2 );
                thread animscripts\shg_asm\soldier\common\shared::_id_5C9E( var_3, var_4, var_6, 0 );
                animscripts\shg_asm\asm_interface::_id_107D( var_4 );
            }
        }

        return;
    }

    var_7 = animscripts\shg_asm\soldier\common\shared::_id_40B3( var_3, var_4 );
    var_8 = animscripts\shg_asm\soldier\common\shared::_id_40B4( var_3 );
    [var_0, var_10] = animscripts\shg_asm\soldier\common\shared::_id_2201( var_8, var_3.origin, var_7 );

    if ( !isdefined( var_0 ) )
    {
        var_8 = animscripts\shg_asm\soldier\common\shared::_id_40B4( var_3 );
        [var_0, var_10] = animscripts\shg_asm\soldier\common\shared::_id_2201( var_8, var_3.origin, var_7 );
    }

    if ( isdefined( self.team ) && !issubstr( var_8, "exposed" ) )
        thread _id_02A8::_id_2A56( "react_cover", self.team != "allies" );

    var_2 = animscripts\shg_asm\asm_interface::_id_104B();

    if ( animscripts\shg_asm\soldier\common\shared::_id_5545( var_2 ) )
    {
        var_12 = "run_forward";

        if ( self._id_0794._id_64B0 == "walk" )
            var_12 = "walk_forward";

        animscripts\shg_asm\asm_interface::_id_106A( var_12 );
        animscripts\shg_asm\asm_interface::_id_1082( var_12 );
        self _meth_818D( "gravity" );
        self _meth_818E( "face angle", self.angles[1] );
        animscripts\shg_asm\asm_interface::_id_107D( var_12 );
    }

    animscripts\shg_asm\asm_interface::_id_103D( var_0, [ ::_id_6A86 ] );
    animscripts\shg_asm\asm_interface::_id_106A( var_0 );
    animscripts\shg_asm\asm_interface::_id_107D( var_0 );
    thread animscripts\shg_asm\soldier\common\shared::_id_5C7F( var_0, var_4, var_3 );
    animscripts\shg_asm\soldier\common\shared::_id_A650( var_0 );
    animscripts\shg_asm\blackboard::_id_177C( "arrival_node", undefined );

    if ( isdefined( var_3.type ) && var_3.type == "Turret" )
    {
        var_13 = "exposed_weapon_stow";
        animscripts\shg_asm\asm_interface::_id_106A( var_13 );
        animscripts\shg_asm\asm_interface::_id_1080( var_13 );
    }
}

_id_0085()
{
    self notify( "arrival_finished" );
    animscripts\shg_asm\asm_interface::_id_103B();
    animscripts\shg_asm\asm_interface::_id_106E();
}

_id_A642( var_0 )
{
    var_1 = 0.0;
    var_2 = 0.05;
    var_3 = 0;

    if ( !isdefined( var_0 ) )
        var_0 = -1;

    while ( var_1 < var_0 || var_0 < 0 )
    {
        if ( !var_3 && self._id_015D == "cover_arrival" )
            var_3 = 1;

        if ( var_3 && self._id_015D != "cover_arrival" )
            break;

        wait( var_2 );
        var_1 = var_1 + var_2;
    }
}

_id_2F0D( var_0 )
{
    var_1 = animscripts\shg_asm\soldier\common\shared::_id_4142();
    var_2 = animscripts\shg_asm\asm_interface::_id_104B();
    self _meth_818D( "none", 1 );

    if ( var_2 != var_1 )
    {
        animscripts\shg_asm\asm_interface::_id_1043( var_1 );
        animscripts\shg_asm\asm_interface::_id_107D( var_1 );
    }

    if ( isdefined( var_0 ) )
    {
        var_3 = animscripts\shg_asm\soldier\common\shared::_id_4249( var_0 );
        var_4 = var_0.origin;
        var_5 = var_0.angles + animscripts\shg_asm\soldier\common\shared::_id_4062( var_3 );
        var_2 = animscripts\shg_asm\asm_interface::_id_104B();

        if ( var_2 != var_3 )
        {
            animscripts\shg_asm\asm_interface::_id_1043( var_3, 0.5 );
            animscripts\shg_asm\asm_interface::_id_107D( var_3 );
        }

        waitframe();
        self _meth_81C2( var_4, var_5, 15 );
    }
}

_id_3976()
{
    var_0 = "run_forward_stop";
    var_1 = animscripts\shg_asm\asm_interface::_id_104B();

    if ( var_1 == "burn_walk" )
        var_0 = "burn_walk_to_exposed_2";
    else if ( var_1 == "smoke_walk" )
        var_0 = "smoke_walk_to_exposed_2";
    else if ( animscripts\shg_asm\soldier\common\shared::_id_5548( var_1 ) )
        var_0 = animscripts\shg_asm\soldier\common\shared::_id_412B() + "_stop";
    else if ( self._id_0794._id_64B0 == "walk" || animscripts\shg_asm\soldier\common\shared::_id_55F1() )
        var_0 = "walk_exposed_stop_2";
    else if ( isdefined( self._id_0088 ) && self _meth_81BA( self._id_0088, 8 ) && ( animscripts\shg_asm\soldier\common\shared::_id_55FA() || animscripts\shg_asm\soldier\common\shared::_id_560C() || animscripts\shg_asm\soldier\common\shared::_id_5608() ) )
    {
        var_2 = vectortoangles( self._id_0088.origin - self.origin );
        var_3 = _func_0DD( var_2[1] - self.angles[1] );
        var_4 = _func_0AE( var_3 );
        var_5 = undefined;

        if ( var_4 < 22.5 )
            var_5 = 8;
        else if ( var_4 < 67.5 )
        {
            var_5 = 7;

            if ( var_3 < 0 )
                var_5 = 9;
        }
        else if ( var_4 < 112.5 )
        {
            var_5 = 4;

            if ( var_3 < 0 )
                var_5 = 6;
        }

        if ( isdefined( var_5 ) )
            var_0 = "run_forward_aim_stop_" + var_5;
    }

    animscripts\shg_asm\asm_interface::_id_103D( var_0, [ ::_id_6A8B ] );
    animscripts\shg_asm\asm_interface::_id_106A( var_0 );
    animscripts\shg_asm\soldier\common\shared::_id_A650( var_0 );
}

_id_6A8B()
{
    self _meth_818D( "gravity", 0 );
    self _meth_818E( "face angle", self.angles[1] );
}

_id_6A86()
{
    self _meth_818D( "none", 0 );
    self _meth_818E( "face angle", self.angles[1] );
}

_id_8B3F( var_0 )
{
    if ( isdefined( self._id_0088 ) && self _meth_81BA( self._id_0088, 1.5 ) && animscripts\shg_asm\soldier\common\shared::_id_4159() < 500 )
    {
        if ( !self _meth_81F1() )
            return 1;
    }

    if ( _id_55DD( var_0 ) )
        return 1;

    return 0;
}

_id_55DD( var_0 )
{
    if ( distancesquared( var_0, level.player.origin ) < 1849 )
        return 1;

    return 0;
}

_id_917D( var_0, var_1 )
{
    self endon( "killanimscript" );
    animscripts\shg_asm\asm_interface::_id_1079( "anim_movement = \"stop\"", "anim_movement = 'stop'" );
    var_2 = 0.1;
    var_3 = 0;

    for (;;)
    {
        if ( !isdefined( var_1 ) )
            break;

        var_4 = self _meth_81A0();

        if ( isdefined( var_4 ) && var_4 != var_1 && !var_3 )
        {
            animscripts\shg_asm\asm_interface::_id_106F( 1.25 );
            var_3 = 1;
        }

        if ( !var_0 )
        {
            if ( _id_8B3F( var_1.origin ) )
                break;
        }
        else if ( isdefined( self._id_0088 ) || self._id_000E == "combat" || self._id_000E == "alert" )
            break;

        wait( var_2 );
    }

    self notify( "abort_approach" );
}
