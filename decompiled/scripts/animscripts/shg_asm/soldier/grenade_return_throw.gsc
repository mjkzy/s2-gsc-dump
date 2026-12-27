// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    self endon( "killanimscript" );
    self endon( "grenade_return_throw_end" );

    if ( animscripts\shg_asm\asm_interface::_id_105A() )
        return;

    animscripts\shg_asm\asm_interface::_id_1078();

    if ( !isdefined( self.grenade ) )
        return;

    var_0 = _func_1B4( self.grenade );
    var_1 = animscripts\shg_asm\asm_interface::_id_104B();

    if ( var_1 == "burn_walk" || var_1 == "smoke_walk" )
        animscripts\shg_asm\soldier\cover_arrival::_id_3976();

    if ( self._id_0794._id_64B0 == "stop" )
        animscripts\shg_asm\common\move_common::_id_30B0( 1, var_0 );

    animscripts\shg_asm\blackboard::_id_177A( 0, "grenade_throw_vec", undefined );
    var_2 = 1000;

    if ( isdefined( self._id_0088 ) )
        var_2 = distance( self.origin, self._id_0088.origin );

    var_3 = "grenade_return_default";

    if ( var_2 < 600 )
        var_3 = "grenade_return_short";

    if ( animscripts\shg_asm\asm_interface::_id_1076( var_3 ) && animscripts\shg_asm\asm_interface::_id_1057( var_3 ) )
    {
        _id_02A8::_id_2A58( self._id_00B4, self.team == "allies", 1 );
        animscripts\shg_asm\asm_interface::_id_106A( var_3 );
        animscripts\shg_asm\asm_interface::_id_107D( var_3 );
        _id_6A8E( var_0 );
        childthread animscripts\shg_asm\soldier\common\shared::_id_30F2( var_3 );
        animscripts\shg_asm\asm_interface::_id_1080( var_3 );
    }
    else
        animscripts\shg_asm\soldier\grenade_cower::main();
}

_id_6A8E( var_0 )
{
    self _meth_818D( "gravity" );

    if ( isdefined( self.grenade ) )
        self _meth_818E( "face point", var_0 );
    else
        self _meth_818E( "face enemy or motion" );
}

_id_0085()
{
    self._id_0159 = 1;
    animscripts\shg_asm\asm_interface::_id_103B();
}
