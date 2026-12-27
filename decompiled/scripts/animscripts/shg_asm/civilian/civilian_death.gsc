// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    if ( animscripts\shg_asm\asm_interface::_id_105A() )
        return;

    if ( self._id_0794._id_6718 == 1 )
        return;

    self endon( "killanimscript" );
    var_0 = "common_death";
    animscripts\shg_asm\asm_interface::_id_1043( var_0 );
    animscripts\shg_asm\asm_interface::_id_1080( var_0 );
    self _meth_8028();
}

_id_0085()
{
    animscripts\shg_asm\asm_interface::_id_103B();
}
