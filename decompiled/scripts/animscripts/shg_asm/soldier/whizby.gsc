// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_7636()
{
    self._id_00E0 = 1;
}

main()
{
    self endon( "killanimscript" );

    if ( animscripts\shg_asm\asm_interface::_id_105A() )
        return;

    animscripts\shg_asm\asm_interface::_id_1078();
    var_0 = isplayer( animscripts\shg_asm\blackboard::_id_1772( "whizby_shooter" ) ) && self.team == "allies";
    var_1 = animscripts\shg_asm\asm_interface::_id_104B();

    if ( var_1 == "casual_stand" || var_1 == "casual_crouch" )
        var_1 = animscripts\shg_asm\soldier\common\shared::_id_4142();

    var_2 = var_1 + "_whizby";

    if ( !animscripts\shg_asm\asm_interface::_id_1076( var_2 ) )
    {
        var_1 = animscripts\shg_asm\asm_interface::_id_1077( var_1, [ "_lean", "_aim" ] );
        var_2 = var_1 + "_whizby";
    }

    if ( animscripts\shg_asm\asm_interface::_id_1076( var_2 ) )
    {
        if ( animscripts\shg_asm\soldier\common\shared::_id_5615( var_1 ) )
        {
            var_3 = animscripts\shg_asm\soldier\common\shared::_id_4142() + "_idle";

            if ( animscripts\shg_asm\asm_interface::_id_104B() != var_3 )
            {
                animscripts\shg_asm\asm_interface::_id_1043( var_3 );
                animscripts\shg_asm\asm_interface::_id_107D( var_3 );
            }
        }

        animscripts\shg_asm\asm_interface::_id_1041( var_2, [ ::_id_6A9A, var_0 ] );
        animscripts\shg_asm\asm_interface::_id_106A( var_2 );
        animscripts\shg_asm\soldier\common\shared::_id_A650( var_2 );
        childthread animscripts\shg_asm\common\move_common::_id_9E86();
    }
    else
    {

    }
}

_id_0085()
{
    animscripts\shg_asm\asm_interface::_id_103B();
    self._id_00E0 = 0;
    animscripts\shg_asm\blackboard::_id_177C( "whizby_shooter", undefined );
}

_id_6A9A( var_0 )
{
    if ( var_0 )
    {
        var_1 = gettime() + _func_0A5( 2000, 3000 );
        animscripts\shg_asm\blackboard::_id_177C( "next_reaction_time_to_player", var_1 );
    }
    else
    {
        var_2 = gettime() + _func_0A5( 8000, 12000 );
        animscripts\shg_asm\blackboard::_id_177C( "next_reaction_time", var_2 );
    }

    if ( self._id_0794._id_64B0 == "stop" )
    {
        self _meth_818D( "gravity", 0 );
        self _meth_818E( "face angle", self.angles[1] );
    }
    else
    {
        self _meth_818D( "none", 0 );
        self _meth_818E( "face motion" );
    }
}
