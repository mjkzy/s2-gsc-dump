// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    if ( animscripts\shg_asm\asm_interface::_id_105A() )
        return;

    self endon( "killanimscript" );
    animscripts\shg_asm\asm_interface::_id_1078();
    animscripts\shg_asm\common\move_common::_id_5195();
    var_0 = 0;

    if ( animscripts\shg_asm\common\move_common::_id_8B6C() )
        var_0 = animscripts\shg_asm\common\move_common::_id_30B0( 1 );

    var_1 = animscripts\shg_asm\soldier\common\shared::_id_4233( 0 );
    var_2 = animscripts\shg_asm\asm_interface::_id_104B();

    if ( var_2 != var_1 )
    {
        animscripts\shg_asm\common\move_common::_id_77BB( var_1 );
        animscripts\shg_asm\asm_interface::_id_107D( var_1 );
    }
    else
    {
        animscripts\shg_asm\common\move_common::_id_6AAF( var_1 );
        animscripts\shg_asm\asm_interface::_id_103F( var_1, [ animscripts\shg_asm\common\move_common::_id_6A9C, var_1 ] );
    }

    childthread _id_93F4();
}

_id_93F4()
{
    self waittill( "stop_soon" );
    self _meth_81E4( self.origin, self.angles[0], self.angles[1] );
}

_id_0085()
{
    animscripts\shg_asm\asm_interface::_id_103B();
}
