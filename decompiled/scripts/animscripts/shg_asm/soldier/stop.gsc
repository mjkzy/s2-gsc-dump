// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    if ( animscripts\shg_asm\asm_interface::_id_105A() )
        return;

    self endon( "killanimscript" );
    animscripts\shg_asm\asm_interface::_id_1078();
    animscripts\shg_asm\soldier\common\shared::_id_7B42( 1 );
    animscripts\shg_asm\blackboard::_id_177A( 0, "next_twitch_time", gettime() + _func_0A4( 4000, 8000 ) );
    childthread animscripts\shg_asm\soldier\common\shared::_id_AA1E();
    var_0 = animscripts\shg_asm\soldier\common\shared::_id_55F1();

    for (;;)
    {
        var_1 = self._id_010D;
        var_2 = animscripts\shg_asm\asm_interface::_id_104B();

        if ( isdefined( var_1 ) && animscripts\shg_asm\soldier\common\shared::_id_5615( var_2 ) )
        {
            var_3 = animscripts\shg_asm\soldier\common\shared::_id_4142();
            var_4 = animscripts\shg_asm\soldier\combat::_id_4398( var_1 );

            if ( var_4 != 0 )
            {
                var_2 = animscripts\shg_asm\asm_interface::_id_104B();
                animscripts\shg_asm\soldier\combat::_id_30B2( var_2, var_3, var_4, [ animscripts\shg_asm\soldier\common\shared::_id_6A84, "angle_deltas" ] );
            }
        }

        if ( var_0 || self._id_013A == "move" || isdefined( self._id_0088 ) )
        {
            var_5 = "exposed_idle";

            if ( _id_8B51() )
                var_5 = "exposed_crouch_idle";

            if ( var_0 && _id_8B82() )
            {
                if ( var_5 == "exposed_crouch_idle" )
                    var_5 = "exposed_crouch_twitch";
                else
                    var_5 = "exposed_twitch";
            }

            var_2 = animscripts\shg_asm\asm_interface::_id_104B();

            if ( var_2 != var_5 )
            {
                if ( var_5 == "exposed_twitch" )
                    animscripts\shg_asm\asm_interface::_id_103F( var_5, [ ::_id_6A9E ] );

                animscripts\shg_asm\asm_interface::_id_106A( var_5 );
                animscripts\shg_asm\asm_interface::_id_107D( var_5 );
                _id_6A97();
                _id_0293::_id_7499( "idle" );
            }

            wait( _func_0A5( 4, 8 ) );
            continue;
        }

        if ( !var_0 )
        {
            var_5 = "casual_stand";

            if ( _id_8B51() )
                var_5 = "casual_crouch";

            var_2 = animscripts\shg_asm\asm_interface::_id_104B();

            if ( var_2 != var_5 )
            {
                animscripts\shg_asm\asm_interface::_id_106A( var_5 );
                animscripts\shg_asm\asm_interface::_id_1082( var_5 );
                _id_6A97();
                _id_0293::_id_7499( "idle" );
            }
        }

        wait( _func_0A5( 2, 4 ) );
        continue;
    }
}

_id_8B82()
{
    if ( !animscripts\shg_asm\blackboard::_id_1772( "twitch_enabled" ) )
        return 0;

    if ( gettime() < animscripts\shg_asm\blackboard::_id_1772( "next_twitch_time" ) )
        return 0;

    if ( animscripts\shg_asm\soldier\common\shared::_id_562A() )
        return 0;

    return 1;
}

_id_6A9E()
{
    animscripts\shg_asm\blackboard::_id_177C( "next_twitch_time", gettime() + _func_0A4( 4000, 8000 ) );
}

_id_6A97()
{
    self _meth_818D( "none", 0 );
    self _meth_818E( "face current" );
}

_id_8B51()
{
    if ( isdefined( self._id_010D ) && self _meth_815D( self._id_010D ) && !self._id_010D _meth_8039( "crouch" ) )
        return 0;

    return self._id_0794._id_7587 == "crouch" || self _meth_81C9( "crouch" ) && !self _meth_81C9( "stand" );
}

_id_0085()
{
    _id_0293::_id_9400();
    animscripts\shg_asm\asm_interface::_id_103B();
}
