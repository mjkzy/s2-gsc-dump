// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    if ( animscripts\shg_asm\asm_interface::_id_105A() )
        return;

    self endon( "killanimscript" );
    var_0 = "common_pain";
    var_1 = animscripts\shg_asm\asm_interface::_id_104B();

    if ( var_1 != var_0 )
    {
        animscripts\shg_asm\asm_interface::_id_1043( var_0 );
        animscripts\shg_asm\asm_interface::_id_1080( var_0 );
    }
}

_id_0085()
{
    animscripts\shg_asm\asm_interface::_id_103B();
}
